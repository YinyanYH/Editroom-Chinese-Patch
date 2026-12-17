# Editroom Chinese Patch · 简体中文汉化包

Unofficial Simplified Chinese localization for [Editroom](https://github.com/robbietilton/Editroom) 1.3.7 (build 38) on Apple silicon Macs.

**[下载汉化包 ZIP（2.6 MB）](https://github.com/YinyanYH/Editroom-Chinese-Patch/raw/refs/heads/main/Editroom-ZH-1.3.7-arm64.zip)** · [校验文件](Editroom-ZH-1.3.7-arm64.zip.sha256) · [英文原版](https://github.com/robbietilton/Editroom/releases/tag/v1.3.7)

仅支持 **Apple 芯片 Mac、macOS 14 或更高版本、官方 Editroom 1.3.7（38）**。请下载上方汉化包，仓库的 Code → Download ZIP 包含的是整个项目。

## 安装

1. 将匹配的英文原版放入“应用程序”，保存工程后退出 Editroom。
2. 完整解压汉化包，双击**解压文件夹内**的 `Install.command`。请勿单独运行仓库根目录的脚本。
3. 提示安装完成后，在访达按 ⇧⌘G，输入 `~/Applications`，打开“Editroom 中文版”。

安装器离线读取原版，校验签名和版本后生成独立中文版。保留原版，不覆盖已有中文版。无需管理员密码。两版可能共用部分缓存和素材，请勿同时编辑同一工程。

> 这是社区补丁，未获官方背书，未经 Apple 公证或 Developer ID 签名。macOS 可能阻止运行。请先核对来源并审查脚本，如被拦截请勿关闭系统安全保护。

## 范围与限制

覆盖主要菜单、按钮、操作提示、时间线、字幕、调色、音频、导出及设置。模型名称、文件格式和部分动态内容可能保留英文。已在 macOS 27.2 本机测试安装、启动和版本检查，其他系统版本未逐一验证。

中文版不会自动升级。英文原版升级后，中文版仍停留在当前版本。卸载时退出中文版，将个人应用程序目录中的“Editroom 中文版”拖入废纸篓即可。

## 校验与源码

在下载目录运行 `shasum -a 256 Editroom-ZH-1.3.7-arm64.zip`。预期 SHA-256 为

```
8430520bc1fa52bbd44440c2e706d90d2a1a8db4c8a2262a479f115bd3be4704
```

[安装脚本](Install.command) 和 [Swift 源码补丁](zh-Hans.patch) 供审查。补丁基于 [上游提交 440b4ae](https://github.com/robbietilton/Editroom/tree/440b4ae546cdd60fc38878e9359c862364fdbc2d)，包含本地编译兼容和独立恢复目录等调整。ZIP 不含完整应用、FFmpeg 或 Sparkle。上游版权与许可见 [MIT License](LICENSE)。

反馈漏译请附版本号和操作步骤，截图请遮挡个人信息及项目素材。
