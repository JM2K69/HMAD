# Unregister-HMADDhcpServer

Takes a Kea or ISC dhcpd server out of the DHCP servers of a domain.

_The help of the command, as `Get-Help Unregister-HMADDhcpServer -Full` gives it._

Alias: `Unregister-PSGPODhcpServer`

## Syntax

```powershell
Unregister-HMADDhcpServer [-Name] <string> [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Unregister-HMADDhcpServer [-Name] <string> -Directory <GPOToolsDirectory> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The server is removed from the configuration of the domain (Dhcp.Servers of SYSVOL\<domain>\PSGPOTools\Configuration.psd1), which only the administrators of the domain can write. The server itself is not changed. A server OADUC left in the domain is removed the same way: the others are copied in the configuration of HMAD, with the roles of OADUC, whose configuration is left as it is and read no more.

## Parameters

### -Name

The name of the server, as Register-HMADDhcpServer wrote it.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | Yes | 1 | None | No |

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
Unregister-HMADDhcpServer -Name 'Kea lab'
```

## Related

- [Register-HMADDhcpServer](register-hmaddhcpserver.md)
- [All the commands](../commands.md)
