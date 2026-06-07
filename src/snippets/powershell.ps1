# get running processes
$threshold = 100

Get-Process | Where-Object {
  $_.WorkingSet -gt $threshold
} | Select-Object Name, Id, @{Name="MB"; Expression={$_.WorkingSet / 1MB}}
