#! /bin/bash

dir=$1
backupdir=$2

# check number of arguments exactly 2
if [ "$#" -ne 2 ];then
    echo "Usage: Error: Incorrect Number of arguments, supposed to be 2" >&2
    exit 1
fi

# Check if the backup directory exists
if [ ! -d "$backupdir" ]; then
    echo "Error: The backup directory does not exist.">&2
    exit 1
fi

# Check if the restore directory exists
if [ ! -d "$dir" ]; then
    echo "Error: The restore directory does not exist.">&2
    exit 1
fi

fun_restore(){

    while true;do
        flag=0
        backup_state_exist=$(get_modifitcation)
        # echo "$backup_state_exist"
        if [ -z "$backup_state_exist" ];then
            echo "No matching backup found for current state"
            exit 1
        fi
        
        echo ""
        echo "Please choose from the following"
        echo "1. Restore the source directory to the most recent version prior to the current"
        echo "2. Restore the source directory to the next available version from the current"
        echo "3. Break"

        read user_choice
        
        if [ "$user_choice" -eq 3 ];then 
            exit
        fi
        
        if [ "$user_choice" -eq 1 ];then
            backups=$(ls -r "$backupdir")
            
            # echo "$backups"
            for backup in $backups; do
                # echo "Comparing: when_last_modified=$when_last_modified backup=$backup"
                if [[ "$backup_state_exist" > "$backup" ]];then
                    rm -r "$dir/"
                    cp -a "$backupdir/$backup/" "$dir"
                    echo "Restored to a previous version: $backup"
                    flag=1
                    break
                fi
            done

            if [ $flag -eq 0 ];then
                echo "No older backup available to restore."
            fi
        
        elif [ "$user_choice" -eq 2 ]; then
            backups=$(ls "$backupdir")
            # echo "$backups"
            for backup in $backups; do
                if [[ "$backup_state_exist" < "$backup" ]];then
                    # rsync -avz --delete "$backupdir/$backup/" "$dir"
                    rm -r "$dir/"
                    cp -a "$backupdir/$backup/" "$dir"
                    echo "Restored to a next version: $backup"
                    flag=1
                    break
                fi
            done
            if [ $flag -eq 0 ];then
                echo "No newer backup available to restore."
            fi
        fi
    done
}

get_modifitcation(){
    ls -lR "$dir" > /tmp/current_dir_info.txt
    sed -i '1d' /tmp/current_dir_info.txt

    for backup in $(ls -r "$backupdir"); do
        # echo "$backup"
        # echo "inside loop"
        backup_path="$backupdir/$backup"
        ls -lR "$backup_path" > /tmp/backup_info.txt
        sed -i '1d' /tmp/backup_info.txt
        # echo " "
        # cat /tmp/backup_info.txt
         # Compare both listings silently
        if cmp -s /tmp/current_dir_info.txt /tmp/backup_info.txt; then
            # echo "found a file return 0"
            rm /tmp/current_dir_info.txt /tmp/backup_info.txt
            echo "$backup"
            return 0
        fi
    done
    # No match found
    rm /tmp/current_dir_info.txt /tmp/backup_info.txt 2>/dev/null
    echo ""
    return 1

}
fun_restore