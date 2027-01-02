# Remove-HMADDhcpReservation

Deletes a reservation of a scope: its address is given to any client again.

_L'aide de la commande, telle que `Get-Help Remove-HMADDhcpReservation -Full` la donne (en anglais)._

Alias : `Remove-PSGPODhcpReservation`

## Syntaxe

```powershell
Remove-HMADDhcpReservation [-Reservation] <GPOToolsDhcpReservation> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The deletion is asked to the add-ons of the domain, then made on the server and written to the audit log. The client keeps its lease until it ends. ISC dhcpd: its host is deleted over OMAPI, a host of dhcpd.conf too until dhcpd starts again (the file is not written).

## Paramètres

### -Reservation

The reservation (Get-HMADDhcpReservation).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDhcpReservation` | Oui | 1 | Aucune | Oui |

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
$scope | Get-HMADDhcpReservation 192.168.250.110 | Remove-HMADDhcpReservation
```

## Voir aussi

- [Add-HMADDhcpReservation](add-hmaddhcpreservation.md)
- [Toutes les commandes](../commands.md)
