{ ... }:

{
  programs.git = {
    enable = true;
    lfs.enable = true;

    includes = [
      {
        condition = "gitdir:~/projects/";
        path = ".gitconfig-work";
      }
    ];

    ignores = [
      ".DS_Store"
      "**/.claude/settings.local.json"
    ];

    settings = {
      user = {
        name = "Ben McHone";
        email = "ben@mchone.dev";
      };
      core = {
        # fsmonitor = true;
        untrackedCache = true;
      };

      init.defaultBranch = "main";

      alias = {
        co = "checkout";
        st = "status";
        p = "push";
        l = "pull";
        ls = "ls-remote";
        main = ''!f() { if git ls-remote --exit-code --heads origin master >/dev/null 2>&1; then git checkout master; else git checkout main; fi; }; f'';
        dad = "!curl -H 'Accept: text/plain' https://icanhazdadjoke.com";
        rmw = "worktree remove";
      };

      branch.sort = "-committerdate";
      commit.verbose = true;
      tag.sort = "version:refname";
      column.ui = "auto";

      push = {
        autoSetupRemote = true;
        followTags = true;
      };

      fetch = {
        prune = true;
        pruneTags = true;
        all = true;
      };

      pull.rebase = true;

      rerere = {
        enabled = true;
        autoupdate = true;
      };

      help.autocorrect = "prompt";

      diff = {
        algorithm = "histogram";
        colorMoved = "plain";
        mnemonicPrefix = true;
        renames = true;
      };

      "protocol \"file\"".allow = "always";

      rebase = {
        autoSquash = true;
        autoStash = true;
        updateRefs = true;
      };

      merge.conflictstyle = "zdiff3";
    };
  };
}
