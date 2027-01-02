# Remove-HMADReplicationConnection

Deletes a connection of a domain controller.

_The help of the command, as `Get-Help Remove-HMADReplicationConnection -Full` gives it._

Alias: `Remove-PSGPOReplicationConnection`

## Syntax

```powershell
Remove-HMADReplicationConnection [-Identity] <Object> [-ReplicatingServer <string>] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Remove-HMADReplicationConnection [-Identity] <Object> -Directory <GPOToolsDirectory> [-ReplicatingServer <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The connection is deleted: the domain controller no longer replicates from the other one by it. One the KCC made, it makes again when it needs it.

The change is asked first to the add-ons, then written to the audit log (RemoveReplicationConnection). -WhatIf says what would be done. It reaches the other domain controllers by the replication of the configuration partition. -Confirm is asked by default.

## Parameters

### -Identity

The connection: its name, its distinguished name, or one of Get-HMADReplicationConnection, piped.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `Object` | Yes | 1 | None | Yes |

### -ReplicatingServer

The domain controller of the connection, when its name is that of connections of other ones.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDirectory` | Yes | Named | None | No |

### -Server

Domain controller to read the forest from and write to: its DNS name. By default, the domain of the computer.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Credential

Account to write with, instead of the current identity (Kerberos).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `PSCredential` | No | Named | None | No |

### -UseSsl

LDAPS (port 636): the certificate of the server must be trusted by the system.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `SwitchParameter` | No | Named | None | No |

### -WhatIf

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `SwitchParameter` | No | Named | None | No |

### -Confirm

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `SwitchParameter` | No | Named | None | No |

## Examples

### Example 1

```powershell
Remove-HMADReplicationConnection -Identity 'From DC01 (by hand)' -ReplicatingServer DC02 -Confirm:$false
```

## Related

- [New-HMADReplicationConnection](new-hmadreplicationconnection.md)
- [All the commands](../commands.md)
