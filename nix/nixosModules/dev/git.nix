{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.dev.git;
  user = config.sys.user.name;
in
{
  options.sys.dev.git.enable = mkEnableOption "git";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      programs.git = {
        enable = true;
        package = pkgs.gitFull;

        # 签名
        signing = {
          format = "openpgp";
          key = "FA76BF63A9A6F0EC";
          signer = "${pkgs.sequoia-chameleon-gnupg}/bin/gpg-sq";
          signByDefault = true;
        };

        # 配置
        settings = {
          # 用户信息
          user = {
            name = "Hobr";
            email = "mail@hobr.site";
          };

          # 默认分支名
          init.defaultBranch = "main";

          # 信任所有目录
          safe.directory = "*";

          # 代理
          http.proxy = mkIf config.sys.program.proxy.enable "http://127.0.0.1:7891";
          https.proxy = mkIf config.sys.program.proxy.enable "http://127.0.0.1:7891";

          core.editor = "nano";
          credential.helper = "${pkgs.gitFull}/bin/git-credential-libsecret";
          pull.rebase = true;
          branch.autosetuprebase = "always";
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

      home.packages = with pkgs; [
        gh
        git-xet
      ];
    };
  };
}
