{ ... }:
{
  # Filerna länkas en och en, så att Noctalia kan skriva noctalia.toml
  # (färgerna) i samma mapp.
  home.file.".config/umbriel/config.toml".source = ./config.toml;
  home.file.".config/umbriel/animation.toml".source = ./animation.toml;
  home.file.".config/umbriel/autostart.toml".source = ./autostart.toml;
  home.file.".config/umbriel/keybinds.toml".source = ./keybinds.toml;
  home.file.".config/umbriel/input.toml".source = ./input.toml;
  home.file.".config/umbriel/display.toml".source = ./display.toml;
  home.file.".config/umbriel/layout.toml".source = ./layout.toml;
  home.file.".config/umbriel/rules.toml".source = ./rules.toml;
  home.file.".config/umbriel/misc.toml".source = ./misc.toml;
}
