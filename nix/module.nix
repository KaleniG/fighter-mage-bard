# The same module for NixOS and Home Manager; they only differ in where packages go.
packagesPath:
{ config, lib, pkgs, ... }:

let
  cfg = config.programs.fighter-mage-bard;
in
{
  options.programs.fighter-mage-bard = {
    enable = lib.mkEnableOption "Fighter Mage Bard, an Android game, in a small Android machine. The game itself is installed afterwards, with `fighter-mage-bard install`";

    gameFolder = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      example = "$HOME/Games/FighterMageBard";
      description = "The folder the game and its progress are kept in. null means ~/.local/share/fighter-mage-bard.";
    };

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.callPackage ../package.nix { inherit (cfg) gameFolder; };
      defaultText = lib.literalExpression "pkgs.callPackage ./package.nix { inherit (config.programs.fighter-mage-bard) gameFolder; }";
      description = "The package with the launcher, the app menu entry and the icon.";
    };
  };

  config = lib.mkIf cfg.enable (lib.setAttrByPath packagesPath [ cfg.package ]);
}
