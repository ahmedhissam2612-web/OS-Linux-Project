# Operating Systems Project: Linux System Administration, Automation & Version Control

A comprehensive practical project on **Ubuntu Linux** demonstrating shell scripting, system administration automation, multi-language program execution from the terminal, and collaborative version control workflows using **Git** and **GitHub**.

---

## Repository Structure

```text
OS-Linux-Project/
├── README.md
├── shared_file.txt                 # Used to demonstrate branching & merge conflict resolution
├── subproject1/                    # Linux Command-Line Management & Bash Automation
│   ├── 1_file_mgmt.sh              # Directory/file creation, copy, move, rename, cleanup
│   ├── 2_text_proc.sh              # Text search & processing (find, grep, sort, uniq, wc)
│   ├── 3_perms_users.sh            # File permissions (chmod) & user/group info inspection
│   ├── 4_sys_info.sh               # Automated system diagnostics report
│   ├── 5_backup.sh                 # Timestamped tar backup & selective file restoration
│   └── 6_menu_script.sh            # Interactive menu-driven admin utility with safety checks
└── subproject2/                    # Multi-Language Execution & Version Control
    ├── program.py                  # Python (Interpreted)
    ├── program.sh                  # Bash (Interpreted)
    ├── program.c                   # C (Compiled via GCC)
    ├── program.cpp                 # C++ (Compiled via G++)
    ├── Program.java                # Java (Compiled to Bytecode via javac, run on JVM)
    └── execution_output.txt        # Consolidated execution output log

```

---

## Prerequisites & Environment Setup

* **Operating System:** Ubuntu Linux
* **Required Toolchain:** `bash`, `git`, `gcc`, `g++`, `default-jdk`, `python3`, `tree`

Install all dependencies in one command:

```bash
sudo apt update && sudo apt install -y git gcc g++ default-jdk python3 tree

```

---

## Subproject 1: Linux Command-Line Management & Automation

Navigate to the `subproject1` directory and grant execution permissions to the scripts:

```bash
cd subproject1
chmod +x *.sh

```

| Script | Core Functionality | Key Linux Commands Used |
| --- | --- | --- |
| **`1_file_mgmt.sh`** | Creates a workspace with 3 subdirectories, demonstrates absolute & relative paths, copies/moves/renames files, and removes designated test files. | `mkdir -p`, `touch`, `cp`, `mv`, `rm`, `tree` |
| **`2_text_proc.sh`** | Searches files by extension, filters log patterns, counts matching lines, sorts and deduplicates records, and saves results to a report. | `find`, `grep`, `wc`, `sort`, `uniq`, `head`, `tail` |
| **`3_perms_users.sh`** | Applies numeric (`750`) and symbolic (`u=rw,g=r,o=r`) permissions safely and displays current user and group memberships. | `chmod`, `ls -l`, `whoami`, `id`, `groups`, `getent` |
| **`4_sys_info.sh`** | Generates a formatted system health report covering active user, timestamp, host details, disk space, RAM usage, and top CPU processes. | `whoami`, `date`, `hostname`, `pwd`, `df -h`, `free -h`, `ps` |
| **`5_backup.sh`** | Validates source directory existence, creates non-overwriting timestamped `.tar.gz` archives, and tests restoring files into a separate folder. | `tar -czf`, `tar -xzf`, `date`, `if [ ! -d ]` |
| **`6_menu_script.sh`** | Interactive menu-driven script supporting positional arguments (`$1`), functions, `case` routing, exit status checks (`$?`), and path-deletion guards. | `while`, `case`, `read`, `find`, `tar`, `rm -v` |

### Running the Interactive Menu Script

```bash
./6_menu_script.sh ./test_workspace

```

---

## Subproject 2: Multi-Language Programming & Version Control

### 1. Compiled vs. Interpreted Languages Execution

Navigate to `subproject2` and run each program from the terminal:

  bash
   cd ../subproject2

