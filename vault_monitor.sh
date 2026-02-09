#!/bin/bash

VAULT_DIR="$HOME/secure_vault"
REPORT_FILE="$VAULT_DIR/vault_report.txt"


if [ ! -d "$VAULT_DIR" ]; then
    echo "Error: secure_vault directory does not exist!"
    echo "Please run vault_setup.sh first."
    exit 1
fi

> "$REPORT_FILE"

echo "=======================================" | tee -a "$REPORT_FILE"
echo "    SECURE VAULT MONITORING REPORT" | tee -a "$REPORT_FILE"
echo "    Generated: $(date)" | tee -a "$REPORT_FILE"
echo "=======================================" | tee -a "$REPORT_FILE"
echo "" | tee -a "$REPORT_FILE"

for file in "$VAULT_DIR"/*; do
   
    if [ "$file" == "$REPORT_FILE" ]; then
        continue
    fi
    
    
    if [ ! -f "$file" ]; then
        continue
    fi
    
    filename=$(basename "$file")
    
   
    size=$(stat -c%s "$file" 2>/dev/null || stat -f%z "$file" 2>/dev/null)
    modified=$(stat -c%y "$file" 2>/dev/null | cut -d' ' -f1,2 || stat -f%Sm "$file" 2>/dev/null)
    permissions=$(stat -c%a "$file" 2>/dev/null || stat -f%A "$file" 2>/dev/null)
    
   
    echo "File: $filename" | tee -a "$REPORT_FILE"
    echo "  Size: $size bytes" | tee -a "$REPORT_FILE"
    echo "  Last Modified: $modified" | tee -a "$REPORT_FILE"
    echo "  Permissions: $permissions" | tee -a "$REPORT_FILE"
    
    
    if [ "$permissions" -gt 644 ]; then
        echo "  ⚠️ SECURITY RISK DETECTED" | tee -a "$REPORT_FILE"
    fi
    
    echo "" | tee -a "$REPORT_FILE"
done
echo "=======================================" | tee -a "$REPORT_FILE"
echo "Report saved to: $REPORT_FILE"
echo "✓ Vault monitoring complete!"
