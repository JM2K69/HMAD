# Get-HMADDhcpOption

The options a DHCP server gives its clients: of the server (every scope), of a scope, of a reservation, of a policy.

_The help of the command, as `Get-Help Get-HMADDhcpOption -Full` gives it._

Alias: `Get-PSGPODhcpOption`

## Syntax

```powershell
Get-HMADDhcpOption [-DhcpServer] <GPOToolsDhcpServer> [-OptionId <int[]>] [-PolicyName <string>] [-VendorClass <string>] [-UserClass <string>] [<CommonParameters>]
Get-HMADDhcpOption [-Scope] <GPOToolsDhcpScope> [-OptionId <int[]>] [-PolicyName <string>] [-VendorClass <string>] [-UserClass <string>] [<CommonParameters>]
Get-HMADDhcpOption [-Reservation] <GPOToolsDhcpReservation> [-OptionId <int[]>] [-PolicyName <string>] [-VendorClass <string>] [-UserClass <string>] [<CommonParameters>]
Get-HMADDhcpOption [-Policy] <GPOToolsDhcpPolicy> [-OptionId <int[]>] [-PolicyName <string>] [-VendorClass <string>] [-UserClass <string>] [<CommonParameters>]
```

## Description

The options set at one level, by their code: their name as the DHCP console of Windows gives it (Router, DNS Servers, DNS Domain Name...), their type and values. A client gets those of its reservation, then of its scope, then of the server. The lease duration is a property of the scope (Get-HMADDhcpScope), not an option here. Kea: the option-data of the global configuration, of a subnet, of a reservation. ISC dhcpd: the option statements of dhcpd.conf. All the options of the level are given, those of its policies and of the user and vendor classes (Windows) too, as the DHCP console of Windows lists them: -PolicyName, -VendorClass and -UserClass choose among them ('' for none).

## Parameters

### -DhcpServer

The options of the server (Get-HMADDhcpServer).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDhcpServer` | Yes | 1 | None | Yes |

### -Scope

The options of a scope (Get-HMADDhcpScope).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDhcpScope` | Yes | 1 | None | Yes |

### -Reservation

The options of a reservation (Get-HMADDhcpReservation).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDhcpReservation` | Yes | 1 | None | Yes |

### -Policy

The options of a policy (Get-HMADDhcpPolicy).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDhcpPolicy` | Yes | 1 | None | Yes |

### -OptionId

Only these options, by their code: 3 (Router), 6 (DNS Servers), 15 (DNS Domain Name).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `Int32[]` | No | Named | None | No |

### -PolicyName

Only the options of this policy; '': those given to every client.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -VendorClass

Only the options of this vendor class (Windows); '': the standard options.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -UserClass

Only the options of this user class (Windows); '': those of no user class.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

## Examples

### Example 1

```powershell
Get-HMADDhcpServer -ComputerName dhcp1.contoso.com | Get-HMADDhcpOption
```

### Example 2

```powershell
$scope | Get-HMADDhcpOption -OptionId 3, 6
```

### Example 3

```powershell
$scope | Get-HMADDhcpPolicy -Name Phones | Get-HMADDhcpOption
```

## Outputs

- `GPOToolsDhcpOption`

## Related

- [Set-HMADDhcpOption](set-hmaddhcpoption.md)
- [All the commands](../commands.md)
