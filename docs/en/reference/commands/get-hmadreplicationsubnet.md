# Get-HMADReplicationSubnet

The subnets of the forest and their sites, as Active Directory Sites and Services shows them.

_The help of the command, as `Get-Help Get-HMADReplicationSubnet -Full` gives it._

Alias: `Get-PSGPOReplicationSubnet`

## Syntax

```powershell
Get-HMADReplicationSubnet [[-Name] <string[]>] [-Site <string[]>] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [<CommonParameters>]
Get-HMADReplicationSubnet [[-Name] <string[]>] -Directory <GPOToolsDirectory> [-Site <string[]>] [<CommonParameters>]
```

## Description

The subnets of the forest read over LDAP from CN=Subnets,CN=Sites of its configuration partition: the networks (10.1.0.0/16, 2001:db8::/48) whose computers belong to a site, their site, description and location. IPv4 first, then by address.

Read once by directory: -Directory with a directory read again (Get-HMADDirectory) gives the changes made since.

## Parameters

### -Name

Only these subnets, by their name (wildcards: 10.1.*).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | 1 | None | No |

### -Site

Only the subnets of these sites, by their name (wildcards).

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
Get-HMADReplicationSubnet | Format-Table Name, Site, Location, Description
```

### Example 2

```powershell
Get-HMADReplicationSubnet -Site Paris
```

## Outputs

- `GPOToolsReplicationSubnet`

## Related

- [Get-HMADReplicationSite](get-hmadreplicationsite.md)
- [Show-SitesAndServicesAvalonia](show-sitesandservicesavalonia.md)
- [All the commands](../commands.md)
