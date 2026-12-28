# typed: strict
# frozen_string_literal: true

require "abstract_command"
require "cask/caskroom"

module Homebrew
  module Cmd
    # 用本机证书重签 ad hoc 应用，让 TCC 授权跨版本保留。
    class Resign < AbstractCommand
      cmd_args do
        description <<~EOS
          用 `$HOMEBREW_CODESIGN_IDENTITY` 重签已安装 cask 里的 ad hoc 应用，并去掉 quarantine。
          重签后 designated requirement 不再是 cdhash，升级后 TCC 授权（辅助功能、录屏等）不丢。
          已有正式签名的应用不动，可重复执行。
        EOS
        switch "-n", "--dry-run", description: "只列出会重签的应用。"
        named_args :cask
      end

      sig { override.void }
      def run
        identity = ENV.fetch("HOMEBREW_CODESIGN_IDENTITY", nil)
        if identity.blank?
          odie "先设置 HOMEBREW_CODESIGN_IDENTITY（security find-identity -v -p codesigning 里的 SHA-1）"
        end

        casks = Cask::Caskroom.casks
        casks = casks.select { |c| args.named.include?(c.token) || args.named.include?(c.full_name) } if args.named.any?
        apps = casks.flat_map { |c| c.artifacts.grep(Cask::Artifact::App).map(&:target) }

        apps.select(&:directory?).each do |app|
          info = Utils.popen_read("/usr/bin/codesign", "-dv", app.to_s, err: :out)
          next unless info.include?("Signature=adhoc")

          ohai "重签 #{app}"
          next if args.dry_run?

          system "/usr/bin/codesign", "--force", "--deep", "--preserve-metadata=entitlements",
                 "--sign", identity, app.to_s
          opoo "#{app} 重签失败" unless $CHILD_STATUS.success?
          system "/usr/bin/xattr", "-dr", "com.apple.quarantine", app.to_s
        end
      end
    end
  end
end
