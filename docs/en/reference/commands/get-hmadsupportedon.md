# Get-HMADSupportedOn

The platforms the policies of the loaded administrative templates support.

_The help of the command, as `Get-Help Get-HMADSupportedOn -Full` gives it._

Alias: `Get-PSGPOSupportedOn`

## Syntax

```powershell
Get-HMADSupportedOn [<CommonParameters>]
```

## Description

Each supportedOn definition of the ADMX files loaded (Initialize-HMADAdmx), with its text in the language of the ADML files ("At least Windows 10"...): what the Details tab of a policy shows, and what the policy editor filters on.

## Examples

### Example 1

```powershell
Initialize-HMADAdmx -Path C:\Windows\PolicyDefinitions
Get-HMADSupportedOn | Where-Object DisplayName -Like '*Windows 11*'
```

## Outputs

- `GPOToolsSupportedOn`

## Related

- [Initialize-HMADAdmx](initialize-hmadadmx.md)
- [All the commands](../commands.md)
