$ErrorActionPreference = 'Stop'

$workDir = Join-Path $env:USERPROFILE 'Desktop\Lab23'
$logFile = Join-Path $workDir 'backup_log.txt'

New-Item -ItemType Directory -Path $workDir -Force | Out-Null
$entry = '{0} | Сценарий запущен на компьютере {1}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $env:COMPUTERNAME
Add-Content -Path $logFile -Value $entry -Encoding UTF8
