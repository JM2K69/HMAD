function Remove-HMADWmiFilter {
    <#
    .SYNOPSIS
        Deletes WMI filters of the domain that no GPO uses.
    .DESCRIPTION
        As GPMC, a filter a GPO is linked to is not deleted: unlink it first (Set-HMADGpo
        -NoWmiFilter). The GPOs of the domain are checked in the directory, those this account
        cannot see included.
    .PARAMETER Name
        Names of the filters (* and ? make a pattern).
    .PARAMETER Directory
        Directory of the domain (Get-HMADDirectory); the domain is read when not given.
    .PARAMETER Server
        Domain controller to read the domain from, without -Directory.
    .EXAMPLE
        Remove-HMADWmiFilter -Name 'Windows 7'
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/remove-hmadwmifilter/
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    # Its name before HMAD 1.0.0.
    [Alias('Remove-PSGPOWmiFilter')]
    param(
        [Parameter(Mandatory)] [string[]]$Name,
        [GPOToolsDirectory]$Directory,
        [string]$Server
    )

    if (-not $Directory) {
        $read = @{}
        if ($Server) { $read.Server = $Server }
        $Directory = Get-HMADDirectory @read -ErrorAction Stop
    }
    Use-PSGPODomainConfiguration -Directory $Directory
    foreach ($pattern in $Name) {
        $found = @($Directory.WmiFilters | Where-Object { Test-PSGPONameMatch -Name $_.Name -Pattern $pattern })
        if (-not $found) { Write-Error "No WMI filter named '$pattern' in $($Directory.DomainName)."; continue }
        foreach ($filter in $found) {
            if (-not $PSCmdlet.ShouldProcess("WMI filter '$($filter.Name)'", 'Delete it')) { continue }
            try {
                $Directory.RemoveWmiFilter($filter)
            } catch {
                Write-Error "The WMI filter '$($filter.Name)' is not deleted: $($_.Exception.GetBaseException().Message)"
            }
        }
    }
}
