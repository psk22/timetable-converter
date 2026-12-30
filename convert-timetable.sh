#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB_DIR="$SCRIPT_DIR/lib"
MAIN_CLASS="town.amrita.timetable.cli.TimetableConverterCliKt"

if ! command -v java >/dev/null 2>&1; then
  echo "[ERROR] Java (JRE/JDK 17+) is required on macOS/Linux." >&2
  echo "Install Java from https://adoptium.net/ or your package manager." >&2
  exit 1
fi

if [ ! -f "$LIB_DIR/timetable-converter-1.0.0.jar" ]; then
  echo "[ERROR] Missing converter JARs in: $LIB_DIR" >&2
  exit 1
fi

run_converter() {
  java -cp "$LIB_DIR/*" "$MAIN_CLASS" "$@"
}

if [ "$#" -gt 0 ]; then
  run_converter "$@"
  exit $?
fi

FILES=()
if [ "$(uname -s)" = "Darwin" ] && command -v osascript >/dev/null 2>&1; then
  SELECTED="$(osascript -e 'try
    set chosen to choose file with prompt "Select Timetable PDF(s) to Convert to JSON" of type {"com.adobe.pdf"} with multiple selections allowed
    set out to ""
    repeat with f in chosen
      set out to out & POSIX path of f & linefeed
    end repeat
    return out
  on error number -128
    return ""
  end try')"
  while IFS= read -r line; do
    [ -n "$line" ] && FILES+=("$line")
  done <<< "$SELECTED"
elif command -v zenity >/dev/null 2>&1; then
  SELECTED="$(zenity --file-selection --multiple --separator=$'\n' --title="Select Timetable PDF(s) to Convert to JSON" --file-filter="PDF files (*.pdf) | *.pdf" 2>/dev/null || true)"
  while IFS= read -r line; do
    [ -n "$line" ] && FILES+=("$line")
  done <<< "$SELECTED"
elif command -v kdialog >/dev/null 2>&1; then
  SELECTED="$(kdialog --getopenfilename . "*.pdf |PDF files" --multiple --separate-output 2>/dev/null || true)"
  while IFS= read -r line; do
    [ -n "$line" ] && FILES+=("$line")
  done <<< "$SELECTED"
else
  echo "Usage: $0 <timetable.pdf> [more-files.pdf ...]"
  exit 1
fi

if [ "${#FILES[@]}" -eq 0 ]; then
  echo "Cancelled."
  exit 0
fi

EXIT_CODE=0
for file in "${FILES[@]}"; do
  if ! run_converter "$file"; then
    EXIT_CODE=1
  fi
done
exit "$EXIT_CODE"
