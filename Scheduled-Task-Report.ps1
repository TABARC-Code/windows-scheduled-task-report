# TABARC-Code
param([string]$OutDir = "$PSScriptRoot\out")

if (-not (Test-Path -LiteralPath $OutDir)) { New-Item -ItemType Directory -Path $OutDir -Force | Out-Null }
$ts = (Get-Date).ToString("yyyyMMdd_HHmmss")
$out = Join-Path $OutDir "scheduled_tasks_$ts.csv"

$rows = @()

Get-ScheduledTask -ErrorAction SilentlyContinue | ForEach-Object {
  $t = $_
  try {
    $info = Get-ScheduledTaskInfo -TaskName $t.TaskName -TaskPath $t.TaskPath
    $rows += [pscustomobject]@{
      Task         = ($t.TaskPath + $t.TaskName)
      State        = $t.State
      LastRunTime  = $info.LastRunTime
      LastResult   = $info.LastTaskResult
      NextRunTime  = $info.NextRunTime
      Triggers     = (($t.Triggers | ForEach-Object { $_.ToString() }) -join " | ")
      Actions      = (($t.Actions  | ForEach-Object { ("{0} {1}" -f $_.Execute, $_.Arguments).Trim() }) -join " | ")
    }
  } catch {}
}

$rows | Export-Csv -LiteralPath $out -NoTypeInformation -Encoding UTF8
Write-Host "Wrote $out"
