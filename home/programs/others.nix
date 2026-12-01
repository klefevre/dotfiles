{ pkgs, ... }:
{
  programs.atuin = {
    enable = true;
    # enableFishIntegration = true;
  };

  programs.helix = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    #enableZshIntegration = true;
    enableFishIntegration = true;
    nix-direnv.enable = true;
  };

  programs.gpg = {
    enable = true;
    # homedir = "${config.home.homeDirectory}/.config/gnupg"; FIXME
    homedir = "/Users/klefevre/.config/gnupg";
  };

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry_mac;
    defaultCacheTtl = 28800;
    maxCacheTtl = 86400;
  };

  programs.tealdeer = {
    enable = true;
  };

  programs.jq = {
    enable = true;
  };

  programs.fzf = {
    enable = true;
    # enableZshIntegration = true;
    enableFishIntegration = true;
    historyWidget.command = "";
  };

  # programs.zoxide = {
  #   enable = true;
  #   # enableZshIntegration = true;
  #   enableFishIntegration = true;
  # };
}
