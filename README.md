<div align="center">

# WeChat-AppImage 🐧

[![GitHub Downloads](https://img.shields.io/github/downloads/pkgforge-dev/WeChat-AppImage/total?logo=github&label=GitHub%20Downloads)](https://github.com/pkgforge-dev/WeChat-AppImage/releases/latest)
[![CI Build Status](https://github.com/pkgforge-dev/WeChat-AppImage/actions/workflows/appimage.yml/badge.svg)](https://github.com/pkgforge-dev/WeChat-AppImage/actions/workflows/appimage.yml)
[![Latest Stable Release](https://img.shields.io/github/v/release/pkgforge-dev/WeChat-AppImage)](https://github.com/pkgforge-dev/WeChat-AppImage/releases/latest)

<p align="center">
  <img src="https://res.wx.qq.com/a/wx_fed/assets/res/OTE0YTAw.png" width="128" />
</p>


| Latest Stable Release | Upstream URL |
| :---: | :---: |
| [Click here](https://github.com/pkgforge-dev/WeChat-AppImage/releases/latest) | [Click here](https://linux.weixin.qq.com/) |

</div>

---

Unofficial AppImage of WeChat for Linux, packaged from [wechat-bin](https://aur.archlinux.org/packages/wechat-bin) with [quick-sharun](https://github.com/pkgforge-dev/Anylinux-AppImages/blob/main/useful-tools/quick-sharun.sh).

**Why another AppImage?**

Tencent’s [official AppImage](https://linux.weixin.qq.com/) uses `pkexec` to install WeChat under `/opt/wechat-appimage`. Credit to the team for making the *installer* portable. This one just runs WeChat.

**This AppImage bundles its dependencies and can run on older and musl-based Linux distributions.**

Thanks to [uruntime](https://github.com/VHSgunzo/uruntime), it can also run without FUSE.

If an outer sandbox conflicts with WeChat’s embedded browser, pass `--no-sandbox` as the first argument or set `WECHAT_NO_SANDBOX=1` to disable Chromium’s sandbox.

The built-in self-updater asks for permission to check for updates and uses [AppImageUpdate](https://github.com/pkgforge-dev/AppImageUpdate) for delta updates.

Update checks are disabled by default when an AppImage manager such as [AM](https://github.com/ivan-hc/AM), [Soar](https://github.com/pkgforge/soar) or [dbin](https://github.com/xplshn/dbin) is present.

<details>
  <summary><b><i>raison d'être</i></b></summary>
    <img src="https://github.com/user-attachments/assets/d40067a6-37d2-4784-927c-2c7f7cc6104b" alt="Inspiration Image">
</details>

---

More at [AnyLinux-AppImages](https://pkgforge-dev.github.io/Anylinux-AppImages/)
