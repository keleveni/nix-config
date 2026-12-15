{ pkgs, ... }:

# 端末共通のパッケージ。設定ファイルは含めない。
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
    # Homebrew 版を使う。
  ];
}
