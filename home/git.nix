{
  lib,
  vars,
  ...
}: {
  # git only reads the generated ~/.config/git/config when ~/.gitconfig is
  # absent. https://git-scm.com/docs/git-config#Documentation/git-config.txt---global
  home.activation.removeExistingGitconfig = lib.hm.dag.entryBefore ["checkLinkTargets"] ''
    rm -f ~/.gitconfig
  '';

  programs = {
    delta = {
      enable = true;
      enableGitIntegration = true;

      options = {
        # Stylix has no delta target. It reads bat's theme registry, so naming
        # the theme stylix generates for bat keeps diffs in the same palette.
        syntax-theme = "base16-stylix";
        side-by-side = true;
        line-numbers = true;
        navigate = true;
        hyperlinks = true;
        keep-plus-minus-markers = true;
        file-decoration-style = "blue ul";
        wrap-max-lines = "unlimited";
        whitespace-error-style = "normal";
      };
    };

    difftastic.enable = true;

    mergiraf = {
      enable = true;
      enableGitIntegration = true;
    };

    git = {
      enable = true;
      lfs.enable = true;

      settings = {
        rerere.enabled = true;
        user.email = vars.userEmail;
        user.name = vars.fullName;

        init.defaultBranch = "main";

        credential.helper = "store";

        push.autoSetupRemote = true;
        push.default = "current";

        core = {
          # `true` is the Windows setting: it rewrites LF to CRLF in the working
          # tree, corrupting the shebang of any checked-out shell script
          # (`env: bash\r: No such file or directory`).
          autocrlf = "input";
          longpaths = true;
        };

        log.date = "iso";

        # delta stays the pager, so difftastic is wired as a difftool by hand;
        # programs.difftastic.git asserts against delta even in difftool mode.
        diff.tool = "difftastic";
        difftool = {
          prompt = false;
          difftastic.cmd = "difft \"$LOCAL\" \"$REMOTE\"";
        };

        alias = {
          br = "branch";
          co = "checkout";
          st = "status";
          sq = "!f() { \
      		let a=$1-1; \
		      c=$(git log --format='%h' HEAD~$a -1); \
		      message=$(git log --format='%s' $c -1); \
		      git reset --soft $c^; \
		      git commit -m $\"$message\"; \
	      }; f";
          ls = "log --format='%C(auto) %h %<(14)%aN %<(14)%C(cyan)%cd%C(auto) %s %d' --date=relative -20";
          lbr = "branch --sort=-committerdate";
          ll = "log --pretty=format:\"%C(yellow)%h%Cred%d\\\\ %Creset%s%Cblue\\\\ [%cn]\" --decorate --numstat";
          cm = "commit -m";
          cne = "commit --amend --no-edit";
          pf = "push -f";
          dft = "difftool";
        };
      };
    };
  };
}
