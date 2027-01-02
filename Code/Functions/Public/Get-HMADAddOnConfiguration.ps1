function Get-HMADAddOnConfiguration {
    <#
    .SYNOPSIS
        Gives the settings of an add-on for the domain: AddOns.<name> of the configuration of the domain.
    .DESCRIPTION
        An add-on of HMAD keeps its settings for the domain in the configuration of the domain, in
        AddOns.<Name>: every console of the domain reads them, only an administrator of the domain
        writes them (Save-HMADAddOnConfiguration). HMAD keeps them as they are: the add-on checks
        its own.

        Without -Directory, the configuration in use: the one of the last domain read (the console,
        Get-HMADDirectory, or a command given -Directory). With -Directory, the configuration of
        its domain.

        The result is a copy of the settings, a hashtable: empty when the domain has none.
    .PARAMETER Name
        The name of the add-on in the configuration: letters and digits (Contoso for HMAD.Contoso).
    .PARAMETER Directory
        Directory of the domain (Get-HMADDirectory), whose configuration is read.
    .EXAMPLE
        Get-HMADAddOnConfiguration -Name Contoso
    .EXAMPLE
        # In a hook of the add-on, given the directory of the domain:
        $Settings = Get-HMADAddOnConfiguration -Name Contoso -Directory $Directory
        if ($Settings.Required) { throw 'Type the ticket of the change first.' }
    .OUTPUTS
        System.Collections.Hashtable
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/get-hmadaddonconfiguration/
    #>
    [CmdletBinding()]
    [OutputType([hashtable])]
    # Its name before HMAD 1.0.0.
    [Alias('Get-PSGPOAddOnConfiguration')]
    param(
        [Parameter(Mandatory)] [ValidatePattern('^\w+$')] [string]$Name,

        [GPOToolsDirectory]$Directory
    )

    if ($Directory) { Use-PSGPODomainConfiguration -Directory $Directory }
    $addOns = (Get-PSGPOConfigurationData).AddOns
    # A copy, its tables and lists too: a change of the caller is not a change of the
    # configuration in use.
    if ($addOns -is [hashtable] -and $addOns[$Name] -is [hashtable]) { return (Copy-PSGPOAddOnSetting -Value $addOns[$Name]) }
    @{}
}
