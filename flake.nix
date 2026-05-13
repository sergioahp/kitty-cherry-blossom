{
  description = "Cherry blossom white kitty theme consuming kitty-extended-keys";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    kitty-extended-keys = {
      url = "github:sergioahp/kitty-extended-keys";
      inputs.flake-parts.follows = "flake-parts";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ flake-parts, kitty-extended-keys, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      imports = [ kitty-extended-keys.flakeModules.default ];

      perSystem = { config, pkgs, ... }: {
        kittyExtendedKeys = {
          package = pkgs.kitty;

          features.base.enable = true;
          features.extendedKeys.enable = true;
          features.randomBackground.enable = true;

          features.base.settings = {
            background_opacity = 0.88;
            font_size = 12;
            cursor_blink_interval = 0;
            cursor_trail = 1;
            cursor_trail_decay = "0.05 0.1";
            confirm_os_window_close = 0;
          };

          features.base.colors = {
            foreground = "#4d374d";
            background = "#fff2f7";

            cursor = "#7f5e84";
            cursor_text_color = "#fff8fc";
            selection_foreground = "#412c42";
            selection_background = "#e9c8da";

            color0 = "#cfbec8";
            color1 = "#cf6f8d";
            color2 = "#7ea184";
            color3 = "#c88b49";
            color4 = "#7e68b7";
            color5 = "#b96fad";
            color6 = "#63a8a2";
            color7 = "#5d4b61";

            color8 = "#bbaab5";
            color9 = "#b95c79";
            color10 = "#688a72";
            color11 = "#b6742f";
            color12 = "#6957a7";
            color13 = "#9f598f";
            color14 = "#4f928d";
            color15 = "#433145";

            color16 = "#dd8c6f";
            color17 = "#87506a";
          };

          features.randomBackground.colors = [
            "#fff0f5"
            "#ffeffa"
            "#fff1ec"
            "#f8efff"
            "#eef4ff"
            "#f0fff9"
            "#fff4eb"
            "#fcefff"
            "#fff0f0"
            "#f1f5ff"
            "#fff2f7"
            "#f5f0ff"
          ];
        };

        packages = {
          default = config.kittyExtendedKeys.rendered.package;
          config-file = config.kittyExtendedKeys.rendered.configFile;
        };

        apps.default = {
          type = "app";
          program =
            "${config.kittyExtendedKeys.rendered.package}/bin/${config.kittyExtendedKeys.rendered.mainProgram}";
        };

        devShells.default = pkgs.mkShell {
          packages = [ config.kittyExtendedKeys.rendered.package ];
        };
      };
    };
}