# Interpreted Languages
    python3 program.py                 # Executed directly by the Python interpreter
    bash program.sh                    # Executed line-by-line by the Bash shell

# Compiled Languages
    gcc program.c -o program_c && ./program_c         # Compiled to native binary via GCC
    g++ program.cpp -o program_cpp && ./program_cpp   # Compiled to native binary via G++

# Hybrid (Bytecode + Virtual Machine)
    javac Program.java && java Program                # Compiled to .class bytecode, run on JVM



### 2. Git & GitHub Workflow Summary

* **Repository Initialization & Tracking:** Configured `user.name` and `user.email`, initialized local repository (`git init`), inspected working tree states (`git status`, `git diff`), and recorded incremental history (`git add`, `git commit`, `git log`).
* **Remote Synchronization:** Connected local repository to GitHub via HTTPS with credential caching, demonstrating `git push`, `git pull`, and `git clone`.
* **Branching & Merge Conflict Resolution:**
1. Created two independent feature branches (`branch-alpha` and `branch-beta`) from `main`.
2. Modified the same line in `shared_file.txt` on both branches.
3. Merged `branch-alpha` into `main` (fast-forward), then merged `branch-beta` to trigger a merge conflict.
4. Manually resolved conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`), staged the unified file, committed the resolution, and verified history via `git log --graph --oneline --all`.



---

## Key Concepts Covered

* **Linux File Permissions (`rwx`):** Each file defines Read (`4`), Write (`2`), and Execute (`1`) permissions across three scopes: **Owner (u)**, **Group (g)**, and **Others (o)**.
* **Git Three-Tree Architecture:**
1. **Working Directory:** Local sandbox where files are edited.
2. **Staging Area (Index):** Snapshot buffer prepared via `git add`.
3. **Commit History (Repository):** Permanent version history stored via `git commit`.


* **Local vs. Remote Repository:** The local repository resides on the developer's machine for offline version tracking, while the remote repository on GitHub serves as the centralized cloud host for backup and team collaboration.



---


```bash
cd ~/OS_Project
cat <<'EOF' > README.md
# Operating Systems Project: Linux System Administration, Automation & Version Control

A comprehensive practical project on **Ubuntu Linux** demonstrating shell scripting, system administration automation, multi-language program execution from the terminal, and collaborative version control workflows using **Git** and **GitHub**.

--

## Repository Structure

```text
OS-Linux-Project/
├── README.md
├── shared_file.txt                 # Used to demonstrate branching & merge conflict resolution
├── subproject1/                    # Linux Command-Line Management & Bash Automation
│   ├── 1_file_mgmt.sh              # Directory/file creation, copy, move, rename, cleanup
│   ├── 2_text_proc.sh              # Text search & processing (find, grep, sort, uniq, wc)
│   ├── 3_perms_users.sh            # File permissions (chmod) & user/group info inspection
│   ├── 4_sys_info.sh               # Automated system diagnostics report
│   ├── 5_backup.sh                 # Timestamped tar backup & selective file restoration
│   └── 6_menu_script.sh            # Interactive menu-driven admin utility with safety checks
└── subproject2/                    # Multi-Language Execution & Version Control
    ├── program.py                  # Python (Interpreted)
    ├── program.sh                  # Bash (Interpreted)
    ├── program.c                   # C (Compiled via GCC)
    ├── program.cpp                 # C++ (Compiled via G++)
    ├── Program.java                # Java (Compiled to Bytecode via javac, run on JVM)
    └── execution_output.txt        # Consolidated execution output log

```

---

## Prerequisites & Environment Setup

* **Operating System:** Ubuntu Linux
* **Required Toolchain:** `bash`, `git`, `gcc`, `g++`, `default-jdk`, `python3`, `tree`

Install all dependencies in one command:

```bash
sudo apt update && sudo apt install -y git gcc g++ default-jdk python3 tree

```

---

## Subproject 1: Linux Command-Line Management & Automation

Navigate to the `subproject1` directory and grant execution permissions to the scripts:

```bash
cd subproject1
chmod +x *.sh

```

