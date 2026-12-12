{ pkgs, ... }:
{
  programs.zed-editor = {
    enable = true;
    extensions = [
      "nix"
      "kdl"
      "toml"
      "html"
      "git-firefly"
      "jsonnet"
      "jsonl"
      "latex"
    ];

    userSettings = {
      ui_font_family = "JetBrainsMono Nerd Font";
      ui_font_size = 16;
      ui_font_weight = 200;

      buffer_font_family = "JetBrains Mono";
      buffer_font_size = 14;
      buffer_font_weight = 400;
      buffer_line_height = "standard";

      lsp = {
        nixd = {
          binary.path_lookup = true;
        };
        nil = {
          binary.path_lookup = true;
        };

        texlab = {
          settings.texlab = {
            build = {
              onSave = true;
              forwardSearchAfter = true;
            };
            forwardSearch = {
              executable = "zathura";
              args = [
                "--synctex-forward"
                "%l:1:%f"
                "-x"
                "zeditor %%{input}:%%{line}"
                "%p"
              ];
            };
          };
        };
      };
    };
  };

  programs.zed-editor-extensions = {
    enable = true;
    packages = with pkgs.zed-extensions; [
      carbonfox
      catppuccin
      catppuccin-blur
      one-dark-pro
      catppuccin-icons
      jetbrains-new-ui-icons
      material-icon-theme
    ];
  };

  programs.zathura.enable = true;

  home.packages = [
    pkgs.nixd
    pkgs.nil
    pkgs.texlab
    (pkgs.texliveMedium.withPackages (ps: with ps; [
      preprint
      titlesec
      enumitem
      fancyhdr
      marvosym
      lm
      babel-swedish
      hyphen-swedish
    ]))
  ];
}
