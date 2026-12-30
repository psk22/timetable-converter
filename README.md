# Timetable Converter

Windows tool for converting Amrita PDF timetable files into JSON format.

## Files

### `TimetableConverter-Portable.zip`
Portable Windows distribution of the Timetable Converter CLI (`TimetableConverter\TimetableConverter.exe` with bundled Java runtime and Apache PDFBox).

Extract this archive into the same folder as `Convert Timetable.bat` so that:
```text
TimetableConverter\TimetableConverter.exe
```
is in the same directory as `Convert Timetable.bat`.

### `Convert Timetable.bat`
Windows launcher script for `TimetableConverter\TimetableConverter.exe`.

**Usage:**
1. **Interactive file picker:** Double-click `Convert Timetable.bat` to open a Windows file dialog and select one or more `.pdf` timetable files to convert.
2. **Command line / drag-and-drop:** Pass a file path as an argument:
   ```bat
   "Convert Timetable.bat" path\to\timetable.pdf
   ```
   Or call the executable directly:
   ```bat
   TimetableConverter\TimetableConverter.exe path\to\timetable.pdf
   ```
