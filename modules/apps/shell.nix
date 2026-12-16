{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.shell =
    { pkgs, ... }:
    {
      programs.fish.enable = true;
      users.defaultUserShell = pkgs.fish;

      home-manager.users.${user}.imports = [ config.flake.modules.homeManager.shell ];
    };

  flake.modules.homeManager.shell =
    { pkgs, ... }:
    {
      programs.fish = {
        enable = true;

        shellAbbrs = {
          rm = "trash put";
          cat = "bat";
          v = "micro";
          e = "emacsclient -t";
          du = "dust";
          grep = "rg";
          find = "fd";
        };

        interactiveShellInit = ''
          set -g fish_greeting

          if not set -q GH_TOKEN
            if test -r /run/secrets/github_token
              set -gx GH_TOKEN (string trim < /run/secrets/github_token)
            else if type -q gh; and gh auth status >/dev/null 2>&1
              set -gx GH_TOKEN (gh auth token)
            end
          end

          if set -q GH_TOKEN; and test -n "$GH_TOKEN"
            set -gx GITHUB_TOKEN $GH_TOKEN
            set -gx NIX_CONFIG "access-tokens = github.com=$GH_TOKEN"
          end
        '';

        plugins = [
          # 自动补全括号引号
          {
            name = "autopair.fish";
            src = pkgs.fishPlugins.autopair.src;
          }
          # 完成提示
          {
            name = "done";
            src = pkgs.fishPlugins.done.src;
          }
          # alias提示
          {
            name = "fish-you-should-use";
            src = pkgs.fishPlugins.fish-you-should-use.src;
          }
          # Man页面着色
          {
            name = "colored_man_pages";
            src = pkgs.fishPlugins.colored-man-pages.src;
          }
          # Bash兼容
          {
            name = "bass";
            src = pkgs.fishPlugins.bass.src;
          }
          # fzf
          {
            name = "fzf-fish";
            src = pkgs.fishPlugins.fzf-fish.src;
          }
        ];
      };

      home.shell.enableFishIntegration = true;

      programs.atuin = {
        enable = true;
        enableFishIntegration = true;
        settings = {
          style = "compact";
          inline_height = 20;
          search_mode = "fuzzy";
          filter_mode_shell_up_key_binding = "directory";
          enter_accept = true;
          auto_sync = false;
          update_check = false;
        };
      };

      programs.starship = {
        enable = true;
        presets = [
          "nerd-font-symbols"
          "jetpack"
        ];
      };

      # 让 nix develop / nix-shell 等保持在 fish 中运行
      programs.nix-your-shell = {
        enable = true;
        enableFishIntegration = true;
      };

      # 跨 CLI 统一智能补全
      programs.carapace = {
        enable = true;
        enableFishIntegration = true;
      };

      # 命令纠错建议
      programs.pay-respects = {
        enable = true;
        enableFishIntegration = true;
      };
    };
}
