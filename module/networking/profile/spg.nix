{ config, ... }:
{
  
  networking.networkmanager.ensureProfiles.profiles = {
    "spg" = {
      connection = {
        id = "spg";
        type = "wifi";
        autoconnect = true;
      };
      wifi = {
        mode = "infrastructure";
        ssid = config.sops.secrets."nmprofile/spg/ssid";
      };
      wifi-security = {
        auth-alg = "open";
        key-mgmt = "wpa-eap";
      };
      "802-1x" = {
        eap = "peap;";
        phase2-auth = "mschapv2";
        identity = config.sops.secrets."nmprofile/spg/identity";
        password = config.sops.secrets."nmprofile/spg/password";
        ca-cert = "/etc/ssl/certs/ca-certificates.crt";
      };
      ipv4.method = "auto";
      ipv6.method = "auto";
    };
  };
}
