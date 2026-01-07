# windows-scheduled-task-report
windows-scheduled-task-report
Exports a readable CSV report of scheduled tasks including:
- current state
- last run time and exit code
- next run time
- triggers and actions (best-effort)

## Requirements

- Windows
- PowerShell 5.1 or PowerShell 7+

## Usage

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\Scheduled-Task-Report.ps1
