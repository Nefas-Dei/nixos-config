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

  environment.systemPackages = (
    with pkgs;
    [
      fzf
      git
      vim
      pciutils
      kitty
      zsh
      killall
      
    ]
  );
  environment.variables.TERMINAL = "kitty";

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    histSize = 50000;
    histFile = "$HOME/.zsh_history";

    interactiveShellInit = ''
      source ${pkgs.zsh-history-substring-search}/share/zsh-history-substring-search/zsh-history-substring-search.zsh
    '';
  };

  users.users.idleshade.shell = pkgs.zsh;
  environment.shells = [ pkgs.zsh ];

  programs.fzf = {
    fuzzyCompletion = true;
    keybindings = true;
  };
}
