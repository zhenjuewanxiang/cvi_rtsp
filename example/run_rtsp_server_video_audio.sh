#!/usr/bin/env sh
set -e

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT_DIR=$(CDPATH= cd -- "$SCRIPT_DIR/../.." && pwd)

export LD_LIBRARY_PATH="$ROOT_DIR/cvi_mpi/lib:$ROOT_DIR/cvi_mpi/lib/3rd:$ROOT_DIR/cvi_rtsp/src:$ROOT_DIR/cvi_rtsp/service:$ROOT_DIR/cvi_rtsp/sample_lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

exec "$SCRIPT_DIR/rtsp_server_video_audio" "$@"
