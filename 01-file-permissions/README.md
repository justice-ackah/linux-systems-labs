# 01 - Linux File Permissions & Access Control (CLI + GUI)

**Video demo:** [Watch on Rumble](https://rumble.com/v7kst1s-linux-file-permissions-management-and-access-control-cli-and-gui.html)  
**Environment:** Ubuntu 24.04 · Bash · GNU coreutils · GNOME Files  
**Status:** Complete

## Objective

Create, inspect, and modify Linux file permissions using both symbolic and absolute (octal) modes - first from the command line, then from the GNOME graphical file manager - and confirm both interfaces change the same underlying POSIX permission bits.

## Topics covered

- Navigating the file system and creating a file with shell redirection (`pwd`, `cd`, `cat >`)
- Reading `ls -l` output: owner/group/other, read/write/execute bits, link count, owner, group, size, timestamp
- **Symbolic mode:** `chmod u+x`, `g+x`, `o+w`, `g-x`, `u-x`, `a+x`
- **Absolute (octal) mode:** the 0–7 digit mapping (4 read, 2 write, 1 execute) and how three digits represent owner, group, and other
- Reproducing and reconciling permission changes through GNOME Files (Properties → Permissions → Set Custom Permissions, Executable as Program)
- Verifying with `ls -l`
- Why a newly created file starts at `664` under the default `umask 0002`

## Walkthrough - CLI

### 1. Create the file (initial mode 664)

```bash
pwd
cd ~/Documents
ls

# create the file (Ctrl+D to finish input)
cat > schools
Lund University
Central Washington University
Highline College
# Ctrl+D

ls
ls -l
```

Initial output:

```text
-rw-rw-r-- 1 justice justice 65 Dec 29 20:15 schools
```

- `-rw-rw-r--` = `664`
- Owner `justice`: `rw-` (6)
- Group `justice`: `rw-` (6)
- Others: `r--` (4)
- Default mode comes from `666 − umask 0002 = 664`

### 2. Symbolic mode

```bash
chmod u+x schools   # 664 -> 764 (-rwxrw-r--)
chmod g+x schools   # 764 -> 774 (-rwxrwxr--)
chmod o+w schools   # 774 -> 776 (-rwxrwxrw-)
chmod g-x schools   # 776 -> 766 (-rwxrw-rw-)
chmod u-x schools   # 766 -> 666 (-rw-rw-rw-)
chmod a+x schools   # 666 -> 777 (-rwxrwxrwx)
```

### 3. Absolute (octal) mode

```bash
chmod 774 schools   # -rwxrwxr--
chmod 764 schools   # -rwxrw-r--
chmod 164 schools   # ---xrw-r--
chmod 160 schools   # ---xrw----
chmod 760 schools   # -rwxrw----
chmod 700 schools   # -rwx------
chmod 777 schools   # -rwxrwxrwx
```

Observed `ls -l` states include:

```text
-rwxrwxr-- 1 justice justice 65 Dec 29 20:15 schools   # 774
-rwxrw-r-- 1 justice justice 65 Dec 29 20:15 schools   # 764
---xrw-r-- 1 justice justice 65 Dec 29 20:15 schools   # 164
---xrw---- 1 justice justice 65 Dec 29 20:15 schools   # 160
-rwxrw---- 1 justice justice 65 Dec 29 20:15 schools   # 760
-rwx------ 1 justice justice 65 Dec 29 20:15 schools   # 700
-rwxrwxrwx 1 justice justice 65 Dec 29 20:15 schools   # 777
```

## Walkthrough - GUI (GNOME Files)

- Opened `/home/justice/Documents` in **Files** and confirmed `schools` (Plain text document, 65 bytes) was present.
- Opened `schools` in the text editor to verify contents: `Lund University`, `Central Washington University`, `Highline College`.
- Right-clicked `schools` → **Properties** → **Permissions**.
- Opened **Set Custom Permissions** and toggled access:
  - Owner: **Read and Write**
  - Group: **Read and Write** → **None**
  - Other Users: **Read and Write** → **None**
  - Resulting state matched `600` (`-rw-------`) when group/other set to None.
- Toggled **Executable as Program** on in the Properties dialog, adding execute permission via the GUI.
- Confirmed GUI changes with `ls -l` in the terminal so the graphical dialog and CLI mode bits matched.

## Symbolic vs octal reference

| Digit | Binary | Permission |
|:---:|:---:|:---|
| 0 | 000 | none |
| 1 | 001 | execute only |
| 2 | 010 | write only |
| 3 | 011 | write + execute |
| 4 | 100 | read only |
| 5 | 101 | read + execute |
| 6 | 110 | read + write |
| 7 | 111 | read + write + execute |

## Verification summary

| Stage | Mode | Symbolic | Octal |
|---|---|---|---|
| After `cat > schools` | `rw-rw-r--` | owner rw, group rw, other r | 664 |
| `chmod u+x schools` | `rwxrw-r--` | owner rwx, group rw, other r | 764 |
| `chmod g+x schools` | `rwxrwxr--` | owner rwx, group rwx, other r | 774 |
| `chmod o+w schools` | `rwxrwxrw-` | owner rwx, group rwx, other rw | 776 |
| `chmod g-x schools` | `rwxrw-rw-` | owner rwx, group rw, other rw | 766 |
| `chmod u-x schools` | `rw-rw-rw-` | owner rw, group rw, other rw | 666 |
| `chmod a+x schools` | `rwxrwxrwx` | all rwx | 777 |
| `chmod 774 schools` | `rwxrwxr--` | owner rwx, group rwx, other r | 774 |
| `chmod 164 schools` | `--xrw-r--` | owner x, group rw, other r | 164 |
| `chmod 160 schools` | `--xrw----` | owner x, group rw, other none | 160 |
| `chmod 760 schools` | `rwxrw----` | owner rwx, group rw, other none | 760 |
| `chmod 700 schools` | `rwx------` | owner rwx, group none, other none | 700 |
| GUI: Group/Other → None | `rw-------` | owner rw, group none, other none | 600 |

## Screenshots

### CLI — symbolic mode
![CLI symbolic permissions](screenshots/1.cli-symbolic.png)

### CLI — symbolic to octal
![CLI symbolic to octal](screenshots/2.cli-symbolic-octal.png)

### CLI — absolute (octal) mode
![CLI octal permissions](screenshots/3.cli-absolute.png)

### GUI — schools file in Documents
![GUI schools file](screenshots/4.gui-schools-file.png)

### GUI — schools file detail
![GUI schools detail](screenshots/5.gui-schools-detail.png)

### GUI — schools properties
![GUI schools properties](screenshots/6.gui-schools-properties.png)

### GUI — other users read/write
![GUI other users rw](screenshots/7.gui-others-rw.png)

### GUI — group/other no permission
![GUI group and others no permission](screenshots/8.gui-group-others-nopermission.png)

### GUI — full permission
![GUI full permission](screenshots/9.gui-full-permission.png)

### GUI — full permission check
![GUI full permission check](screenshots/10.gui-full-permission-check.png)

## Notes and takeaways

- `ls -l` shows effective permissions; the 10-character string maps directly to the octal triple.
- Symbolic mode is useful for incremental changes (`u+x`, `g-x`) without recalculating the full mode.
- Octal mode sets the entire permission state at once (`chmod 760 schools`).
- Position matters in the three octal digits: `164` gives owner only execute (`--x`), group read+write (`rw-`), and others read (`r--`).
- GUI dialogs modify the same POSIX bits as `chmod`; toggling **Executable as Program** adds execute permission, and setting group/other to None produces `600`/`660`-style modes.
- Least privilege: only grant the access a file actually needs.
