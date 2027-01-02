# Get-HMADWmiFilterPermission

The delegation of the WMI filters, as the Delegation tabs of GPMC show it.

_L'aide de la commande, telle que `Get-Help Get-HMADWmiFilterPermission -Full` la donne (en anglais)._

Alias : `Get-PSGPOWmiFilterPermission`

## Syntaxe

```powershell
Get-HMADWmiFilterPermission [[-Name] <string[]>] [[-Directory] <GPOToolsDirectory>] [[-Server] <string>] [<CommonParameters>]
```

## Description

Without -Name, the Delegation tab of WMI Filters: who creates WMI filters in the domain, WmiCreate (Creator owner: creates filters, changes those it created) or WmiFullControl (creates filters, changes all of them). With -Name, the Delegation tab of each filter: who changes it, WmiEdit or WmiFullControl. WmiCustom: other rights, or a deny. The accounts that only read are not listed, as in GPMC.

## Paramètres

### -Name

Names of the WMI filters (* and ? make a pattern); the WMI Filters container without it.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String[]` | Non | 1 | Aucune | Non |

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

## Exemples

### Exemple 1

```powershell
Get-HMADWmiFilterPermission
```

### Exemple 2

```powershell
Get-HMADWmiFilterPermission -Name 'Workstations' | Format-Table Trustee, Permission, Inherited
```

## Sorties

- `PSGPOTools.WmiFilterPermission`

## Voir aussi

- [Set-HMADWmiFilterPermission](set-hmadwmifilterpermission.md)
- [Toutes les commandes](../commands.md)
