@echo off
setlocal
set "MP_SOURCE=%~dp0Generate MyBatis Plus.groovy"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; try { $dirs=@(Get-ChildItem -LiteralPath (Join-Path $env:APPDATA 'JetBrains') -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^(IntelliJIdea|IdeaIC|IdeaIU)' } | Sort-Object Name -Descending | ForEach-Object { $dir=Join-Path $_.FullName 'extensions\com.intellij.database\schema'; if(Test-Path -LiteralPath $dir -PathType Container){$dir} }); if(!$dirs.Count){throw 'No IDEA database scripts folder found. See README.txt for manual installation.'}; for($i=0;$i -lt $dirs.Count;$i++){Write-Host ($i+1) $dirs[$i]}; $n=0; if(![int]::TryParse((Read-Host 'Choose IDEA folder number (Enter to cancel)'),[ref]$n) -or $n -lt 1 -or $n -gt $dirs.Count){Write-Host 'Cancelled';exit 0}; $dst=Join-Path $dirs[$n-1] 'Generate MyBatis Plus.groovy'; if(Test-Path -LiteralPath $dst){if((Get-FileHash -LiteralPath $dst).Hash -eq (Get-FileHash -LiteralPath $env:MP_SOURCE).Hash){Write-Host 'Already installed';exit 0}; throw 'Existing file preserved. Back it up and install manually. See README.txt.'}; [IO.File]::Copy($env:MP_SOURCE,$dst,$false); Write-Host 'Installed:' $dst } catch {Write-Host $_.Exception.Message;exit 1}"
set "RC=%ERRORLEVEL%"
pause
exit /b %RC%

