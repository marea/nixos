{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.niri = {pkgs, ...}: {
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
    };
  };

  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages.niri = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;

      settings = {
        hotkey-overlay.skip-at-startup = true;
        prefer-no-csd = true;
        screenshot-path = "~/media/pictures/screenshots/ss_%Y-%m-%d %H-%M-%S.png";
        xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;
        window-rules = [
          {
            clip-to-geometry = true;
            background-effect = {
              blur = true;
              xray = false;
            };
          }
          {
            matches = [{title = "^Picture in picture$|^Picture-in-Picture$";}];
            open-floating = true;
            default-column-width = {fixed = 480;};
            default-window-height = {fixed = 270;};
            default-floating-position = _: {
              props = {
                x = 10;
                y = 10;
                relative-to = "bottom-right";
              };
            };
          }
        ];

        input = {
          focus-follows-mouse = _: {
            props = {
              max-scroll-amount = "0%";
            };
          };

          keyboard = {
            xkb = {
              layout = "us";
              options = "compose:ralt";
            };
          };

          touchpad = {
            tap = _: {};
            natural-scroll = _: {};
          };
        };

        layout = {
          gaps = 10;
          center-focused-column = "never";
          focus-ring.width = 2;
          border.off = _: {};

          preset-column-widths = [
            {proportion = 0.33333;}
            {proportion = 0.5;}
            {proportion = 0.66667;}
          ];

          default-column-width = {
            proportion = 0.5;
          };

          shadow = {
            on = _: {};
            softness = 0;
            spread = 0;
            offset = _: {
              props = {
                x = 8;
                y = 8;
              };
            };
          };
        };

        binds = {
          "Mod+Return".spawn = lib.getExe pkgs.kitty;
          "Mod+Space".spawn = lib.getExe pkgs.fuzzel;
          "Super+Alt+L".spawn = lib.getExe pkgs.swaylock;

          "Mod+O" = _: {
            props.repeat = false;
            content.toggle-overview = _: {};
          };
          "Mod+Q" = _: {
            props.repeat = false;
            content.close-window = _: {};
          };

          "Mod+H".focus-column-or-monitor-left = _: {};
          "Mod+J".focus-window-or-workspace-down = _: {};
          "Mod+K".focus-window-or-workspace-up = _: {};
          "Mod+L".focus-column-or-monitor-right = _: {};

          "Mod+Ctrl+H".move-column-left = _: {};
          "Mod+Ctrl+J".move-window-down-or-to-workspace-down = _: {};
          "Mod+Ctrl+K".move-window-up-or-to-workspace-up = _: {};
          "Mod+Ctrl+L".move-column-right = _: {};

          "Mod+Shift+H".focus-monitor-left = _: {};
          "Mod+Shift+J".focus-monitor-down = _: {};
          "Mod+Shift+K".focus-monitor-up = _: {};
          "Mod+Shift+L".focus-monitor-right = _: {};

          "Mod+WheelScrollDown" = _: {
            props.cooldown-ms = 150;
            content.focus-workspace-down = _: {};
          };
          "Mod+WheelScrollUp" = _: {
            props.cooldown-ms = 150;
            content.focus-workspace-up = _: {};
          };
          "Mod+Ctrl+WheelScrollDown" = _: {
            props.cooldown-ms = 150;
            content.move-column-to-workspace-down = _: {};
          };
          "Mod+Ctrl+WheelScrollUp" = _: {
            props.cooldown-ms = 150;
            content.move-column-to-workspace-up = _: {};
          };

          "Mod+1".focus-workspace = 1;
          "Mod+2".focus-workspace = 2;
          "Mod+3".focus-workspace = 3;
          "Mod+4".focus-workspace = 4;
          "Mod+5".focus-workspace = 5;
          "Mod+6".focus-workspace = 6;
          "Mod+7".focus-workspace = 7;
          "Mod+8".focus-workspace = 8;
          "Mod+9".focus-workspace = 9;

          "Mod+Ctrl+1".move-column-to-workspace = 1;
          "Mod+Ctrl+2".move-column-to-workspace = 2;
          "Mod+Ctrl+3".move-column-to-workspace = 3;
          "Mod+Ctrl+4".move-column-to-workspace = 4;
          "Mod+Ctrl+5".move-column-to-workspace = 5;
          "Mod+Ctrl+6".move-column-to-workspace = 6;
          "Mod+Ctrl+7".move-column-to-workspace = 7;
          "Mod+Ctrl+8".move-column-to-workspace = 8;
          "Mod+Ctrl+9".move-column-to-workspace = 9;

          "Mod+BracketLeft".consume-or-expel-window-left = _: {};
          "Mod+BracketRight".consume-or-expel-window-right = _: {};

          "Mod+Shift+Period".consume-window-into-column = _: {};
          "Mod+Period".expel-window-from-column = _: {};

          "Mod+R".switch-preset-column-width = _: {};
          "Mod+Shift+R".switch-preset-column-width-back = _: {};

          "Mod+F".maximize-column = _: {};
          "Mod+Shift+F".fullscreen-window = _: {};

          "Mod+M".maximize-window-to-edges = _: {};
          "Mod+Ctrl+F".expand-column-to-available-width = _: {};
          "Mod+C".center-column = _: {};
          "Mod+Ctrl+C".center-visible-columns = _: {};

          "Mod+Minus".set-column-width = "-10%";
          "Mod+Equal".set-column-width = "+10%";
          "Mod+Shift+Minus".set-window-height = "-10%";
          "Mod+Shift+Equal".set-window-height = "+10%";

          "Mod+V".toggle-window-floating = _: {};
          "Mod+Shift+V".switch-focus-between-floating-and-tiling = _: {};

          "Mod+W".toggle-column-tabbed-display = _: {};

          "Print".screenshot = _: {};
          "Ctrl+Print".screenshot-screen = _: {};
          "Alt+Print".screenshot-window = _: {};

          "Mod+Escape" = _: {
            props.allow-inhibiting = false;
            content.toggle-keyboard-shortcuts-inhibit = _: {};
          };

          "Ctrl+Alt+Delete".quit = _: {};

          "Mod+Shift+P".power-off-monitors = _: {};
        };
      };
    };
  };
}
