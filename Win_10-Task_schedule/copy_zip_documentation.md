# 📦 copy_zip.bat — Documentation

Automatically copies **today's `.zip` files** from a network drive (`Y:`) to another network drive (`Z:`) on Windows 10. It can be scheduled with Windows Task Scheduler using only CMD.

---

## 1. Overview

| Item | Detail |
|---|---|
| **Script name** | `copy_zip.bat` |
| **Platform** | Windows 10 (CMD / batch) |
| **Tool used** | `robocopy.exe` (built into Windows) |
| **Source** | `Y:\DVDUploadAutomationUtillity\CDROMPath` |
| **Destination** | `Z:\` (root) |
| **What is copied** | `*.zip` files whose **Last Modified date is today** |
| **Log file** | `C:\Scripts\copy_zip.log` |
| **Runs as** | The Windows user who creates the scheduled task |

> 💡 **Analogy:** Think of the script as a courier boy 🚚. Every time he is sent, he picks up only the zip parcels that arrived **today** at office Y and drops them at office Z. If a parcel is already there and is the latest, he leaves it alone.

---

## 2. Prerequisites

| Requirement | How to check |
|---|---|
| Windows 10 | `winver` |
| `robocopy.exe` present | `where robocopy` → should show `C:\Windows\System32\robocopy.exe` |
| `wmic` present (used to get today's date) | `wmic os get localdatetime` → shows a date/time |
| Drives `Y:` and `Z:` mapped for the user | Open File Explorer, both drives visible |
| Folder `C:\Scripts` | Created automatically by the script if missing |

---

## 3. Files and Folder Layout

```
C:\Scripts\
 ├── copy_zip.bat          <- the script
 └── copy_zip.log          <- created automatically on first run
```

---

## 4. Configuration (variables at the top of the script)

Open `copy_zip.bat` in Notepad (right-click → **Edit**) and change only these lines if needed.

| Variable | Default value | Meaning |
|---|---|---|
| `SRC` | `Y:\DVDUploadAutomationUtillity\CDROMPath` | Folder where zip files are located |
| `DST` | `Z:` | Destination drive or folder |
| `LOG` | `C:\Scripts\copy_zip.log` | Log file path |

> ⚠️ **Important rule:** Do **not** put a trailing backslash at the end of `SRC` or `DST` (for example, write `Z:` and not `Z:\`). A path like `"Y:\"` inside quotes breaks `robocopy` because `\"` is read as an escaped quote character.

If you want zip files to go into a folder instead of the root of `Z:`:
```bat
set "DST=Z:\Backup\ZipFiles"
```

---

## 5. How the Script Works (flow)

1. Writes `Run started` with date and time in the log.
2. Checks that the source folder, destination drive, and `robocopy.exe` exist. If not, writes an `ERROR` line and stops.
3. Gets **today's date as `YYYYMMDD`** using `wmic` (independent of regional date settings).
4. Copies **today's** `*.zip` files from `SRC` to `DST` with `robocopy ... /MAXAGE:<today> /XO`.
5. Checks the robocopy exit code (below 8 = success).
6. Writes `Run finished` in the log and exits with code `0`.

### Robocopy options used

| Option | Meaning |
|---|---|
| `*.zip` | Only zip files |
| `/MAXAGE:YYYYMMDD` | Exclude files older than this date, so only today's files are copied |
| `/XO` | Exclude older: do not overwrite a newer file on the destination |
| `/R:2 /W:5` | Retry 2 times, wait 5 seconds between retries |
| `/NP` | No progress percentage in the log |
| `/LOG+:` | Append robocopy output to the log file |

---

## 6. Installation — Step by Step

**Step 1 — Create the folder**
Open File Explorer → `C:` drive → New Folder → name it `Scripts`.
Or from CMD:
```
mkdir C:\Scripts
```

**Step 2 — Copy the script**
Place `copy_zip.bat` inside `C:\Scripts\`.

**Step 3 — Edit the settings** (only if your paths are different)
Right-click `copy_zip.bat` → **Edit** → change `SRC` and `DST` → Save.

**Step 4 — Run it manually once** (see section 7).

**Step 5 — Schedule it** (see section 8).

---

## 7. Manual Test

1. Double-click `C:\Scripts\copy_zip.bat`.
2. Open `C:\Scripts\copy_zip.log`.
3. You should see lines like these:

```
==== Run started: 04-12-2026 11:11:55.67 ====
Today = 20261204
--- Copying today's ZIP files ---
   ...robocopy summary...
