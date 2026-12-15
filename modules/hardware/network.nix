{
  flake.modules.nixos.network = { pkgs, ... }: {
    networking = {
      nameservers = [
        "1.1.1.1#cloudflare-dns.com"
        "2606:4700:4700::1111#cloudflare-dns.com"
        "9.9.9.9#dns.quad9.net"
        "2620:fe::fe#dns.quad9.net"
      ];
      networkmanager = {
        enable = true;
        dns = "systemd-resolved";
        wifi = {
          macAddress = "stable";
          powersave = false; 
        };
      };
    };

    services.resolved = {
      enable = true;
      dnsovertls = "true"; # or "opportunistic" if you roam on restrictive networks
      dnssec = "allow-downgrade";
      llmnr = "false";
      domains = [ "~." ];
      fallbackDns = [
        "1.0.0.1#cloudflare-dns.com"
        "149.112.112.112#dns.quad9.net"
      ];
    };

    environment.systemPackages = with pkgs; [
      iw
      dig
      tcpdump
      ethtool
      iperf3
    ];
  };
}
