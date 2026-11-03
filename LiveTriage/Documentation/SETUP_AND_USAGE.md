# Environment Setup and Usage

## Test environment

Development and testing are being done in an **authorized Windows 11 virtual machine** running in Oracle VirtualBox.

Initial VM configuration:

- RAM: 8 GB
- CPUs: 4 virtual CPUs
- Virtual disk: 80 GB, dynamically allocated VDI
- EFI: enabled
- Guest Additions: installed
- Clean Windows snapshot: saved

The team should record the current Windows build and PowerShell version in test notes. Windows feature availability and permissions can vary between versions and editions.

## Repository and working folders

The repository has been cloned inside the VM. The process collector currently resides at:

`LiveTriage\Scripts\Collect-Processes.ps1`

Its output goes to:

`LiveTriage\Output\processes.csv`

The `Output` directory is local evidence, not version-controlled source code.

## Run the collector

1. Launch the Windows 11 VM.
2. Open Windows PowerShell. For the current tests, run as administrator when appropriate for the authorized test environment.
3. Open the repository in File Explorer, navigate to `LiveTriage\Scripts`, type `powershell` in the Explorer address bar, and press Enter.
4. Execute:

   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Collect-Processes.ps1
   ```

5. Confirm the success message and check `LiveTriage\Output\processes.csv`.

## Inspect the CSV

```powershell
Import-Csv ..\Output\processes.csv | Select-Object -First 5 | Format-Table -AutoSize
(Import-Csv ..\Output\processes.csv).Count
```

Look for the fields `ComputerName`, `CollectionTime`, `ProcessName`, `ProcessID`, `ParentProcessID`, `ExecutablePath`, and `CreationDate`.

A blank `ExecutablePath` is not automatically malicious; some protected/system processes do not expose this field.

## Git workflow

1. In GitHub Desktop, click **Fetch origin** and pull if updates are available.
2. Make changes only inside the agreed project files; don't overwrite a teammate's work.
3. Check **Changes** carefully. Verify that no CSV evidence, logs, or secrets are included.
4. Commit with a descriptive message and **Push origin**.

Before the next work session, shut down the VM normally. Keep a snapshot of a known-good configuration, but avoid treating snapshots as substitutes for source control.
