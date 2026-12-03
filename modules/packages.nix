{ pkgs, ... }:

{
  users.users.idleshade = {
    isNormalUser = true;
    description = "Quanta";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = [ ];
  };

  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages =
    (with pkgs; [
      git
      vim
      pciutils
      zed-editor
      opencode
      kitty
      rofi
      polybar
      qogir-icon-theme
      tela-circle-icon-theme
      neovim
      tree
      yazi
      cargo
      rustc
      gcc-arm-embedded
      fastfetch
      nixd
      perf
      clang
      clang-tools
      nil
      bat
      rclone
      eza
      zsh-autosuggestions
      zsh-history-substring-search
      zsh-syntax-highlighting
      zoxide
      layan-gtk-theme
      gtk-engine-murrine
      xfce4-clipman-plugin
      xfce4-screenshooter
      flameshot
      brightnessctl
      playerctl
      pavucontrol
      libnotify
    ])
    ++ [
      pkgs.nixos-artwork.wallpapers.simple-blue
    ];
  environment.pathsToLink = [
    "/share/backgrounds/nixos
     "
  ];
  environment.variables.EDITOR = "zeditor";
  system.fsPackages = [ pkgs.rclone ];
  xdg.mime.defaultApplications = {
    "text/plain" = "dev.zed.Zed.desktop";
    "application/x-zerosize" = "dev.zed.Zed.desktop";
  };
  environment.variables.TERMINAL = "kitty";

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    histSize = 10000;
    histFile = "$HOME/.zsh_history";
  };

  users.users.idleshade.shell = pkgs.zsh;
  environment.shells = [ pkgs.zsh ];

  programs.kdeconnect = {
    enable = true;
    # On Xfce4, use the standard KDE Connect package (its system tray icon works in Xfce's Status Tray)
    package = pkgs.kdePackages.kdeconnect-kde;
  };

}
