# Remove-HMADDnsRecord

Deletes records of a DNS zone integrated in Active Directory, as the DNS Manager does.

_The help of the command, as `Get-Help Remove-HMADDnsRecord -Full` gives it._

Alias: `Remove-PSGPODnsRecord`

## Syntax

```powershell
Remove-HMADDnsRecord [-Record] <GPOToolsDnsRecord> [-RemovePtr] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Remove-HMADDnsRecord [-Record] <GPOToolsDnsRecord> -Directory <GPOToolsDirectory> [-RemovePtr] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

Each record (of Get-HMADDnsRecord, piped) is removed from its node over LDAP; the node of its last record is tombstoned, as the DNS server does (dNSTombstoned: the deletion replicates, the server removes the node later). The serial of the zone is incremented. -RemovePtr removes too the pointer (PTR) of a host (A, AAAA) that gives this host in the reverse zone of its address.

The DNS server of Windows answers the change once it reads the directory again (every 3 minutes by default): a warning says so. Each deletion is asked first to the add-ons, then written to the audit log (RemoveDnsRecord). -WhatIf says what would be deleted; -Confirm asks for each record.

## Parameters

### -Record

The records, of Get-HMADDnsRecord, piped.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDnsRecord` | Yes | 1 | None | Yes |

### -RemovePtr

A, AAAA: their pointer (PTR) removed too.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `SwitchParameter` | No | Named | None | No |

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
Get-HMADDnsRecord -Zone corp.contoso.com -Name www | Remove-HMADDnsRecord -RemovePtr
```

## Related

- [Get-HMADDnsRecord](get-hmaddnsrecord.md)
- [Add-HMADDnsRecord](add-hmaddnsrecord.md)
- [All the commands](../commands.md)
