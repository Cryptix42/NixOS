{ config, pkgs, inputs, stable, ... }:
{

  imports = [
    inputs.umbriel.nixosModules.default
    inputs.luciole.nixosModules.default
  ];

  programs = {
    luciole.enable = true;
    umbriel.enable = true;
    virt-manager.enable = true;
  };

  let {
    desert-dark-icon-theme = pkgs.stdenvNoCC.mkDerivation {
      pname = "desert-dark-icons";
      version = "2025-12-08";
      src = pkgs.fetchFromGitHub {
        owner = "L4ki";
        repo = "Desert-Plasma-Themes";
        rev = "main"; # Pin to a specific commit hash for reproducibility
        hash = "sha256-p26enJqNhV+tEhRG7tqP5lOlgYie0GmNpETl3VJlE7Q="; # Replace with actual hash on first build
      };
      installPhase = ''
        mkdir -p $out/share/icons
        cp -r "Desert Icons Themes/Desert-Dark-Icons" $out/share/icons/
      '';
    };
  }
  in {  users.users.cryptix.packages = inherit attr; [ desert-dark-icon-theme ]



  home-manager.users.cryptix = { config, ... }: {
    imports = [
      ../../modules/niri.nix
      inputs.umbriel.homeModules.default
    ];
    programs.umbriel = {
      enable = true;
      settings = {
        general.autostart = [ "wezterm" ];
        layout.gap = 5;
        input.keyboard.layout = "us";
        input.cursor.follows_focus = true;
        keybinds = {
          "Mod+Tab"       = "spawn wezterm";
          "Mod+k"       = "spawn foot";
          "Mod+Shift+k" = "spawn kitty";
          "Mod+Shift+l" = "spawn alacritty";
          "Mod+Q"       = "window-close";
          "Mod+V"       = "window-toggle-floating";
          "Mod"         = "spawn noctalia msg panel-toggle launcher";
          "Mod+left"    = "window-focus-or-output-left";
          "Mod+right"   = "window-focus-or-output-right";
          "Mod+up"      = "window-focus-or-workspace-up";
          "Mod+down"    = "window-focus-or-workspace-down";
          "Mod+C"       = "column-center";
          "Mod+O"       = "overview-toggle";
          "Mod+F"       = "window-toggle-maximize";
          "Mod+Shift+F" = "window-toggle-fullscreen";

          "Mod+Equal"        = "window-modify-primary-extent 0.1";
          "Mod+Minus"         = "window-modify-primary-extent -0.1";
          "Mod+Shift+Equal"  = "window-modify-secondary-extent 0.1";
          "Mod+Shift+Minus"   = "window-modify-secondary-extent -0.1";

          "Mod+Shift+1"       = "spawn umbriel msg workspace-set-layout scrolling";
          "Mod+Shift+2" = "spawn umbriel msg workspace-set-layout dwindle";
          "Mod+Shift+3" = "spawn umbriel msg workspace-set-layout master";
          "Mod+Shift+4" = "spawn umbriel msg workspace-set-layout stacking";

          "Mod+Shift+left"  = "window-move-or-output-left";
          "Mod+Shift+right" = "window-move-or-output-right";
          "Mod+Shift+up"    = "window-move-or-workspace-up";
          "Mod+Shift+down"  = "window-move-or-workspace-down";
          "Mod+Alt+left"    = "window-consume-or-expel-left";
          "Mod+Alt+right"   = "window-consume-or-expel-right";

          "Mod+Shift+S"     = "window-move-to-scratchpad";
          "Mod+S"           = "scratchpad-toggle";
          "Mod+Control+S"   = "window-restore-from-scratchpad";
          "Mod+Alt+S"       = "scratchpad-focus-next";

          "Mod+Return"         = "cheatsheet-toggle";

        };
      };
    };

##  NiriWM Config  ##

    myHome.niri = {
      enable = true;
      prefNoCsd = true;
      terminal = "wezterm";
      spawnAtStartup = [ "noctalia" ];
      gaps = 4;
      windowRules = [
        { geometryCornerRadius = [ 8 8 0 0 ]; clipToGeometry = true; }
        {
          matches = [ { is-focused = false; } ];
          excludes = [ { app-id = "zen"; } ];
          backgroundEffect.blur = true;
          opacity = 0.8;
        }
      ];
    };
    home.stateVersion = "25.11";
  };

}
