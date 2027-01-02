# Remove-HMADDhcpClass

Deletes a user or vendor class of a DHCP server of Windows.

_The help of the command, as `Get-Help Remove-HMADDhcpClass -Full` gives it._

Alias: `Remove-PSGPODhcpClass`

## Syntax

```powershell
Remove-HMADDhcpClass [-Class] <GPOToolsDhcpClass> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

As "Define User Classes > Remove" of the DHCP console of Windows. A class the conditions of a policy name is refused: change the policy first. The deletion is asked to the add-ons of the domain, made on the server and written to the audit log.

## Parameters

### -Class

The class (Get-HMADDhcpClass).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDhcpClass` | Yes | 1 | None | Yes |

### -WhatIf

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `SwitchParameter` | No | Named | None | No |

### -Confirm

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `SwitchParameter` | No | Named | None | No |

## Examples

### Example 1

```powershell
$server | Get-HMADDhcpClass -Name 'IP Phones' | Remove-HMADDhcpClass
```

## Related

- [Add-HMADDhcpClass](add-hmaddhcpclass.md)
- [All the commands](../commands.md)
