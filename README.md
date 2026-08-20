# Automated Project Bootstrapping & Process Management

## Overview

This project is about a bash script for setting up a Student Attendance Tracker automatically.

As a many people create folders manually this bash script will help them to do so automatically by running the script, Secondly for copying one file from one directory to another will also won-t overwhelm someone with this script. The `setup_project.sh` script does the setup itself. It creates the required project structure, copies the provided source files into their correct locations, allows the attendance thresholds to be changed, checks whether Python 3 is available, and handles the project state if the script is interrupted with `Ctrl+C`.

The main purpose of this project is to practice Bash scripting, file management, stream editing, process management, and basic environment validation.

## Requirements

The script is designed to run in a Bash/Linux environment.

The following are required:

* Bash
* Python 3
* `zip` utility for the archive feature

The script performs a Python environment check using:

```bash
python3 --version
```

If Python 3 is available, the script displays a success message. If it is not available, it displays a warning.

## Project Structure

The repository contains the setup script, a README.md  and the source files provided for the attendance application:

```text
deploy_agent_engsostene1/
├── setup_project.sh
├── attendance_checker.py
├── assets.csv
├── config.json
├── reports.log
└── README.md
```

When the script is executed, it creates a project directory based on the number entered by the user.

For example, if the project number is `90`:

```text
attendance_tracker_90/
├── attendance_checker.py
├── Helpers/
│   ├── assets.csv
│   └── config.json
└── reports/
    └── reports.log
```
N.B: this number is treated as a string so it can be a name , character or a number.
The four provided application files are therefore used as follows:

* `attendance_checker.py` → main project directory
* `assets.csv` → `Helpers/`
* `config.json` → `Helpers/`
* `reports.log` → `reports/`
The `setup_project.sh` script copies these files into the required directory structure when creating a new attendance tracker project.

## How to Run

First, navigate to the project directory:

```bash
cd ~/deploy_agent_engsostene1
```

Make the script executable:

```bash
chmod +x setup_project.sh
```

Then run the script:

```bash
./setup_project.sh
```

The script first asks for a project number:

```text
Enter your project number:
```

For example:

```text
90
```

This creates:

```text
attendance_tracker_90/
```

## Updating Attendance Thresholds

The script asks whether the attendance thresholds should be updated:
N.B: The program will only allow either y or n , not anything else.
```text
Do you want to update your threshold (y/n):
```

The default values are:

```text
Warning: 75%
Failure: 50%
```

If `n` is entered, the default values remain unchanged.

If `y` is entered, the script asks for new warning and failure values. The values are then used to update the generated `config.json` file using `sed`.

For example:

```text
Do you want to update your threshold (y/n): y
Enter new warning threshold value (default 75): 80
Enter new failure threshold value (default 50): 60
```

The generated configuration is then updated with the new values.

## Archive Feature

The script also handles an interruption using a Bash signal trap.

While the script is running, so when you press:

```text
Ctrl+C
```

the program will send the `SIGINT` signal.

The trap catches this signal and attempts to archive the current attendance tracker directory.

For example, if the project number is `90`, the archive is named:

```text
attendance_tracker_90_archive.zip
```

The current project directory is archived before it is removed. This prevents an incomplete project directory from being left in the workspace after the script is interrupted.

The archive feature therefore follows this general process:

```text
Ctrl+C
   ↓
SIGINT
   ↓
Trap is triggered
   ↓
Current project is archived
   ↓
Incomplete project directory is removed
```

##Video link to google drive 
[Click here for demonstration video of the project here:](https://drive.google.com/file/d/1p7WxB0Fe3zt7IjD_eEX6zR_LQS0B1FFh/view?usp=sharing)
