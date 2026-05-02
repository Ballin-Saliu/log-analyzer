#!/bin/bash

# =========================
# 📥 INPUT ARGUMENTS
# =========================
LOG_FILE=$1
THRESHOLD=$2

if [ -z "$LOG_FILE" ]; then
    echo "Usage: ./analyzer.sh <logfile> <threshold>"
    exit 1
fi

THRESHOLD=${THRESHOLD:-5}

# =========================
# 📁 OUTPUT SETUP
# =========================
OUTPUT="../output/report.txt"
mkdir -p ../output

echo "🔐 LOG ANALYSIS REPORT" > $OUTPUT
echo "Generated on: $(date)" >> $OUTPUT
echo "Using threshold: $THRESHOLD" >> $OUTPUT
echo "---------------------------------" >> $OUTPUT

# =========================
# 🚨 FAILED LOGINS
# =========================
echo -e "\n🚨 Failed Login Attempts:" | tee -a $OUTPUT
grep "Failed password" "$LOG_FILE" | tee -a $OUTPUT

# =========================
# 📊 COUNT PER IP
# =========================
echo -e "\n📊 Failed Attempts Per IP:" | tee -a $OUTPUT
grep "Failed password" "$LOG_FILE" \
| awk '{print $(NF-3)}' \
| sort | uniq -c | sort -nr \
| tee -a $OUTPUT

# =========================
# ⚠️ SUSPICIOUS IPS
# =========================
echo -e "\n⚠️ Suspicious IPs (>$THRESHOLD attempts):" | tee -a $OUTPUT
grep "Failed password" "$LOG_FILE" \
| awk '{print $(NF-3)}' \
| sort | uniq -c | sort -nr \
| awk -v t=$THRESHOLD '$1 > t' \
| tee -a $OUTPUT

# =========================
# ✅ SUCCESSFUL LOGINS
# =========================
echo -e "\n✅ Successful Logins:" | tee -a $OUTPUT
grep "Accepted password" "$LOG_FILE" | tee -a $OUTPUT

echo -e "\n✔️ Analysis Complete. Report saved to $OUTPUT"
