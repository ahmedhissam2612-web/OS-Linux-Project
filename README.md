# Operating Systems Project: Linux System Administration, Automation & Version Control

[![OS](https://img.shields.io/badge/OS-Ubuntu%20Linux-E95420?style=flat&logo=ubuntu&logoColor=white)](https://ubuntu.com/)
[![Shell](https://img.shields.io/badge/Shell-Bash-4EAA25?style=flat&logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Git](https://img.shields.io/badge/Version%20Control-Git%20%26%20GitHub-181717?style=flat&logo=github&logoColor=white)](https://github.com/ahmedhissam2612-web/OS-Linux-Project)
[![Languages](https://img.shields.io/badge/Languages-Python%20%7C%20C%20%7C%20C%2B%2B%20%7C%20Java%20%7C%20Bash-blue?style=flat)]()

A comprehensive practical Operating Systems project implemented on **Ubuntu Linux**, demonstrating command-line system administration, Bash automation scripting, multi-language program execution, and collaborative version control workflows with **Git** and **GitHub** (using **SSH** authentication).

---

## Table of Contents

- [Project Architecture](#project-architecture)
- [Prerequisites & Setup](#prerequisites--setup)
- [Subproject 1: Bash Automation Scripts](#subproject-1-bash-automation-scripts)
- [Subproject 2: Multi-Language Execution & Git](#subproject-2-multi-language-execution--git)
- [Core Concepts Covered](#core-concepts-covered)
- [Author](#author)

---

## Project Architecture

    OS-Linux-Project/
    ├── README.md
    ├── shared_file.txt                 # Branching & merge conflict resolution demo
    ├── subproject1/                    # Linux Command-Line Management & Bash Automation
    │   ├── 1_file_mgmt.sh              # Directory/file creation, copy, move, rename, cleanup
    │   ├── 2_text_proc.sh              # Text search & processing (find, grep, sort, uniq, wc)
    │   ├── 3_perms_users.sh            # File permissions (chmod) & user/group info inspection
    │   ├── 4_sys_info.sh               # Automated system diagnostics report
    │   ├── 5_backup.sh                 # Timestamped tar backup & selective file restoration
    │   └── 6_menu_script.sh            # Interactive menu-driven admin utility with safety guards
    └── subproject2/                    # Multi-Language Execution & Version Control
        ├── program.py                  # Python (Interpreted)
        ├── program.sh                  # Bash (Interpreted)
        ├── program.c                   # C (Compiled via GCC)
        ├── program.cpp                 # C++ (Compiled via G++)
        ├── Program.java                # Java (Bytecode via javac, executed on JVM)
        └── execution_output.txt        # Consolidated execution output log

---

## Prerequisites & Setup

- **Operating System:** Ubuntu Linux
- **Required Tools:** `bash`, `git`, `gcc`, `g++`, `default-jdk`, `python3`, `tree`

Install all required packages with a single command:

    sudo apt update && sudo apt install -y git gcc g++ default-jdk python3 tree

Clone the repository using SSH:

    git clone git@github.com:ahmedhissam2612-web/OS-Linux-Project.git
    cd OS-Linux-Project

---

## Subproject 1: Bash Automation Scripts

Navigate to `subproject1` and make all scripts executable:

    cd subproject1
    chmod +x *.sh

| Script | Description | Key Commands & Concepts |
| :--- | :--- | :--- |
| **`1_file_mgmt.sh`** | Creates a workspace with 3 subdirectories, handles existing paths, copies/moves/renames files, prints structure, and removes designated test files. | `mkdir -p`, `touch`, `cp`, `mv`, `rm`, `tree`, absolute & relative paths |
| **`2_text_proc.sh`** | Searches files by extension, filters log patterns, counts matches, sorts and deduplicates data, and generates `search_report.txt`. | `find`, `grep -i`, `wc -l`, `sort`, `uniq`, `head`, `tail`, pipes (`\|`) |
| **`3_perms_users.sh`** | Safely demonstrates numeric (`750`) and symbolic (`u=rw,g=r,o=r`) permissions and displays user/group information. | `chmod`, `ls -l`, `whoami`, `id`, `groups`, `getent` |
| **`4_sys_info.sh`** | Generates a formatted system health report (`system_info_report.txt`) covering user, timestamp, host, disk, RAM, and top CPU processes. | `whoami`, `date`, `hostname`, `pwd`, `df -h`, `free -h`, `ps` |
| **`5_backup.sh`** | Validates source directory existence, creates non-overwriting timestamped `.tar.gz` archives, and restores a **selected file**. | `tar -czf`, `tar -xzf -C`, `date`, exit status checks (`$?`) |
| **`6_menu_script.sh`** | Interactive menu-driven admin tool accepting positional arguments (`$1`), with path-traversal and deletion safety guards. | Functions, `while`, `case`, `read`, `rm -v`, safety validation |

### Running the Scripts

    ./1_file_mgmt.sh
    ./2_text_proc.sh
    ./3_perms_users.sh
    ./4_sys_info.sh
    ./5_backup.sh
    ./6_menu_script.sh ./test_workspace

---

## Subproject 2: Multi-Language Execution & Git

### 1. Multi-Language Execution (Compiled vs. Interpreted)

    cd ../subproject2

    # Interpreted Languages
    python3 program.py                              # Executed directly by Python interpreter
    bash program.sh                                 # Executed line-by-line by Bash shell

    # Compiled Languages
    gcc program.c -o program_c && ./program_c       # Compiled to native binary via GCC
    g++ program.cpp -o program_cpp && ./program_cpp # Compiled to native binary via G++

    # Hybrid (Bytecode + JVM)
    javac Program.java && java Program              # Compiled to .class bytecode, run on JVM

### 2. Git & GitHub Workflow

- **Local Tracking:** Configured `user.name` and `user.email`, initialized repository (`git init`), inspected changes (`git status`, `git diff`), and recorded clean history (`git add`, `git commit`, `git log`).
- **Remote Sync (SSH):** Configured **ED25519 SSH key authentication** with GitHub and verified `git push`, `git pull`, and `git clone`.
- **Branching & Merge Conflict Resolution:**
  1. Created two branches (`branch-alpha` and `branch-beta`) from `main`.
  2. Modified the same line in `shared_file.txt` on both branches.
  3. Merged `branch-alpha` (fast-forward), then merged `branch-beta` to trigger a conflict.
  4. Manually resolved conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`), committed the unified result, and verified with `git log --graph --oneline --all`.

---

## Core Concepts Covered

- **Linux Permissions (`rwx`):** Read (`4`), Write (`2`), and Execute (`1`) scopes for **Owner (`u`)**, **Group (`g`)**, and **Others (`o`)**.
- **Git Three-Tree Architecture:**
  1. **Working Directory** — active local edits.
  2. **Staging Area (Index)** — changes prepared via `git add`.
  3. **Repository (Commit History)** — permanent snapshots stored via `git commit`.
- **Local vs. Remote Repository:** Offline version tracking on the local machine versus centralized cloud hosting and collaboration on GitHub.

---

## Author

**Ahmed Hossam Abdel Samie Mahmoud**  
Computer Science & Artificial Intelligence Student — King Salman International University  
GitHub: [@ahmedhissam2612-web](https://github.com/ahmedhissam2612-web)
