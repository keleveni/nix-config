{ pkgs, ... }:

# 全端末（NixOS / macOS）で共通のパッケージ。設定ファイルは含めない。
{
  home.packages = with pkgs; [
    neovim
    git
    gh
    ghq
    fzf
    ripgrep # telescope live_grep
    fd # telescope find_files
    starship
    # mise は含めない: Darwin では依存の direnv がキャッシュ無しでテストが止まる。
    # macOS は Homebrew 版を使い、NixOS は kodaikumatani.nix で入れる。
  ];
}
