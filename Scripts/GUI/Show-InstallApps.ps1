function Read-InstallProfile {
    param([string]$Path, [string[]]$Allowed)
    if ([IO.FileInfo]::new($Path).Length -gt 32768) { throw 'Profile too large.' }
    $raw = [IO.File]::ReadAllText($Path)
    if ($raw.Length -gt 32768 -or !$raw.TrimStart().StartsWith('[')) { throw 'Expected an array of application IDs.' }
    $values = $raw | ConvertFrom-Json -ErrorAction Stop
    foreach ($value in $values) {
        if ($value -isnot [string] -or $value -notin $Allowed) { throw 'Unknown application in profile.' }
        $value
    }
}

function Get-InstallArguments {
    param([string]$Id)
    if ($Id -notmatch '\A[a-z0-9_-]+(\.[a-z0-9_-]+)+\z') { throw 'Invalid package ID.' }
    "install --id $Id --exact --source winget --silent --no-upgrade --disable-interactivity --accept-package-agreements --accept-source-agreements"
}

function Get-InstallResult {
    param([string]$Code)
    switch ($code) {
        '00000000' { 'Complete' }
        { $_ -in '8A15002B','8A150061','8A15010D' } { 'Already installed / no upgrade' }
        default { "WinGet error 0x$code" }
    }
}

