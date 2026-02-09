#!/bin/bash

VAULT_DIR="$HOME/secure_vault"
SECRETS_FILE="$VAULT_DIR/secrets.txt"
LOGS_FILE="$VAULT_DIR/logs.txt"
KEYS_FILE="$VAULT_DIR/keys.txt"


if [ ! -d "$VAULT_DIR" ]; then
    echo "Error: secure_vault directory does not exist!"
    echo "Please run vault_setup.sh first."
    exit 1
fi

while true; do
    echo ""
    echo "================================"
    echo "    SECURE VAULT OPERATIONS"
    echo "================================"
    echo "1. Add Secret"
    echo "2. Update Secret"
    echo "3. Add Log Entry"
    echo "4. Access Keys"
    echo "5. Exit"
    echo "================================"
    read -p "Select an option (1-5): " choice
case $choice in
        1)
            
            echo ""
            read -p "Enter the secret to add: " secret
            if [ -n "$secret" ]; then
                echo "$secret" >> "$SECRETS_FILE"
                echo "✓ Secret added successfully!"
            else
                echo "Error: No secret entered."
            fi
            ;;
        
        2)
       
            echo ""
            read -p "Enter the secret to find: " old_secret
            read -p "Enter the new secret: " new_secret
            
            if [ -n "$old_secret" ] && [ -n "$new_secret" ]; then
                # Check if the old secret exists
                if grep -q "$old_secret" "$SECRETS_FILE"; then
                    sed -i "s/$old_secret/$new_secret/g" "$SECRETS_FILE"
                    echo "✓ Secret updated successfully!"
                else
                    echo "No match found."
                fi
            else
                echo "Error: Both old and new secrets are required."
            fi
            ;;
        
        3)
            
            echo ""
            read -p "Enter log message: " log_message
            if [ -n "$log_message" ]; then
                timestamp=$(date "+%Y-%m-%d %H:%M:%S")
                echo "[$timestamp] $log_message" >> "$LOGS_FILE"
                echo "✓ Log entry added successfully!"
            else
                echo "Error: No log message entered."
            fi
            ;;
        
        4)
            
            echo ""
            echo "ACCESS DENIED 🚫"
            ;;
        
        5)
            
            echo ""
            echo "Exiting Secure Vault. Goodbye!"
            exit 0
            ;;
        
        *)
            
            echo ""
            echo "Invalid option. Please select 1-5."
            ;;
    esac
done

