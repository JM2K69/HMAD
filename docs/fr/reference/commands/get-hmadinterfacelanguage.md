# Get-HMADInterfaceLanguage

Gives the language of the interface of the consoles: en-US, or that of a translation of HMAD (fr-FR).

_L'aide de la commande, telle que `Get-Help Get-HMADInterfaceLanguage -Full` la donne (en anglais)._

Alias : `Get-PSGPOInterfaceLanguage`

## Syntaxe

```powershell
Get-HMADInterfaceLanguage [-ListAvailable] [<CommonParameters>]
```

## Description

A console shows its texts in the language it was given (-Language), by default the language of the session, when HMAD has a translation for it, in English otherwise. An add-on gives its texts in that language: the lines of ApprovalNote, the message of the error of BeforeChange or BeforeApproval, which the console shows.

Outside a console, the commands, their messages and their errors stay in English, as those of PowerShell: en-US, unless a console of this process set another language.

-ListAvailable gives the languages HMAD has: en-US, and one per translation.

## Paramètres

### -ListAvailable

Gives the languages HMAD has, instead of the one in use.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `SwitchParameter` | Non | Nommé | Aucune | Non |

## Exemples

### Exemple 1

```powershell
Get-HMADInterfaceLanguage
```

### Exemple 2

```powershell
# In a hook of an add-on: its text in the language of the console.
$Texts = @{ 'en-US' = 'The GPO is linked nowhere.'; 'fr-FR' = 'La GPO n''est liee nulle part.' }
$Text = $Texts[(Get-HMADInterfaceLanguage)]
if (-not $Text) { $Text = $Texts['en-US'] }
```

### Exemple 3

```powershell
Get-HMADInterfaceLanguage -ListAvailable
```

## Sorties

- `System.String`

## Voir aussi

- [Toutes les commandes](../commands.md)
