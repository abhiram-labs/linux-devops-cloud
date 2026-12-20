#!/bin/bash

if [[ -z "$1" ]]; then
	echo "Error: Please provide an input log file." >&2
	echo "Usage: ./generate_log_report.sh <log_file>" >&2
	echo "Example: ./scripts/generate_log_report.sh sample-data/application.log" >&2
	exit 1
fi
echo ""
#LOG_FILE="../sample-data/application.log"
LOG_FILE="$1"
REPORT_FILE="reports/log_summary.txt"

echo "Log Analyzer started"
echo ""
echo "input file: $LOG_FILE"
echo "output file: $REPORT_FILE"

if [[ -f "$LOG_FILE" ]]; then
	echo "Input file found"
else
	echo "Error: Input file not found" >&2
	exit 1
fi

INFO_COUNT=$(grep -c "INFO" "$LOG_FILE")
WARNING_COUNT=$(grep -c "WARNING" "$LOG_FILE")
ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
TOTAL_COUNT=$(wc -l <"$LOG_FILE")

{
	echo "============================================="
	echo "          APPLICATION LOG REPORT"
	echo "============================================="
	echo ""
	echo "Input file: $LOG_FILE"
	echo ""
	echo "Total log entries: $TOTAL_COUNT"
	echo ""
	echo "Severity Summary:"
	echo "INFO: $INFO_COUNT"
	echo "WARNING: $WARNING_COUNT"
	echo "ERROR: $ERROR_COUNT"
	echo ""
	echo "Unique Error Messages:"
	grep "ERROR" "$LOG_FILE" | awk '{print $4, $5, $6}' | sort | uniq -c | sort -nr
	echo ""
	echo "Earliest Error Timestamp:"
	grep "ERROR" "$LOG_FILE" | awk '{print $1, $2}' | head -1
	echo ""
	echo "Latest Error Timestamp:"
	grep "ERROR" "$LOG_FILE" | awk '{print $1, $2}' | tail -1
} >"$REPORT_FILE" && echo "Report successfully saved to $REPORT_FILE"
