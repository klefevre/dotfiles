{ pkgs, ... }:
{
  imports = [
    ./homebrew.nix
    ./packages.nix
    ./system.nix
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  nix = {
    settings = {
      experimental-features = "nix-command flakes";
      trusted-users = [
        "klefevre"
        "@admin"
      ];
    };
    linux-builder = {
      enable = true;
      ephemeral = true;
    };
    # package = pkgs.nix;
  };

  programs.zsh.enable = true;
  programs.fish.enable = true;

  environment = {
    shells = [ pkgs.fish pkgs.zsh ];
    systemPackages = [ pkgs.coreutils ];
  };

  system = {
    # nix-darwin only manages shells for knownUsers, so set it via activation
    activationScripts.postActivation.text = ''
      if [ "$(dscl . -read /Users/klefevre UserShell | awk '{print $2}')" != "/run/current-system/sw/bin/fish" ]; then
        echo "setting login shell to fish" >&2
        chsh -s /run/current-system/sw/bin/fish klefevre
      fi
    '';
    # configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
    stateVersion = 6;
  };

  services = {
    #nix-daemon.enable = true;
    # openssh.enable = true;
  };
}
