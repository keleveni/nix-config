{ ... }:

# macOS 用。パッケージのみを Nix で管理し、dotfiles（.zshrc / .gitconfig / .config）は
# dotfiles リポジトリの install.sh による symlink のまま触らない。
{
  home.username = "kodai_kumatani_yume";
  home.homeDirectory = "/Users/kodai_kumatani_yume";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
