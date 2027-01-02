# Unregister-HMADDhcpServer

Takes a Kea or ISC dhcpd server out of the DHCP servers of a domain.

_L'aide de la commande, telle que `Get-Help Unregister-HMADDhcpServer -Full` la donne (en anglais)._

Alias : `Unregister-PSGPODhcpServer`

## Syntaxe

```powershell
Unregister-HMADDhcpServer [-Name] <string> [-Server <string>] [-Credential <pscredential>] [-UseSsl] [-WhatIf] [-Confirm] [<CommonParameters>]
Unregister-HMADDhcpServer [-Name] <string> -Directory <GPOToolsDirectory> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The server is removed from the configuration of the domain (Dhcp.Servers of SYSVOL\<domain>\PSGPOTools\Configuration.psd1), which only the administrators of the domain can write. The server itself is not changed. A server OADUC left in the domain is removed the same way: the others are copied in the configuration of HMAD, with the roles of OADUC, whose configuration is left as it is and read no more.

## Paramètres

### -Name

The name of the server, as Register-HMADDhcpServer wrote it.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Oui | 1 | Aucune | Non |

### -Directory

The domain (Get-HMADDirectory, Import-HMADDirectory), already read.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDirectory` | Oui | Nommé | Aucune | Non |

### -Server

Domain controller to read the domain from and write to: its DNS name. By default, the domain of the computer.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | Nommé | Aucune | Non |

### -Credential

Account to read the domain with, instead of the current identity (Kerberos).

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `PSCredential` | Non | Nommé | Aucune | Non |

### -UseSsl

LDAPS (port 636): the certificate of the server must be trusted by the system.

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
Unregister-HMADDhcpServer -Name 'Kea lab'
```

## Voir aussi

- [Register-HMADDhcpServer](register-hmaddhcpserver.md)
- [Toutes les commandes](../commands.md)
