{
  description = "Fighter Mage Bard, an Android game, on a PC with keyboard, mouse or gamepad";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = rec {
        fighter-mage-bard = pkgs.callPackage ./package.nix { };
        default = fighter-mage-bard;
      };

      overlays.default = final: _prev: {
        fighter-mage-bard = final.callPackage ./package.nix { };
      };

      # programs.fighter-mage-bard.enable = true;
      nixosModules.default = import ./nix/module.nix [ "environment" "systemPackages" ];
      homeManagerModules.default = import ./nix/module.nix [ "home" "packages" ];

      checks.${system} = {
        build = self.packages.${system}.default;
        shellcheck = pkgs.runCommand "shellcheck" { } ''
          ${pkgs.shellcheck}/bin/shellcheck ${./fighter-mage-bard} ${./make-zip} ${./android/build.sh}
          touch $out
        '';
      };
    };
}
