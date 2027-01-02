# Remove-HMADDhcpClass

Deletes a user or vendor class of a DHCP server of Windows.

_L'aide de la commande, telle que `Get-Help Remove-HMADDhcpClass -Full` la donne (en anglais)._

Alias : `Remove-PSGPODhcpClass`

## Syntaxe

```powershell
Remove-HMADDhcpClass [-Class] <GPOToolsDhcpClass> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

As "Define User Classes > Remove" of the DHCP console of Windows. A class the conditions of a policy name is refused: change the policy first. The deletion is asked to the add-ons of the domain, made on the server and written to the audit log.

## Paramètres

### -Class

The class (Get-HMADDhcpClass).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDhcpClass` | Oui | 1 | Aucune | Oui |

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
$server | Get-HMADDhcpClass -Name 'IP Phones' | Remove-HMADDhcpClass
```

## Voir aussi

- [Add-HMADDhcpClass](add-hmaddhcpclass.md)
- [Toutes les commandes](../commands.md)
