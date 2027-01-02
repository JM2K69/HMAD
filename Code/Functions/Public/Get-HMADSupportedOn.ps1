function Get-HMADSupportedOn {
    <#
    .SYNOPSIS
        The platforms the policies of the loaded administrative templates support.
    .DESCRIPTION
        Each supportedOn definition of the ADMX files loaded (Initialize-HMADAdmx), with its text in
        the language of the ADML files ("At least Windows 10"...): what the Details tab of a policy
        shows, and what the policy editor filters on.
    .EXAMPLE
        Initialize-HMADAdmx -Path C:\Windows\PolicyDefinitions
        Get-HMADSupportedOn | Where-Object DisplayName -Like '*Windows 11*'
    .OUTPUTS
        GPOToolsSupportedOn
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/get-hmadsupportedon/
    .LINK
        Initialize-HMADAdmx
    #>
    [CmdletBinding()]
    [OutputType([GPOToolsSupportedOn])]
    # Its name before HMAD 1.0.0.
    [Alias('Get-PSGPOSupportedOn')]
    param()

    $Support = [GPOToolsUtility]::SupportOnTable
    if ($Support.Count -eq 0) {
        Write-Warning 'No administrative template is loaded: run Initialize-HMADAdmx first.'
        return
    }
    $Support
}
