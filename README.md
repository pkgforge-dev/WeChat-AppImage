# WeChat AppImage · 微信 Linux 版

[![构建状态](https://github.com/sorubedo/WeChat-AppImage/actions/workflows/appimage.yml/badge.svg)](https://github.com/sorubedo/WeChat-AppImage/actions/workflows/appimage.yml)
[![最新版本](https://img.shields.io/github/v/release/sorubedo/WeChat-AppImage)](https://github.com/sorubedo/WeChat-AppImage/releases/latest)

[**下载 x86_64 版**](https://github.com/sorubedo/WeChat-AppImage/releases/latest) · [腾讯微信 Linux 官网](https://linux.weixin.qq.com/) · [构建记录](https://github.com/sorubedo/WeChat-AppImage/actions)

这是微信 Linux 客户端的非官方便携包，包含客户端和运行库。直接以普通用户运行，无需安装、提权或把文件复制到 `/opt`。保留微信内置浏览器的默认沙盒行为。

## 运行

在 Release 的 Assets 中下载名称以 `-x86_64.AppImage` 结尾的文件。在文件管理器里允许执行后双击，或者在下载目录运行以下命令。示例假设目录里只有一份微信 AppImage。

```sh
chmod +x ./wechat-*-x86_64.AppImage
./wechat-*-x86_64.AppImage
```

如需校验，请同时下载同名的 `.sha256` 文件，在运行前执行 `sha256sum -c ./wechat-*.AppImage.sha256`。

微信默认会在家目录保存配置和聊天数据。如果想分开存放，**首次启动前**运行 `./wechat-*-x86_64.AppImage --appimage-portable-home`，在程序旁创建同名的 `.home` 目录。移动或重命名程序时请保留对应目录，删除前请先备份。

## 更新

应用内置 AnyLinux 的 `self-updater.hook`。它会在后续启动时询问是否允许检查更新，必要时询问是否下载 [AppImageUpdate](https://github.com/pkgforge-dev/AppImageUpdate)。保持文件可写即可原地更新。已使用 AM、Soar 等管理器时，内置检查可能会自动跳过。Release 中的 `.zsync` 文件由更新工具读取，无需手动下载。

## 构建

- [GitHub Actions](.github/workflows/appimage.yml) 每天检查一次上游下载包的 SHA-256。校验值变化时自动构建，也可以从 Actions 页面手动触发。仅通过启动测试的 main 分支构建会发布。
- [get-dependencies.sh](get-dependencies.sh) 在 pkgforge-dev 的 Arch Linux 容器中使用固定版本的 [AUR wechat-bin](https://aur.archlinux.org/packages/wechat-bin) 配方，直接下载腾讯的 x86_64 deb。版本取自 deb 元数据。构建使用 [Flathub 清单](https://github.com/flathub/com.tencent.WeChat/blob/master/com.tencent.WeChat.yaml) 提供的 SHA-256，腾讯更新后若校验值尚未同步，会暂停发布。
- [make-appimage.sh](make-appimage.sh) 使用 [quick-sharun](https://github.com/pkgforge-dev/Anylinux-AppImages/blob/main/useful-tools/quick-sharun.sh)、[uruntime](https://github.com/VHSgunzo/uruntime) 和 DwarFS 打包。构建时在 Arch 容器内以普通用户启动，再在未安装微信的独立环境中检查登录窗口与 WeChatAppEx 子进程。

项目源自 [AnyLinux 打包请求 #1101](https://github.com/pkgforge-dev/Anylinux-AppImages/issues/1101)，参考 [pkgforge-dev 的模板](https://github.com/pkgforge-dev/TEMPLATE-AppImage)。[MIT 许可](LICENSE) 仅适用于打包脚本。微信客户端及商标归腾讯所有，使用受[腾讯微信软件许可及服务协议](https://weixin.qq.com/agreement/service_agreement)约束。其他组件保留各自的许可。
