{ config, hostname, pkgs, ... }:
{
  networking.networkmanager.enable = true;

  # DNS chain:
  #   apps -> 127.0.0.1:53 (dnsproxy) -> DoH upstream
  #                                   -> 127.0.0.1:5353 (dnsmasq) -> DHCP-provided DNS
  #
  # /etc/resolv.conf points only at dnsproxy. The network's own (DHCP) DNS
  # servers are kept in /etc/resolv.dhcp.conf, which only dnsmasq reads, so
  # nothing can loop back into dnsproxy.
  networking.nameservers = [ "127.0.0.1" ];
  services.resolved.enable = false;
  networking.networkmanager.dns = "none";

  # With dns = "none", NetworkManager never hands DHCP DNS servers to
  # resolvconf, so /etc/resolv.dhcp.conf was never populated. This dispatcher
  # writes them there on every connect / lease change.
  networking.networkmanager.dispatcherScripts = [
    {
      type = "basic";
      source = pkgs.writeShellScript "dhcp-dns-to-dnsmasq" ''
        export PATH=${pkgs.coreutils}/bin

        case "$2" in
          up|dhcp4-change|dhcp6-change) ;;
          *) exit 0 ;;
        esac

        out=/etc/resolv.dhcp.conf
        tmp=$(mktemp "$out.XXXXXX")

        for s in $DHCP4_DOMAIN_NAME_SERVERS $DHCP6_DHCP6_NAME_SERVERS; do
          case "$s" in
            127.*|::1) continue ;;   # never point dnsmasq back at ourselves
          esac
          echo "nameserver $s" >> "$tmp"
        done

        if [ -s "$tmp" ]; then
          chmod 644 "$tmp"
          mv "$tmp" "$out"
        else
          rm -f "$tmp"
        fi
      '';
    }
  ];

  # Make sure the file exists at boot so dnsmasq has something to watch.
  systemd.tmpfiles.rules = [
    "f /etc/resolv.dhcp.conf 0644 root root -"
  ];

  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = false;
    settings = {
      port = 5353;
      listen-address = "127.0.0.1";
      bind-interfaces = true;
      resolv-file = "/etc/resolv.dhcp.conf";
    };
  };

  services.dnsproxy = {
    enable = true;
    settings = {
      listen-addrs = [ "127.0.0.1" ];
      listen-ports = [ 53 ];

      upstream = [
        config.sops.secrets."urls/doh/${hostname}"
        "127.0.0.1:5353"
      ];

      bootstrap = [
        "127.0.0.1:5353"
      ];

      upstream-mode = "load_balance";   # was "upstream-mod" (typo)
    };
  };
}

