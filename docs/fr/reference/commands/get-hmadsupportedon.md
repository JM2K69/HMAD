# Get-HMADSupportedOn

The platforms the policies of the loaded administrative templates support.

_L'aide de la commande, telle que `Get-Help Get-HMADSupportedOn -Full` la donne (en anglais)._

Alias : `Get-PSGPOSupportedOn`

## Syntaxe

```powershell
Get-HMADSupportedOn [<CommonParameters>]
```

## Description

Each supportedOn definition of the ADMX files loaded (Initialize-HMADAdmx), with its text in the language of the ADML files ("At least Windows 10"...): what the Details tab of a policy shows, and what the policy editor filters on.

## Exemples

### Exemple 1

```powershell
Initialize-HMADAdmx -Path C:\Windows\PolicyDefinitions
Get-HMADSupportedOn | Where-Object DisplayName -Like '*Windows 11*'
```

## Sorties

- `GPOToolsSupportedOn`

## Voir aussi

- [Initialize-HMADAdmx](initialize-hmadadmx.md)
- [Toutes les commandes](../commands.md)
