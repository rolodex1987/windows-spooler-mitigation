
###################################
# Disable Windows Spooler Service
# CVE-2021-1675 Mitigation
###################################

$LogFile = "C:\Disable-spooler-log.txt"

Start-Transcript -Path $LogFile -Append

# Step 1: Check current service status

$Service = Get-CimInstance Win32_Service -Filter "Name='Spooler'"

Write-Host "`nCurrent Spooler Status:" -ForegroundColor Cyan

$Service | Select-Object Name, State, StartMode | Format-Table -AutoSize

# Step 2: Check if service is already disabled

if ($Service.State -eq "Stopped" -and $Service.StartMode -eq "Disabled")
{
    Write-Host "Spooler service is already STOPPED and DISABLED." -ForegroundColor Green

    Stop-Transcript
    exit
}

# Step 3: Disable Service startup

Write-Host "`nDisabling Spooler Startup..." -ForegroundColor Yellow

sc.exe config Spooler start= disabled

# Step 4: Stop service if running

if ($Service.State -ne "Stopped")
{
    Write-Host "`nStopping Spooler Service..." -ForegroundColor Yellow

    sc.exe stop Spooler
}

# Step 5: Verify final status

Start-Sleep -Seconds 2

$Service = Get-CimInstance Win32_Service -Filter "Name='Spooler'"

Write-Host "`nFinal Spooler Service Status:" -ForegroundColor Cyan

$Service | Select-Object Name, State, StartMode | Format-Table -AutoSize

# Step 6: Final result

if ($Service.State -eq "Stopped" -and $Service.StartMode -eq "Disabled")
{
    Write-Host "SUCCESS: Spooler is STOPPED and DISABLED." -ForegroundColor Green
}
else
{
    Write-Host "WARNING: Spooler is NOT fully disabled." -ForegroundColor Red
}

Stop-Transcript