==== Run finished: 04-12-2026 11:12:10.02 ====
```

4. Open `Z:\` and confirm today's zip files are there. Zip files from earlier days are **not** copied.

If no zip file was modified today, the log shows `0 Copied`. This is normal and not an error.

---

## 8. Scheduling with Task Scheduler Using CMD

> Open **Command Prompt** (`Win` key → type `cmd` → Enter). Admin is normally **not** required. Do **not** use "Run as administrator", because elevated programs often cannot see mapped network drives.

### 8.1 Create the task

Format:
```
schtasks /Create /TN "<TaskName>" /TR "<ScriptPath>" /SC DAILY /ST <HH:MM> /F
```

| Part | Meaning |
|---|---|
| `/TN` | Task name |
| `/TR` | Program or script to run |
| `/SC DAILY` | Repeat every day |
| `/ST HH:MM` | Start time in 24-hour format |
| `/F` | Overwrite the task if it already exists |

**Example: run every day at 10:30**
```
schtasks /Create /TN "CopyZipYtoZ" /TR "C:\Scripts\copy_zip.bat" /SC DAILY /ST 10:30 /F
```
Expected message:
```
SUCCESS: The scheduled task "CopyZipYtoZ" has successfully been created.
```

**Example: run at several times a day** (one task per time, because `schtasks` accepts one start time per task)
```
schtasks /Create /TN "CopyZipYtoZ_1030" /TR "C:\Scripts\copy_zip.bat" /SC DAILY /ST 10:30 /F
schtasks /Create /TN "CopyZipYtoZ_1530" /TR "C:\Scripts\copy_zip.bat" /SC DAILY /ST 15:30 /F
```

> 💡 If you also use `scp_soft_files.bat`, schedule `copy_zip.bat` **15 to 30 minutes before** each SCP run, so the files are already on `Z:` when the upload starts.

### 8.2 Verify the task exists
```
schtasks /Query /TN "CopyZipYtoZ"
```
Status should be `Ready`.

For full details (next run time, last result, run-as user):
```
schtasks /Query /TN "CopyZipYtoZ" /V /FO LIST
```

### 8.3 Run the task immediately (test)
```
schtasks /Run /TN "CopyZipYtoZ"
```
Then check `C:\Scripts\copy_zip.log` for a new `Run started` entry.

### 8.4 Check the result of the last run
```
schtasks /Query /TN "CopyZipYtoZ" /V /FO LIST | findstr /i "Last Result Last Run Next Run"
```
`Last Result: 0` means success.

### 8.5 Change the time
```
schtasks /Change /TN "CopyZipYtoZ" /ST 11:15
```

### 8.6 Disable, enable, or delete
```
schtasks /Change /TN "CopyZipYtoZ" /DISABLE
schtasks /Change /TN "CopyZipYtoZ" /ENABLE
schtasks /Delete /TN "CopyZipYtoZ" /F
```

### 8.7 Rules for scheduled tasks with network drives

| Rule | Why |
|---|---|
| The PC must be **on** and the user **logged in** (screen lock is fine) | Mapped drives `Y:` and `Z:` exist only inside the user's logon session |
| Create the task as the **same user** who has `Y:` and `Z:` mapped | Drive letters are per-user |
| Do not use "Run with highest privileges" | Elevated sessions usually cannot see mapped drives |
| If drive letters are not visible to the task, use UNC paths in the script | Example: `set "SRC=\\server\share\folder"` |

---

## 9. Reading the Log

| Log line | Meaning |
|---|---|
| `Run started` / `Run finished` | A complete run |
| `Today = 20261204` | Date used to select today's zip files |
| `ERROR: Source folder ... not found` | `Y:` folder not reachable |
| `ERROR: Destination drive Z: not found` | `Z:` not reachable |
| `ERROR: robocopy.exe not found` | Robocopy missing from `System32` |
| `ERROR: copy failed with code N` | Robocopy failed, see code table below |

### Robocopy exit codes

| Code | Meaning | Script treats as |
|---|---|---|
| 0 | Nothing to copy, everything already up to date | ✅ Success |
| 1 | Files copied successfully | ✅ Success |
| 2 – 7 | Success with extra or mismatched files | ✅ Success |
| 8 or higher | One or more files failed to copy | ❌ Failure |
| 16 | Fatal or usage error (bad path or arguments) | ❌ Failure |

### Script exit codes

| Code | Meaning |
|---|---|
| 0 | Completed |
| 1 | Source, destination, or robocopy missing |
| 8 or more | Robocopy copy failure |

---

## 10. Customization

| Need | Change |
|---|---|
| Include zip files in sub-folders | Add `/S` to the `robocopy` line, after `*.zip` |
| Copy **all** zip files, not only today's | Remove `/MAXAGE:%TODAY%` from the `robocopy` line |
| Different file type | Change `*.zip` to the pattern you want |

---

## 11. Troubleshooting

| Problem | Cause | Fix |
|---|---|---|
| `Copy failed with code 9009` | Command not found. Often caused by Linux-style (LF) line endings in the `.bat` file | Use the provided script (Windows CRLF line endings). If you edit it, save it in Notepad |
| Robocopy log shows `Source : Y:\" Z:"\` and "No Destination Directory Specified" | A trailing backslash before a closing quote | Keep `SRC` and `DST` **without** a trailing backslash |
| `ERROR: Source folder ... not found` | `Y:` not mapped (especially inside a scheduled task) | Log in as the right user, reconnect the drive, or use UNC paths |
| Task does not appear in Task Scheduler | Task was not created | Run the `schtasks /Create` command directly in CMD and read the message |
| `ERROR: Access is denied.` while creating the task | Policy or permission block | Create the task through Task Scheduler GUI → **Create Task...** |
| Task did not run at the set time | PC off, user logged out, or drives not connected | Keep the PC on and the user logged in |
| No zip file copied | No zip file has today's Last Modified date | Check the file's **Date modified** in File Explorer. Remove `/MAXAGE:%TODAY%` from the `robocopy` line if you need older files too |

---

## 12. Quick Command Cheat Sheet

```
:: Run the script manually
C:\Scripts\copy_zip.bat

:: Create the daily task
schtasks /Create /TN "CopyZipYtoZ" /TR "C:\Scripts\copy_zip.bat" /SC DAILY /ST 10:30 /F

:: Check, run, change, delete
schtasks /Query  /TN "CopyZipYtoZ" /V /FO LIST
schtasks /Run    /TN "CopyZipYtoZ"
schtasks /Change /TN "CopyZipYtoZ" /ST 11:15
schtasks /Delete /TN "CopyZipYtoZ" /F

:: View the log
type C:\Scripts\copy_zip.log
```
