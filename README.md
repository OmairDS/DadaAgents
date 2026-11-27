# DadaAgents

Type `DadaAgents` in PowerShell, pick an agent, pick a task. Every task is a Python script and runs on the folder you are currently in.

## Agents and tasks

| Agent | Task | What it does |
|---|---|---|
| **Mjeed** | Create 50 Excel files | Makes `Excel_01.xlsx` to `Excel_50.xlsx`, each holding the numbers 1-100 |
| **Mjeed** | Combine Excel files | Merges every `.xlsx` in the folder into `MasterWorkbook.xlsx`, one tab per file |
| **Yahia** | Create 26 letter files | Makes `A.txt` to `Z.txt`, each holding its own letter |
| **Yahia** | Combine letter files | Merges them into `AllLetters.txt`, one letter per line |
| **Koko** | Folder inventory | Lists the folder's files (name, type, size, date) into `FolderInventory.csv` |
| **Koko** | Find duplicate files | Writes `DuplicatesReport.txt` for files with identical content (report only, nothing is deleted) |

## Requirements

- Windows with PowerShell
- [Python 3](https://www.python.org/downloads/) (tick **Add Python to PATH** during install)

## Install

```powershell
git clone https://github.com/OmairDS/DadaAgents.git
cd DadaAgents
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\Setup.ps1
```

`Setup.ps1` copies the files to `C:\Dada123`, installs `openpyxl`, and adds the `DadaAgents` command to your PowerShell profile. Close and reopen PowerShell afterwards. You can delete the cloned folder once setup finishes.

## Use

```powershell
cd C:\path\to\any\folder
DadaAgents
```

Press a number to choose an agent, then a number to run a task. Press Enter to go back or exit.

## Add your own agent or task

1. Put a new Python script in `agents\<agent-name>\`. It receives the working folder as its first argument.
2. Add an entry to `agents.json` (agent name, task name, description, script path).

The menu picks it up automatically. No PowerShell changes needed.

## Update

Pull the latest changes and run `.\Setup.ps1` again.

## Files

```
Setup.ps1      one-time installer
Agents.ps1     the menu
agents.json    agents, tasks and descriptions
agents\        the Python scripts, one folder per agent
```
