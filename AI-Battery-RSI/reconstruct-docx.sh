#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
part_dir="$root_dir/binary/docx-parts"
output_file="$root_dir/AI-Battery-RSI-Chinese-Review.docx"
expected_sha256="1889c1cf1d44c6e38bf3531f1d855fe9ca233dc98d533874fc53fc113aa2095a"

cat "$part_dir"/part-* > "$output_file"
actual_sha256="$(sha256sum "$output_file" | awk '{print $1}')"

if [[ "$actual_sha256" != "$expected_sha256" ]]; then
  echo "DOCX SHA256 mismatch. Expected $expected_sha256, got $actual_sha256" >&2
  exit 1
fi

echo "Reconstructed $output_file"
echo "SHA256 $actual_sha256"
