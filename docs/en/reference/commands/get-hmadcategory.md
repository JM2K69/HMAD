# Get-HMADCategory

The categories of the administrative templates loaded by Initialize-HMADAdmx.

_The help of the command, as `Get-Help Get-HMADCategory -Full` gives it._

Alias: `Get-PSGPOCategory`

## Syntax

```powershell
Get-HMADCategory [<CommonParameters>]
```

## Description

Each category of the ADMX files loaded (Initialize-HMADAdmx), with its name in the language of the ADML files and its parent category: the tree of Administrative Templates in the policy editor.

## Examples

### Example 1

```powershell
Initialize-HMADAdmx -Path C:\Windows\PolicyDefinitions
Get-HMADCategory | Where-Object DisplayName -Like '*Windows Update*'
```

## Outputs

- `GPOToolsCategory`

## Related

- [Initialize-HMADAdmx](initialize-hmadadmx.md)
- [All the commands](../commands.md)
