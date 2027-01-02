# Set-HMADDelegationRole

Changes a role of the delegation of control of the domain: its name, its description, its tasks, its permissions.

_L'aide de la commande, telle que `Get-Help Set-HMADDelegationRole -Full` la donne (en anglais)._

Alias : `Set-PSGPODelegationRole`

## Syntaxe

```powershell
Set-HMADDelegationRole [-Name] <string> [-NewName <string>] [-Description <string>] [-Task <string[]>] [-Permission <hashtable[]>] [-PassThru] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Set-HMADDelegationRole [-Name] <string> -Directory <GPOToolsDirectory> [-NewName <string>] [-Description <string>] [-Task <string[]>] [-Permission <hashtable[]>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The role is changed in the configuration of the domain (Delegation.Roles), only what is given: -Task and -Permission replace those it has. The containers it was granted on keep their entries: Get-HMADRoleAssignment says where it is now partial, Grant-HMADDelegation -Role gives it again as it is.

Only the administrators of the domain write its configuration; its other settings are kept. A role OADUC left in the domain is changed the same way: the first change copies its roles and its DHCP servers in the configuration of HMAD. -WhatIf says what would be written.

## Paramètres

### -Name

The role, by its name.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Oui | 1 | Aucune | Oui |

### -NewName

Its new name.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | Nommé | Aucune | Non |

### -Description

What the role is for.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | Nommé | Aucune | Non |

### -Task

Its tasks, as Get-HMADDelegationTask names them.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String[]` | Non | Nommé | Aucune | Non |

### -Permission

Its own permissions, as New-HMADDelegationRole takes them.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `Hashtable[]` | Non | Nommé | Aucune | Non |

### -PassThru

Gives the role once written.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `SwitchParameter` | Non | Nommé | Aucune | Non |

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDirectory` | Oui | Nommé | Aucune | Non |

### -Server

Domain controller to read the domain from: its DNS name. By default, the domain of the computer.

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
Set-HMADDelegationRole -Name 'Helpdesk' -Task ResetUserPasswords, UnlockUsers, ReadLapsPasswords, ExpireLapsPasswords
```

## Sorties

- `GPOToolsDelegationRole`

## Voir aussi

- [Get-HMADDelegationRole](get-hmaddelegationrole.md)
- [Toutes les commandes](../commands.md)
