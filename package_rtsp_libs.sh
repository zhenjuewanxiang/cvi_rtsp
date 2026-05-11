#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
OUT_DIR=${1:-"$ROOT_DIR/cvi_rtsp/install/rtsp_lib_pack"}
WORK_DIR="$OUT_DIR/work"
PKG_FILE="$OUT_DIR/rtsp_lib_pack.tar.xz"

STRIP_TOOL="$ROOT_DIR/host-tools/gcc/riscv64-linux-musl-x86_64/bin/riscv64-unknown-linux-musl-strip"
if [[ ! -x "$STRIP_TOOL" ]]; then
  echo "strip tool not found: $STRIP_TOOL"
  exit 1
fi

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR/lib" "$WORK_DIR/lib3rd"

cp -a "$ROOT_DIR"/cvi_mpi/lib/*.so "$WORK_DIR/lib/"
cp -a "$ROOT_DIR"/cvi_mpi/lib/3rd/*.so "$WORK_DIR/lib3rd/"
cp -a "$ROOT_DIR"/cvi_rtsp/src/libcvi_rtsp.so "$WORK_DIR/lib/"
cp -a "$ROOT_DIR"/cvi_rtsp/service/libcvi_rtsp_service.so "$WORK_DIR/lib/"
cp -a "$ROOT_DIR"/cvi_rtsp/sample_lib/libsample.so "$WORK_DIR/lib/"

before_size=$(du -ch "$WORK_DIR"/lib/*.so "$WORK_DIR"/lib3rd/*.so | tail -n 1 | awk '{print $1}')

"$STRIP_TOOL" --strip-unneeded "$WORK_DIR"/lib/*.so "$WORK_DIR"/lib3rd/*.so

after_size=$(du -ch "$WORK_DIR"/lib/*.so "$WORK_DIR"/lib3rd/*.so | tail -n 1 | awk '{print $1}')

mkdir -p "$OUT_DIR"
tar -C "$WORK_DIR" -cJf "$PKG_FILE" .

pkg_size=$(du -h "$PKG_FILE" | awk '{print $1}')

echo "before strip: $before_size"
echo "after strip : $after_size"
echo "package file: $PKG_FILE"
echo "package size: $pkg_size"
