# Centfox Homebrew Tap

```bash
brew tap aicentos/tap
brew install --cask centfox
brew upgrade --cask centfox     # 升级
brew uninstall --cask centfox   # 卸载（--zap 连同 ~/.centfox 一起删）
```

文档：https://centfox.aicentos.com/docs/ecosystem/homebrew-tap/ ｜ Windows / Linux 安装包见 https://centfox.aicentos.com/download

Cask 指向 dl.centfox.aicentos.com 的 macOS 安装包（`Centfox-<version>-mac.zip`），`livecheck` 与 `scripts/update-cask.sh` 都以同一 `latest-mac.yml` 为版本源；`update-cask` workflow 每 6 小时同步一次版本号并提交到 `centfox` 分支。

构建未签名：首次打开需右键 Centfox.app → 打开，或在「系统设置 → 隐私与安全性」中放行。`sha256 :no_check` 是因为下载源为滚动更新的同名制品、无固定摘要；签名与公证就绪后应改为固定 sha256。
