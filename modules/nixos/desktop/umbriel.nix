{ inputs, ... }:
{
  imports = [ inputs.umbriel.nixosModules.default ];

  programs.umbriel.enable = true;

  # Utan den här vinner config.common i integration.nix, och skärmdelning
  # skickas till GNOME-portalen som inte fungerar i Umbriel.
  xdg.portal.config.umbriel = {
    default = [
      "umbriel"
      "gtk"
    ];
    "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
  };
}
