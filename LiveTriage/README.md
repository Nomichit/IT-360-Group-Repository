# 

# \# IT 360 - Windows Live Triage Tool

# 

# \## Project Overview

# 

# This project involves developing a PowerShell-based live triage tool for Windows systems. The tool collects security-related artifacts and exports them into structured CSV files for analysis.

# 

# Once artifact collection is complete, we plan to integrate AI to help identify potentially suspicious activity and recommend additional investigative steps.

# 

# The goal is to create a simple tool that can assist with the initial stages of a cybersecurity investigation.

# 

# \*\*Course:\*\* IT 360  

# \*\*Project Deadline:\*\* December 4, 2026  

# \*\*Platform:\*\* Windows 10/11  

# \*\*Programming Language:\*\* PowerShell  

# \*\*Status:\*\* In Development

# 

# \## Project Objectives

# 

# The completed tool will:

# 

# 1\. Collect running processes.

# 2\. Collect active network connections.

# 3\. Collect scheduled tasks.

# 4\. Identify recently modified files.

# 5\. Collect Windows Prefetch information.

# 6\. Collect Registry Run keys.

# 7\. Export collected artifacts into structured CSV files.

# 8\. Generate an AI-assisted summary of suspicious findings.

# 

# \## Current Progress

# 

# | Component | Status |

# |---|---|

# | Windows 11 testing VM | Complete |

# | GitHub repository setup | In progress |

# | Running process collector | Working |

# | Network connection collector | Working |

# | Scheduled task collector | Working |

# | Recently modified files | Not started |

# | Windows Prefetch | Not started |

# | Registry Run keys | Not started |

# | AI analysis | Not started |

# | Integration testing | Not started |

# | Final documentation | In progress |

# 

# \### Initial Testing Results

# 

# The following modules have been successfully executed in our Windows 11 virtual machine:

# 

# \- \*\*Running Processes:\*\* 163 processes collected.

# \- \*\*Network Connections:\*\* 118 TCP entries collected.

# \- \*\*Scheduled Tasks:\*\* 250 scheduled tasks collected.

# 

# All three scripts completed without reporting errors. Additional testing is needed to verify data accuracy and ensure compatibility across Windows versions.

# 

# \## Repository Structure

# 

# ```text

# IT-360-Group-Repository/

# ├── .gitignore

# └── LiveTriage/

# &#x20;   ├── README.md

# &#x20;   ├── Scripts/

# &#x20;   │   ├── Collect-Processes.ps1

# &#x20;   │   ├── Collect-Network.ps1

# &#x20;   │   └── Collect-ScheduledTasks.ps1

# &#x20;   ├── Documentation/

# &#x20;   │   ├── PROJECT\_STATUS.md

# &#x20;   │   ├── SETUP\_AND\_USAGE.md

# &#x20;   │   └── TEST\_PLAN.md

# &#x20;   ├── Tests/

# &#x20;   └── Output/ (excluded from Git)

# ```

# 

# The Scripts folder contains the PowerShell collection modules.

# 

# The Documentation folder contains project progress, setup instructions, and testing procedures.

# 

# The Tests folder will contain additional validation scripts and testing resources.

# 

# The Output folder stores generated CSV files locally and is excluded from GitHub to protect collected system information.

# 

# \## System Requirements

# 

# \- Windows 10 or Windows 11

# \- Windows PowerShell 5.1 or later

# \- Administrator privileges recommended

# \- Sufficient storage for collected artifacts

# \- An authorized Windows system for testing

# 

# Our primary development environment is a Windows 11 virtual machine running in Oracle VirtualBox.

# 

# \## Running the Tool

# 

# \### Step 1 - Open PowerShell

# 

# Open Windows PowerShell as Administrator.

# 

# \### Step 2 - Navigate to the Scripts Folder

# 

# Navigate to the repository's LiveTriage/Scripts directory.

# 

# \### Step 3 - Run the Collection Modules

# 

# \*\*Collect running processes:\*\*

# 

# &#x20;   powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\\Collect-Processes.ps1

# 

# \*\*Collect network connections:\*\*

# 

# &#x20;   powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\\Collect-Network.ps1

# 

# \*\*Collect scheduled tasks:\*\*

# 

# &#x20;   powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\\Collect-ScheduledTasks.ps1

# 

# \### Step 4 - Review Results

# 

# The scripts generate CSV files in the LiveTriage/Output folder.

# 

# Current output files include:

# 

# \- processes.csv

# \- network\_connections.csv

# \- scheduled\_tasks.csv

# 

# These files can be opened in Excel or imported into other analysis tools.

# 

# \## Planned AI Integration

# 

# After completing the artifact collection modules, the project will incorporate AI-assisted analysis.

# 

# The AI component will review structured data and attempt to identify potentially suspicious activity, such as:

# 

# \- Unusual running processes

# \- Unexpected network connections

# \- Suspicious scheduled tasks

# \- Recently modified files requiring investigation

# \- Potential persistence mechanisms

# 

# The final AI-generated report will summarize findings and recommend additional investigative steps.

# 

# AI findings will be treated as investigative guidance rather than confirmed evidence of malicious activity.

# 

# \## Security Considerations

# 

# This tool is intended for authorized security investigations and educational use.

# 

# \- Only collect artifacts from systems with proper authorization.

# \- Do not upload collected forensic evidence to GitHub.

# \- Protect sensitive information and system identifiers.

# \- Do not include credentials or API keys in source code.

# \- Review and minimize data before submitting it to an AI service.

# \- Validate suspicious findings before drawing conclusions.

# \- Test changes in a controlled environment.

# 

# \## Project Timeline

# 

# | Milestone | Target Date |

# |---|---|

# | Project planning | September 6 |

# | Artifact research | September 13 |

# | Basic PowerShell collector | September 27 |

# | Expanded artifact collection | October 11 |

# | Structured CSV output | October 18 |

# | AI integration | November 1 |

# | Integration testing | November 15 |

# | Security and error testing | November 22 |

# | Documentation | November 29 |

# | Final presentation | December 4 |

# 

# These are the original planned milestones. Development is currently behind the original schedule.

# 

# \## Next Steps

# 

# 1\. Complete the recently modified files collector.

# 2\. Implement Windows Prefetch collection.

# 3\. Implement Registry Run key collection.

# 4\. Integrate the collection modules.

# 5\. Implement AI-assisted analysis.

# 6\. Perform integration and security testing.

# 7\. Complete documentation and final demonstration.

# 

# \## Project Status

# 

# \*\*Active Development\*\*

# 

# Three of the six planned artifact collection modules have passed initial execution tests.

# 

# The next development priority is completing the remaining artifact collectors and preparing the data for AI analysis.



