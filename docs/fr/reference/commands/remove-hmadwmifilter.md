# Remove-HMADWmiFilter

Deletes WMI filters of the domain that no GPO uses.

_L'aide de la commande, telle que `Get-Help Remove-HMADWmiFilter -Full` la donne (en anglais)._

Alias : `Remove-PSGPOWmiFilter`

## Syntaxe

```powershell
Remove-HMADWmiFilter [-Name] <string[]> [[-Directory] <GPOToolsDirectory>] [[-Server] <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

As GPMC, a filter a GPO is linked to is not deleted: unlink it first (Set-HMADGpo -NoWmiFilter). The GPOs of the domain are checked in the directory, those this account cannot see included.

## Paramètres

### -Name

Names of the filters (* and ? make a pattern).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String[]` | Oui | 1 | Aucune | Non |

### -Directory

Directory of the domain (Get-HMADDirectory); the domain is read when not given.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDirectory` | Non | 2 | Aucune | Non |

### -Server

Domain controller to read the domain from, without -Directory.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | 3 | Aucune | Non |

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
Remove-HMADWmiFilter -Name 'Windows 7'
```

## Voir aussi

- [Toutes les commandes](../commands.md)
