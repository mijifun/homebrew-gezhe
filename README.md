# Homebrew tap for GezheStudio

[GezheStudio](https://gezhe.fun/) is the desktop client of [Gezhe.fun](https://gezhe.fun/), an AI music creation platform. This tap distributes it as a cask for macOS on Apple Silicon.

## Install

```sh
brew install --cask mijifun/gezhe/gezhe-studio
```

Homebrew adds the tap by itself. The app updates itself from inside the app, so `brew upgrade` leaves it alone. The cask pins the SHA-256 of the installer.

The app is not notarized by Apple. The first time it is opened, macOS shows "Apple could not verify…": dismiss that, then allow the app once under System Settings > Privacy & Security > Open Anyway. This is the same as with the `.dmg` from the [download page](https://gezhe.fun/download), which also lists ways to install without this step.

## Updating

`Casks/gezhe-studio.rb` is updated by the Gezhe.fun release pipeline each time a new version is published to [mijifun/miji-releases](https://github.com/mijifun/miji-releases/releases). There is no need to open pull requests to bump the version.

---

[GezheStudio](https://gezhe.fun/) 是 Gezhe.fun 的桌面客户端，本仓库是它的 Homebrew tap，面向 Apple Silicon 的 macOS：

```sh
brew install --cask mijifun/gezhe/gezhe-studio
```

应用没有经过 Apple 公证：首次打开时 macOS 会提示「无法验证」，关掉提示后到「系统设置 → 隐私与安全性」点「仍要打开」即可，和下载页的 `.dmg` 一样。

cask 由 Gezhe.fun 的发版流水线随每个新版本自动更新，不需要提 PR 改版本号。
