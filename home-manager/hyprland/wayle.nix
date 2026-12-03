{...}: {
  services.wayle = {
    enable = true;
    autoInstallDependencies = true;
    settings = {
      bar = {
        button-variant = "basic";
        layout = [
          {
            monitor = "*";
            show = false;
          }
          {
            monitor = "eDP-1";
            center = [
              "clock"
              "notifications"
            ];
            left = [
              "hyprland-workspaces"
              "netstat"
              "volume"
              "battery"
              "idle-inhibit"
            ];
            right = [
              "bluetooth"
              "network"
              "weather"
            ];
            show = true;
          }
        ];
        scale = 0.7;
      };
      modules = {
        battery = {
          border-color = "red";
          icon-bg-color = "red";
          icon-color = "red";
          label-color = "red";
        };
        clock = {
          format = "%a %b %d %H:%M";
          border-color = "yellow";
          icon-bg-color = "yellow";
          icon-color = "yellow";
          label-color = "yellow";
        };
        notification = {
          border-color = "yellow";
          icon-bg-color = "yellow";
          icon-color = "yellow";
          label-color = "yellow";
        };
        storage = {
          border-color = "red";
          icon-bg-color = "red";
          icon-color = "red";
          label-color = "red";
        };
        weather = {
          location = "Freiburg";
          border-color = "green";
          icon-bg-color = "green";
          icon-color = "green";
          label-color = "green";
        };
        bluetooth = {
          border-color = "accent";
          icon-bg-color = "accent";
          icon-color = "accent";
          label-color = "accent";
        };
      };
      styling = {
        palette = {
          bg = "#232634";
          blue = "#85c1dc";
          elevated = "#303446";
          fg = "#c6d0f5";
          fg-muted = "#b5bfe2";
          green = "#a6d189";
          primary = "#babbf1";
          red = "#e78284";
          surface = "#292c3c";
          yellow = "#e5c890";
        };
      };
      wallpaper = {
        cycling-same-image = true;
      };
    };
  };
}
