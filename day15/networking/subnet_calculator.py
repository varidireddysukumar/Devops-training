
import ipaddress

def calculate_subnet(ip_cidr):
    try:
        network = ipaddress.ip_network(ip_cidr, strict=False)

        if network.version != 4:
            print("Please enter an IPv4 address.")
            return

        print("\n========== SUBNET REPORT ==========")

        print("Input              :", ip_cidr)
        print("Network Address    :", network.network_address)
        print("Subnet Mask        :", network.netmask)
        print("CIDR Prefix        :", f"/{network.prefixlen}")
        print("Broadcast Address  :", network.broadcast_address)
        print("Total Addresses    :", network.num_addresses)

        if network.prefixlen <= 30:
            print("First Usable IP    :", network.network_address + 1)
            print("Last Usable IP     :", network.broadcast_address - 1)
            print("Usable Hosts       :", network.num_addresses - 2)

        elif network.prefixlen == 31:
            print("Point-to-point     : /31 network")
            print("Usable Endpoints   :", network.num_addresses)

        else:
            print("Host Route         : /32")
            print("Single Address     :", network.network_address)

        print("===================================\n")

    except ValueError as error:
        print("Invalid IP/CIDR:", error)


ip_cidr = input("Enter IPv4 address with CIDR: ")
calculate_subnet(ip_cidr)
