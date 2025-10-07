#! /bin/bash

dir=$1             #the source directory that has a list of files we need to back up.
backupdir=$2       #the destination directory that will have the backup
interval_secs=$3   #time to wait between every check
max_backups=$4     #maximum number of backups to be reserved
info_new="directory_info.new"
info_last="directory_info.last"
# backup_modif_log="backup_modif_log"

# check number of arguments exactly 4
if [ "$#" -ne 4 ];then
    echo "Error: Incorrect Number of arguments, supposed to be 4" >&2
    exit 1
fi

#check if the source directory exists
if [ ! -d "$dir" ]; then
    echo "Error: Source directory '$dir' does not exist." >&2
    exit 1
fi

# check that the interval of secs is a +ve integer
if [[ ! "$interval_secs" =~ ^[1-9][0-9]*$ ]]; then
    echo "Error: interval-secs must be a positive integer." >&2
    exit 1
fi

# check that the max backups number is a +ve integer
if [[ ! "$max_backups" =~ ^[1-9][0-9]*$ ]]; then
    echo "Error: max-backups must be a positive integer." >&2
    exit 1
fi


run_backup(){
    # Initial : get the initial state, save it and do the first backup
    get_modifitcation
    save_modification "$info_last"
    mkdir_fun
    fun_backup

    # from this line to the end will be in an infinite loop
    #####
    while true; do
        sleep "$interval_secs"
        get_modifitcation
        save_modification "$info_new"
        cmp -s "$info_last" "$info_new"
        if [ $? -ne 0 ];
        then 
            fun_backup
            echo "$directory_info" > "$info_last"
            current_backup_count=$(find "$backupdir" -mindepth 1 -maxdepth 1 -type d | wc -l)
            # echo -e "\nnumber of backups = $current_backup_count\n"
            if [ "$current_backup_count" -gt "$max_backups" ];
            then 
                oldest=$(ls -1 "$backupdir" | tail -n 1)
                # echo -e "\nwe are inside the loop\n"
                rm -r "${backupdir:?}/$oldest"
            fi
        fi
    done
    #####
}

get_modifitcation(){
    
    directory_info=$(ls -lR "$dir")
    
}

save_modification(){
    # mkdir -p "$backup_modif_log"
    # cd "$backup_modif_log" || return
    echo "$directory_info" > "$1"

}

mkdir_fun(){
    mkdir -p "$backupdir"
}

fun_backup(){
    # first check if the directory has been edited
    today=$(date "+%Y-%m-%d-%H-%M-%S")
    rsync -avz "$dir/" "$backupdir/$today"
}

run_backup