{ pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      nerd-fonts.symbols-only
      nerd-fonts.jetbrains-mono
      font-awesome
      noto-fonts-color-emoji
      corefonts
    ];

    fontconfig = {
      enable = true;
      defaultFonts.monospace = [
        "JetBrainsMono Nerd Font"
        "Symbols Nerd Font"
      ];
    };
  };
}
