function Get-HMADReplicationTransport {
    <#
    .SYNOPSIS
        The inter-site transports of the forest: IP and SMTP.
    .DESCRIPTION
        The inter-site transports of the forest read over LDAP from CN=Inter-Site Transports,
        CN=Sites of its configuration partition: IP (RPC over IP) and SMTP, whether their site links
        are all bridged (Bridge all site links) and whether the schedules of the site links are
        ignored.

        Read once by directory: -Directory with a directory read again (Get-HMADDirectory) gives
        the changes made since.
    .PARAMETER Name
        Only these transports, by their name: IP, SMTP (wildcards).
    .PARAMETER Directory
        The domain (Get-HMADDirectory, Import-HMADDirectory), already read.
    .PARAMETER Server
        Domain controller to read the forest from: its DNS name. By default, the domain of the
        computer.
    .PARAMETER Credential
        Account to read the forest with, instead of the current identity (Kerberos).
    .PARAMETER UseSsl
        LDAPS (port 636): the certificate of the server must be trusted by the system.
    .EXAMPLE
        Get-HMADReplicationTransport | Format-Table Name, BridgeAllSiteLinks, IgnoreSchedules
    .OUTPUTS
        GPOToolsReplicationTransport
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/get-hmadreplicationtransport/
    .LINK
        Get-HMADReplicationSiteLink
    .LINK
        Get-HMADReplicationSiteLinkBridge
    #>
    [CmdletBinding(DefaultParameterSetName = 'Domain')]
    [OutputType([GPOToolsReplicationTransport])]
    # Its name before HMAD 1.0.0.
    [Alias('Get-PSGPOReplicationTransport')]
    param(
        [Parameter(Position = 0)]
        [string[]]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Directory')]
        [GPOToolsDirectory]$Directory,

        [Parameter(ParameterSetName = 'Domain')]
        [string]$Server,

        [Parameter(ParameterSetName = 'Domain')]
        [pscredential]$Credential,

        [Parameter(ParameterSetName = 'Domain')]
        [switch]$UseSsl
    )

    $Directory = Resolve-PSGPOCommandDirectory -Directory $Directory -BoundParameters $PSBoundParameters
    foreach ($transport in $Directory.GetReplicationTopology().Transports) {
        if ($Name -and -not @($Name | Where-Object { Test-PSGPONameMatch -Name $transport.Name -Pattern $_ }).Count) { continue }
        $transport
    }
}
