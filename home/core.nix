{pkgs, ...}: {
  home.packages = with pkgs; [
    bat
    fd
    ripgrep
    jq
    zoxide
    tldr
    dust
    abtop

    gh
    git-absorb
    sprite
    just
    just-lsp
    uv
    nodejs_24
    pi-coding-agent

    nixd
    alejandra
    statix
    typescript-language-server

    temporal-cli
  ];

  programs = {
    btop.enable = true;

    eza = {
      enable = true;
      git = true;
      icons = "auto";
      enableZshIntegration = true;
    };
  };
}
