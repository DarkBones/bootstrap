{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    sops-nix.url = "github:Mic92/sops-nix";
  };

  outputs = { nixpkgs, sops-nix, ... }: {
    nixosConfigurations.rig = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        sops-nix.nixosModules.sops
        ({ pkgs, ... }: {
          users.users.bas = {
            isNormalUser = true;
            extraGroups = [ "wheel" "video" "audio" "input" ];
            shell = pkgs.zsh;
          };

          services.openssh.enable = true;

          sops.age = {
            generateKey = true;
            keyFile = "/var/lib/sops-nix/key.txt";
          };

          programs.motd = {
            enable = true;
            text = "Age pubkey: cat /var/lib/sops-nix/key.txt.pub";
          };
        })
      ];
    };
  };
}
