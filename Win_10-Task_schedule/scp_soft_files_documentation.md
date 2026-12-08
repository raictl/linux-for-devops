# 🔐 scp_soft_files.bat — Documentation

Uploads **today's `soft-031*` files** from a Windows network drive (`Z:\upload_logs`) to a Linux server using **SCP with an SSH key** (no password needed). It can be scheduled several times a day with Windows Task Scheduler using only CMD.

---

## 1. Overview

| Item | Detail |
|---|---|
| **Script name** | `scp_soft_files.bat` |
| **Source (Windows)** | `Z:\upload_logs` |
| **File pattern** | `soft-031*` |
| **Which files** | Only files whose **Last Modified date is today** |
| **Destination (Linux)** | `10.32.190.29:/usr2/edmssoftfiles` |
| **Login user** | `root` (key based, no password) |
| **Tool used** | Windows 10 built-in OpenSSH client (`scp.exe`) |
| **Log file** | `C:\Scripts\scp_soft_files.log` |
| **Schedule** | Daily at 11:00, 16:00, 17:30 and 17:50 |

> 💡 **Analogy:** Earlier you had to tell the guard your password every time you entered the building 🔑. With an SSH key, you hand the guard a **duplicate key** once. After that, the door opens by itself, which is what makes automation possible.

---

## 2. Prerequisites

| Requirement | How to check |
|---|---|
| Windows 10 with **OpenSSH Client** | `ssh -V` and `where scp` |
| `robocopy.exe` | `where robocopy` |
| `wmic` | `wmic os get localdatetime` |
| Drive `Z:` mapped for the user | Visible in File Explorer |
| Linux server reachable on SSH (port 22) | `ssh root@10.32.190.29` connects (password prompt is fine for now) |
| Remote folder exists | `/usr2/edmssoftfiles` on the Linux server, writable by the login user |

If `ssh -V` is not recognized: **Settings → Apps → Optional features → Add a feature → OpenSSH Client → Install**.

---

## 3. Files and Folder Layout

```
C:\Scripts\
 ├── scp_soft_files.bat       <- the script
 └── scp_soft_files.log       <- created automatically

C:\Users\<YourUser>\.ssh\
 ├── id_edms                  <- PRIVATE key (keep secret)
 ├── id_edms.pub              <- PUBLIC key (goes to the server)
 └── known_hosts              <- trusted servers (created automatically)
```

---

## 4. One-Time Setup: SSH Key (passwordless login)

> Run all commands in **Command Prompt (CMD)**, not PowerShell. Use the **same Windows user** that will run the scheduled task.

### Step 1 — Check the OpenSSH client
```
ssh -V
```
Expected: a version line such as `OpenSSH_for_Windows_7.7p1 ...`.

### Step 2 — Create the `.ssh` folder
```
mkdir "%USERPROFILE%\.ssh"
```
(If it says the folder already exists, that is fine.)

### Step 3 — Generate the key pair
```
ssh-keygen -t ed25519 -f "%USERPROFILE%\.ssh\id_edms" -N ""
```

| Part | Meaning |
|---|---|
| `-t ed25519` | Modern, strong key type |
| `-f ...\id_edms` | File name of the new key |
| `-N ""` | **Empty passphrase**. Needed so the scheduled task can use the key without a human typing anything |

Expected output ends with something like:
```
Your identification has been saved in C:\Users\<YourUser>\.ssh\id_edms
Your public key has been saved in C:\Users\<YourUser>\.ssh\id_edms.pub
```

### Step 4 — Confirm both files exist
```
dir "%USERPROFILE%\.ssh\id_edms*"
```
You must see `id_edms` and `id_edms.pub`.

### Step 5 — Install the public key on the Linux server
This command asks for the server password **one last time**:
```
type "%USERPROFILE%\.ssh\id_edms.pub" | ssh root@10.32.190.29 "mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
```
First time only, you will see `Are you sure you want to continue connecting (yes/no)?` → type `yes`.

**Manual alternative** (if the command above fails):
1. On Windows, show the public key and copy the whole line:
   ```
   type "%USERPROFILE%\.ssh\id_edms.pub"
   ```
