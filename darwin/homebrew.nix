{ pkgs, ... }:
{
  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "zap";
      autoUpdate = true;
    };
    taps = [
      "stablyai/orca"
    ];
    casks = [
      "bitwarden"
      "brave-browser"
      "claude"
      "datagrip"
      "discord"
      "element"
      "font-fira-code-nerd-font"
      "font-fira-mono-nerd-font"
      "font-meslo-lg-nerd-font"
      "fork"
      "iterm2"
      "lens"
      "linear"
      "lm-studio"
      "notion"
      "obsidian"
      "opencode-desktop"
      "orbstack"
      "proton-pass"
      "protonvpn"
      "slack"
      "sony-ps-remote-play"
      "stablyai/orca/orca"
      "tailscale-app"
      "transmission"
      "vlc"
      "vorssaint"
      "whatsapp"
      "zed"
    ];
    masApps = {
    };
    brews = [ ];
  };
}
