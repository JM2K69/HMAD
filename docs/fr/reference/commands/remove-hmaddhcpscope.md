# Remove-HMADDhcpScope

Deletes a scope of a DHCP server, with its reservations, leases and options.

_L'aide de la commande, telle que `Get-Help Remove-HMADDhcpScope -Full` la donne (en anglais)._

Alias : `Remove-PSGPODhcpScope`

## Syntaxe

```powershell
Remove-HMADDhcpScope [-Scope] <GPOToolsDhcpScope> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The deletion is asked to the add-ons of the domain, then made on the server and written to the audit log. Windows deletes the scope even when clients hold leases in it (they keep their address until it ends, then ask another server). Kea: the subnet is taken out of its configuration, written (config-write).

## Paramètres

### -Scope

The scope (Get-HMADDhcpScope).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDhcpScope` | Oui | 1 | Aucune | Oui |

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
Get-HMADDhcpServer -ComputerName dhcp1.contoso.com | Get-HMADDhcpScope 192.168.250.0 | Remove-HMADDhcpScope -WhatIf
```

## Voir aussi

- [New-HMADDhcpScope](new-hmaddhcpscope.md)
- [Toutes les commandes](../commands.md)
