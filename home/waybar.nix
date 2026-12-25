{ pkgs, ... }:

let
  # Tokyo Night colours, matching Ghostty
  style = { background, foreground, muted, accent }: ''
    * {
      font-family: "Monaspace Neon NF";
      font-size: 13px;
      border: none;
      border-radius: 0;
      min-height: 0;
    }

    window#waybar {
      background: ${background};
      color: ${foreground};
    }

    #workspaces button {
      padding: 0 8px;
      color: ${muted};
      background: transparent;
    }

    #workspaces button:hover {
      color: ${foreground};
      box-shadow: none;
      text-shadow: none;
    }

    #workspaces button.active {
      color: ${background};
      background: ${accent};
    }

    #workspaces button.urgent {
      color: ${accent};
    }

    #clock,
    #pulseaudio,
    #network {
      padding: 0 10px;
    }

    #pulseaudio.muted,
    #network.disconnected {
      color: ${muted};
    }
  '';

  dark = {
    background = "#1a1b26";
    foreground = "#c0caf5";
    muted = "#565f89";
    accent = "#7aa2f7";
  };

  light = {
    background = "#e1e2e7";
    foreground = "#3760bf";
    muted = "#848cb5";
    accent = "#2e7de9";
  };
in
{
  programs.waybar = {
    enable = true;
    # Start and stop together with Hyprland
    systemd.enable = true;

    settings.main = {
      layer = "top";
      position = "top";
      height = 28;

      modules-left = [ "hyprland/workspaces" ];
      modules-center = [ "clock" ];
      modules-right = [ "pulseaudio" "network" ];

      clock = {
        format = "{:%a %d %b  %H:%M}";
        tooltip-format = "<tt>{calendar}</tt>";
      };

      # Scroll to change the volume, click to mute
      pulseaudio = {
        format = "{icon} {volume}%";
        format-muted = "󰖁 {volume}%";
        format-icons.default = [ "󰕿" "󰖀" "󰕾" ];
        on-click = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      };

      network = {
        format-ethernet = "󰈀";
        format-wifi = "󰖩 {essid} {signalStrength}%";
        format-disconnected = "󰖪 Offline";
        tooltip-format = "{ifname}: {ipaddr}";
      };
    };
  };

  # Waybar switches between these when the light/dark setting changes
  xdg.configFile = {
    "waybar/style-dark.css".text = style dark;
    "waybar/style-light.css".text = style light;
    # Used when no preference is set
    "waybar/style.css".text = style dark;
  };
}
