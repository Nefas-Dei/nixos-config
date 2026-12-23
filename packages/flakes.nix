{ inputs, pkgs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
in
{
  environment.systemPackages = [
    inputs.thorium.packages.${system}.thorium-avx2
    inputs.rustidian.packages.${system}.default

    # Menu entry, since the flake doesn't ship one
    (pkgs.makeDesktopItem {
      name = "rustidian";
      desktopName = "Rustidian";
      exec = "rustidian %f";
      icon = "${inputs.rustidian}/docs/brand/themes/signature.png";
      categories = [
        "Office"
        "TextEditor"
      ];
    })
  ];
}