2. On the Linux server, as root:
   ```bash
   mkdir -p ~/.ssh
   chmod 700 ~/.ssh
   vi ~/.ssh/authorized_keys      # paste the copied line, save the file
   chmod 600 ~/.ssh/authorized_keys
   restorecon -R -v ~/.ssh        # only needed if SELinux is enforcing
   ```

### Step 6 — Test passwordless login
```
ssh -i "%USERPROFILE%\.ssh\id_edms" root@10.32.190.29 "ls /usr2/edmssoftfiles"
```
✅ Success = the folder listing appears **without asking for a password**.
❌ If it asks for a password, the key was not installed correctly. Repeat Step 5 and see Troubleshooting.

### Step 7 — Test SCP with a small file
```
echo test > "%TEMP%\scp_test.txt"
scp -i "%USERPROFILE%\.ssh\id_edms" "%TEMP%\scp_test.txt" root@10.32.190.29:/usr2/edmssoftfiles/
```
Then on Linux verify `/usr2/edmssoftfiles/scp_test.txt` exists, and delete it.

### Server-side requirements (for the Linux admin)

| Setting | Required value |
|---|---|
| `sshd` service | Running |
| `/etc/ssh/sshd_config` → `PubkeyAuthentication` | `yes` |
| `/etc/ssh/sshd_config` → `PermitRootLogin` | `prohibit-password` or `yes` (key login for root). If it is `no`, use a normal user instead |
| `~/.ssh` permissions | Directory `700`, `authorized_keys` file `600` |
| Remote folder | `/usr2/edmssoftfiles` exists and the user can write to it |

### Security notes 🛡️

- The private key `id_edms` gives **root access** to the server. Never share or email it.
- Keep it only in your user profile (`%USERPROFILE%\.ssh`). Other users should not be able to read it.
- Safer option: create a limited Linux user (for example `edmsupload`) with write access only to `/usr2/edmssoftfiles`, install the key for that user, and set `REMOTE_USER` in the script to that user.

---

## 5. Configuration (variables at the top of the script)

Right-click `scp_soft_files.bat` → **Edit**.

| Variable | Default | Meaning |
|---|---|---|
| `SRC_DIR` | `Z:\upload_logs` | Windows folder containing the files |
| `FILE_PATTERN` | `soft-031*` | File name pattern |
| `REMOTE_HOST` | `10.32.190.29` | Linux server IP |
| `REMOTE_USER` | `root` | Linux login user |
| `REMOTE_DIR` | `/usr2/edmssoftfiles` | Destination folder on Linux |
| `KEY` | `%USERPROFILE%\.ssh\id_edms` | Private key path |
| `STAGE` | `%TEMP%\soft_stage` | Temporary folder (deleted after each run) |
| `LOG` | `C:\Scripts\scp_soft_files.log` | Log file |

---

## 6. How the Script Works (flow)

1. Writes `SCP run started` in the log.
2. Checks that `scp.exe`, the SSH key file, and the source folder exist. If not, logs an `ERROR` and stops.
3. Gets **today's date as `YYYYMMDD`** using `wmic`.
4. Deletes and recreates the temporary folder `%TEMP%\soft_stage`.
5. Uses `robocopy ... /MAXAGE:<today>` to copy **only today's `soft-031*` files** into that temporary folder.
6. Goes into the temporary folder and uploads **each file** using:
   ```
   scp -i <key> -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=30 <file> root@10.32.190.29:/usr2/edmssoftfiles/
   ```
7. Logs `OK:` or `FAILED:` for every file.
8. Deletes the temporary folder and writes `SCP run finished`.

### SCP options used

| Option | Meaning |
|---|---|
| `-i <key>` | Use this private key |
| `-o BatchMode=yes` | Never ask for a password. Fail immediately if the key does not work (important for scheduled runs) |
| `-o StrictHostKeyChecking=accept-new` | Automatically trust a server seen for the first time, but warn if its identity later changes |
| `-o ConnectTimeout=30` | Give up connecting after 30 seconds |

> Note: files are matched by **Last Modified date = today**. If a file is re-sent several times in a day, it simply overwrites the same file on the server.

