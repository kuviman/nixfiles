{ pkgs, ... }:

let
  singleLuaPlugin = { path, main ? false }:
    let
      name = pkgs.lib.removeSuffix ".lua" (baseNameOf path);
    in
    pkgs.vimUtils.buildVimPlugin {
      inherit name;
      src = pkgs.runCommand (name + "-src") { } (
        if main then ''
          mkdir -p $out/lua
          cp ${path} $out/lua/init.lua
        '' else ''
          mkdir -p $out/lua
          cp ${path} $out/lua/${name}.lua
        ''
      );
      doCheck = false;
    };
in
pkgs.wrapNeovim pkgs.neovim-unwrapped {
  configure = {
    customRC = ''
      lua require("init")
    '';
    packages.myVimPackage = with pkgs.vimPlugins; {
      start = [
        (singleLuaPlugin { path = ./my-colorscheme.lua; })
        (singleLuaPlugin { path = ./my-config.lua; main = true; })
        nvim-dap
        nvim-dap-ui
        nvim-nio
        vim-abolish
        onedark-nvim
        vim-fugitive
        lazygit-nvim
        toggleterm-nvim
        auto-session
        hop-nvim
        trouble-nvim
        direnv-vim
        gitsigns-nvim
        nvim-web-devicons
        indent-blankline-nvim
        nvim-colorizer-lua
        nvim-lspconfig
        fidget-nvim
        nvim-cmp
        nvim-autopairs
        luasnip
        cmp_luasnip
        cmp-nvim-lua
        cmp-nvim-lsp
        cmp-buffer
        cmp-path
        cmp-cmdline
        comment-nvim
        nvim-tree-lua
        telescope-nvim
        which-key-nvim
        rustaceanvim
        lean-nvim
        nvim-surround
        nvim-treesitter.withAllGrammars
        nvim-treesitter-context
        haskell-tools-nvim
        dressing-nvim
        none-ls-nvim
        cellular-automaton-nvim
        (pkgs.vimUtils.buildVimPlugin {
          name = "kast.nvim";
          src = pkgs.fetchFromGitea {
            domain = "codeberg.org";
            owner = "reym";
            repo = "kast.nvim";
            rev = "9ab1660615a6f0f2e34b8e3d475245e626db52d1";
            hash = "sha256-0tIP6raUfLSNh2J5qjoa6i0UxOQtTMsNQkR1KM+WvjQ=";
          };
        })
        (pkgs.vimUtils.buildVimPlugin {
          name = "kast.nvim";
          src = pkgs.fetchFromGitHub {
            owner = "jfecher";
            repo = "ante.vim";
            rev = "0eefe7d4c177b9fba5628c44dbbcc71c839604df";
            hash = "sha256-CIOT2yAR74uf8znTpBnl7ZBQnLwk/Le7BYUqfNLMJDw=";
          };
        })
        futhark-vim
        conjure
      ];
      opt = [
        vim-visual-multi
      ];
    };
  };
}
