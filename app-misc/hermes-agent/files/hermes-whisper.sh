#!/bin/bash
# hermes-whisper.sh — wrapper for Hermes Agent local STT via dev-python/openai-whisper
# Installed by app-misc/hermes-agent[voice]
set -e
audio="$1"
[ -n "$audio" ] || { echo "Usage: hermes-whisper <audio_file>" >&2; exit 1; }
if ! command -v whisper >/dev/null 2>&1; then
	echo "whisper not found. Install dev-python/openai-whisper." >&2
	exit 1
fi
outdir=$(mktemp -d)
trap 'rm -rf "$outdir"' EXIT
whisper "$audio" \
	--model base \
	--output_dir "$outdir" \
	--output_format txt \
	--verbose False
cat "$outdir"/*.txt
