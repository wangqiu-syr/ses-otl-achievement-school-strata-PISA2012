# Runs the Mplus inputs listed in queue.csv of one folder. Finished runs are skipped, so the script can be restarted.
# Usage, from the repository root:  powershell -File R/05_run_mplus.ps1 -Folder mplus_main
# Folders: mplus_main, mplus_long, mplus_simulation2, mplus_simulation2_default
param([Parameter(Mandatory = $true)][string]$Folder, [int]$Workers = 4, [int]$LimitSec = 1800)
. (Join-Path (Split-Path $PSScriptRoot) 'config.ps1')
$dir = Join-Path $WorkDir $Folder
$isDone = { param($n) $o = Join-Path $dir "$n.out"; (Test-Path $o) -and (Select-String -Path $o -Pattern 'Ending Time' -Quiet) }
$all = @(Import-Csv (Join-Path $dir 'queue.csv')); $todo = New-Object System.Collections.Queue
foreach ($r in $all) { if (-not (& $isDone $r.name)) { $todo.Enqueue($r.name) } }
"$($all.Count) runs in the queue, $($todo.Count) to run"
$active = @()
while ($todo.Count -gt 0 -or $active.Count -gt 0) {
  while ($todo.Count -gt 0 -and $active.Count -lt $Workers) {
    $n = $todo.Dequeue()
    $active += [pscustomobject]@{ name = $n; start = Get-Date; p = Start-Process -FilePath $MplusExe -ArgumentList "$n.inp" -WorkingDirectory $dir -PassThru -WindowStyle Hidden }
  }
  Start-Sleep -Seconds 2
  $running = @()
  foreach ($a in $active) {
    if ($a.p.HasExited) { Write-Host "$($a.name) finished" }
    elseif (((Get-Date) - $a.start).TotalSeconds -gt $LimitSec) { Stop-Process -Id $a.p.Id -Force; Write-Warning "$($a.name) stopped at the time limit" }
    else { $running += $a }
  }
  $active = $running
}
'done'
