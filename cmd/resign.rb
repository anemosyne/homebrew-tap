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
          用本机代码签名证书（`$HOMEBREW_CODESIGN_IDENTITY`，没设则自动选唯一的一张）重签已安装 cask 里的 ad hoc 应用，并去掉 quarantine。
          重签后 designated requirement 不再是 cdhash，升级后 TCC 授权（辅助功能、录屏等）不丢。
          不带参数时只列出 ad hoc 应用、不签名；终端有“完全磁盘访问”时只列有 TCC 授权记录的；
          指定 <cask> 才真正重签（不看 TCC）。已有正式签名的应用不动，可重复执行。
        EOS
        switch "-n", "--dry-run", description: "只列出会重签的应用。"
        named_args :cask
      end

      sig { override.void }
      def run
        casks = Cask::Caskroom.casks
        if args.named.any?
          casks = casks.select { |c| args.named.include?(c.token) || args.named.include?(c.full_name) }
        end
        apps = casks.flat_map { |c| c.artifacts.grep(Cask::Artifact::App).map { |a| [c.token, a.target] } }
        list_only = args.named.none? || args.dry_run?

        # 没设 HOMEBREW_CODESIGN_IDENTITY 时，钥匙串里恰好一张有效签名证书就用它，多张要求明确指定。
        identity = ENV.fetch("HOMEBREW_CODESIGN_IDENTITY", nil).presence
        if identity.nil? && !list_only
          found = Utils.popen_read("/usr/bin/security", "find-identity", "-v", "-p", "codesigning")
                       .scan(/^\s*\d+\) ([0-9A-F]{40}) "(.+)"$/)
          case found.length
          when 0 then odie "钥匙串里没有有效的代码签名证书"
          when 1 then identity = found.first.first
          else
            odie "有 #{found.length} 张签名证书，用 HOMEBREW_CODESIGN_IDENTITY 指定其中一张的 SHA-1：\n" +
                 found.map { |sha, name| "  #{sha}  #{name}" }.join("\n")
          end
        end
        # 不指定 cask 时只列有 TCC 授权记录的应用。辅助功能、录屏、输入监控记在系统库里，两个库都要读。
        # 读不到（终端没有完全磁盘访问）就不筛选，反正只列出不签名。
        if args.named.none?
          rows = []
          ["~/Library/Application Support/com.apple.TCC/TCC.db",
           "/Library/Application Support/com.apple.TCC/TCC.db"].each do |db|
            out = Utils.popen_read("/usr/bin/sqlite3", "-readonly", File.expand_path(db),
                                   "SELECT client, service FROM access WHERE client_type = 0 AND auth_value > 0",
                                   err: File::NULL)
            unless $CHILD_STATUS.success?
              opoo "读不到 TCC 库（终端没有“完全磁盘访问”），下面列出全部 ad hoc 应用，未按授权筛选"
              rows = nil
              break
            end
            rows.concat(out.lines.map { |l| l.chomp.split("|", 2) })
          end
          grants = rows&.group_by(&:first)
                       &.transform_values { |rs| rs.map { |r| r.last.delete_prefix("kTCCService") }.uniq }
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
