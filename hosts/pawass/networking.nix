{...}: {
  networking = {
    useDHCP = false;
    useNetworkd = true;
    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];
    extraHosts = ''
      145.79.141.177 jaber.taiwan1989.xyz pawass
    '';

    firewall = {
      enable = true;
      allowedTCPPorts = [80 443];
      allowedUDPPorts = [443];
    };
  };

  systemd.network = {
    enable = true;

    networks."10-ens18" = {
      matchConfig.Name = "ens18";
      linkConfig.RequiredForOnline = "routable";
      address = [
        "145.79.141.177/24"
        "2a07:54c1:c000:2137:145:79:141:177/44"
      ];
      routes = [
        {
          Gateway = "145.79.141.1";
        }
        {
          Destination = "::/0";
          Gateway = "2a07:54c1:c000::1";
        }
      ];
      networkConfig = {
        DHCP = "no";
        IPv6AcceptRA = false;
      };
    };
  };
}
