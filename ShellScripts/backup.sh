echo "================================"
echo "       BACKUP AUTOMATION"
echo "================================"
if [ -z "$1" ]; then
echo "Usage: ./backup.sh directory_name"
exit 1
fi
if [ ! -d "$1" ]; then
echo "Error: Directory does not exist!"
    exit 1
fi
mkdir -p ../Backups
backup_file="../Backups/backup_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$backup_file" -C "$(dirname "$1")" "$(basename "$1")"
echo "Backup created successfully!"
echo "Backup location: $backup_file"
echo "================================"

