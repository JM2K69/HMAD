# Remove-HMADDelegationRole

Deletes a role of the delegation of control of the domain.

_The help of the command, as `Get-Help Remove-HMADDelegationRole -Full` gives it._

Alias: `Remove-PSGPODelegationRole`

## Syntax

```powershell
Remove-HMADDelegationRole [-Name] <string> [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Remove-HMADDelegationRole [-Name] <string> -Directory <GPOToolsDirectory> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The role is removed from the configuration of the domain (Delegation.Roles). The containers it was granted on keep their entries: take them back first with Revoke-HMADDelegation -Role, where Get-HMADRoleAssignment finds it.

Only the administrators of the domain write its configuration; its other settings are kept. A role OADUC left in the domain is deleted the same way: the others are copied in the configuration of HMAD, with its DHCP servers, and the one of OADUC, read no more, is left as it is. -WhatIf says what would be written.

## Parameters

### -Name

The role, by its name.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | Yes | 1 | None | Yes |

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
Remove-HMADDelegationRole -Name 'Phone book' -WhatIf
```

## Related

- [Get-HMADDelegationRole](get-hmaddelegationrole.md)
- [All the commands](../commands.md)
