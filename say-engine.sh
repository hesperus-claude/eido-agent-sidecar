#!/bin/sh
# macOS `say` engine for eido-agent-voice: text on stdin -> RIFF/WAV on stdout.
# say cannot open /dev/stdout (AVAudioFile: -54), so it renders to a temp file
# and this wrapper relays it. LEI16 mono @ 22.05 kHz — 16-bit, as wav_to_pcm
# requires. Clips are finite per utterance, so the render-then-relay latency
# matches the sidecar's own synthesis model.
t=$(mktemp /tmp/eido-say.XXXXXX.wav) || exit 1
say --file-format=WAVE --data-format=LEI16@22050 -o "$t" && cat "$t"
rm -f "$t"
