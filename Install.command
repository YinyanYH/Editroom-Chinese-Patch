#!/bin/bash
# Offline installer for Editroom 1.3.7 (38), Apple silicon. The original bundle is read-only.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd "$(dirname "$0")"
fail() { printf '\n安装已停止。%s\n' "$*" >&2; exit 1; }
sha() { shasum -a 256 "$1" | awk '{print $1}'; }
version() { plutil -extract "$1" raw -o - "$base/Info.plist"; }

echo 'Editroom 1.3.7（38）简体中文汉化包 · 社区版'
[[ $(sysctl -n hw.optional.arm64 2>/dev/null || echo 0) == 1 ]] || fail '仅适用于 Apple 芯片 Mac。'
os=$(sw_vers -productVersion)
[[ ${os%%.*} -ge 14 ]] || fail '需要 macOS 14 或更高版本。'
[[ -x /usr/bin/bspatch ]] || fail '本机缺少系统工具 bspatch。'
[[ $EUID != 0 ]] || fail '请用普通用户打开，无需管理员权限。'
[[ $# -le 1 ]] || fail '可选参数仅为英文原版 Editroom.app 的路径。'
app=${1:-/Applications/Editroom.app}
if [[ $# == 0 && ! -d "$app" ]]; then app="$HOME/Applications/Editroom.app"; fi
base="$app/Contents"
[[ -f "$base/Info.plist" ]] || fail '未找到英文原版。请将 Editroom 1.3.7 放入“应用程序”后再试。'
[[ $(version CFBundleIdentifier) == com.wonderassembly.Editroom && $(version CFBundleShortVersionString) == 1.3.7 && $(version CFBundleVersion) == 38 ]] || fail '原版不匹配。只支持官方 Editroom 1.3.7（38）。'
dest="$HOME/Applications/Editroom 中文版.app"
[[ ! -e "$dest" && ! -L "$dest" ]] || fail "中文版已存在，不会覆盖。位置为 $dest"
echo '正在校验汉化包与英文原版…'
shasum -a 256 -c SHA256SUMS >/dev/null || fail '汉化包缺失或已改变，请重新获取完整压缩包。'
old="$base/MacOS/Editroom"
[[ $(sha "$old") == 93126504ef876f5c5394335acb580a703cdca6de543dbe2f731bda71b4fcb727 ]] || fail '原版主程序与适配版本不同，请使用未修改的官方版本。'
codesign --verify --strict --deep -R='anchor apple generic and certificate leaf[subject.OU] = "3E4X3B9Z9T"' "$app" || fail '英文原版签名验证失败。请从官方渠道获取完整原版。'
mkdir -p "$HOME/Applications"
stage=$(mktemp -d "$HOME/Applications/.editroom-zh.XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT
new="$stage/Editroom 中文版.app"
c="$new/Contents"
mkdir -p "$c/MacOS" "$c/Resources/zh-Hans.lproj" "$c/_CodeSignature"
echo '正在从原版生成中文版，英文原版保持不变…'
bspatch "$old" "$c/MacOS/Editroom" payload/Editroom.bsdiff || fail '未能应用差分。'
[[ $(sha "$c/MacOS/Editroom") == c0c201d5fa8e34ec429c80a6e4721d1f9153c16ab815aa4b9d750a6105c7e052 ]] || fail '生成的中文主程序校验不一致。'
chmod 755 "$c/MacOS/Editroom"
cp "$base/MacOS/ffmpeg" "$c/MacOS/"
cp "$base"/Resources/{AppIcon.icns,Assets.car,Base.mp4} "$c/Resources/"
cp LICENSE "$c/Resources/"
cp payload/Info.plist "$c/"
cp payload/InfoPlist.strings "$c/Resources/zh-Hans.lproj/"
cp payload/CodeResources "$c/_CodeSignature/"
codesign --verify --deep --strict "$new" || fail '生成的应用未通过完整性检查。'
[[ ! -e "$dest" && ! -L "$dest" ]] || fail '中文版已存在，不会覆盖。'
mv -n "$new" "$dest"
[[ ! -e "$new" ]] || fail '未能安装，目标已存在。'
printf '\n安装完成。请在访达中打开\n%s\n' "$dest"
