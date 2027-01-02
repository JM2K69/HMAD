# Remove-HMADDelegationRole

Deletes a role of the delegation of control of the domain.

_L'aide de la commande, telle que `Get-Help Remove-HMADDelegationRole -Full` la donne (en anglais)._

Alias : `Remove-PSGPODelegationRole`

## Syntaxe

```powershell
Remove-HMADDelegationRole [-Name] <string> [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Remove-HMADDelegationRole [-Name] <string> -Directory <GPOToolsDirectory> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The role is removed from the configuration of the domain (Delegation.Roles). The containers it was granted on keep their entries: take them back first with Revoke-HMADDelegation -Role, where Get-HMADRoleAssignment finds it.

Only the administrators of the domain write its configuration; its other settings are kept. A role OADUC left in the domain is deleted the same way: the others are copied in the configuration of HMAD, with its DHCP servers, and the one of OADUC, read no more, is left as it is. -WhatIf says what would be written.

## Paramètres

### -Name

The role, by its name.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Oui | 1 | Aucune | Oui |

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
Remove-HMADDelegationRole -Name 'Phone book' -WhatIf
```

## Voir aussi

- [Get-HMADDelegationRole](get-hmaddelegationrole.md)
- [Toutes les commandes](../commands.md)
