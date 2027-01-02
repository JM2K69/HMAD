function Get-HMADCategory {
    <#
    .SYNOPSIS
        The categories of the administrative templates loaded by Initialize-HMADAdmx.
    .DESCRIPTION
        Each category of the ADMX files loaded (Initialize-HMADAdmx), with its name in the language
        of the ADML files and its parent category: the tree of Administrative Templates in the
        policy editor.
    .EXAMPLE
        Initialize-HMADAdmx -Path C:\Windows\PolicyDefinitions
        Get-HMADCategory | Where-Object DisplayName -Like '*Windows Update*'
    .OUTPUTS
        GPOToolsCategory
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/get-hmadcategory/
    .LINK
        Initialize-HMADAdmx
    #>
    [CmdletBinding()]
    [OutputType([GPOToolsCategory])]
    # Its name before HMAD 1.0.0.
    [Alias('Get-PSGPOCategory')]
    param()

    $Categories = [GPOToolsUtility]::Categories
    if ($Categories.Count -eq 0) {
        Write-Warning 'No administrative template is loaded: run Initialize-HMADAdmx first.'
        return
    }
    $Categories
}
