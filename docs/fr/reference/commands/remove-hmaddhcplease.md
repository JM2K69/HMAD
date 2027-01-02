# Remove-HMADDhcpLease

Deletes a lease of a scope: the server may give its address to another client.

_L'aide de la commande, telle que `Get-Help Remove-HMADDhcpLease -Full` la donne (en anglais)._

Alias : `Remove-PSGPODhcpLease`

## Syntaxe

```powershell
Remove-HMADDhcpLease [-Lease] <GPOToolsDhcpLease> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The deletion is asked to the add-ons of the domain, then made on the server and written to the audit log. The client still uses the address until it asks the server again; a reservation stays (delete it with Remove-HMADDhcpReservation). Kea: lease4-del (hook lease_cmds). ISC dhcpd: the lease freed over OMAPI.

## Paramètres

### -Lease

The lease (Get-HMADDhcpLease).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDhcpLease` | Oui | 1 | Aucune | Oui |

### -WhatIf

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `SwitchParameter` | Non | Nommé | Aucune | Non |

### -Confirm

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `SwitchParameter` | Non | Nommé | Aucune | Non |

## Exemples

### Exemple 1

```powershell
$scope | Get-HMADDhcpLease -State Declined | Remove-HMADDhcpLease
```

## Voir aussi

- [Get-HMADDhcpLease](get-hmaddhcplease.md)
- [Toutes les commandes](../commands.md)
