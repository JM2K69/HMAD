# Get-HMADStarterGpo

Gets the Starter GPOs of the domain, as GPMC lists them under Starter GPOs.

_The help of the command, as `Get-Help Get-HMADStarterGpo -Full` gives it._

Alias: `Get-PSGPOStarterGpo`

## Syntax

```powershell
Get-HMADStarterGpo [[-Name] <string>] [-Directory <GPOToolsDirectory>] [-Server <string>] [<CommonParameters>]
```

## Description

A Starter GPO is a set of Administrative Templates a new GPO starts from (New-HMADGpo -StarterGpo, New GPO > Source Starter GPO in GPMC). GPMC keeps each in a folder of SYSVOL\<domain>\StarterGPOs: no object in the directory. The System Starter GPOs are those of Microsoft, which GPMC adds with the folder; the Custom ones are those of the domain. A folder whose StarterGPO.tmplx cannot be read is returned with its Problem.

## Parameters

### -Name

Display name of the Starter GPOs, or a pattern with * and ?; all of them when not given.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | 1 | None | No |

### -Directory

Directory of the domain (Get-HMADDirectory); the domain is read when not given.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDirectory` | No | Named | None | No |

### -Server

Domain controller to read the domain from, without -Directory.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

## Examples

### Example 1

```powershell
Get-HMADStarterGpo
```

### Example 2

```powershell
Get-HMADStarterGpo -Name 'Workstations*' | Select-Object DisplayName, Type, Description
```

## Outputs

- `PSGPOTools.StarterGpo`

## Related

- [New-HMADStarterGpo](new-hmadstartergpo.md)
- [New-HMADGpo](new-hmadgpo.md)
- [All the commands](../commands.md)
