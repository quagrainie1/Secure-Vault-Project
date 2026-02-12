#!/usr/bin/env bash

VAULT_DIR="$HOME/secure_vault"

if [ ! -d "$VAULT_DIR" ]; then
    echo "Error: secure_vault directory does not exist."
    exit 1
fi

update_permission() {
    FILE=$1
    DEFAULT=$2

    echo ""
    ls -l "$VAULT_DIR/$FILE"

    read -p "Do you want to update permission for $FILE? (y/n): " choice

    if [ "$choice" = "y" ]; then
        read -p "Enter new permission (e.g. 600): " perm

        if [ -z "$perm" ]; then
            chmod "$DEFAULT" "$VAULT_DIR/$FILE"
            echo "Default permission $DEFAULT applied."
        else
            chmod "$perm" "$VAULT_DIR/$FILE"
            echo "Permission updated to $perm."
        fi
    else
        echo "No changes made."
    fi
}

update_permission "keys.txt" 600
update_permission "secrets.txt" 640
update_permission "logs.txt" 644

echo ""
echo "Final permissions:"
ls -l "$VAULT_DIR"
