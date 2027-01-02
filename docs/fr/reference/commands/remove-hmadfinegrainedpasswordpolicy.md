# Remove-HMADFineGrainedPasswordPolicy

Deletes fine-grained password policies (PSO) of the domain.

_L'aide de la commande, telle que `Get-Help Remove-HMADFineGrainedPasswordPolicy -Full` la donne (en anglais)._

Alias : `Remove-PSGPOFineGrainedPasswordPolicy`

## Syntaxe

```powershell
Remove-HMADFineGrainedPasswordPolicy [-Name] <string[]> [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Remove-HMADFineGrainedPasswordPolicy [-Name] <string[]> -Directory <GPOToolsDirectory> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The users the PSO applied to get the next PSO that concerns them, or the password policy of the domain. As in the Active Directory Administrative Center, a PSO protected from accidental deletion is kept: clear its protection first (Set-HMADFineGrainedPasswordPolicy -ProtectedFromAccidentalDeletion $false). Asks to confirm.

The deletion is made on the domain controller the domain is read from, then written to the audit log (RemovePasswordPolicy); an add-on may refuse it.

## Paramètres

### -Name

Names of the PSOs (* and ? make a pattern).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String[]` | Oui | 1 | Aucune | Non |

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDirectory` | Oui | Nommé | Aucune | Non |

### -Server

Domain controller to read the domain from and write to: its DNS name. By default, the domain of the computer.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | Nommé | Aucune | Non |

### -Credential

Account to read the domain with, instead of the current identity (Kerberos).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `PSCredential` | Non | Nommé | Aucune | Non |

### -UseSsl

LDAPS (port 636): the certificate of the server must be trusted by the system.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `SwitchParameter` | Non | Nommé | Aucune | Non |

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
Remove-HMADFineGrainedPasswordPolicy -Name 'PSO - Old'
```

### Exemple 2

```powershell
Set-HMADFineGrainedPasswordPolicy -Name 'PSO - Old' -ProtectedFromAccidentalDeletion $false
Remove-HMADFineGrainedPasswordPolicy -Name 'PSO - Old' -Confirm:$false
```

## Voir aussi

- [Set-HMADFineGrainedPasswordPolicy](set-hmadfinegrainedpasswordpolicy.md)
- [Toutes les commandes](../commands.md)
