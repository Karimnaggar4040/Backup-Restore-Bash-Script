#! /bin/bash

dir=$1
backupdir=$2


fun_restore(){
    while true;do
        flag=0
        get_modifitcation
        echo "Please choose from the following"
        echo "1. Restore the source directory to the most recent version prior to the current"
        echo "2. Restore the source directory to the next available version from the current"
        echo "3. Break"
        read user_choice
        
        if [ "$user_choice" -eq 3 ];then 
            exit
        fi
        
        if [ "$user_choice" -eq 1 ];then
            backups=$(ls -t "$backupdir")
            for backup in $backups; do
                # echo "Comparing: when_last_modified=$when_last_modified backup=$backup"
                if [[ "$when_last_modified" > "$backup" ]];then
                    rsync -avz --delete "$backupdir/$backup/" "$dir"
                    echo "Restored to a previous version:$backup"
                    flag=1
                    break
                fi
            done

            if [ $flag -eq 0 ];then
                echo "No older backup available to restore"
            fi
        
        elif [ "$user_choice" -eq 2 ]; then
            backups=$(ls -rt "$backupdir")
            for backup in $backups; do
                if [[ "$when_last_modified" < "$backup" ]];then
                    rsync -avz --delete "$backupdir/$backup/" "$dir"
                    echo "Restored to a next version:$backup"
                    flag=1
                    break
                fi
            done
            if [ $flag -eq 0 ];then
                echo "No newer backup available to restore"
            fi
        
        
        elif [ "$user_choice" -eq 4 ];then
            ls -t $backupdir
        fi
    
done
}

get_modifitcation(){
    epoch_sec_out=$(stat -c %y "$dir")
    # echo "$epoch_sec_out"
    when_last_modified=$(date -d "$epoch_sec_out" +"%Y-%m-%d-%H-%M-%S")
    echo "$when_last_modified"
}
fun_restore