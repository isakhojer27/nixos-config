{ inputs, ... }:
{
  imports = [ inputs.umbriel.nixosModules.default ];

  programs.umbriel.enable = true;

  # Tearing på Intel: wlroots skickar alltid med muspekarens plan, och då nekar
  # Intels drivrutin varje async page flip. Det äldre gränssnittet klarar det,
  # men saknar HDR och explicit sync. Gäller bara Umbriel, inte niri.
  # https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13834
  systemd.user.services.umbriel.environment.WLR_DRM_NO_ATOMIC = "1";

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
