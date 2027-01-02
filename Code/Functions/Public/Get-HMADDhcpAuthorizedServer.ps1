function Get-HMADDhcpAuthorizedServer {
    <#
    .SYNOPSIS
        The DHCP servers authorized in a domain: the DHCP servers of Windows give addresses only
        once authorized.
    .DESCRIPTION
        The servers Active Directory lists in CN=NetServices,CN=Services of the configuration of
        the forest, as Get-DhcpServerInDC gives them: an object dHCPClass by server and its
        addresses (dhcpServers), and the older list of CN=DhcpRoot. A DHCP server of Windows member
        of the domain gives no address while it is not authorized; Kea and ISC dhcpd do not read
        it.
    .PARAMETER DnsName
        Only these servers, by their DNS name (wildcards).
    .PARAMETER Directory
        The domain (Get-HMADDirectory, Import-HMADDirectory), already read.
    .PARAMETER Server
        Domain controller to read the domain from: its DNS name. By default, the domain of the
        computer.
    .PARAMETER Credential
        Account to read the domain with, instead of the current identity (Kerberos).
    .PARAMETER UseSsl
        LDAPS (port 636): the certificate of the server must be trusted by the system.
    .EXAMPLE
        Get-HMADDhcpAuthorizedServer -Server dc.hardenbox.labo
    .OUTPUTS
        GPOToolsDhcpAuthorizedServer
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/get-hmaddhcpauthorizedserver/
    .LINK
        Add-HMADDhcpAuthorizedServer
    .LINK
        Remove-HMADDhcpAuthorizedServer
    #>
    [CmdletBinding(DefaultParameterSetName = 'Domain')]
    [OutputType([GPOToolsDhcpAuthorizedServer])]
    # Its name before HMAD 1.0.0.
    [Alias('Get-PSGPODhcpAuthorizedServer')]
    param(
        [Parameter(Position = 0)]
        [string[]]$DnsName,

        [Parameter(Mandatory, ParameterSetName = 'Directory')]
        [GPOToolsDirectory]$Directory,

        [Parameter(ParameterSetName = 'Domain')]
        [string]$Server,

        [Parameter(ParameterSetName = 'Domain')]
        [pscredential]$Credential,

        [Parameter(ParameterSetName = 'Domain')]
        [switch]$UseSsl
    )

    try {
        $Directory = Resolve-PSGPOCommandDirectory -Directory $Directory -BoundParameters $PSBoundParameters
        foreach ($each in @(Get-PSGPODhcpAuthorizedServerList -Directory $Directory)) {
            if ($DnsName -and -not @($DnsName | Where-Object { $each.DnsName -like $_.TrimEnd('.') }).Count) { continue }
            $each
        }
    } catch {
        $PSCmdlet.ThrowTerminatingError([System.Management.Automation.ErrorRecord]::new([System.InvalidOperationException]::new($_.Exception.GetBaseException().Message, $_.Exception), 'PSGPOGetDhcpAuthorizedServer', 'ReadError', $null))
    }
}