| Script | Core Functionality | Key Linux Commands Used |
| --- | --- | --- |
| **`1_file_mgmt.sh`** | Creates a workspace with 3 subdirectories, demonstrates absolute & relative paths, copies/moves/renames files, and removes designated test files. | `mkdir -p`, `touch`, `cp`, `mv`, `rm`, `tree` |
| **`2_text_proc.sh`** | Searches files by extension, filters log patterns, counts matching lines, sorts and deduplicates records, and saves results to a report. | `find`, `grep`, `wc`, `sort`, `uniq`, `head`, `tail` |
| **`3_perms_users.sh`** | Applies numeric (`750`) and symbolic (`u=rw,g=r,o=r`) permissions safely and displays current user and group memberships. | `chmod`, `ls -l`, `whoami`, `id`, `groups`, `getent` |
| **`4_sys_info.sh`** | Generates a formatted system health report covering active user, timestamp, host details, disk space, RAM usage, and top CPU processes. | `whoami`, `date`, `hostname`, `pwd`, `df -h`, `free -h`, `ps` |
| **`5_backup.sh`** | Validates source directory existence, creates non-overwriting timestamped `.tar.gz` archives, and tests restoring files into a separate folder. | `tar -czf`, `tar -xzf`, `date`, `if [ ! -d ]` |
| **`6_menu_script.sh`** | Interactive menu-driven script supporting positional arguments (`$1`), functions, `case` routing, exit status checks (`$?`), and path-deletion guards. | `while`, `case`, `read`, `find`, `tar`, `rm -v` |

### Running the Interactive Menu Script

```bash
./6_menu_script.sh ./test_workspace

```

---

## Subproject 2: Multi-Language Programming & Version Control

### 1. Compiled vs. Interpreted Languages Execution

Navigate to `subproject2` and run each program from the terminal:

``bash
cd ../subproject2

# Interpreted Languages
    python3 program.py                 # Executed directly by the Python interpreter
    bash program.sh                    # Executed line-by-line by the Bash shell

# Compiled Languages
    gcc program.c -o program_c && ./program_c         # Compiled to native binary via GCC
    g++ program.cpp -o program_cpp && ./program_cpp   # Compiled to native binary via G++

# Hybrid (Bytecode + Virtual Machine)
    javac Program.java && java Program                # Compiled to .class bytecode, run on JVM



### 2. Git & GitHub Workflow Summary

* **Repository Initialization & Tracking:** Configured `user.name` and `user.email`, initialized local repository (`git init`), inspected working tree states (`git status`, `git diff`), and recorded incremental history (`git add`, `git commit`, `git log`).
* **Remote Synchronization:** Connected local repository to GitHub via HTTPS with credential caching, demonstrating `git push`, `git pull`, and `git clone`.
* **Branching & Merge Conflict Resolution:**
1. Created two independent feature branches (`branch-alpha` and `branch-beta`) from `main`.
2. Modified the same line in `shared_file.txt` on both branches.
3. Merged `branch-alpha` into `main` (fast-forward), then merged `branch-beta` to trigger a merge conflict.
4. Manually resolved conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`), staged the unified file, committed the resolution, and verified history via `git log --graph --oneline --all`.



---

## Key Concepts Covered

* **Linux File Permissions (`rwx`):** Each file defines Read (`4`), Write (`2`), and Execute (`1`) permissions across three scopes: **Owner (u)**, **Group (g)**, and **Others (o)**.
* **Git Three-Tree Architecture:**
1. **Working Directory:** Local sandbox where files are edited.
2. **Staging Area (Index):** Snapshot buffer prepared via `git add`.
3. **Commit History (Repository):** Permanent version history stored via `git commit`.


* **Local vs. Remote Repository:** The local repository resides on the developer's machine for offline version tracking, while the remote repository on GitHub serves as the centralized cloud host for backup and team collaboration.
EOF

      git add README.md
      git commit -m "Add comprehensive project README"
      git push origin main

```


```
