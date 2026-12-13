<#
    Slow-PC-Check.ps1
    A friendly, READ-ONLY health check for a slow Windows 10/11 PC.

    It changes NOTHING on your computer. It only looks and reports, then
    points you at the likely cause of the slowness in plain English.

    How to run:
      Right-click the file -> Run with PowerShell
      or:  powershell -ExecutionPolicy Bypass -File .\Slow-PC-Check.ps1

    Part of Simon's free IT tools: https://github.com/Simonsk19-maker
#>

$ErrorActionPreference = 'SilentlyContinue'

function Write-Head($text) {
    Write-Host ""
    Write-Host "==================================================" -ForegroundColor Cyan
    Write-Host "  $text" -ForegroundColor Cyan
    Write-Host "==================================================" -ForegroundColor Cyan
}

function Write-Good($t) { Write-Host "  [OK]   $t" -ForegroundColor Green }
function Write-Warn($t) { Write-Host "  [CHECK] $t" -ForegroundColor Yellow }
function Write-Info($t) { Write-Host "  $t" -ForegroundColor Gray }

Write-Host ""
Write-Host "  PC Health Check  -  read-only, nothing will be changed" -ForegroundColor White
Write-Host "  $(Get-Date -Format 'dddd dd MMMM yyyy, HH:mm')" -ForegroundColor DarkGray

# ---------- The PC ----------
Write-Head "Your PC"
$os  = Get-CimInstance Win32_OperatingSystem
$cs  = Get-CimInstance Win32_ComputerSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
Write-Info "Name:     $($cs.Name)"
Write-Info "Maker:    $($cs.Manufacturer) $($cs.Model)"
Write-Info "Windows:  $($os.Caption) (build $($os.BuildNumber))"
Write-Info "CPU:      $($cpu.Name.Trim())"

# ---------- Last restart (uptime) ----------
Write-Head "When did you last restart?"
$boot = $os.LastBootUpTime
$up   = (Get-Date) - $boot
$days = [math]::Round($up.TotalDays, 1)
Write-Info "Last restart: $($boot.ToString('ddd dd MMM, HH:mm'))  ($days days ago)"
if ($up.TotalDays -ge 7) {
    Write-Warn "It's been over a week. A full RESTART often fixes slowness on its own."
} elseif ($up.TotalDays -ge 3) {
    Write-Warn "A few days without a restart. Try Start > Power > Restart."
} else {
    Write-Good "Recently restarted - good."
}

# ---------- Disk space + type ----------
Write-Head "Hard drive - space and type"
$sysDrive = ($env:SystemDrive)  # usually C:
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
    $freeGB  = [math]::Round($_.FreeSpace/1GB, 1)
    $totalGB = [math]::Round($_.Size/1GB, 1)
    if ($totalGB -gt 0) {
        $pct = [math]::Round(($_.FreeSpace/$_.Size)*100, 0)
        $line = "Drive $($_.DeviceID)  $freeGB GB free of $totalGB GB  ($pct% free)"
        if ($_.DeviceID -eq $sysDrive -and $pct -lt 15) {
            Write-Warn "$line  <- getting full. Try to keep 10-15% free."
        } else {
            Write-Good $line
        }
    }
}

# Is the system drive an SSD or an old hard drive?
$physical = Get-PhysicalDisk | Select-Object MediaType, Size, FriendlyName
if ($physical) {
    foreach ($d in $physical) {
        $sz = [math]::Round($d.Size/1GB, 0)
        switch ($d.MediaType) {
            'SSD'          { Write-Good "Disk '$($d.FriendlyName)' ($sz GB) is an SSD - good and fast." }
            'HDD'          { Write-Warn "Disk '$($d.FriendlyName)' ($sz GB) is an old HARD DRIVE. Fitting an SSD is the #1 speed-up." }
            default        { Write-Info "Disk '$($d.FriendlyName)' ($sz GB) - type: $($d.MediaType)" }
        }
    }
} else {
    Write-Info "Could not read the disk type on this PC."
}

# ---------- Memory (RAM) ----------
Write-Head "Memory (RAM)"
$totalRamGB = [math]::Round($cs.TotalPhysicalMemory/1GB, 1)
$freeRamGB  = [math]::Round($os.FreePhysicalMemory/1MB, 1)
$usedPct    = [math]::Round((($os.TotalVisibleMemorySize - $os.FreePhysicalMemory)/$os.TotalVisibleMemorySize)*100, 0)
Write-Info "Total RAM: $totalRamGB GB   |   In use: about $usedPct%"
if ($totalRamGB -le 4) {
    Write-Warn "4GB or less is too little today. 8GB is the comfortable minimum."
} elseif ($usedPct -ge 85) {
    Write-Warn "Memory is nearly full. Close some programs, or consider more RAM."
} else {
    Write-Good "Plenty of memory for everyday use."
}

# ---------- Start-up programs ----------
Write-Head "Programs that start with Windows"
$runKeys = @(
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run',
    'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
)
$startup = foreach ($k in $runKeys) {
    $p = Get-ItemProperty -Path $k
    if ($p) { $p.PSObject.Properties | Where-Object { $_.Name -notlike 'PS*' } }
}
$count = ($startup | Measure-Object).Count
Write-Info "About $count program(s) load at start-up."
if ($count -ge 8) {
    Write-Warn "That's a lot - each one slows the start-up. See step 6 in the guide (Task Manager > Startup apps)."
} else {
    Write-Good "A reasonable number of start-up programs."
}
if ($startup) {
    Write-Info "They are:"
    $startup | ForEach-Object { Write-Info "   - $($_.Name)" }
}

# ---------- Busiest programs right now ----------
Write-Head "Busiest programs right now"
Write-Info "Top by MEMORY use:"
Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 | ForEach-Object {
    $mb = [math]::Round($_.WorkingSet64/1MB, 0)
    Write-Info ("   {0,-28} {1,6} MB" -f $_.ProcessName, $mb)
}

# ---------- Summary ----------
Write-Head "What to do next"
Write-Info "1. If you haven't restarted in a while - do that first."
Write-Info "2. If a drive is nearly full - clear space (Disk Cleanup / Storage Sense)."
Write-Info "3. If you have an old HARD DRIVE - an SSD is the biggest win."
Write-Info "4. If RAM is low or always full - consider adding more."
Write-Info "5. Trim the start-up programs you don't need."
Write-Host ""
Write-Host "  Full plain-English guide: https://github.com/Simonsk19-maker/pc-running-slow-fix" -ForegroundColor Cyan
Write-Host ""
Read-Host "Press Enter to close"
