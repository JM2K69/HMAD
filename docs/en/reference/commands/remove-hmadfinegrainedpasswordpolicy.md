# Remove-HMADFineGrainedPasswordPolicy

Deletes fine-grained password policies (PSO) of the domain.

_The help of the command, as `Get-Help Remove-HMADFineGrainedPasswordPolicy -Full` gives it._

Alias: `Remove-PSGPOFineGrainedPasswordPolicy`

## Syntax

```powershell
Remove-HMADFineGrainedPasswordPolicy [-Name] <string[]> [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Remove-HMADFineGrainedPasswordPolicy [-Name] <string[]> -Directory <GPOToolsDirectory> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The users the PSO applied to get the next PSO that concerns them, or the password policy of the domain. As in the Active Directory Administrative Center, a PSO protected from accidental deletion is kept: clear its protection first (Set-HMADFineGrainedPasswordPolicy -ProtectedFromAccidentalDeletion $false). Asks to confirm.

The deletion is made on the domain controller the domain is read from, then written to the audit log (RemovePasswordPolicy); an add-on may refuse it.

## Parameters

### -Name

Names of the PSOs (* and ? make a pattern).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | Yes | 1 | None | No |

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDirectory` | Yes | Named | None | No |

### -Server

Domain controller to read the domain from and write to: its DNS name. By default, the domain of the computer.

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
Remove-HMADFineGrainedPasswordPolicy -Name 'PSO - Old'
```

### Example 2

```powershell
Set-HMADFineGrainedPasswordPolicy -Name 'PSO - Old' -ProtectedFromAccidentalDeletion $false
Remove-HMADFineGrainedPasswordPolicy -Name 'PSO - Old' -Confirm:$false
```

## Related

- [Set-HMADFineGrainedPasswordPolicy](set-hmadfinegrainedpasswordpolicy.md)
- [All the commands](../commands.md)
