{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # Plugins formerly managed by lazy.nvim, all pinned through the flake.
    plugins = with pkgs.vimPlugins; [
      dracula-nvim
      vim-sleuth
      gitsigns-nvim
      which-key-nvim
      telescope-nvim
      plenary-nvim
      telescope-fzf-native-nvim
      telescope-ui-select-nvim
      lazydev-nvim
      luvit-meta
      nvim-lspconfig
      fidget-nvim
      conform-nvim
      nvim-cmp
      luasnip
      cmp_luasnip
      cmp-nvim-lsp
      cmp-path
      todo-comments-nvim
      mini-nvim
      vim-visual-multi
      (nvim-treesitter.withPlugins (p: with p; [
        bash
        c
        diff
        html
        lua
        luadoc
        markdown
        markdown_inline
        query
        vim
        vimdoc
      ]))
    ];

    # Language servers and formatter exposed only to Neovim's PATH,
    # replacing runtime installs by mason.nvim.
    extraPackages = with pkgs; [
      deno
      elixir-ls
      fd
      git
      lua-language-server
      pyright
      ripgrep
      stylua
      typescript-language-server
    ];

    extraLuaConfig = builtins.readFile ../../../../nvim/init.lua;
  };

  xdg.configFile."nvim/ftdetect".source = ../../../../nvim/ftdetect;
  xdg.configFile."nvim/syntax".source = ../../../../nvim/syntax;
}
