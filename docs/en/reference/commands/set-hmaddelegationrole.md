# Set-HMADDelegationRole

Changes a role of the delegation of control of the domain: its name, its description, its tasks, its permissions.

_The help of the command, as `Get-Help Set-HMADDelegationRole -Full` gives it._

Alias: `Set-PSGPODelegationRole`

## Syntax

```powershell
Set-HMADDelegationRole [-Name] <string> [-NewName <string>] [-Description <string>] [-Task <string[]>] [-Permission <hashtable[]>] [-PassThru] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Set-HMADDelegationRole [-Name] <string> -Directory <GPOToolsDirectory> [-NewName <string>] [-Description <string>] [-Task <string[]>] [-Permission <hashtable[]>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The role is changed in the configuration of the domain (Delegation.Roles), only what is given: -Task and -Permission replace those it has. The containers it was granted on keep their entries: Get-HMADRoleAssignment says where it is now partial, Grant-HMADDelegation -Role gives it again as it is.

Only the administrators of the domain write its configuration; its other settings are kept. A role OADUC left in the domain is changed the same way: the first change copies its roles and its DHCP servers in the configuration of HMAD. -WhatIf says what would be written.

## Parameters

### -Name

The role, by its name.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | Yes | 1 | None | Yes |

### -NewName

Its new name.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Description

What the role is for.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Task

Its tasks, as Get-HMADDelegationTask names them.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | Named | None | No |

### -Permission

Its own permissions, as New-HMADDelegationRole takes them.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `Hashtable[]` | No | Named | None | No |

### -PassThru

Gives the role once written.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `SwitchParameter` | No | Named | None | No |

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDirectory` | Yes | Named | None | No |

### -Server

Domain controller to read the domain from: its DNS name. By default, the domain of the computer.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Credential

Account to read the domain with, instead of the current identity (Kerberos).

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
Set-HMADDelegationRole -Name 'Helpdesk' -Task ResetUserPasswords, UnlockUsers, ReadLapsPasswords, ExpireLapsPasswords
```

## Outputs

- `GPOToolsDelegationRole`

## Related

- [Get-HMADDelegationRole](get-hmaddelegationrole.md)
- [All the commands](../commands.md)
