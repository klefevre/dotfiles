{ pkgs, ... }:
{
  programs.git = {
    enable = true;

    settings = {
      user = {
        email = "1300874+klefevre@users.noreply.github.com";
        name = "Kévin Lefèvre";
      };
      init.defaultBranch = "main";
      core = {
        editor = "hx";
      };
      pull = {
        rebase = true;
        ff = "only";
      };
      pager.diff = true;
      url = {
        "ssh://git@github.com/".insteadOf = "https://github.com/";
        "ssh://git@gitlab.com/".insteadOf = "https://gitlab.com/";
      };
      push.autoSetupRemote = true;
      gpg.program = "${pkgs.gnupg}/bin/gpg";
    };

    includes = [
      {
        condition = "gitdir:~/Work/Cryptio/**";
        contents = {
          user.name = "Kévin Lefèvre";
          user.email = "12807736-klefevre1@users.noreply.gitlab.com";
          user.signingkey = "7793DD5917EE626C695476DFB29F7E89A3EE3ACF";
          commit.gpgsign = true;
          tag.gpgsign = true;
        };
      }
    ];

    ignores = [
      "*~"
      ".DS_Store"
      ".Spotlight-V100"
      ".DocumentRevisions-V100"
      ".Trashes"
    ];

    signing.format = null;
  };

  programs.delta = {
    enable = true;
    options = {
      line-numbers = true;
      side-by-side = true;
    };
  };
}
