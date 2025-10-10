# Backup-Restore-script

## Introduction

This is a collection of simple bash scripts that perform the operatin of backing up and restoring a specific directory.  
It consists of 2 main scripts, a backup one called **backupd.sh** and another restore one called **restore.sh**.  
The backup script works on backing up the source directory to another directory where it saves whatever exists in the source directory exactly as it is in the backup directory.  
The backup is saved in a directory with the timestamp of the backup creation date with the format *YYYY-MM-DD-hh-mm-ss*.  

## Prerequisites

You will need a linux distribution to run the script one.  
If you are running a Debian based destribution like Ubuntu, first run:  
`sudo apt-get install -y expect`  

And if you are running a Redhat distribution run:  
`sudo dnf install -y expect`  

## Run Scripts

First of all navigate to the directory of the script fles.
You have 2 ways of Running the scripts:  

1. Using the command line:  
    a. Running the backup process  
`./backupd.sh "source_dir" "backup_dir" "interval_secs" "max_backups"`  
The first argument is the source directory that you want to backup.  
The second is the backup directory where the backup directory will be saved under another directory named conveniently with the discussed above time stamp.  
The third is the interval of secs after which the backup script will check once again if there is any files changed in the source directory, and if it is true it will backup it up again and so on.  
The fourth and final argument is the maximum backups count, this is the maximum number of backups that the scrip will make in the backup directory, deleting any older ones when the count is at its max.  

    b.Running the restore process  
    `./restore.sh "source_dir" "backup_dir"`  
    First argument is the source directory where the backups will get restored.  
    Second one is the backup directory where the backups are stored.

2. Using the make file  
You can run `make help` to run the help first.  
    a.  
    `make backup`  
    To run the backup process with default arguments.  
    If you want to change any arguments this is the way:  
    `make backup source_dir="custom source" backup_dir="custom backup dir" interval_secs="custom" max_backups="custom"`  


    b.  
    `make restore`  
    To run the restore process with default values.
    If you want to change any arguments this is the way:  
    `make restore source_dir="custom source" backup_dir="custom backup dir"`  

## Additional notes

When running the restore script you will be prompted with 3 options to choose from:  

1. Restore the source directory to the most recent version prior to the current.
2. Restore the source directory to the next available version from the current.  
3. Break

Also the arguments of the scripts if ran manually should be typed the right way to avoid errors.  
In the backup and restore scripts the source directory must be already created, also the backup directory must be already there when running the restore script. However if you type the name of a non existent backup directory for the backup script it will be automatically created for you.