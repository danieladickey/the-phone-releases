#!/usr/bin/env bash
# Installs what The Phone's live call transcript needs on Linux (Whisper speech-to-text), then you turn the transcript on
# in The Phone: Settings > AI helper. Safe to run again; it skips what's already there.
# whisper.cpp (MIT license) has no ready-made Linux program, so this builds it from source: a few minutes, about 1 GB of
# disk while building (cleaned up after), and these tools:   sudo apt install build-essential cmake curl
# Run:  bash install-whisper.sh
# Source: https://github.com/ggml-org/whisper.cpp and its model on Hugging Face.
set -euo pipefail

TAG=b5907   # the version The Phone is tested with
DIR="${1:-${XDG_CONFIG_HOME:-$HOME/.config}/The Phone/whisper}"
MODEL_URL=https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-base.en.bin
CLI="$DIR/bin/whisper-cli"
MODEL="$DIR/ggml-base.en.bin"

missing=()
for tool in curl tar cmake make g++; do command -v "$tool" >/dev/null || missing+=("$tool"); done
if [ ${#missing[@]} -gt 0 ] && { [ ! -x "$CLI" ]; }; then
  echo "Missing tools: ${missing[*]}"
  echo "Install them first (Ubuntu, Debian, Mint):  sudo apt install build-essential cmake curl"
  exit 1
fi

mkdir -p "$DIR/bin"

if [ -x "$CLI" ]; then
  echo "Whisper program: already installed."
else
  echo "Downloading the Whisper source ($TAG)..."
  work="$(mktemp -d)"
  trap 'rm -rf "$work"' EXIT
  if [ -n "${WHISPER_SRC:-}" ]; then cp "$WHISPER_SRC" "$work/src.tar.gz"   # a source tarball you already have (offline)
  else curl -fL --retry 3 -o "$work/src.tar.gz" "https://github.com/ggml-org/whisper.cpp/archive/refs/tags/$TAG.tar.gz"; fi
  tar -xzf "$work/src.tar.gz" -C "$work"
  src="$(find "$work" -maxdepth 1 -type d -name 'whisper.cpp-*' | head -1)"
  echo "Building it (a few minutes)..."
  cmake -S "$src" -B "$src/build" -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF \
    -DWHISPER_BUILD_TESTS=OFF -DWHISPER_BUILD_SERVER=OFF -DWHISPER_SDL2=OFF >/dev/null
  cmake --build "$src/build" -j"$(nproc)" --target whisper-cli >/dev/null
  install -m 755 "$src/build/bin/whisper-cli" "$CLI"
fi

if [ -f "$MODEL" ]; then
  echo "Whisper model: already installed."
else
  echo "Downloading the speech model (148 MB)..."
  curl -fL --retry 3 -o "$MODEL.part" "$MODEL_URL"
  mv "$MODEL.part" "$MODEL"
fi

echo "Done. In The Phone: Settings > AI helper > turn on the live call transcript."
