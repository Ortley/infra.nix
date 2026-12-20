{
  home-manager.users.ortley = { lib, pkgs, ...}: {
    home.stateVersion = lib.trivial.release;
    home.packages = with pkgs; [
      python315
    ];
  };
}
