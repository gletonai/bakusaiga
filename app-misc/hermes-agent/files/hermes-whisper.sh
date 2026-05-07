#!/bin/bash
# hermes-whisper.sh — wrapper for Hermes Agent local STT via dev-python/openai-whisper
# Installed by app-misc/hermes-agent[whisper]
#
# Called by hermes transcription_tools.py with a formatted command template:
#   /usr/bin/hermes-whisper {input_path}
# hermes sets HERMES_LOCAL_STT_COMMAND to this template in hermes.local.
#
# We ignore extra template args (model, output_dir, language) because this
# wrapper handles model selection and output formatting itself.
set -e

# Extract the audio file path — first positional argument only.
# Everything else is template noise from transcription_tools.py.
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
