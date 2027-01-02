# Get-HMADDhcpLease

The leases of a scope: the addresses a DHCP server gave, to which client, until when.

_L'aide de la commande, telle que `Get-Help Get-HMADDhcpLease -Full` la donne (en anglais)._

Alias : `Get-PSGPODhcpLease`

## Syntaxe

```powershell
Get-HMADDhcpLease [-Scope] <GPOToolsDhcpScope> [-State <string[]>] [<CommonParameters>]
```

## Description

The leases read from the server, by their address: the MAC address and the host name of the client, the state (Active, Expired, Declined: a client found the address in use), when it ends; and the reservations no client holds yet (Reserved), as the DHCP console of Windows lists them. Kea: with its hook lease_cmds. ISC dhcpd: dhcpd.leases, the last record of an address.

## Paramètres

### -Scope

The scope (Get-HMADDhcpScope).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDhcpScope` | Oui | 1 | Aucune | Oui |

### -State

Only the leases in these states: Active, Expired, Declined, Reserved.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String[]` | Non | Nommé | Aucune | Non |

## Exemples

### Exemple 1

```powershell
Get-HMADDhcpServer -ComputerName dhcp1.contoso.com | Get-HMADDhcpScope | Get-HMADDhcpLease -State Active
```

## Sorties

- `GPOToolsDhcpLease`

## Voir aussi

- [Remove-HMADDhcpLease](remove-hmaddhcplease.md)
- [Add-HMADDhcpReservation](add-hmaddhcpreservation.md)
- [Toutes les commandes](../commands.md)
