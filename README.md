# Timetable Converter

Tools for converting Amrita timetable files (`.pdf`, `.xlsx`, `.docx`) into JSON format.

## Files

### `TimetableConverter-Portable.zip`
Portable distribution of the Timetable Converter CLI (`timetable-converter`). Extract this archive into the same directory as `Convert Timetable.bat` (so that `timetable-converter\build\install\timetable-converter\bin\timetable-converter.bat` is available).

### `Convert Timetable.bat`
Windows launcher script for the converter CLI.

**Usage:**
1. **Interactive file picker:** Double-click `Convert Timetable.bat` to open a Windows file dialog and select one or more `.pdf`, `.xlsx`, or `.docx` timetable files to convert.
2. **Command line / drag-and-drop:** Pass file paths as arguments:
   ```bat
   "Convert Timetable.bat" path\to\timetable.pdf
   ```
