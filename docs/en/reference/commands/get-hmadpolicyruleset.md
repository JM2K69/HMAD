# Get-HMADPolicyRuleSet

Reads rule sets of Policy Analyzer (.PolicyRules), or makes one from GPOs.

_The help of the command, as `Get-Help Get-HMADPolicyRuleSet -Full` gives it._

Alias: `Get-PSGPOPolicyRuleSet`

## Syntax

```powershell
Get-HMADPolicyRuleSet [-Path] <string[]> [<CommonParameters>]
Get-HMADPolicyRuleSet -GpmcBackupPath <string> [-Name <string[]>] [-SetName <string>] [<CommonParameters>]
Get-HMADPolicyRuleSet -Name <string[]> [-SetName <string>] [-Directory <GPOToolsDirectory>] [-Server <string>] [<CommonParameters>]
Get-HMADPolicyRuleSet -Backup <Backup[]> [-SetName <string>] [<CommonParameters>]
Get-HMADPolicyRuleSet -Container <string> [-SetName <string>] [-Directory <GPOToolsDirectory>] [-Server <string>] [<CommonParameters>]
Get-HMADPolicyRuleSet -EffectiveState -RuleSet <GPOToolsPolicyRuleSet[]> [-SetName <string>] [<CommonParameters>]
```

## Description

A rule set holds the settings of one or more GPOs, as the Policy Analyzer of the Microsoft Security Compliance Toolkit keeps them in a .PolicyRules file: the registry settings of their Registry.pol files (computer and user), their security template (GptTmpl.inf), their advanced audit policy (audit.csv) and their client-side extensions.

It is read from .PolicyRules files (those of the security baselines of Microsoft, or of Policy Analyzer), or made from GPOs: of the domain, of backups of HMAD (Get-HMADBackup) or of GPMC (the GPOs folder of a security baseline), as GPO2PolicyRules.exe does. Compare-HMADPolicyRuleSet compares sets, Export-HMADPolicyRuleSet saves one.

With -Container, the set is made of the GPOs that apply to a domain or an OU, in their order of precedence as the Group Policy Inheritance tab of GPMC lists them (the enforced links first, from the domain down, then the others from the OU up until an OU that blocks the inheritance; the links disabled and the parts a GPO status disables left out): each setting then has the precedence of its GPO, and Compare-HMADPolicyRuleSet shows the value that wins. The security filtering, the WMI filters and the loopback processing are those of each computer or user, not taken into account.

With -EffectiveState, the set is the state of this computer for the settings of -RuleSet, as "Compare to Effective State" of Policy Analyzer reads it (Windows): the registry of the computer and of the user of the session (the security options and the startup of the services included), the other security settings (secedit /export) and the advanced audit policy (auditpol /backup). A setting the computer does not have is not in the set. secedit and auditpol need PowerShell run as an administrator: without, their settings are left out, with a warning. The set is named as Policy Analyzer names it, EffectiveState_<computer>_<date>.

## Parameters

### -Path

Files of Policy Analyzer (.PolicyRules), or folders: the .PolicyRules files they hold. One set per file, named after it.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | Yes | 1 | None | No |

### -Name

Display names of the GPOs (* and ? make a pattern): of the domain, or of the backups of -GpmcBackupPath (all of them by default).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String[]` | No | Named | None | No |

### -Backup

Backups of HMAD (Get-HMADBackup).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `Object[]` | Yes | Named | None | Yes |

### -GpmcBackupPath

A folder of backups (alias -BackupPath): of GPMC (Backup-GPO, the GPOs folder of a security baseline, or one backup), or of HMAD (the folder of Backup-HMADGpo, the newest backup of each GPO; the folder of a GPO; one backup, or its Files folder).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | Yes | Named | None | No |

### -Container

A domain or an OU: its distinguished name, the name of the domain, or the name of an OU when only one OU has it. The set holds the GPOs that apply to it, by precedence.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | Yes | Named | None | No |

### -EffectiveState

The effective state of this computer for the settings of -RuleSet.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `SwitchParameter` | Yes | Named | None | No |

### -RuleSet

With -EffectiveState: the sets whose settings are read on the computer (the baselines).

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsPolicyRuleSet[]` | Yes | Named | None | No |

### -SetName

Name of the set made from GPOs: by default the name of the GPO when there is one, else the name of the domain or of the folder; "<OU> (precedence)" with -Container; EffectiveState_<computer>_<yyyyMMdd-HHmmss> with -EffectiveState.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

### -Directory

Directory of the domain (Get-HMADDirectory); the domain is read when not given.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `GPOToolsDirectory` | No | Named | None | No |

### -Server

Domain controller to read the domain from, without -Directory.

| Type | Required | Position | Default value | Accepts pipeline input |
|---|---|---|---|---|
| `String` | No | Named | None | No |

## Examples

### Example 1

```powershell
Get-HMADPolicyRuleSet -Path "$HOME\Documents\PolicyAnalyzer"
```

### Example 2

```powershell
Get-HMADPolicyRuleSet -Name 'Tier 1 - Servers*' -SetName 'Production'
```

### Example 3

```powershell
Get-HMADPolicyRuleSet -GpmcBackupPath '.\Windows 11 v25H2 Security Baseline\GPOs'
```

### Example 4

```powershell
# What the computers of an OU get, against the baseline of Microsoft
$ou = Get-HMADPolicyRuleSet -Container 'OU=Workstations,DC=contoso,DC=com'
Compare-HMADPolicyRuleSet -RuleSet (Get-HMADPolicyRuleSet .\MSFT-Win11-v25H2.PolicyRules), $ou -DifferenceOnly
```

### Example 5

```powershell
# This computer against the baseline of Microsoft (PowerShell run as an administrator)
$baseline = Get-HMADPolicyRuleSet .\MSFT-Win11-v25H2.PolicyRules
$state = Get-HMADPolicyRuleSet -EffectiveState -RuleSet $baseline
Compare-HMADPolicyRuleSet -RuleSet $baseline, $state -DifferenceOnly
Export-HMADPolicyRuleSet -RuleSet $state -Path ".\$($state.Name).PolicyRules"
```

### Example 6

```powershell
Get-HMADBackup -Path /srv/gpo-backups -Name 'Default Domain Policy' | Select-Object -First 1 | Get-HMADPolicyRuleSet
```

## Outputs

- `GPOToolsPolicyRuleSet`

## Related

- [Compare-HMADPolicyRuleSet](compare-hmadpolicyruleset.md)
- [Export-HMADPolicyRuleSet](export-hmadpolicyruleset.md)
- [All the commands](../commands.md)
