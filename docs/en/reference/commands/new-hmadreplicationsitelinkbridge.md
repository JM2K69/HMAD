# New-HMADReplicationSiteLinkBridge

Creates a site link bridge between site links of a transport.

_The help of the command, as `Get-Help New-HMADReplicationSiteLinkBridge -Full` gives it._

Alias: `New-PSGPOReplicationSiteLinkBridge`

## Syntax

```powershell
New-HMADReplicationSiteLinkBridge [-Name] <string> [-SiteLink] <string[]> [-Transport <string>] [-Description <string>] [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
New-HMADReplicationSiteLinkBridge [-Name] <string> [-SiteLink] <string[]> -Directory <GPOToolsDirectory> [-Transport <string>] [-Description <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The bridge is created in its inter-site transport (IP by default) with two of its site links at least: the sites of its site links replicate through them, the costs added, when the transport does not bridge all its site links already (Set-HMADReplicationTransport -BridgeAllSiteLinks $false).

The change is asked first to the add-ons, then written to the audit log (NewReplicationSiteLinkBridge). -WhatIf says what would be done. It reaches the other domain controllers by the replication of the configuration partition.

## Parameters

### -Name

The name of the bridge.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | Yes | 1 | None | No |

### -SiteLink

Its site links, two at least, of its transport, by name.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | Yes | 2 | None | No |

### -Transport

Its inter-site transport: IP (by default) or SMTP.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | `IP` | No |

### -Description

Its description.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDirectory` | Yes | Named | None | No |

### -Server

Domain controller to read the forest from and write to: its DNS name. By default, the domain of the computer.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Credential

Account to write with, instead of the current identity (Kerberos).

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
New-HMADReplicationSiteLinkBridge -Name Paris-Lyon -SiteLink DEFAULTIPSITELINK, Datacenter-Lyon
```

## Outputs

- `GPOToolsReplicationSiteLinkBridge`

## Related

- [Get-HMADReplicationSiteLinkBridge](get-hmadreplicationsitelinkbridge.md)
- [Set-HMADReplicationSiteLinkBridge](set-hmadreplicationsitelinkbridge.md)
- [Remove-HMADReplicationSiteLinkBridge](remove-hmadreplicationsitelinkbridge.md)
- [Set-HMADReplicationTransport](set-hmadreplicationtransport.md)
- [All the commands](../commands.md)
