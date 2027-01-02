# Remove-HMADReplicationConnection

Deletes a connection of a domain controller.

_L'aide de la commande, telle que `Get-Help Remove-HMADReplicationConnection -Full` la donne (en anglais)._

Alias : `Remove-PSGPOReplicationConnection`

## Syntaxe

```powershell
Remove-HMADReplicationConnection [-Identity] <Object> [-ReplicatingServer <string>] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Remove-HMADReplicationConnection [-Identity] <Object> -Directory <GPOToolsDirectory> [-ReplicatingServer <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The connection is deleted: the domain controller no longer replicates from the other one by it. One the KCC made, it makes again when it needs it.

The change is asked first to the add-ons, then written to the audit log (RemoveReplicationConnection). -WhatIf says what would be done. It reaches the other domain controllers by the replication of the configuration partition. -Confirm is asked by default.

## Paramètres

### -Identity

The connection: its name, its distinguished name, or one of Get-HMADReplicationConnection, piped.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `Object` | Oui | 1 | Aucune | Oui |

### -ReplicatingServer

The domain controller of the connection, when its name is that of connections of other ones.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | Nommé | Aucune | Non |

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDirectory` | Oui | Nommé | Aucune | Non |

### -Server

Domain controller to read the forest from and write to: its DNS name. By default, the domain of the computer.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | Nommé | Aucune | Non |

### -Credential

Account to write with, instead of the current identity (Kerberos).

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
Remove-HMADReplicationConnection -Identity 'From DC01 (by hand)' -ReplicatingServer DC02 -Confirm:$false
```

## Voir aussi

- [New-HMADReplicationConnection](new-hmadreplicationconnection.md)
- [Toutes les commandes](../commands.md)
