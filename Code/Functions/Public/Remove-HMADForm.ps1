function Remove-HMADForm {
    <#
    .SYNOPSIS
        Removes the Forms.json of the domain: its forms are those of HMAD again.
    .DESCRIPTION
        Deletes SYSVOL\<domain>\PSGPOTools\Forms.json on the domain controller of -Directory. The change is in the
        audit log (SaveForms). Export-HMADForm -Directory saves the file first.
    .PARAMETER Directory
        Directory of the domain (Get-HMADDirectory).
    .EXAMPLE
        Remove-HMADForm -Directory (Get-HMADDirectory)
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/remove-hmadform/
    .LINK
        Import-HMADForm
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    # Its name before HMAD 1.0.0.
    [Alias('Remove-PSGPOForm')]
    param([Parameter(Mandatory, Position = 0)] [GPOToolsDirectory]$Directory)

    if ($null -eq $Directory.ReadFormFile()) { Write-Verbose "The domain $($Directory.DomainName) has no Forms.json."; return }
    if (-not $PSCmdlet.ShouldProcess($Directory.GetFormPath(), 'Remove the forms of the domain')) { return }
    $Directory.WriteFormFile($null)
    Clear-PSGPOFormState
}
