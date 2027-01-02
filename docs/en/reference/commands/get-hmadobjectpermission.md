# Get-HMADObjectPermission

The permission entries of objects of the directory, in words: who may do what on them.

_The help of the command, as `Get-Help Get-HMADObjectPermission -Full` gives it._

Alias: `Get-PSGPOObjectPermission`

## Syntax

```powershell
Get-HMADObjectPermission [-Identity] <string> [-Principal <string[]>] [-Explicit] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [<CommonParameters>]
Get-HMADObjectPermission [-Identity] <string> -Directory <GPOToolsDirectory> [-Principal <string[]>] [-Explicit] [<CommonParameters>]
```

## Description

The entries of the DACL of each object, as Get-HMADObjectSecurity gives them in its Permissions: the account, Allow or Deny, the access in words, what it applies to, and for an inherited entry the container it comes from. -Principal keeps those of an account, -Explicit those set on the object itself (not inherited).

## Parameters

### -Identity

The objects or containers: their distinguished name, account name or name; the objects of Get-HMADObject and Find-HMADObject, piped.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | Yes | 1 | None | Yes |

### -Principal

Only the entries of these accounts: their name as the entries give it (CORP\Helpdesk, with wildcards), their account name (Helpdesk) or their SID.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | Named | None | No |

### -Explicit

Only the entries set on the object itself, not those it inherits.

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

## Examples

### Example 1

```powershell
Get-HMADObjectPermission -Identity 'OU=Users,OU=Paris,OU=Sites,DC=corp,DC=contoso,DC=com' -Explicit
```

### Example 2

```powershell
Get-HMADObject -Container 'OU=Sites,DC=corp,DC=contoso,DC=com' -Type OrganizationalUnit |
    Get-HMADObjectPermission -Principal 'GG-Helpdesk' | Format-Table Access, AppliesTo
```

## Outputs

- `GPOToolsPermission`

## Related

- [Get-HMADObjectSecurity](get-hmadobjectsecurity.md)
- [All the commands](../commands.md)
