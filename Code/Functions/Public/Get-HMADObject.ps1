function Get-HMADObject {
    <#
    .SYNOPSIS
        Gives the objects of a container: its users, groups, computers, contacts and other objects.
    .DESCRIPTION
        The objects of a container of the domain, as the list of Active Directory Users and
        Computers shows them, by name: the users (GPOToolsUser), the groups (GPOToolsGroup), the computers
        and the managed service accounts (GPOToolsComputer), the contacts (GPOToolsContact), and the other
        objects (GPOToolsObject: a printer, a shared folder...). ObjectClass gives the class of each.

        One level only, and not the containers of the container (its organizational units and
        containers): the tree of the domain has them (Get-HMADDirectory, GetContainers()), and
        they can be piped to this command to read their objects. The objects kept for the advanced
        view (showInAdvancedViewOnly) with -Advanced.

        The container is read from the domain controller when the command runs (one search, paged),
        never kept: a domain of many objects is read container by container. With -Directory, the
        domain already read; else it is read first (-Server, else the domain of the computer). A
        directory imported from a file (Import-HMADDirectory) gives the objects it holds.
    .PARAMETER Container
        Distinguished name of the container: an organizational unit, a container (CN=Users...),
        the domain. The root of the domain by default.
    .PARAMETER Type
        Only the objects of these types: User, Group, Computer, Contact, Other.
    .PARAMETER Advanced
        Also the objects kept for the advanced view of Active Directory Users and Computers.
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
        Get-HMADObject -Container 'CN=Users,DC=corp,DC=contoso,DC=com'
    .EXAMPLE
        # Linux, Samba AD: a Kerberos ticket first
        kinit administrator@HARDENBOX.LABO
        $domain = Get-HMADDirectory -Server dc.hardenbox.labo -SkipGpo
        Get-HMADObject -Directory $domain -Container "CN=Users,$($domain.Domain.DistinguishedName)" -Type User | Where-Object IsDisabled
    .EXAMPLE
        # The computers of every container of the domain
        $domain.GetContainers() | Get-HMADObject -Directory $domain -Type Computer |
            Format-Table Name, OperatingSystem, IsDisabled, DistinguishedName
    .OUTPUTS
        GPOToolsObject
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/get-hmadobject/
    .LINK
        Get-HMADDirectory
    #>
    [CmdletBinding(DefaultParameterSetName = 'Domain')]
    [OutputType([GPOToolsObject])]
    # Its name before HMAD 1.0.0.
    [Alias('Get-PSGPOObject')]
    param(
        [Parameter(Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('DistinguishedName')]
        [string]$Container,

        [ValidateSet('User', 'Group', 'Computer', 'Contact', 'Other')]
        [string[]]$Type,

        [switch]$Advanced,

        [Parameter(Mandatory, ParameterSetName = 'Directory')]
        [GPOToolsDirectory]$Directory,

        [Parameter(ParameterSetName = 'Domain')]
        [string]$Server,

        [Parameter(ParameterSetName = 'Domain')]
        [pscredential]$Credential,

        [Parameter(ParameterSetName = 'Domain')]
        [switch]$UseSsl
    )

    begin {
        if (-not $Directory) {
            $read = @{}
            foreach ($name in 'Server', 'Credential', 'UseSsl') { if ($PSBoundParameters.ContainsKey($name)) { $read[$name] = $PSBoundParameters[$name] } }
            $Directory = Get-HMADDirectory @read -SkipGpo -ErrorAction Stop
        }
    }

    process {
        $dn = if ($Container) { $Container } else { $Directory.Domain.DistinguishedName }
        foreach ($object in $Directory.GetObjects($dn, [bool]$Advanced)) {
            if ($Type -and $Type -notcontains (Get-PSGPOObjectKind -Object $object)) { continue }
            $object
        }
    }
}
