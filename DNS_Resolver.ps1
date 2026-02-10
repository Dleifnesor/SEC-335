# Takes network prefix and DNS server as parameters
param($NetworkPrefix, $DnsServer)

# Loop through IP addresses 1-254
1..254 | ForEach-Object {

    # Perform reverse DNS lookup on each IP, suppress errors
    $result = Resolve-DnsName -DnsOnly "$NetworkPrefix.$_" -Server $DnsServer -ErrorAction Ignore
    
    # Output hostname if PTR record exists
    if ($result) { $result.NameHost }
}

#Usage .\DNS_Resolver.ps1 192.168.3(network address) 192.168.4.5 (DNS Server)
