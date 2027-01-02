# Get-HMADCategory

The categories of the administrative templates loaded by Initialize-HMADAdmx.

_L'aide de la commande, telle que `Get-Help Get-HMADCategory -Full` la donne (en anglais)._

Alias : `Get-PSGPOCategory`

## Syntaxe

```powershell
Get-HMADCategory [<CommonParameters>]
```

## Description

Each category of the ADMX files loaded (Initialize-HMADAdmx), with its name in the language of the ADML files and its parent category: the tree of Administrative Templates in the policy editor.

## Exemples

### Exemple 1

```powershell
Initialize-HMADAdmx -Path C:\Windows\PolicyDefinitions
Get-HMADCategory | Where-Object DisplayName -Like '*Windows Update*'
```

## Sorties

- `GPOToolsCategory`

## Voir aussi

- [Initialize-HMADAdmx](initialize-hmadadmx.md)
- [Toutes les commandes](../commands.md)