---

## 7. Installation — Step by Step

1. Create `C:\Scripts` (`mkdir C:\Scripts`).
2. Place `scp_soft_files.bat` in `C:\Scripts\`.
3. Complete **all steps in section 4** (SSH key setup).
4. Edit variables if your values differ (section 5).
5. Run it manually (section 8).
6. Schedule it (section 9).

---

## 8. Manual Test

1. Double-click `C:\Scripts\scp_soft_files.bat`.
2. Open `C:\Scripts\scp_soft_files.log`. Example of a good run (file names are examples):

```
==== SCP run started: 04-12-2026 11:00:02.15 ====
Today = 20261204
   ...robocopy summary...
Uploading soft-031_example.txt ...
  OK: soft-031_example.txt
==== SCP run finished: 04-12-2026 11:00:06.40 (1 file(s) uploaded) ====
```

3. On Linux confirm the file arrived:
   ```
   ls -l /usr2/edmssoftfiles
   ```

If there is no file dated today, you will see:
```
No soft-031* file dated today found in Z:\upload_logs
```
That is normal and not an error.

---

## 9. Scheduling with Task Scheduler Using CMD

> Open **Command Prompt** normally (not "Run as administrator"). Use the **same user** who created the SSH key and has `Z:` mapped.

### 9.1 Create the four daily tasks

`schtasks` accepts one start time per task, so we create one task per time:

```
schtasks /Create /TN "ScpSoftFiles_1100" /TR "C:\Scripts\scp_soft_files.bat" /SC DAILY /ST 11:00 /F
schtasks /Create /TN "ScpSoftFiles_1600" /TR "C:\Scripts\scp_soft_files.bat" /SC DAILY /ST 16:00 /F
schtasks /Create /TN "ScpSoftFiles_1730" /TR "C:\Scripts\scp_soft_files.bat" /SC DAILY /ST 17:30 /F
schtasks /Create /TN "ScpSoftFiles_1750" /TR "C:\Scripts\scp_soft_files.bat" /SC DAILY /ST 17:50 /F
```
Each command should print:
```
SUCCESS: The scheduled task "ScpSoftFiles_1100" has successfully been created.
```

| Part | Meaning |
|---|---|
| `/TN` | Task name |
| `/TR` | Script to run |
| `/SC DAILY` | Every day |
| `/ST HH:MM` | Start time, 24-hour format |
| `/F` | Overwrite if the task already exists |

| Task name | Time |
|---|---|
| `ScpSoftFiles_1100` | 11:00 |
| `ScpSoftFiles_1600` | 16:00 |
| `ScpSoftFiles_1730` | 17:30 |
| `ScpSoftFiles_1750` | 17:50 |

### 9.2 Verify all tasks
```
schtasks /Query | findstr ScpSoftFiles
```
You should see 4 lines with status `Ready`.

Detailed view of one task:
```
schtasks /Query /TN "ScpSoftFiles_1100" /V /FO LIST
```

### 9.3 Run a task immediately (test)
```
schtasks /Run /TN "ScpSoftFiles_1100"
```
Then check `C:\Scripts\scp_soft_files.log`.

### 9.4 Check the last result
```
schtasks /Query /TN "ScpSoftFiles_1100" /V /FO LIST | findstr /i "Last Result Last Run Next Run"
```
`Last Result: 0` = success. `1` = the script reported an error (see the log).

### 9.5 Change a time
```
schtasks /Change /TN "ScpSoftFiles_1100" /ST 11:30
```

### 9.6 Disable, enable, delete
```
schtasks /Change /TN "ScpSoftFiles_1100" /DISABLE
schtasks /Change /TN "ScpSoftFiles_1100" /ENABLE
schtasks /Delete /TN "ScpSoftFiles_1100" /F
```

Delete all four:
```
schtasks /Delete /TN "ScpSoftFiles_1100" /F
schtasks /Delete /TN "ScpSoftFiles_1600" /F
schtasks /Delete /TN "ScpSoftFiles_1730" /F
schtasks /Delete /TN "ScpSoftFiles_1750" /F
```

### 9.7 Rules for the scheduled runs

| Rule | Why |
|---|---|
| PC **on** and the user **logged in** (lock screen is fine) | `Z:` is a mapped network drive that exists only in the user's logon session |
| Same user for key and task | The key is read from `%USERPROFILE%\.ssh` of the user running the task |
| Do not use "highest privileges" | Elevated sessions usually cannot see mapped drives |
| If `Z:` is not visible to the task | Replace `SRC_DIR` with a UNC path, for example `\\server\share\upload_logs` |

---

## 10. Exit Codes

| Code | Meaning |
|---|---|
| 0 | Success, or no file dated today (nothing to upload) |
| 1 | `scp.exe` missing, key missing, source folder missing, staging failed, or at least one upload failed |

---

## 11. Troubleshooting

| Log message or symptom | Cause | Fix |
|---|---|---|
| `ERROR: scp.exe not found` | OpenSSH Client not installed | Settings → Apps → Optional features → install **OpenSSH Client** |
| `ERROR: SSH key not found at ...` | Key not created, or task runs as a different user | Do section 4 Step 3 as the task user |
| `Permission denied (publickey,...)` | Public key not installed correctly, or wrong permissions on the server | Redo Step 5. On Linux: `chmod 700 ~/.ssh`, `chmod 600 ~/.ssh/authorized_keys`, `restorecon -R -v ~/.ssh` |
| Root login rejected even with the key | `PermitRootLogin no` on the server | Set it to `prohibit-password`, or use a normal user as `REMOTE_USER` |
| `Host key verification failed` | Server identity changed (reinstall or new server) | If the change is expected, remove the old line: `ssh-keygen -R 10.32.190.29`, then connect once manually |
| `Connection timed out` or `No route to host` | Network, VPN, or firewall problem | Test `ping 10.32.190.29` and `ssh root@10.32.190.29` |
| `scp: /usr2/edmssoftfiles/: No such file or directory` | Remote folder missing | Create it on Linux: `mkdir -p /usr2/edmssoftfiles` |
| `ERROR: Source folder Z:\upload_logs not found` | `Z:` not available in the task's session | Keep the user logged in, remap the drive, or use a UNC path |
| `No soft-031* file dated today found` | No file modified today | Normal. Check the source folder if you expected a file |
| `schtasks` says `Access is denied` | Policy or permission restriction | Create the task in Task Scheduler GUI → **Create Task...** → add 4 triggers → action `C:\Scripts\scp_soft_files.bat` |
| Task did not run at the set time | PC off or user logged out | Keep the PC on and the user logged in |
| `ssh-keygen` complains about `-N ""` | Command run in PowerShell | Run it in **CMD** |

---

## 12. Quick Command Cheat Sheet

```
:: ---- One-time SSH key setup ----
ssh -V
mkdir "%USERPROFILE%\.ssh"
ssh-keygen -t ed25519 -f "%USERPROFILE%\.ssh\id_edms" -N ""
dir "%USERPROFILE%\.ssh\id_edms*"
type "%USERPROFILE%\.ssh\id_edms.pub" | ssh root@10.32.190.29 "mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
ssh -i "%USERPROFILE%\.ssh\id_edms" root@10.32.190.29 "ls /usr2/edmssoftfiles"

:: ---- Create the 4 daily tasks ----
schtasks /Create /TN "ScpSoftFiles_1100" /TR "C:\Scripts\scp_soft_files.bat" /SC DAILY /ST 11:00 /F
schtasks /Create /TN "ScpSoftFiles_1600" /TR "C:\Scripts\scp_soft_files.bat" /SC DAILY /ST 16:00 /F
schtasks /Create /TN "ScpSoftFiles_1730" /TR "C:\Scripts\scp_soft_files.bat" /SC DAILY /ST 17:30 /F
schtasks /Create /TN "ScpSoftFiles_1750" /TR "C:\Scripts\scp_soft_files.bat" /SC DAILY /ST 17:50 /F

:: ---- Check, test, view log ----
schtasks /Query | findstr ScpSoftFiles
schtasks /Run /TN "ScpSoftFiles_1100"
type C:\Scripts\scp_soft_files.log
```
