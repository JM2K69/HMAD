# Initialize-HMADWorkflow

Delegates the creation of GPOs to the creators of the approval workflow, and checks it.

_L'aide de la commande, telle que `Get-Help Initialize-HMADWorkflow -Full` la donne (en anglais)._

Alias : `Initialize-PSGPOWorkflow`

## Syntaxe

```powershell
Initialize-HMADWorkflow [[-Directory] <GPOToolsDirectory>] [[-Server] <string>] [-Apply] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## Description

The approval workflow (Workflow in the configuration of the domain: Get-HMADConfiguration) lets the creators (Tier 1 groups) create GPOs that wait for the approval of an approver (Tier 0). They need two rights, and not Group Policy Creator Owners, which would let them create GPOs outside the workflow:

- in the directory, CN=Policies,CN=System: create groupPolicyContainer objects; the
creator owns the GPO it creates and gets full control of it (CREATOR OWNER of the
class), until it is approved;
- in SYSVOL, the Policies folder: list, read and create folders (this folder only), and
CREATOR OWNER full control of the folders and files it creates.

The central store (Policies\PolicyDefinitions, the ADMX files every console reads) must exist before: a creator that creates folders in Policies could create it, and own it. It is not created here, as an empty central store hides the administrative templates of GPMC: create it with Install-HMADAdmx -CentralStore, or a copy of a PolicyDefinitions folder. Without it, -Apply changes nothing and stops with an error that says why; when the creators create folders already, it warns. Its last row says whether the Tier 0 owns it.

Without -Apply, it says what is there and what is missing; with it, an administrator of the domain adds what is missing. One row per right: Target, Account, Right, State (Present, Added or Missing). Run it again after samba-tool ntacl sysvolreset, which gives SYSVOL its default ACL back.

## Paramètres

### -Apply

Adds the rights that are missing.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `SwitchParameter` | Non | Nommé | Aucune | Non |

### -Directory

Directory of the domain (Get-HMADDirectory); the domain is read when not given.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `GPOToolsDirectory` | Non | 1 | Aucune | Non |

### -Server

Domain controller to read the domain from, without -Directory.

| Type | Obligatoire | Position | Valeur par défaut | Accepte le pipeline |
|---|---|---|---|---|
| `String` | Non | 2 | Aucune | Non |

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
Initialize-HMADWorkflow -Server dc1.contoso.com
```

### Exemple 2

```powershell
Initialize-HMADWorkflow -Apply
```

## Sorties

- `System.Management.Automation.PSObject`

## Voir aussi

- [Approve-HMADGpo](approve-hmadgpo.md)
- [Get-HMADConfiguration](get-hmadconfiguration.md)
- [Test-HMADSecurityPosture](test-hmadsecurityposture.md)
- [Toutes les commandes](../commands.md)
