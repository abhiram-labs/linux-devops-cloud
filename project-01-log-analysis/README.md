# Linux Log Analysis

## About

A Bash script that analyzes application log files and generates a summary report.

## What It Does

- Counts INFO, WARNING, and ERROR entries.
- Finds frequently occurring error messages.
- Shows the earliest and latest error timestamps.
- Saves the results in a text report.
- Handles missing arguments and nonexistent input files.

## Project Structure

```text
project-01-log-analysis/
├── reports/
│   └── log_summary.txt
├── sample-data/
│   ├── application.log
│   └── no_errors.log
├── scripts/
│   └── generate_log_report.sh
└── README.md
```

## How to Run

Navigate to the project directory:

```bash
cd ~/linux-for-devops-cloud/project-01-log-analysis
```

Run the script:

```bash
./scripts/generate_log_report.sh sample-data/application.log
```

The report is saved in:

```text
reports/log_summary.txt
```

## Commands Used

`grep`, `awk`, `sort`, `uniq`, `wc`, `head`, and `tail`.

## Testing

Tested with:

- A log file containing different severity levels.
- A log file without errors.
- Missing input arguments.
- A nonexistent input file.

Also checked using:

- `bash -n` for syntax validation.
- `shellcheck` for potential scripting issues.
- `shfmt` for code formatting.
