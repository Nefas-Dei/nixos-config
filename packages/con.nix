{ pkgs, ... }:

{
  environment.systemPackages = (
    with pkgs;
    [
      onlyoffice-desktopeditors

      evince
      libreoffice-stable
    ]
  );
}
