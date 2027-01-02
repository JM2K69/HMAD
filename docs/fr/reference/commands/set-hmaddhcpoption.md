# Set-HMADDhcpOption

Sets an option a DHCP server gives its clients: of the server, of a scope, of a reservation, of a policy; for the clients of a user or vendor class (Windows).

_L'aide de la commande, telle que `Get-Help Set-HMADDhcpOption -Full` la donne (en anglais)._

Alias : `Set-PSGPODhcpOption`

## Syntaxe

```powershell
Set-HMADDhcpOption [-OptionId] <int> [-Value] <string[]> -DhcpServer <GPOToolsDhcpServer> [-VendorClass <string>] [-UserClass <string>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]
Set-HMADDhcpOption [-OptionId] <int> [-Value] <string[]> -Scope <GPOToolsDhcpScope> [-VendorClass <string>] [-UserClass <string>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]
Set-HMADDhcpOption [-OptionId] <int> [-Value] <string[]> -Reservation <GPOToolsDhcpReservation> [-VendorClass <string>] [-UserClass <string>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]
Set-HMADDhcpOption [-OptionId] <int> [-Value] <string[]> -Policy <GPOToolsDhcpPolicy> [-VendorClass <string>] [-UserClass <string>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The values are checked as the server defines the option (addresses for Router or DNS Servers, a number for a number, true or false, bytes in hexadecimal, the fields of a record), the change asked to the add-ons of the domain, written to the server and to the audit log. The values given replace those the option had there. Windows: the option must be defined on the server (the standard options are; Add-HMADDhcpOptionDefinition defines others). Kea: the configuration written (config-write); the options of a policy are those of its client class. The lease duration is changed with Set-HMADDhcpScope -LeaseDuration, that of a policy with Set-HMADDhcpPolicy -LeaseDuration. ISC dhcpd: its options are those of dhcpd.conf, changed in the file.

## Paramètres

### -DhcpServer

An option of the server, for every scope (Get-HMADDhcpServer).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDhcpServer` | Oui | Nommé | Aucune | Oui |

### -Scope

An option of a scope (Get-HMADDhcpScope).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDhcpScope` | Oui | Nommé | Aucune | Oui |

### -Reservation

An option of a reservation (Get-HMADDhcpReservation).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDhcpReservation` | Oui | Nommé | Aucune | Oui |

### -Policy

An option of a policy, given to the clients its conditions choose (Get-HMADDhcpPolicy).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDhcpPolicy` | Oui | Nommé | Aucune | Oui |

### -OptionId

The code of the option: 3 (Router), 6 (DNS Servers), 15 (DNS Domain Name), 42 (NTP Servers)...

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `Int32` | Oui | 1 | `0` | Non |

### -Value

Its values: several addresses for the options that take a list; the fields of a record separated by commas.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String[]` | Oui | 2 | Aucune | Non |

### -VendorClass

Windows: an option of this vendor class (Microsoft Windows 2000 Options...), given to its clients.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | Nommé | Aucune | Non |

### -UserClass

Windows: given only to the clients of this user class.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | Nommé | Aucune | Non |

### -PassThru

Gives the option set.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `SwitchParameter` | Non | Nommé | Aucune | Non |

### -WhatIf

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `SwitchParameter` | Non | Nommé | Aucune | Non |

### -Confirm

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `SwitchParameter` | Non | Nommé | Aucune | Non |

## Exemples

### Exemple 1

```powershell
$scope | Set-HMADDhcpOption -OptionId 6 -Value 10.0.0.10, 10.0.0.11
```

### Exemple 2

```powershell
Get-HMADDhcpServer -ComputerName dhcp1.contoso.com | Set-HMADDhcpOption -OptionId 15 -Value corp.contoso.com
```

### Exemple 3

```powershell
$scope | Get-HMADDhcpPolicy -Name Phones | Set-HMADDhcpOption -OptionId 66 -Value tftp.contoso.com
```

### Exemple 4

```powershell
$server | Set-HMADDhcpOption -OptionId 1 -Value 1 -VendorClass 'Microsoft Windows 2000 Options'
```

## Sorties

- `GPOToolsDhcpOption`

## Voir aussi

- [Remove-HMADDhcpOption](remove-hmaddhcpoption.md)
- [Toutes les commandes](../commands.md)
