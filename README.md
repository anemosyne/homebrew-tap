# anemosyne/homebrew-tap

优先使用 Homebrew 官方 Cask，其次使用应用作者维护的 tap。两者都没有可用版本时，才在这里维护。

## 用法

```bash
brew tap anemosyne/tap
brew install --cask anemosyne/tap/<name>
```

nix-darwin 声明式使用：

```nix
taps  = [ "anemosyne/tap" ];
casks = [ "anemosyne/tap/tty7" ];
```

## 已迁出的 Cask

使用 `brew install --cask` 或配置 nix-darwin 时，请将原来的 `anemosyne/tap/<name>` 替换为下表中的名称。

| 应用 | 当前来源 |
|---|---|
| AIME | `zoolapp/tap/aime` |
| FileMint | `filemintapp/tap/filemint` |
| FluxDown | `fluxdown`（Homebrew 官方） |
| Foyer | `pinweb/tap/foyer` |
| HatchZip | `xevrion/tap/hatchzip` |
| Huncrow | `licoy/tap/huncrow` |
| OxideTerm | `oxideterm`（Homebrew 官方） |
| Ropy | `weihyo/tap/ropy` |
| VisiGrid | `visigrid/tap/visigrid` |
| winc | `winc`（Homebrew 官方） |

## 约定

- **只放 arm64（Apple Silicon）资产**。本机是 aarch64-darwin，不做 Intel 兼容。
- **上游 URL 不含版本号**的（veilwin）写真实 `version` + `sha256 :no_check`，
  livecheck 读应用内的更新清单。URL 永远指向 latest，无法固定校验和。
  ⚠️ 这类没有完整性校验。
- 每个 cask 都带 `livecheck`，可用 `brew livecheck --cask anemosyne/tap/<name>` 查上游新版。
- `.github/workflows/bump.yml` 每 3 天（每月 1/4/7…31 号）自动 livecheck + `brew bump-cask-pr`，直接提交到 main；
  也可在 Actions 页手动触发。
- `zap` 段按 bundle ID 生成标准四件套（Application Support / Caches / Preferences /
  Saved Application State）。**不保证完整**——各应用私有的残留路径需要时再补。

## ⚠️ 签名情况与 Gatekeeper

29 个应用实测（`codesign -dvvv` + `xcrun stapler validate`）：

| 情况 | 数量 | 全新安装时 |
|---|---|---|
| Developer ID 签名 + 已公证并 staple | 11 | 直接能开 |
| Developer ID 签名，未 staple 票据 | 3 | 首次启动 Gatekeeper **联网**查公证状态，有网即可 |
| adhoc 签名（无 Developer ID） | 13 | **会被拦** |
| Apple Development 开发证书 / 自签 | 2 | **会被拦**（`noonmark`、`strokemouse`） |

被拦的 15 个提示"已损坏"或"无法验证开发者"，放行：

```bash
xattr -dr com.apple.quarantine /Applications/<Name>.app
```

或右键 → 打开（每个应用点一次即可）。

### 为什么 cask 里写不了自动放行

Homebrew **曾经**支持 `brew install --cask --no-quarantine`（安装时就不打
`com.apple.quarantine` 属性，Gatekeeper 只校验带该标记的文件，所以未签名应用可以直接开）。

**这个功能已被上游移除**（[Homebrew/brew#20755](https://github.com/Homebrew/brew/issues/20755)，
已关闭）。Homebrew 6.0.17 实测：`brew install --cask --help` 里没有该 flag，
硬传会报 Usage 错误，源码里也搜不到 `no_quarantine`。

⚠️ **nix-darwin 仍然暴露 `homebrew.caskArgs.no_quarantine` 选项，但它现在是死配置。**
它会往 Brewfile 写 `cask_args no_quarantine: true`，而 `brew bundle` 对这行
**静默接受、静默忽略**——不报错，也不生效。看着像声明式解决了，实际什么都没做。
别用它。

### ad hoc 应用：用本机证书重签，避免每次升级都重新授权

ad hoc 签名的 designated requirement 就是 `cdhash`，每个版本都不一样，
所以每次升级后辅助功能、录屏、麦克风等 TCC 授权都会失效。
用自己的 Apple Development 证书（免费 Apple ID 即可）重签后，requirement 变成
`identifier + 证书 CN`，跨版本、续签证书后都不变，授权就能保留。

cask 的 `postflight_steps` 跑在 Homebrew 沙箱里，沙箱禁止读 `~/Library/Keychains`，
所以重签放在 tap 外部命令 `brew resign` 里：

```bash
brew trust --command anemosyne/tap/resign   # 外部命令需先信任，只需一次
export HOMEBREW_CODESIGN_IDENTITY=<SHA-1>   # 可选：钥匙串里只有一张签名证书时自动用它
brew resign                                  # 只列出：有 TCC 授权记录的 ad hoc 应用及其权限，不签名
brew resign <cask>...                        # 真正重签并去掉 quarantine（-n 只预览）
```

扫描所有已安装 cask（不限本 tap），只看 `Signature=adhoc` 的，已重签或正式签名的跳过，可重复执行。
不带参数时只**列出**在 TCC 数据库里有授权记录的应用，用不到权限的不出现；重签必须写明 cask 名，
避免升级后不看就把新版本连同已有授权一起放行。读 TCC 库需要给终端开「完全磁盘访问」，没开就列出全部 ad hoc 应用并提示未筛选。
重签失败时保留 quarantine。

想在升级后提醒有哪些待重签，在 shell 配置里包一层（只列出，不签名）：

```zsh
brew() { command brew "$@" || return; [[ $1 == (install|reinstall|upgrade) ]] && command brew resign }
```

**钥匙串**：codesign 第一次用私钥时会弹窗，选「允许」而不是「始终允许」，每次签名都要你确认。
已经点过「始终允许」的：钥匙串访问 → 登录 → 密钥 → 证书对应的私钥 → 显示简介 → 访问控制，
从列表里移除 `codesign`，勾选「允许前请求确认」。

⚠️ 带 `auto_updates` 的应用（ccbar、glide-ai、lyrics-plus、sollin）自更新后会变回 ad hoc，需再跑一次。
⚠️ 重签后应用未公证，`spctl` 会显示 rejected；已去掉 quarantine，启动不受影响。

## 维护

上游失效时（作者弃坑 / 删库 / 改了资产命名），`brew livecheck` 会报错。
逐个修，或改为手动安装。
