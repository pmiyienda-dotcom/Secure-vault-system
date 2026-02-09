update_permission() {
    local file=$1           
    local default_perm=$2   
    local filepath="$VAULT_DIR/$file"
    
    
    echo ""
    echo "=== Processing $file ==="
    echo "Current permissions:"
    ls -l "$filepath"
    
    
    echo ""
    read -p "Do you want to update the permission for $file? (yes/no): " answer
    
    
    if [[ "$answer" == "yes" || "$answer" == "y" ]]; then
        read -p "Enter new permission (e.g., 600, 640, 644): " new_perm
        
        if [ -z "$new_perm" ]; then
            # User pressed Enter without typing
            echo "No permission entered. Applying default: $default_perm"
            chmod "$default_perm" "$filepath"
        else
            # User entered a permission
            chmod "$new_perm" "$filepath"
            echo "Permission updated to $new_perm"
        fi
        
    elif [[ "$answer" == "no" || "$answer" == "n" ]]; then
        echo "Permission unchanged."
    else
        # Invalid input or just pressed Enter - apply default
        echo "Invalid input. Applying default permission: $default_perm"
        chmod "$default_perm" "$filepath"
    fi

    
update_permission "keys.txt" "600"
update_permission "secrets.txt" "640"
update_permission "logs.txt" "644"
}
