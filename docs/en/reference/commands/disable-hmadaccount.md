# Disable-HMADAccount

Disables an account, as Disable Account of Active Directory Users and Computers.

_The help of the command, as `Get-Help Disable-HMADAccount -Full` gives it._

Alias: `Disable-PSGPOAccount`

## Syntax

```powershell
Disable-HMADAccount [-Identity] <string> [-PassThru] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Disable-HMADAccount [-Identity] <string> -Directory <GPOToolsDirectory> [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

Sets ACCOUNTDISABLE in the userAccountControl of a user or a computer: it can no longer log on. Written to the domain controller the domain is read from, then to the audit log; an add-on may refuse it (BeforeChange). An account already disabled is left as it is.

## Parameters

### -Identity

The account: distinguished name, account name (DOMAIN\name too), user principal name or name; or an object of Get-HMADObject or Find-HMADObject, piped.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | Yes | 1 | None | Yes |

### -PassThru

Gives the account changed.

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
Disable-HMADAccount -Identity amartin
```

### Example 2

```powershell
# The accounts of a container that never logged on
Get-HMADObject -Directory $domain -Container "OU=Staging,$($domain.Domain.DistinguishedName)" -Type User |
    Where-Object { -not $_.LastLogon } | Disable-HMADAccount -Directory $domain -WhatIf
```

## Outputs

- `GPOToolsUser
GPOToolsComputer`

## Related

- [Enable-HMADAccount](enable-hmadaccount.md)
- [All the commands](../commands.md)
