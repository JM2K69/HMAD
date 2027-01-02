# Remove-HMADDhcpPolicy

Deletes a policy of a DHCP server or of a scope, with its options.

_The help of the command, as `Get-Help Remove-HMADDhcpPolicy -Full` gives it._

Alias: `Remove-PSGPODhcpPolicy`

## Syntax

```powershell
Remove-HMADDhcpPolicy [-Policy] <GPOToolsDhcpPolicy> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

As "Delete" on a policy in the DHCP console of Windows: its options go with it, its ranges are given to every client again, the ranks of the policies after it close up. The deletion is asked to the add-ons of the domain, made on the server and written to the audit log.

## Parameters

### -Policy

The policy (Get-HMADDhcpPolicy).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDhcpPolicy` | Yes | 1 | None | Yes |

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
$scope | Get-HMADDhcpPolicy -Name Phones | Remove-HMADDhcpPolicy
```

## Related

- [New-HMADDhcpPolicy](new-hmaddhcppolicy.md)
- [All the commands](../commands.md)
