# Get-HMADReplicationSiteLink

The site links of the forest, as Active Directory Sites and Services shows them.

_The help of the command, as `Get-Help Get-HMADReplicationSiteLink -Full` gives it._

Alias: `Get-PSGPOReplicationSiteLink`

## Syntax

```powershell
Get-HMADReplicationSiteLink [[-Name] <string[]>] [-Site <string[]>] [-Transport <string>] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [<CommonParameters>]
Get-HMADReplicationSiteLink [[-Name] <string[]>] -Directory <GPOToolsDirectory> [-Site <string[]>] [-Transport <string>] [<CommonParameters>]
```

## Description

The site links of the forest read over LDAP from the inter-site transports of its configuration partition: the sites each one joins, its cost, how often it replicates (minutes), when (its schedule, in UTC; none: always) and whether the change notification is on. By transport, then by name.

Read once by directory: -Directory with a directory read again (Get-HMADDirectory) gives the changes made since.

## Parameters

### -Name

Only these site links, by their name (wildcards).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | 1 | None | No |

### -Site

Only the site links of these sites, by their name (wildcards).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | Named | None | No |

### -Transport

Only the site links of this transport: IP or SMTP.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDirectory` | Yes | Named | None | No |

### -Server

Domain controller to read the forest from: its DNS name. By default, the domain of the computer.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Credential

Account to read the forest with, instead of the current identity (Kerberos).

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
Get-HMADReplicationSiteLink | Format-Table Name, Sites, Cost, ReplicationInterval, Schedule
```

### Example 2

```powershell
Get-HMADReplicationSiteLink -Site Lyon
```

## Outputs

- `GPOToolsReplicationSiteLink`

## Related

- [Get-HMADReplicationSite](get-hmadreplicationsite.md)
- [Get-HMADReplicationSiteLinkBridge](get-hmadreplicationsitelinkbridge.md)
- [Show-SitesAndServicesAvalonia](show-sitesandservicesavalonia.md)
- [All the commands](../commands.md)
