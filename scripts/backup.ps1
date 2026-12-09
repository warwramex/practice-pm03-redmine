# Резервное копирование томов Redmine (Docker Desktop)
$stamp = Get-Date -Format "yyyyMMdd-HHmm"
New-Item -ItemType Directory -Force -Path backup | Out-Null
docker run --rm -v redmine_sqlite:/data -v "${PWD}/backup:/backup" alpine tar czf "/backup/sqlite-$stamp.tar.gz" -C /data .
docker run --rm -v redmine_files:/data -v "${PWD}/backup:/backup" alpine tar czf "/backup/files-$stamp.tar.gz" -C /data .
Write-Output "Резервные копии сохранены в каталоге backup"
