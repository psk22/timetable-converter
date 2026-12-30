# Timetable Converter

Cross-platform CLI and launcher tools for converting Amrita PDF timetables into JSON format.

## Files

- **`lib/`**: Cross-platform JVM JARs (`timetable-converter-1.0.0.jar` + Apache PDFBox & Kotlin dependencies) that run on **Windows, macOS, and Linux** (requires Java 17+).
- **`convert-timetable.sh`**: Launcher script for **macOS and Linux**.
- **`Convert Timetable.bat`**: Launcher script for **Windows** (supports `TimetableConverter.exe` from the portable zip, Gradle `installDist`, or `lib/` with Java).
- **`TimetableConverter-Portable.zip`**: All-in-one **Windows** portable bundle (`TimetableConverter.exe` + bundled Java runtime, no separate Java install needed).

## Usage

### macOS & Linux
Requires Java 17+ (`java -version`).

```bash
chmod +x convert-timetable.sh

# Pass PDF files directly:
./convert-timetable.sh path/to/timetable.pdf

# Or run without arguments to open a file picker (macOS Finder / Linux zenity or kdialog):
./convert-timetable.sh
```

Or invoke Java directly from anywhere:
```bash
java -cp "lib/*" town.amrita.timetable.cli.TimetableConverterCliKt path/to/timetable.pdf
```

### Windows
- **Option A (No Java install required):** Extract `TimetableConverter-Portable.zip` into this folder (creating `TimetableConverter\TimetableConverter.exe`), then double-click `Convert Timetable.bat` or pass PDFs to it:
  ```bat
  "Convert Timetable.bat" path\to\timetable.pdf
  ```
- **Option B (With Java 17+ installed):** Double-click `Convert Timetable.bat` directly — it will fall back to `lib\*` automatically.
