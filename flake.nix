{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix"; 
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: 
  let
    lib = inputs.nixpkgs.lib;

    system = "x86_64-linux";
    hosts = [ 
      "mipha" "daruk"# "revali" "urbosa" 
      "browntown" #"folkistan"  
    ];

    enabledUserModules = hostname: 
    let 
      vars = import ./host/${hostname}/vars.nix; 
    in
      lib.mapAttrsToList ( name: _: ./user + "/${name}/enabled.nix") (
        lib.filterAttrs ( name: _: builtins.elem name vars.enabledUsers ) 
        userModules
      );

    minimalUserModules = lib.mapAttrsToList ( name: _: ./user + "/${name}" ) userModules;

    userModules = 
      #lib.mapAttrsToList (name: _: ./user + "/${name}")
        (lib.filterAttrs
          (name: type: type == "directory" )
          (builtins.readDir ./user));

    mkHost = hostname: 
    let 
      vars = import ./host/${hostname}/vars.nix;
    in lib.nixosSystem {
      inherit system;
      specialArgs = { inherit hostname inputs vars; };
      modules = [
        ./module/default.nix
        ./host/${hostname}/configuration.nix
        ./host/${hostname}/hardware-configuration.nix
        inputs.disko.nixosModules.disko
        inputs.sops-nix.nixosModules.sops
        inputs.home-manager.nixosModules.default {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = { inherit inputs; };
            backupFileExtension = "bak";
          };
        }
      ] ++ enabledUserModules hostname
        ++ minimalUserModules;
    };
  in
  {
    nixosConfigurations = lib.genAttrs hosts mkHost;
  };
}
