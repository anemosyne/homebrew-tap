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
          不带参数时只列出在 TCC 数据库里有授权记录的 ad hoc 应用（终端需要“完全磁盘访问”），不签名；
          指定 <cask> 才真正重签（不看 TCC）。已有正式签名的应用不动，可重复执行。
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
        if args.named.any?
          casks = casks.select { |c| args.named.include?(c.token) || args.named.include?(c.full_name) }
        end
        apps = casks.flat_map { |c| c.artifacts.grep(Cask::Artifact::App).map { |a| [c.token, a.target] } }
        list_only = args.named.none? || args.dry_run?
        # 不指定 cask 时只处理有 TCC 授权记录的应用。辅助功能、录屏、输入监控记在系统库里，两个库都要读。
        if args.named.none?
          grants = ["~/Library/Application Support/com.apple.TCC/TCC.db",
                    "/Library/Application Support/com.apple.TCC/TCC.db"].flat_map do |db|
            db = File.expand_path(db)
            out = Utils.popen_read("/usr/bin/sqlite3", "-readonly", db,
                                   "SELECT client, service FROM access WHERE client_type = 0 AND auth_value > 0")
            odie "读不到 #{db}：给终端开“完全磁盘访问”，或直接指定 <cask>" unless $CHILD_STATUS.success?
            out.lines.map { |l| l.chomp.split("|", 2) }
          end
          grants = grants.group_by(&:first)
                         .transform_values { |rs| rs.map { |r| r.last.delete_prefix("kTCCService") }.uniq }
        end

        apps.select { |_, app| app.directory? }.each do |token, app|
          info = Utils.popen_read("/usr/bin/codesign", "-dv", app.to_s, err: :out)
          next unless info.include?("Signature=adhoc")

          if grants
            services = grants[info[/^Identifier=(.+)$/, 1]]
            next if services.blank?
          end

          if list_only
            puts [token, app, services&.join(", ")].compact.join("  ")
            next
          end

          ohai "重签 #{app}"
          system "/usr/bin/codesign", "--force", "--deep", "--preserve-metadata=entitlements",
                 "--sign", identity, app.to_s
          unless $CHILD_STATUS.success?
            opoo "#{app} 重签失败，保留 quarantine"
            next
          end

          system "/usr/bin/xattr", "-dr", "com.apple.quarantine", app.to_s
        end
      end
    end
  end
end
