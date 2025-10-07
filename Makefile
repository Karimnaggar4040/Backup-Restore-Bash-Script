source_dir ?= dir
backup_dir ?= backupdir
interval_secs ?= 5
max_backups ?= 7

help: 
	@echo "To use this program run: make <command_from_next_lines>"
	@echo ""
	@echo "1. backup: Runs the backup script (backupd.sh)"
	@echo "2. restore: Runs the restore script (restore.sh)"
	@echo ""

backup : $(backup_dir)
	@echo "Running Backup"
	./backupd.sh $(source_dir) $(backup_dir) $(interval_secs) $(max_backups)
	@echo "Backup Done"

restore : 
	@echo "Running restore"
	./restore.sh $(source_dir) $(backup_dir)

$(backup_dir) :
	@echo "Creating Backup directory: $(backup_dir)"
	mkdir -p $(backup_dir)