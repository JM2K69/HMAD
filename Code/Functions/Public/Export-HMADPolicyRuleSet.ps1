function Export-HMADPolicyRuleSet {
    <#
    .SYNOPSIS
        Saves rule sets as a .PolicyRules file of Policy Analyzer.
    .DESCRIPTION
        Writes the file as GPO2PolicyRules.exe does: PolicyAnalyzer.exe opens it, LGPO.exe /p
        applies it to the local policy of a computer, and Get-HMADPolicyRuleSet reads it again.
        Several sets are merged in one file, as Merge-PolicyRules.ps1 of Policy Analyzer does: the
        settings of all their GPOs, and their client-side extensions once.
    .PARAMETER RuleSet
        The sets (Get-HMADPolicyRuleSet).
    .PARAMETER Path
        The .PolicyRules file.
    .PARAMETER Force
        Replaces a file that exists.
    .EXAMPLE
        Get-HMADPolicyRuleSet -Name 'Tier 1 - *' | Export-HMADPolicyRuleSet -Path "$HOME\Documents\PolicyAnalyzer\Tier 1.PolicyRules"
    .EXAMPLE
        Get-HMADPolicyRuleSet -GpmcBackupPath '.\Windows Server 2025 Security Baseline\GPOs' | Export-HMADPolicyRuleSet -Path ./WS2025.PolicyRules
    .OUTPUTS
        System.IO.FileInfo
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/export-hmadpolicyruleset/
    .LINK
        Get-HMADPolicyRuleSet
    #>
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.IO.FileInfo])]
    # Its name before HMAD 1.0.0.
    [Alias('Export-PSGPOPolicyRuleSet')]
    param(
        [Parameter(Mandatory, ValueFromPipeline)] [GPOToolsPolicyRuleSet[]]$RuleSet,
        [Parameter(Mandatory)] [string]$Path,
        [switch]$Force
    )

    begin {
        $sets = [System.Collections.Generic.List[GPOToolsPolicyRuleSet]]::new()
    }
    process {
        foreach ($item in $RuleSet) { $sets.Add($item) }
    }
    end {
        if (-not $sets.Count) { return }
        $file = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Path)
        if ((Test-Path -LiteralPath $file) -and -not $Force) { throw "$file exists (-Force replaces it)." }
        $merged = if ($sets.Count -eq 1) { $sets[0] } else {
            $all = [GPOToolsPolicyRuleSet]::new([System.IO.Path]::GetFileNameWithoutExtension($file))
            foreach ($set in $sets) {
                foreach ($rule in $set.Rules) { $all.Rules.Add($rule) }
                foreach ($extension in $set.Extensions) { $all.AddExtension($extension.Scope, $extension.Guid, $extension.Name) }
            }
            $all
        }
        if (-not $PSCmdlet.ShouldProcess($file, "Save the settings of $(@($merged.GetPolicyNames()).Count) GPO(s)")) { return }
        $folder = [System.IO.Path]::GetDirectoryName($file)
        if ($folder) { $null = New-Item -ItemType Directory -Path $folder -Force -ErrorAction Stop }
        [System.IO.File]::WriteAllBytes($file, $merged.ToBytes())
        Get-Item -LiteralPath $file
    }
}
