{ config, ... }:
let
  inherit (config.meta) git;
in
{
  flake.modules.homeManager.git =
    { pkgs, ... }:
    {
      programs.git = {
        enable = true;
        package = pkgs.gitFull;

        # 签名
        signing = {
          format = "openpgp";
          key = git.signingKey;
          signer = "${pkgs.sequoia-chameleon-gnupg}/bin/gpg-sq";
          signByDefault = true;
        };

        # 配置
        settings = {
          # 用户信息
          user = {
            inherit (git) name email;
          };

          # 默认分支名
          init.defaultBranch = "main";

          # 信任所有目录
          safe.directory = "*";

          core.editor = "micro";
          credential.helper = "${pkgs.gitFull}/bin/git-credential-libsecret";
          pull.rebase = true;
          branch.autosetuprebase = "always";
          push.autoSetupRemote = true;
          fetch.prune = true;
          diff.algorithm = "histogram";
          rerere.enabled = true;
        };

        # LFS
        lfs.enable = true;

        # 忽略
        ignores = [
          # Nix
          ".direnv"
          "result*"

          # 语言
          "venv"
          ".venv"
          ".cargo"

          # AI
          ".agents"
          ".claude"
          ".codex"
          ".pi"
          ".opencode"
          ".worktrees"
          ".superpowers"
          ".codegraph"
          ".aris"
        ];
      };

      # Diff
      programs.delta = {
        enable = true;
        enableGitIntegration = true;
        options = {
          navigate = true;
          side-by-side = true;
          line-numbers = true;
        };
      };

      # LazyGit
      programs.lazygit = {
        enable = true;
        settings = {
          git.overrideGpg = true;
        };
      };

      # Jujutsu
      programs.jujutsu = {
        enable = true;
        settings = {
          user = {
            inherit (git) name email;
          };
          ui = {
            default-command = "log";
            editor = "micro";
            pager = "less -FRX";
          };
          signing = {
            behavior = "own";
            backend = "gpg";
            key = git.signingKey;
            backends.gpg.program = "${pkgs.sequoia-chameleon-gnupg}/bin/gpg-sq";
          };
        };
      };

      # Difftastic (jj)
      programs.difftastic = {
        enable = true;
        git.enable = false;
        jujutsu.enable = true;
      };

      # 语法感知合并解决器
      programs.mergiraf = {
        enable = true;
        enableGitIntegration = true;
        enableJujutsuIntegration = true;
      };

      # Jujutsu TUI
      programs.jjui.enable = true;

      home.packages = with pkgs; [
        gh
        git-xet
      ];
    };
}
