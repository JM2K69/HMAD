# Get-HMADReplicationServer

The servers of the sites of the forest: the domain controllers and their NTDS Settings.

_The help of the command, as `Get-Help Get-HMADReplicationServer -Full` gives it._

Alias: `Get-PSGPOReplicationServer`

## Syntax

```powershell
Get-HMADReplicationServer [[-Name] <string[]>] [-Site <string[]>] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [<CommonParameters>]
Get-HMADReplicationServer [[-Name] <string[]>] -Directory <GPOToolsDirectory> [-Site <string[]>] [<CommonParameters>]
```

## Description

The servers of the sites of the forest read over LDAP from the CN=Servers container of each site: their DNS name, their computer object, whether they are domain controllers (their NTDS Settings), global catalogs or read-only, and the transports they are preferred bridgehead servers for. By site, then by name.

Read once by directory: -Directory with a directory read again (Get-HMADDirectory) gives the changes made since.

## Parameters

### -Name

Only these servers, by their name (wildcards).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | 1 | None | No |

### -Site

Only the servers of these sites, by their name (wildcards).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | Named | None | No |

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
Get-HMADReplicationServer | Format-Table Name, Site, DnsHostName, IsGlobalCatalog, IsReadOnly
```

## Outputs

- `GPOToolsReplicationServer`

## Related

- [Get-HMADReplicationConnection](get-hmadreplicationconnection.md)
- [Get-HMADReplicationSite](get-hmadreplicationsite.md)
- [Show-SitesAndServicesAvalonia](show-sitesandservicesavalonia.md)
- [All the commands](../commands.md)
