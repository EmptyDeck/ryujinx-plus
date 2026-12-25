#!/bin/bash
# ryujinx-plus patcher for the official Ryujinx Canary 1.4.18 (Apple Silicon Mac).
# Usage:  bash patch.sh [/path/to/Ryujinx.app]      bash patch.sh --restore [/path/to/Ryujinx.app]
# Keeps the original app in ~/ryujinx-plus-backup. Never touches games, keys or saves.
set -u
export LC_ALL=en_US.UTF-8
OLD=276341b3e0bdca13d97913de5777d475121ddc4293e9988dafebb6e831fe4e4b
NEW=3c35a1b63c9132be472c8fe2e3e7fa2faa05fb993a9147c78178b51f8c7b93b3
HERE="$(cd "$(dirname "$0")" && pwd)"
BDIR="$HOME/ryujinx-plus-backup"
BACKUP="$BDIR/Ryujinx-official-1.4.18.app"
WORK=""
cleanup() { case "$WORK" in */.ryujinx-plus.*) rm -rf "$WORK";; esac; }
trap cleanup EXIT
die() { echo; echo "$1"; echo "$2"; exit 1; }
sha() { shasum -a 256 "$1" | cut -d' ' -f1; }

RESTORE=0
if [ "${1:-}" = "--restore" ]; then RESTORE=1; shift; fi
[ "$(uname -s)" = Darwin ] && [ "$(sysctl -n hw.optional.arm64 2>/dev/null)" = 1 ] || die "This patch is for Apple Silicon Macs only." "애플 실리콘(M1 이상) 맥에서만 쓸 수 있습니다."

APP="${1:-}"
if [ -z "$APP" ]; then
  APP="$(osascript -e 'POSIX path of (choose file with prompt "Select Ryujinx.app (Canary 1.4.18)" of type {"com.apple.application-bundle"})' 2>/dev/null)" || die "Cancelled. Nothing was changed." "취소했습니다. 바뀐 것은 없습니다."
fi
APP="${APP%/}"
[ -L "$APP" ] && die "This is a link. Choose the real Ryujinx.app." "링크입니다. 실제 Ryujinx.app을 고르세요."
EXE="$APP/Contents/MacOS/Ryujinx"
[ -f "$EXE" ] || die "Not a Ryujinx app: $APP" "류진스 앱이 아닙니다: $APP"
APP="$(cd "$APP" && pwd -P)"; EXE="$APP/Contents/MacOS/Ryujinx"; PARENT="$(dirname "$APP")"
echo "Ryujinx: $APP"
ps -axo comm= | grep -Fxq "$EXE" && die "Ryujinx is running. Quit it and try again." "류진스가 실행 중입니다. 끄고 다시 실행하세요."

MARK="$APP/Contents/Resources/ryujinx-plus.txt"
HAVE="$(sha "$EXE")"
newwork() { WORK="$(mktemp -d "$PARENT/.ryujinx-plus.XXXXXX")" || die "Cannot write to $PARENT. Nothing was changed." "$PARENT 에 쓸 수 없습니다. 바뀐 것은 없습니다."; }
swap() { # put $WORK/new.app in place of $APP; the old one goes to $WORK/old.app
  mv "$APP" "$WORK/old.app" || die "macOS refused to change the app. Nothing was changed. Allow Terminal in System Settings > Privacy & Security > App Management, or move Ryujinx.app to another folder first." "macOS가 앱 변경을 막았습니다. 바뀐 것은 없습니다. 시스템 설정 > 개인정보 보호 및 보안 > 앱 관리에서 터미널을 허용하세요."
  mv "$WORK/new.app" "$APP" || { mv "$WORK/old.app" "$APP"; die "Failed. The original was put back." "실패해서 원본을 되돌려 놓았습니다."; }
}

if [ $RESTORE = 1 ]; then
  [ "$HAVE" = $OLD ] && { echo "This is already the official version. / 이미 공식 버전입니다."; exit 0; }
  [ -f "$MARK" ] || die "This app was not made by this patcher. Nothing was changed." "이 패치로 만든 앱이 아닙니다. 바뀐 것은 없습니다."
  [ -f "$BACKUP/Contents/MacOS/Ryujinx" ] && [ "$(sha "$BACKUP/Contents/MacOS/Ryujinx")" = $OLD ] || die "No valid backup: $BACKUP" "쓸 수 있는 백업이 없습니다: $BACKUP"
  newwork
  cp -R -p "$BACKUP" "$WORK/new.app" && codesign --verify --strict "$WORK/new.app" || die "The backup could not be copied. Nothing was changed." "백업을 복사하지 못했습니다. 바뀐 것은 없습니다."
  swap
  echo "Restored the official version. / 공식 버전으로 되돌렸습니다."
  exit 0
