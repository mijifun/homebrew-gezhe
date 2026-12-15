# Homebrew tap for GezheStudio

[GezheStudio](https://gezhe.fun/) is the desktop client of [Gezhe.fun](https://gezhe.fun/), an AI music creation platform. This tap distributes it as a cask for macOS on Apple Silicon.

## Install

```sh
brew install --cask --no-quarantine mijifun/gezhe/gezhe-studio
```

Homebrew adds the tap by itself. The app updates itself from inside the app, so `brew upgrade` leaves it alone. The cask pins the SHA-256 of the installer.

`--no-quarantine` is optional. The app is not signed with an Apple Developer ID certificate, so with the usual download flag macOS shows "Apple could not verify…" the first time it is opened, to be allowed once from System Settings > Privacy & Security. Without the flag, in other words, it behaves like the `.dmg` from the download page.

## Updating

`Casks/gezhe-studio.rb` is updated by the Gezhe.fun release pipeline each time a new version is published to [mijifun/miji-releases](https://github.com/mijifun/miji-releases/releases). There is no need to open pull requests to bump the version.

---

[GezheStudio](https://gezhe.fun/) 是 Gezhe.fun 的桌面客户端。本仓库是它的 Homebrew tap，面向 Apple Silicon 的 macOS：

```sh
brew install --cask --no-quarantine mijifun/gezhe/gezhe-studio
```

`--no-quarantine` 可省略：省略后首次打开会和下载页的 `.dmg` 一样，需要在「系统设置 → 隐私与安全性」里放行一次。cask 由 Gezhe.fun 的发版流水线随每个新版本自动更新，不需要提 PR 改版本号。
