# Remove-HMADDhcpLease

Deletes a lease of a scope: the server may give its address to another client.

_The help of the command, as `Get-Help Remove-HMADDhcpLease -Full` gives it._

Alias: `Remove-PSGPODhcpLease`

## Syntax

```powershell
Remove-HMADDhcpLease [-Lease] <GPOToolsDhcpLease> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The deletion is asked to the add-ons of the domain, then made on the server and written to the audit log. The client still uses the address until it asks the server again; a reservation stays (delete it with Remove-HMADDhcpReservation). Kea: lease4-del (hook lease_cmds). ISC dhcpd: the lease freed over OMAPI.

## Parameters

### -Lease

The lease (Get-HMADDhcpLease).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDhcpLease` | Yes | 1 | None | Yes |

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
$scope | Get-HMADDhcpLease -State Declined | Remove-HMADDhcpLease
```

## Related

- [Get-HMADDhcpLease](get-hmaddhcplease.md)
- [All the commands](../commands.md)
