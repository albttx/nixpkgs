{ config, pkgs, ... }:

{
  #homebrew packages
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap";
    };

    brews = [
      # brew install cask
      "cask"

      "libvterm"
      "libtool"

      "supabase"
      "temporal" # Temporal CLI, a formula (there is no cask)
    ];

    taps = [
      "homebrew/bundle"
      "homebrew/cask-fonts"
      "homebrew/services"
      "docker/tap"
      "supabase/tap"
    ];

    casks = [
      # Fonts
      "font-fira-mono-nerd-font"
      "font-fira-code-nerd-font"
      "font-jetbrains-mono-nerd-font"

      # Applications
      "1password"
      "1password-cli" # need to install CLI via brew too to make biometric unlock work with GUI app
      "arc"
      "charles"
      "chatgpt"
      "claude"
      "claude-code"
      "codex"
      "grok-build-app" # formerly "cursor", renamed upstream
      "cursor-cli"
      "discord"
      "displaybuddy"
      "docker-desktop"
      "docker/tap/sbx" # Docker Sandboxes; tap requires a one-time `brew trust docker/tap`
      # "flameshot" # screenshot
      "keybase"
      "emacs-app"

      "ghostty"
      "google-chrome"
      "google-drive"
      "grok-bot"

      # "ledger-wallet"
      # "little-snitch"
      # "libiconv" # lib required for rust

      "notion"
      "nvidia-geforce-now"
      "obsidian"
      #"orbstack"
      "openvpn-connect"

      "protonvpn"
      "proton-drive"
      "proton-mail"
      "proton-pass"

      "raycast"
      "rectangle"
      "shadow"
      "slack"
      "signal"
      "spotify"
      "superhuman"

      # Usage:
      #  https://github.com/tailscale/tailscale/wiki/Tailscaled-on-macOS#run-the-tailscaled-daemon
      # 1. `sudo tailscaled install-system-daemon`
      # 2. `tailscale up --accept-routes`
      "tailscale-app"
      "telegram"
      "thebrowsercompany-dia"
      "todoist-app"

      "whatsapp"
      "windows-app"

      # zed code editor
      # TODO: install via nix, currently it's broken
      "zed"
    ];

    masApps = {
      "1Password for Safari" = 1569813296;
      #DaisyDisk = 411643860;
      Numbers = 409203825;
      Pages = 409201541;
      Xcode = 497799835;
      Perplexity = 6714467650;
      Kindle = 302584613;
    };
  };
}