fi

[ -f "$MARK" ] && { echo "Already patched. / 이미 패치되어 있습니다."; exit 0; }
[ "$HAVE" = $OLD ] || die "This is not the official Ryujinx Canary 1.4.18 for Apple Silicon. Nothing was changed." "공식 류진스 카나리 1.4.18(애플 실리콘)이 아닙니다. 바뀐 것은 없습니다."

echo "Patching... / 패치하는 중..."
newwork
cp -c -R -p "$APP" "$WORK/new.app" 2>/dev/null || { rm -rf "$WORK/new.app"; cp -R -p "$APP" "$WORK/new.app"; } || die "Copy failed. Nothing was changed." "복사하지 못했습니다. 바뀐 것은 없습니다."
gunzip -c < "$HERE/files/macos-arm64.delta" > "$WORK/delta" || die "The patch file is damaged. Nothing was changed." "패치 파일이 손상되었습니다. 바뀐 것은 없습니다."
/usr/bin/perl -e '
  use strict; my ($o,$d,$n)=@ARGV; local $/;
  my $rd=sub{open(my $f,"<:raw",$_[0]) or die "$_[0]: $!"; my $x=<$f>; $x};
  my $old=$rd->($o); my $p=$rd->($d); substr($p,0,4) eq "RXP1" or die "bad patch file";
  my $c=unpack("V",substr($p,4,4));
  my @l=unpack("V*",substr($p,8,4*$c)); my @a=unpack("V*",substr($p,8+4*$c,4*$c)); my @k=unpack("V*",substr($p,8+8*$c,4*$c));
  my $q=8+12*$c; open(my $w,">:raw",$n) or die $!;
  for my $i (0..$c-1){ print $w substr($p,$q,$l[$i]) or die $!; $q+=$l[$i]; print $w substr($old,$a[$i],$k[$i]) or die $!; }
  close($w) or die $!;' "$EXE" "$WORK/delta" "$WORK/bin" && [ "$(sha "$WORK/bin")" = $NEW ] || die "The result does not match. Nothing was changed." "결과가 맞지 않습니다. 바뀐 것은 없습니다."
cat "$WORK/bin" > "$WORK/new.app/Contents/MacOS/Ryujinx" && chmod 755 "$WORK/new.app/Contents/MacOS/Ryujinx" &&
echo "Official Ryujinx Canary 1.4.18 changed by the ryujinx-plus patcher." > "$WORK/new.app/Contents/Resources/ryujinx-plus.txt" &&
codesign --force --sign - --entitlements "$HERE/files/entitlements.xml" "$WORK/new.app" 2>/dev/null &&
codesign --verify --strict "$WORK/new.app" || die "Signing failed. Nothing was changed." "서명하지 못했습니다. 바뀐 것은 없습니다."

if [ ! -f "$BACKUP/Contents/MacOS/Ryujinx" ] || [ "$(sha "$BACKUP/Contents/MacOS/Ryujinx")" != $OLD ]; then
  [ -e "$BACKUP" ] && die "Move this away first, it is not the original: $BACKUP" "원본이 아닌 파일이 있습니다. 먼저 옮겨 주세요: $BACKUP"
  mkdir -p "$BDIR" && { cp -c -R -p "$APP" "$BACKUP" 2>/dev/null || cp -R -p "$APP" "$BACKUP"; } && [ "$(sha "$BACKUP/Contents/MacOS/Ryujinx")" = $OLD ] || die "Backup failed. Nothing was changed." "백업하지 못했습니다. 바뀐 것은 없습니다."
fi
swap
echo
echo "Done. Start Ryujinx as usual. / 끝났습니다. 평소처럼 류진스를 켜세요."
echo "Original kept as / 원본: $BACKUP"
echo "The first start of each game rebuilds its shaders and is slower."
echo "게임마다 처음 한 번은 셰이더를 다시 만들어서 느립니다."
