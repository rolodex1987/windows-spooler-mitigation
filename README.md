# windows-spooler-mitigation
disabling spooler service on windows server (CVE-2021-1675 – PrintNightmare)
# Windows Print Spooler Security Mitigation

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Windows%20Server-blue?logo=windows" />
  <img src="https://img.shields.io/badge/Language-PowerShell-5391FE?logo=powershell" />
  <img src="https://img.shields.io/badge/CVE-2021--1675-red" />
  <img src="https://img.shields.io/badge/Status-Security%20Mitigation-success" />
</p>

## Overview

This PowerShell script helps mitigate the security risks associated with **CVE-2021-1675 (PrintNightmare)** by disabling the Windows Print Spooler service.

The script automatically checks the current service status, disables its startup configuration, stops the service if it is running, and verifies the final state.

It also generates an execution log for auditing and troubleshooting purposes.

## Features

- Checks the current Print Spooler service status.
- Detects whether the service is already stopped and disabled.
- Skips unnecessary operations if the service is already disabled.
- Changes the service startup type to `Disabled`.
- Stops the service if it is running.
- Verifies the final service state.
- Generates an execution log.
- Displays success or warning messages.

## Security Context

**CVE-2021-1675 – PrintNightmare**

This vulnerability affects the Windows Print Spooler service and can allow an attacker to execute code with elevated privileges under certain conditions.

Disabling the Print Spooler service on systems that do not require printing functionality reduces the attack surface.

**Important:** Disabling the service is a mitigation measure and does not replace installing Microsoft's security updates.

## Requirements

- Windows Server
- Windows PowerShell
- Administrator privileges
- Print Spooler service

## Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/windows-spooler-mitigation.git
```

Navigate to the project directory:

```powershell
cd windows-spooler-mitigation
```

## Usage

Run PowerShell as Administrator.

Temporarily allow script execution in the current PowerShell session:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
```

Execute the script:

```powershell
.\Disable-Spooler.ps1
```

## Execution Workflow

1. Check the current Spooler service status.
2. Determine whether the service is already stopped and disabled.
3. Disable automatic service startup.
4. Stop the Spooler service if it is running.
5. Verify the final service status.
6. Generate an execution log.

## Expected Output

Successful execution:

```text
Name      State    StartMode
----      -----    ---------
Spooler   Stopped  Disabled

SUCCESS: Spooler is STOPPED and DISABLED.
```

If the service is already disabled:

```text
Spooler service is already STOPPED and DISABLED.
```

## Logging

Execution logs are saved to:

```text
C:\Disable-spooler-log.txt
```

The script uses PowerShell `Start-Transcript` to record execution output.

## Verification

You can manually verify the service status using:

```powershell
Get-CimInstance Win32_Service -Filter "Name='Spooler'" |
Select-Object Name, State, StartMode
```

Expected result:

```text
Name      State    StartMode
----      -----    ---------
Spooler   Stopped  Disabled
```

## Disclaimer

This project is intended for system administration, security hardening, and defensive security purposes.

Disabling Print Spooler may affect printing functionality and applications that depend on the service.

Always test the script in a non-production environment before deploying it to production servers.

Disabling this service alone does not guarantee complete remediation of CVE-2021-1675. Apply the appropriate Microsoft security updates.

## License

MIT License

---

**Author:** Linux Systems Specialist  
**Project:** Windows Print Spooler Security Mitigation
