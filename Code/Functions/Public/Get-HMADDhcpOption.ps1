function Get-HMADDhcpOption {
    <#
    .SYNOPSIS
        The options a DHCP server gives its clients: of the server (every scope), of a scope, of a
        reservation, of a policy.
    .DESCRIPTION
        The options set at one level, by their code: their name as the DHCP console of Windows gives
        it (Router, DNS Servers, DNS Domain Name...), their type and values. A client gets those of
        its reservation, then of its scope, then of the server. The lease duration is a property of
        the scope (Get-HMADDhcpScope), not an option here. Kea: the option-data of the global
        configuration, of a subnet, of a reservation. ISC dhcpd: the option statements of
        dhcpd.conf. All the options of the level are given, those of its policies and of the user
        and vendor classes (Windows) too, as the DHCP console of Windows lists them: -PolicyName,
        -VendorClass and -UserClass choose among them ('' for none).
    .PARAMETER DhcpServer
        The options of the server (Get-HMADDhcpServer).
    .PARAMETER Scope
        The options of a scope (Get-HMADDhcpScope).
    .PARAMETER Reservation
        The options of a reservation (Get-HMADDhcpReservation).
    .PARAMETER Policy
        The options of a policy (Get-HMADDhcpPolicy).
    .PARAMETER OptionId
        Only these options, by their code: 3 (Router), 6 (DNS Servers), 15 (DNS Domain Name).
    .PARAMETER PolicyName
        Only the options of this policy; '': those given to every client.
    .PARAMETER VendorClass
        Only the options of this vendor class (Windows); '': the standard options.
    .PARAMETER UserClass
        Only the options of this user class (Windows); '': those of no user class.
    .EXAMPLE
        Get-HMADDhcpServer -ComputerName dhcp1.contoso.com | Get-HMADDhcpOption
    .EXAMPLE
        $scope | Get-HMADDhcpOption -OptionId 3, 6
    .EXAMPLE
        $scope | Get-HMADDhcpPolicy -Name Phones | Get-HMADDhcpOption
    .OUTPUTS
        GPOToolsDhcpOption
    .LINK
        https://jm2k69.github.io/HMAD/en/reference/commands/get-hmaddhcpoption/
    .LINK
        Set-HMADDhcpOption
    #>
    [CmdletBinding(DefaultParameterSetName = 'Server')]
    [OutputType([GPOToolsDhcpOption])]
    # Its name before HMAD 1.0.0.
    [Alias('Get-PSGPODhcpOption')]
    param(
        [Parameter(Mandatory, Position = 0, ValueFromPipeline, ParameterSetName = 'Server')]
        [GPOToolsDhcpServer]$DhcpServer,

        [Parameter(Mandatory, Position = 0, ValueFromPipeline, ParameterSetName = 'Scope')]
        [GPOToolsDhcpScope]$Scope,

        [Parameter(Mandatory, Position = 0, ValueFromPipeline, ParameterSetName = 'Reservation')]
        [GPOToolsDhcpReservation]$Reservation,

        [Parameter(Mandatory, Position = 0, ValueFromPipeline, ParameterSetName = 'Policy')]
        [GPOToolsDhcpPolicy]$Policy,

        [int[]]$OptionId,

        [AllowEmptyString()]
        [string]$PolicyName,

        [AllowEmptyString()]
        [string]$VendorClass,

        [AllowEmptyString()]
        [string]$UserClass
    )

    process {
        try {
            $options = switch ($PSCmdlet.ParameterSetName) {
                'Server' { $DhcpServer.ReadOptions($null, '') }
                'Scope' { (Get-PSGPODhcpObjectServer -InputObject $Scope).ReadOptions($Scope, '') }
                'Reservation' {
                    $server = Get-PSGPODhcpObjectServer -InputObject $Reservation
                    $server.ReadOptions((Resolve-PSGPODhcpScope -DhcpServer $server -ScopeId $Reservation.ScopeId), $Reservation.IPAddress)
                }
                'Policy' {
                    $server = Get-PSGPODhcpObjectServer -InputObject $Policy
                    $scope = if ($Policy.ScopeId) { Resolve-PSGPODhcpScope -DhcpServer $server -ScopeId $Policy.ScopeId }
                    @($server.ReadOptions($scope, '') | Where-Object PolicyName -EQ $Policy.Name)
                }
            }
            foreach ($option in @($options)) {
                if ($OptionId -and $option.OptionId -notin $OptionId) { continue }
                if ($PSBoundParameters.ContainsKey('PolicyName') -and "$($option.PolicyName)" -ne $PolicyName) { continue }
                if ($PSBoundParameters.ContainsKey('VendorClass') -and "$($option.VendorClass)" -ne $VendorClass) { continue }
                if ($PSBoundParameters.ContainsKey('UserClass') -and "$($option.UserClass)" -ne $UserClass) { continue }
                $option
            }
        } catch {
            $PSCmdlet.WriteError([System.Management.Automation.ErrorRecord]::new([System.InvalidOperationException]::new($_.Exception.GetBaseException().Message, $_.Exception), 'PSGPOGetDhcpOption', 'ReadError', $null))
        }
    }
}
