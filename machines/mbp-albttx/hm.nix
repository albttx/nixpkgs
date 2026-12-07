{
  inputs,
  config,
  pkgs,
  lib,
  nix-doom-emacs,
  ...
}:

{
  users.users.albttx = {
    home = "/Users/albttx";
    description = "albttx";
    shell = pkgs.zsh;
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    users.albttx = {
      home.stateVersion = "23.05";

      imports = [
        #nix-doom-emacs.hmModule

        ../../modules/ssh
        ../../modules/git
        ../../modules/gpg

        # terminal
        ../../modules/terminal/kitty

        # programming
        ../../modules/dev

        # import zsh, fxf, tmux config
        ../../modules/shells

        # import editors
        inputs.cal-notifyer.homeManagerModules.default

        ../../modules/neovim
        ../../modules/emacs
        ../../modules/vscode
        # ../../modules/zed

      ];
      programs.zsh = {
        initContent = ''
          eval "$(/opt/homebrew/bin/brew shellenv)"

          export PATH="$HOME/.orbstack/bin:$PATH"
        '';
      };

      programs.home-manager.enable = true;

      # Nix-packaged @openchamber/web CLI, started by launchd at login.
      modules.ai.openchamber.service.enable = true;

      home.packages = with pkgs; [
        # build tool
        coreutils
        curl
        wget

        my-libvterm
        rtk
        wait-for-ssh
        screenpipe
        anarlog
        meetily
        higgsfield-cli
        multica
        herdr
        homepod-say
      ];

      # Menu bar app announcing calendar events, started at login.
      services.cal-notifyer.enable = true;

    };
  };
}
