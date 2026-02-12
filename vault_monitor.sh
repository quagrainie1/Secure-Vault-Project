#!/usr/bin/env bash

VAULT_DIR="$HOME/secure_vault"
REPORT="$VAULT_DIR/vault_report.txt"

if [ ! -d "$VAULT_DIR" ]; then
    echo "secure_vault not found."
    exit 1
fi

echo "Vault Security Report" > "$REPORT"
echo "=====================" >> "$REPORT"
echo "" >> "$REPORT"

for file in "$VAULT_DIR"/*
do
    name=$(basename "$file")
    size=$(stat -f%z "$file")
    modified=$(stat -f%Sm "$file")
    perm=$(stat -f%Lp "$file")

    echo "File: $name" >> "$REPORT"
    echo "Size: $size bytes" >> "$REPORT"
    echo "Last Modified: $modified" >> "$REPORT"
    echo "Permissions: $perm" >> "$REPORT"

    if [ "$perm" -gt 644 ]; then
        echo "⚠️ SECURITY RISK DETECTED" >> "$REPORT"
    fi

    echo "-------------------------" >> "$REPORT"
done

echo "Vault report created successfully."

