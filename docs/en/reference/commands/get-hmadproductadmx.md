# Get-HMADProductAdmx

Lists the products whose ADMX files Install-HMADProductAdmx installs: their publisher, the version pinned, their languages.

_The help of the command, as `Get-Help Get-HMADProductAdmx -Full` gives it._

Alias: `Get-PSGPOProductAdmx`

## Syntax

```powershell
Get-HMADProductAdmx [[-Name] <string[]>] [<CommonParameters>]
```

## Description

The module pins one package of each product (Resources/AdmxProducts.json): its address on the site of its publisher, its size and SHA-256, and the SHA-256 of each of its .admx and of its .adml files. Install-HMADProductAdmx installs only that package, those files. A newer version of a product than the one pinned is installed from its folder with -SourcePath.

## Parameters

### -Name

The products to show (Office, Firefox...); all of them by default.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | 1 | None | No |

## Examples

### Example 1

```powershell
Get-HMADProductAdmx | Format-Table Name, Publisher, Version, Languages
```

### Example 2

```powershell
(Get-HMADProductAdmx -Name Firefox).Languages
```

## Outputs

- `PSGPOTools.AdmxProduct`

## Related

- [Install-HMADProductAdmx](install-hmadproductadmx.md)
- [All the commands](../commands.md)