function Show-InstallApps {
    param($Owner)
    $base = Split-Path (Split-Path $PSScriptRoot)
    $apps = Get-Content -LiteralPath (Join-Path $base 'Config/InstallApps.json') -Raw -Encoding UTF8 | ConvertFrom-Json
    $stores = @{
        firefox = 'https://addons.mozilla.org/firefox/addon/ublock-origin/'
        chrome = 'https://chromewebstore.google.com/detail/ublock-origin-lite/ddkjiahejlhfcafbddmgiahcphecmpfh'
    }
    $view = [Windows.Markup.XamlReader]::Parse([IO.File]::ReadAllText((Join-Path $base 'Schemas/InstallApps.xaml')))
    $view.Owner = $Owner
    Set-WindowThemeResources -window $view -usesDarkMode (Get-AppUsesDarkMode)
    $ui = @{}
    foreach ($key in 'Cards','Details','Back','Next','Tools','Query','Progress','Consent','Summary','Preset','Clear','LoadProfile','SaveProfile') {
        $ui[$key] = $view.FindName($key)
    }
    $state = @{ page='choose'; stop=$false; checks=@{}; selected=@() }
    foreach ($group in ($apps | Group-Object group)) {
        $border = [Windows.Controls.Border]::new()
        $border.Background = $view.FindResource('CardBgColor')
        $border.Margin = '4'
        $border.Padding = '14'
        $border.CornerRadius = '6'
        $panel = [Windows.Controls.StackPanel]::new()
        $border.Child = $panel
        $heading = [Windows.Controls.TextBlock]::new()
        $heading.Text = $group.Name
        $heading.FontSize = 17
        $heading.FontWeight = 'SemiBold'
        $heading.Margin = '0,0,0,7'
        [void]$panel.Children.Add($heading)
        foreach ($app in $group.Group) {
            $check = [Windows.Controls.CheckBox]::new()
            $check.Content = $app.name
            $check.ToolTip = $app.hint
            $check.Margin = '0,5'
            $check.Add_Click({ Update-InstallCount })
            $state.checks[$app.id] = $check
            [void]$panel.Children.Add($check)
        }
        [void]$ui.Cards.Children.Add($border)
    }

    function Update-InstallCount {
        $state.selected = @($apps | Where-Object { $state.checks[$_.id].IsChecked })
        $ui.Next.IsEnabled = $state.selected.Count -gt 0
        $ui.Next.Content = 'Review selection'
        $ui.Summary.Text = "$($state.selected.Count) selected. Search keeps hidden selections. Extensions require browser approval."
    }
    function Set-InstallSelection([string[]]$Ids) {
        foreach ($app in $apps) { $state.checks[$app.id].IsChecked = $app.id -in $Ids }
        $ui.Query.Clear()
        Update-InstallCount
    }
    function Add-InstallLine([string]$Text) {
        $line = [Windows.Controls.TextBlock]::new()
        $line.Text = $Text
        $line.Margin = '6,8'
        $line.TextWrapping = 'Wrap'
        [void]$ui.Details.Children.Add($line)
        return $line
    }
    function Add-SetupLink($Caption, $Uri) {
        $button = [Windows.Controls.Button]::new()
        $button.Content = $Caption
        $button.Tag = $Uri
        $button.Style = $view.FindResource('SecondaryButtonStyle')
        $button.Margin = '4'
        $button.Padding = '12,8'
        $button.Add_Click({ try { Start-Process -FilePath $this.Tag -ErrorAction Stop } catch { [void][Windows.MessageBox]::Show($_.Exception.Message) } })
        [void]$ui.Details.Children.Add($button)
    }
    $ui.Query.Add_TextChanged({
        foreach ($app in $apps) {
            $state.checks[$app.id].Visibility = if (("$($app.group) $($app.name)").IndexOf($ui.Query.Text.Trim(),[StringComparison]::OrdinalIgnoreCase) -ge 0) { 'Visible' } else { 'Collapsed' }
        }
        foreach ($card in $ui.Cards.Children) {
            $visible = @($card.Child.Children | Where-Object { $_ -is [Windows.Controls.CheckBox] -and $_.Visibility -eq 'Visible' })
            $card.Visibility = if ($visible.Count) { 'Visible' } else { 'Collapsed' }
        }
    })
    $ui.Preset.Add_Click({ Set-InstallSelection @($apps | Where-Object essential | ForEach-Object id) })
    $ui.Clear.Add_Click({ Set-InstallSelection @() })
    $ui.SaveProfile.Add_Click({
        $file = [Microsoft.Win32.SaveFileDialog]::new()
        $file.Filter = 'Application profiles|*.json'
        $file.FileName = 'Applications.json'
        if ($file.ShowDialog($view)) {
            try {
                $ids = @($state.selected | ForEach-Object id)
                [IO.File]::WriteAllText($file.FileName,(ConvertTo-Json -InputObject $ids))
            } catch { [void][Windows.MessageBox]::Show($_.Exception.Message) }
        }
    })
    $ui.LoadProfile.Add_Click({
        $file = [Microsoft.Win32.OpenFileDialog]::new()
        $file.Filter = 'Application profiles|*.json'
        if ($file.ShowDialog($view)) {
            try {
                $ids = @(Read-InstallProfile $file.FileName $apps.id)
                Set-InstallSelection $ids
            } catch { [void][Windows.MessageBox]::Show($_.Exception.Message) }
        }
    })
    $view.Add_Closing({ param($sender,$eventArgs)
        if ($state.page -eq 'running') { $eventArgs.Cancel=$true; $state.stop=$true }
    })
    $ui.Back.Add_Click({
        if ($state.page -eq 'choose') { $view.Close(); return }
        if ($state.page -eq 'running') {
            $state.stop=$true
            $ui.Summary.Text='Canceling after the current package finishes.'
            return
        }
        $state.page='choose'
        $ui.Details.Children.Clear()
        $ui.Cards.Visibility=$ui.Tools.Visibility='Visible'
        $ui.Consent.Visibility=$ui.Progress.Visibility='Collapsed'
        $ui.Back.Content='Close'
        Update-InstallCount
    })
    $ui.Consent.Add_Click({ $ui.Next.IsEnabled=$ui.Consent.IsChecked })
    $ui.Next.Add_Click({
        if ($state.page -eq 'done') { $view.Close(); return }
        $packages=@($state.selected | Where-Object { !$stores.ContainsKey($_.id) })
        if ($state.page -eq 'choose') {
            $state.page='review'
            $ui.Tools.Visibility=$ui.Cards.Visibility='Collapsed'
            foreach ($item in $state.selected) {
                $note=if ($stores.ContainsKey($item.id)) { $item.hint } else { $item.id }
                [void](Add-InstallLine "$($item.name)   /   $note")
            }
            $ui.Back.Content='Back'
            $ui.Next.Content=if ($packages.Count) { 'Install selected' } else { 'Show browser links' }
            $ui.Next.IsEnabled=($packages.Count -eq 0)
            $ui.Consent.IsChecked=$false
            $ui.Consent.Visibility=if ($packages.Count) { 'Visible' } else { 'Collapsed' }
            $ui.Summary.Text='Check package terms with winget show --id <ID> --exact --source winget. Installs apply to this session or computer, regardless of the removal target.'
            return
        }
        if ($state.page -ne 'review' -or ($packages.Count -and !$ui.Consent.IsChecked)) { return }
        $state.page='running'
        $state.stop=$false
        $ui.Details.Children.Clear()
        $ui.Consent.Visibility='Collapsed'
        $ui.Next.IsEnabled=$false
        $ui.Back.Content='Cancel remaining'
        $ui.Progress.Maximum=[Math]::Max(1,$packages.Count)
        $ui.Progress.Value=0
        $ui.Progress.Visibility='Visible'
        $ui.Summary.Text='Existing versions are kept. Cancel stops the queue after the active installer.'
        try {
            foreach ($item in $packages) {
                if ($state.stop) { [void](Add-InstallLine "$($item.name) - skipped"); continue }
                $line=Add-InstallLine "$($item.name) - installing..."
                $line.BringIntoView()
                try {
                    $exe=Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\winget.exe'
                    $info=[Diagnostics.ProcessStartInfo]::new($exe,(Get-InstallArguments $item.id))
                    $info.UseShellExecute=$false
                    $info.CreateNoWindow=$true
                    $proc=[Diagnostics.Process]::Start($info)
                    try {
                        while (!$proc.WaitForExit(100)) { Invoke-DoEvents }
                        $code='{0:X8}' -f $proc.ExitCode
                    } finally { $proc.Dispose() }
                    $result=Get-InstallResult $code
                    $line.Text="$($item.name) - $result"
                } catch { $line.Text="$($item.name) - check App Installer. $($_.Exception.Message)" }
                $ui.Progress.Value++
                Invoke-DoEvents
            }
            foreach ($item in $state.selected) {
                if ($stores.ContainsKey($item.id)) { Add-SetupLink $item.hint $stores[$item.id] }
            }
            Add-SetupLink 'Open Windows default apps' 'ms-settings:defaultapps'
        } finally {
            $state.page='done'
            $ui.Next.IsEnabled=$true
            $ui.Next.Content='Done'
            $ui.Back.Content='Back'
            $ui.Summary.Text="$($ui.Progress.Value) of $($packages.Count) packages processed. Review results above."
        }
    })
    Update-InstallCount
    [void]$view.ShowDialog()
}
