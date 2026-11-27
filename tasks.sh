BACKUP_DIR="$HOME/satyajeet_log_backups"
mkdir -p "$BACKUP_DIR"
cp /var/log/*.log "$BACKUP_DIR/" 2>/dev/null || echo "Backup folder created successfully"
chmod 750 "$BACKUP_DIR"
if command -v apt-get &>/dev/null; then
    sudo apt-get update -y
elif command -v yum &>/dev/null; then
    sudo yum check-update 
fi 
echo "Routine DevOps tasks completed by Satyajeet"
