{ pkgs, ... }:

{
  environment.systemPackages = (
    with pkgs;
    [
      onlyoffice-desktopeditors
      obsidian
      evince
      libreoffice-fresh
    ]
  );
}
