{ pkgs, ... }:

{
  environment.systemPackages = (
    with pkgs;
    [
      (polybar.override {
        pulseSupport = true;
        nlSupport = true;
        alsaSupport = true;
      })

      # layan-gtk-theme
      # gtk-engine-murrine
      xfce4-clipman-plugin
      xfce4-screenshooter
      rofi
      polybar
      qogir-icon-theme
      tela-circle-icon-theme
      fastfetch
      flameshot
      brightnessctl
      playerctl
      pavucontrol
      libnotify
      nerd-fonts.jetbrains-mono
      cava
      eww
      # dunst
      jq
      xinput
      brightnessctl
      wmctrl
      maim
      imagemagick
      gammastep
      caffeine-ng

      # Panels
      xfce4-whiskermenu-plugin
      xfce4-genmon-plugin
      xfce4-pulseaudio-plugin
      xfce4-docklike-plugin
      xfce4-places-plugin

    ]
  )
  # ++ [
  #   pkgs.nixos-artwork.wallpapers.simple-blue
  # ]
  ;
  # environment.pathsToLink = [ "/share/backgrounds/nixos" ];

  programs.kdeconnect = {
    enable = true;
    # On Xfce4, use the standard KDE Connect package (its system tray icon works in Xfce's Status Tray)
    package = pkgs.kdePackages.kdeconnect-kde;
  };
  programs.i3lock = {
    enable = true; # keeps the PAM entry so unlocking works
    package = pkgs.i3lock-color;
  };
}
