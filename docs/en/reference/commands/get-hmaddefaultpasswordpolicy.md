# Get-HMADDefaultPasswordPolicy

The password policy of the domain: what applies to the accounts no PSO applies to.

_The help of the command, as `Get-Help Get-HMADDefaultPasswordPolicy -Full` gives it._

Alias: `Get-PSGPODefaultPasswordPolicy`

## Syntax

```powershell
Get-HMADDefaultPasswordPolicy [[-Server] <string>] [[-Credential] <pscredential>] [-UseSsl] [<CommonParameters>]
Get-HMADDefaultPasswordPolicy -Directory <GPOToolsDirectory> [<CommonParameters>]
```

## Description

The password and lockout settings of the domain object (minPwdLength, pwdHistoryLength, pwdProperties, minPwdAge, maxPwdAge, lockoutThreshold, lockoutDuration, lockOutObservationWindow), which the Default Domain Policy GPO sets. A fine-grained password policy (Get-HMADFineGrainedPasswordPolicy) replaces them for the users it applies to.

A MaxPasswordAge of zero means that the passwords never expire, a LockoutDuration of zero that a locked out account stays locked until an administrator unlocks it.

## Parameters

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDirectory` | Yes | Named | None | No |

### -Server

Domain controller to read the domain from: its DNS name. By default, the domain of the computer.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | 1 | None | No |

### -Credential

Account to read the domain with, instead of the current identity (Kerberos).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `PSCredential` | No | 2 | None | No |

### -UseSsl

LDAPS (port 636): the certificate of the server must be trusted by the system.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `SwitchParameter` | No | Named | None | No |

## Examples

### Example 1

```powershell
Get-HMADDefaultPasswordPolicy
```

## Outputs

- `PSGPOTools.DefaultPasswordPolicy`

## Related

- [Get-HMADFineGrainedPasswordPolicy](get-hmadfinegrainedpasswordpolicy.md)
- [Get-HMADResultantPasswordPolicy](get-hmadresultantpasswordpolicy.md)
- [All the commands](../commands.md)
