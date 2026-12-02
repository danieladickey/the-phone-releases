#!/usr/bin/env bash
# Installs what Violet Dial's live call transcript needs on Linux (Whisper speech-to-text), then you turn the transcript on
# in Violet Dial: Settings > AI helper. Safe to run again; it skips what's already there. Violet Dial's Install Whisper
# button runs this same script.
# whisper.cpp (MIT license) has no ready-made Linux program, so this builds it from source: a few minutes, about 1 GB of
# disk while building (cleaned up after), and these tools:   sudo apt install build-essential cmake curl
# Run:  bash install-whisper.sh                       (the Fast speech model)
#       WHISPER_MODEL=better bash install-whisper.sh  (the Better for accents model)
# Source: https://github.com/ggml-org/whisper.cpp and its models on Hugging Face.
set -euo pipefail

TAG=b5907   # the version Violet Dial is tested with
DIR="${1:-${XDG_CONFIG_HOME:-$HOME/.config}/Violet Dial/whisper}"
CLI="$DIR/bin/whisper-cli"
# The same models and checksums as the Windows app (Transcriber.cs).
case "${WHISPER_MODEL:-fast}" in
  better) NAME=ggml-small.en-q5_1.bin; SHA=bfdff4894dcb76bbf647d56263ea2a96645423f1669176f4844a1bf8e478ad30; SIZE="190 MB" ;;
  *)      NAME=ggml-base.en.bin;       SHA=a03779c86df3323075f5e796cb2ce5029f00ec8869eee3fdfb897afe36c6d002; SIZE="148 MB" ;;
esac
MODEL="$DIR/$NAME"
MODEL_URL="https://huggingface.co/ggerganov/whisper.cpp/resolve/main/$NAME"

missing=()
for tool in curl tar cmake make g++ sha256sum; do command -v "$tool" >/dev/null || missing+=("$tool"); done
if [ ${#missing[@]} -gt 0 ] && { [ ! -x "$CLI" ]; }; then
  echo "Missing tools: ${missing[*]}"
  echo "Install them first (Ubuntu, Debian, Mint):  sudo apt install build-essential cmake curl"
  exit 2
fi

mkdir -p "$DIR/bin"

if [ -x "$CLI" ]; then
  echo "Whisper program: already installed."
else
  echo "Downloading the Whisper source ($TAG)..."
  work="$(mktemp -d)"
  trap 'rm -rf "$work"' EXIT
  if [ -n "${WHISPER_SRC:-}" ]; then cp "$WHISPER_SRC" "$work/src.tar.gz"   # a source tarball you already have (offline)
  else curl -fsSL --retry 3 -o "$work/src.tar.gz" "https://github.com/ggml-org/whisper.cpp/archive/refs/tags/$TAG.tar.gz"; fi
  tar -xzf "$work/src.tar.gz" -C "$work"
  src="$(find "$work" -maxdepth 1 -type d -name 'whisper.cpp-*' | head -1)"
  echo "Building it (a few minutes)..."
  cmake -S "$src" -B "$src/build" -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF \
    -DWHISPER_BUILD_TESTS=OFF -DWHISPER_BUILD_SERVER=OFF -DWHISPER_SDL2=OFF >/dev/null
  cmake --build "$src/build" -j"$(nproc)" --target whisper-cli >/dev/null
  install -m 755 "$src/build/bin/whisper-cli" "$CLI"
fi

if [ -f "$MODEL" ]; then
  echo "Speech model: already installed."
else
  echo "Downloading the speech model ($SIZE, a minute or two)..."
  curl -fsSL --retry 3 -o "$MODEL.part" "$MODEL_URL"
  if [ "$(sha256sum "$MODEL.part" | cut -d' ' -f1)" != "$SHA" ]; then
    rm -f "$MODEL.part"
    echo "The speech model download wasn't the expected file (checksum differs). Nothing was installed. Try again."
    exit 1
  fi
  mv "$MODEL.part" "$MODEL"
fi

echo "Done. In Violet Dial: Settings > AI helper > turn on the live call transcript."
