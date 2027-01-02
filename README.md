# SEC-TOOL (bash-toolkit)

A simple Bash menu with small security checks for your own Linux computer. It is a class project by Lim and Yong.

```
 [1]  System Information             [2]  Failed Logins
 [3]  Suspicious Processes           [4]  Risky Permissions
 [5]  Open Ports                     [6]  Service Checker
 [7]  Nmap Scan                      [8]  File Change Detector
 [9]  Account Checker                [10] Startup Checker
 [11] Full Scan and Report           [0]  Exit
```

## How to run it

```bash
git clone -b main https://github.com/Cchheanglim/bash-toolkit.git
cd bash-toolkit
bash toolkit.sh
```

Type a number and press Enter. Type `0` to exit.

You can also run one check without the menu:

```bash
bash modules/port_inspector.sh
```

## What you need

- Kali, Ubuntu, Debian or Linux Mint. So far we have tested it only on Ubuntu in WSL.
- Nmap, only for option 7: `sudo apt install nmap`
- Permission to read `/var/log/auth.log`, only for the real log in option 2. On most of these systems, members of the `adm` group can read it. Type `groups` to see your groups. If the file does not exist, install `rsyslog`.

## The options

| Option | What it does |
|---|---|
| 1 System Information | Shows your user name, IP address, disk use and the 5 busiest programs |
| 2 Failed Logins | Counts failed SSH logins for each IP address. 5 or more is suspicious. It can read the real log or a fake log for the demo |
| 3 Suspicious Processes | Finds programs that use more than 50% CPU or run from `/tmp` |
| 4 Risky Permissions | Finds files in your home folder that everyone can change (`777`). It asks before it changes each file to `755` |
| 5 Open Ports | Lists the open TCP and UDP ports |
| 6 Service Checker | Shows if `apache2`, `ssh` and `vsftpd` are active, inactive or not installed |
| 7 Nmap Scan | Scans this computer and shows the program and version behind each open port |
| 8 File Change Detector | Saves fingerprints of 8 important files, then warns if one was changed, added or deleted |
| 9 Account Checker | Warns about extra accounts with the same power as root. Lists who can open a terminal and who is in the `sudo` group |
| 10 Startup Checker | Lists services, cron jobs and desktop programs that start by themselves. Warns if one starts from `/tmp` |
| 11 Full Scan and Report | Runs options 1 to 10, counts the warnings and saves a report |

Green `[OK]` is good, yellow `[WARNING]` means look closer, and red `[ERROR]` means something did not work.

## Safety rules

- It scans only your own computer (`127.0.0.1`). You cannot type another address.
- It never uses `sudo`.
- It never stops a program.
- Only option 4 changes your files, and it asks first for each one.
- The full scan asks nothing and changes none of your files. It only saves a report.

Reports and fingerprints are saved in the `saved/` folder. Reports contain your user name and IP address, so read them before you share them. Git ignores this folder.

## Limits

A scan with no warnings does not prove that the computer is safe. These are the limits we know:

- **Option 2** counts log lines. If the log joins repeated lines into one ("message repeated 2 times"), the count is too low.
- **Option 3** shows the average CPU use since a program started, not the use right now. It misses scripts started with `bash /tmp/script.sh`.
- **Option 7** tries only the 1000 most common TCP ports.
- **Option 8** only sees changes made after its first run. Someone who can change the `saved/` folder can also change the fingerprints.
- **Option 9** does not read `/etc/sudoers`, because only root can open it.
- **Option 10** cannot see the cron jobs of other users.
- **Option 11** counts warning lines. Many `777` files are one warning.

## Folders

```
toolkit.sh     the menu
lib/ui.sh      the logo, colors and messages
modules/       one script for each option
samples/       the fake log for the demo
saved/         your reports and fingerprints (made when you use option 8 or 11)
```

## License

MIT. See [LICENSE](LICENSE).
