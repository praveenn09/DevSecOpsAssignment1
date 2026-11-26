# Assignment 1: Linux Shell Scripting and Git

Two Bash utilities for inspecting Linux system health (`sysinfo.sh`) and summarizing web server access logs (`log_report.sh`).

## Project Structure

- `sysinfo.sh` — Prints hostname, current date and time, logged-in user, `/` disk usage, memory usage, and top 5 processes by memory, and appends the report to a dated log file (`sysinfo_YYYY-MM-DD.log`).
- `log_report.sh` — Takes a log file path as an argument and prints total requests, HTTP `404` error count, and the top 3 IP addresses by request count.
- `sample_access.log` — Sample Nginx/Apache access log for testing `log_report.sh`.

## Setup

Make both scripts executable:

```bash
chmod +x sysinfo.sh log_report.sh
```

## Usage

### 1. System Information (`sysinfo.sh`)

Run the script:

```bash
./sysinfo.sh
```

By default, output is printed to stdout and appended to `sysinfo_YYYY-MM-DD.log` in the script's directory. Set `SYSINFO_OUTPUT_DIR` to write the dated log file elsewhere:

```bash
SYSINFO_OUTPUT_DIR=/var/log ./sysinfo.sh
```

#### Sample Output (`./sysinfo.sh`)

```text
========================================
System Information Report
========================================
Hostname       : 04314d680fac
Date & Time    : 2026-11-26 14:55:01 UTC
Logged-in User : root

--- Disk Usage (/) ---
Filesystem      Size  Used Avail Use% Mounted on
overlay        1007G  4.3G  952G   1% /

--- Memory Usage ---
               total        used        free      shared  buff/cache   available
Mem:           7.5Gi       1.1Gi       6.1Gi        41Mi       607Mi       6.4Gi
Swap:          2.0Gi          0B       2.0Gi

--- Top 5 Processes by Memory ---
USER       PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root       120  0.0  0.0   6788  3820 ?        R    14:55   0:00 ps aux --sort=-%mem
root         1  0.3  0.0   4488  3364 ?        Ss   14:54   0:00 bash -c ...
root       109  0.0  0.0   4488  3324 ?        S    14:55   0:00 /bin/bash ./sysinfo.sh
root       113  0.0  0.0   4488  2232 ?        S    14:55   0:00 /bin/bash ./sysinfo.sh
root       121  0.0  0.0   3020  1088 ?        S    14:55   0:00 head -n 6
========================================
Report saved to: /tmp/test/sysinfo_2026-11-26.log
```

### 2. Log Report (`log_report.sh`)

Run the script with a log file argument:

```bash
./log_report.sh sample_access.log
```

#### Sample Output (`./log_report.sh sample_access.log`)

```text
========================================
Log Report: sample_access.log
========================================
Total Requests : 12
404 Errors     : 4

Top 3 IP Addresses:
  1. 192.168.1.10    (5 requests)
  2. 172.16.0.8      (3 requests)
  3. 10.0.0.5        (3 requests)
========================================
```

#### Usage Message When No File Is Provided (`./log_report.sh`)

```text
Error: No log file provided.
Usage: ./log_report.sh <log_file>
Example: ./log_report.sh sample_access.log
```

## Bonus: Hourly Cron Job

To run `sysinfo.sh` automatically every hour and save each run to `sysinfo_YYYY-MM-DD.log`, open your crontab with:

```bash
crontab -e
```

And add the following cron line (replace `/path/to/assignment1` with the absolute path to this directory):

```cron
0 * * * * /path/to/assignment1/sysinfo.sh
```
