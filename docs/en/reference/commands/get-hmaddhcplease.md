# Get-HMADDhcpLease

The leases of a scope: the addresses a DHCP server gave, to which client, until when.

_The help of the command, as `Get-Help Get-HMADDhcpLease -Full` gives it._

Alias: `Get-PSGPODhcpLease`

## Syntax

```powershell
Get-HMADDhcpLease [-Scope] <GPOToolsDhcpScope> [-State <string[]>] [<CommonParameters>]
```

## Description

The leases read from the server, by their address: the MAC address and the host name of the client, the state (Active, Expired, Declined: a client found the address in use), when it ends; and the reservations no client holds yet (Reserved), as the DHCP console of Windows lists them. Kea: with its hook lease_cmds. ISC dhcpd: dhcpd.leases, the last record of an address.

## Parameters

### -Scope

The scope (Get-HMADDhcpScope).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDhcpScope` | Yes | 1 | None | Yes |

### -State

Only the leases in these states: Active, Expired, Declined, Reserved.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | Named | None | No |

## Examples

### Example 1

```powershell
Get-HMADDhcpServer -ComputerName dhcp1.contoso.com | Get-HMADDhcpScope | Get-HMADDhcpLease -State Active
```

## Outputs

- `GPOToolsDhcpLease`

## Related

- [Remove-HMADDhcpLease](remove-hmaddhcplease.md)
- [Add-HMADDhcpReservation](add-hmaddhcpreservation.md)
- [All the commands](../commands.md)
