
# Environment Setup and Usage

## Test Environment

Development and testing are being conducted in an **authorized Windows 11 virtual machine** running in Oracle VirtualBox.

### Virtual Machine Configuration

- RAM: 8 GB
- CPUs: 4 virtual CPUs
- Virtual disk: 80 GB, dynamically allocated VDI
- EFI: Enabled
- Guest Additions: Installed
- Clean Windows snapshot: Saved

The team should record the Windows build and PowerShell version in test notes. Artifact availability and permissions may vary between Windows versions.

## Repository and Working Folders

The repository is cloned inside the Windows 11 VM.

### Project Structure

    LiveTriage/
    ├── Scripts/
    │   ├── Collect-Processes.ps1
    │   ├── Collect-Network.ps1
    │   ├── Collect-ScheduledTasks.ps1
    │   ├── Collect-RecentFiles.ps1
    │   └── Get-Prefetch.ps1
    ├── Documentation/
    ├── Tests/
    ├── Output/
    └── README.md

The `Scripts` directory contains the PowerShell collection modules.

The `Output` directory stores locally generated CSV evidence and should remain excluded from GitHub.

## Running the Collectors

### Step 1: Open PowerShell

1. Launch the Windows 11 VM.
2. Open Windows PowerShell as Administrator.
3. Navigate to the repository's `LiveTriage/Scripts` directory.
4. Run the appropriate collection script.

### Step 2: Execute Individual Modules

**Module 1 - Running Processes**

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-Processes.ps1

**Module 2 - TCP Network Connections**

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-Network.ps1

**Module 3 - Scheduled Tasks**

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-ScheduledTasks.ps1

**Module 4 - Recently Modified Files**

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-RecentFiles.ps1

**Module 5 - Windows Prefetch**

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Get-Prefetch.ps1

Each collector runs independently and exports its results to a CSV file.

The execution-policy bypass applies only to the PowerShell process launched by these commands. It does not permanently change the system's execution policy.

## Output Files

The collectors generate the following files in `LiveTriage/Output/`:

| Module | Output File | Initial Records |
|---|---|---:|
| Running Processes | processes.csv | 163 |
| TCP Network Connections | network_connections.csv | 118 |
| Scheduled Tasks | scheduled_tasks.csv | 250 |
| Recently Modified Files | recent_files.csv | 37 |
| Windows Prefetch | prefetch.csv | 403 |
| **Total** | **5 CSV files** | **971** |

Record counts represent initial test results and may change between executions.

### Inspect CSV Results

From the `LiveTriage/Scripts` directory, use the following commands.

**View the first five process records:**

    Import-Csv ..\Output\processes.csv | Select-Object -First 5 | Format-Table -AutoSize

**Count process records:**

    (Import-Csv ..\Output\processes.csv).Count

**Count Prefetch records:**

    (Import-Csv ..\Output\prefetch.csv).Count

**View Prefetch metadata:**

    Import-Csv ..\Output\prefetch.csv | Select-Object -First 5 | Format-Table -AutoSize

Expected process fields include:

- ComputerName
- CollectionTime
- ProcessName
- ProcessID
- ParentProcessID
- ExecutablePath
- CreationDate

A blank `ExecutablePath` is not automatically malicious. Some protected or system processes do not expose this field.

### Prefetch Collection Details

The Prefetch collector examines:

    C:\Windows\Prefetch

It retrieves metadata from `.pf` files, including:

- Name
- Length
- CreationTime
- LastWriteTime
- FullName

The collector does not currently parse internal execution timestamps or execution counts.

Administrator privileges may be required to access the Prefetch directory.

## Troubleshooting

### PowerShell Script Execution Is Blocked

If PowerShell prevents script execution, run:

    Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

Then execute the collector again.

This adjustment applies only to the current PowerShell session.

### Access Denied

Some system artifacts require Administrator privileges.

Close PowerShell and reopen it using **Run as administrator**, then retry the script.

### Missing Output File

Verify that:

1. The script completed without errors.
2. The `LiveTriage/Output` directory exists.
3. The script is configured to export to the correct location.
4. The output file is not locked by another application.

## Git Workflow

1. Open GitHub Desktop.
2. Click **Fetch origin** and pull any available updates.
3. Make changes only inside agreed project files.
4. Review the **Changes** tab carefully.
5. Ensure that collected CSV evidence, logs, credentials, and other sensitive files are not included.
6. Commit changes using a descriptive commit message.
7. Click **Push origin** to upload the changes.

Generated forensic evidence should remain local unless explicitly authorized for controlled sharing.

## Ending a Work Session

1. Save all modified scripts and documentation.
2. Verify that the expected CSV files were generated.
3. Commit and push approved source changes to GitHub.
4. Shut down the Windows 11 VM normally.
5. Maintain a known-good VM snapshot when appropriate.

VM snapshots provide recovery points but should not replace Git version control.

## Current Development Status

**Last updated:** November 5, 2026

Five of six planned artifact collection modules have passed initial execution testing.

The next module is **Registry Run-key collection**, followed by collector integration, AI-assisted analysis, and comprehensive testing.
