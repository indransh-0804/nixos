{
  flake.modules.homeManager.editor =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    {
      programs.neovim = {
        enable = true;
        defaultEditor = true;
        sideloadInitLua = true;
        viAlias = true;
        vimAlias = true;
        extraPackages = with pkgs; [
          # language server
          rust-analyzer
          lua-language-server
          taplo
          yaml-language-server
          nixd
          vscode-json-languageserver

          # formatters
          oxfmt
          stylua
          rustfmt
          nixfmt

          # linters
          clippy
          statix
          shellcheck

          tree-sitter
          cargo
          gcc
          rustc
        ];
      };
      xdg.configFile."nvim" = {
        enable = true;
        recursive = true;
        source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.nixos/config/nvim";
      };
    };
}
