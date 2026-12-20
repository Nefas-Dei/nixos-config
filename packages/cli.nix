{ pkgs, ... }:

{
  environment.systemPackages = (
    with pkgs;
    [
      bat
      neovim
      tree
      yazi
      eza
      zsh-autosuggestions
      zsh-history-substring-search
      zsh-syntax-highlighting
      zoxide
      rclone
      poppler-utils
    ]
  );

  environment.etc."zsh-history-substring-search.zsh".source =
    "${pkgs.zsh-history-substring-search}/share/zsh-history-substring-search/zsh-history-substring-search.zsh";
}
