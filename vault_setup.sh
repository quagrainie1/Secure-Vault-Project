#!/usr/bin/env bash

VAULT_DIR="$HOME/secure_vault"

mkdir -p "$VAULT_DIR"

echo "Welcome to the Secure Vault - Keys Storage" > "$VAULT_DIR/keys.txt"
echo "Welcome to the Secure Vault - Secrets Storage" > "$VAULT_DIR/secrets.txt"
echo "Welcome to the Secure Vault - Logs Storage" > "$VAULT_DIR/logs.txt"

echo "Vault setup completed successfully."

ls -l "$VAULT_DIR"
