# Standalone offline checks. No WinGet calls or Windows changes.
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
. "$root/Scripts/GUI/Show-InstallApps.ps1"
$catalog = Get-Content "$root/Config/InstallApps.json" -Raw -Encoding UTF8 | ConvertFrom-Json
if (($catalog.id | Sort-Object -Unique).Count -ne 14 -or @($catalog | Where-Object essential).Count -ne 7) { throw 'Unexpected selection' }
[xml]$layout = Get-Content "$root/Schemas/InstallApps.xaml" -Raw
foreach ($item in $catalog) {
    if ($item.id -in 'chrome','firefox') { continue }
    if ((Get-InstallArguments $item.id) -notlike "install --id $($item.id) --exact --source winget *--no-upgrade *") { throw 'Invalid arguments' }
}
$temp = [IO.Path]::GetTempFileName()
try {
    foreach ($data in '[]','["ShareX.ShareX"]','["ShareX.ShareX","chrome"]') {
        [IO.File]::WriteAllText($temp,$data)
        $ids = @(Read-InstallProfile $temp $catalog.id)
        if ((ConvertTo-Json -InputObject $ids -Compress) -ne $data) { throw 'Profile round trip failed' }
    }
    foreach ($bad in '["Other.Package"]','["ShareX.ShareX --force"]','{"id":"chrome"}') {
        [IO.File]::WriteAllText($temp,$bad)
        $rejected=$false
        try { Read-InstallProfile $temp $catalog.id } catch { $rejected=$true }
        if (!$rejected) { throw 'Bad profile accepted' }
    }
} finally { [IO.File]::Delete($temp) }
'Install catalog, arguments and profiles passed.'
$results = @('00000000','8A150061','8A15002B','8A15010D','80070005' | ForEach-Object { Get-InstallResult $_ })
if ($results.Count -ne 5 -or $results[0] -ne 'Complete' -or ($results[1..3] -notlike 'Already*') -or $results[4] -notlike '*80070005') { throw 'Incorrect installation result' }
'Simulated WinGet status checks passed.'
