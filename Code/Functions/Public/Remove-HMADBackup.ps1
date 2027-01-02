function Remove-HMADBackup {
    <#
    .SYNOPSIS
        Deletes for good a GPO of the recycle bin: all its backups.
    .DESCRIPTION
        A GPO deleted from the domain stays in the recycle bin (Get-HMADBackup -Deleted) as long
        as its backups are in the folder: Remove-HMADBackup deletes every backup of its GUID in
        the folder of the backup given, made before or after a rename, the templates made from it
        too. It cannot be restored afterwards.

        The backups of a GPO that is still in the domain are its history: they are not deleted,
        nor those of another domain.
    .PARAMETER Backup
        A backup of the deleted GPO (Get-HMADBackup -Deleted).
    .PARAMETER Directory
        Directory of the domain (Get-HMADDirectory); the domain is read when not given.
    .PARAMETER Server
        Domain controller to read the domain from, without -Directory.
    .EXAMPLE
        Get-HMADBackup -Path /srv/gpo-backups -Deleted -Name 'U - Lyon - Printers' | Remove-HMADBackup
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/remove-hmadbackup/
    .LINK
        Get-HMADBackup
    .LINK
        Restore-HMADGpo
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    [OutputType('PSGPOTools.RemovedBackup')]
    # Its name before HMAD 1.0.0.
    [Alias('Remove-PSGPOBackup')]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [PSTypeName('PSGPOTools.Backup')]
        $Backup,

        [GPOToolsDirectory]$Directory,

        [string]$Server
    )

    begin {
        if (-not $Directory) {
            $read = @{}
            if ($Server) { $read.Server = $Server }
            $Directory = Get-HMADDirectory @read -ErrorAction Stop
        }
        Use-PSGPODomainConfiguration -Directory $Directory
        # The GPOs deleted already, when several of their backups come in.
        $done = [System.Collections.Generic.HashSet[guid]]::new()
    }
    process {
        Use-PSGPODomainConfiguration -Directory $Directory
        if ($done.Contains($Backup.Id)) { return }
        # The root folder of the backups: <root>/<GPO name> {GUID}/<date>.
        $root = [System.IO.Path]::GetDirectoryName([System.IO.Path]::GetDirectoryName($Backup.Path))
        if (-not $PSCmdlet.ShouldProcess("Deleted GPO '$($Backup.DisplayName)' ($root)", 'Delete all its backups: it cannot be restored afterwards')) { return }
        try {
            Remove-PSGPODeletedGpoBackup -Directory $Directory -Path $root -Id $Backup.Id
            [void]$done.Add($Backup.Id)
        } catch {
            Write-Error "The deleted GPO '$($Backup.DisplayName)' is not deleted for good: $($_.Exception.GetBaseException().Message)"
        }
    }
}
