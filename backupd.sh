#! /bin/bash

dir=$1      #the source directory that has a list of files we need to back up.
backupdir=$2       #the destination directory that will have the backup
interval_secs=$3    #time to wait between every check
max_backups=$4      #maximum number of backups to be reserved

