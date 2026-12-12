{
  flake.modules.homeManager.emacs =
    { pkgs, ... }:
    {
      programs.emacs = {
        enable = true;
        package = pkgs.emacs-pgtk;
        extraPackages =
          epkgs: with epkgs; [
            # 补全与导航
            vertico
            orderless
            marginalia
            consult
            embark
            embark-consult
            corfu
            cape
            nerd-icons
            nerd-icons-completion
            nerd-icons-corfu

            # Code & Nix
            treesit-grammars.with-all-grammars
            treesit-auto
            eglot-booster
            envrc
            magit
            diff-hl
            vterm
            nix-ts-mode
            markdown-mode

            # Org-mode 与 PDF
            org-modern
            org-appear
            org-roam
            org-roam-ui
            pdf-tools
          ];
      };

      services.emacs = {
        enable = true;
        client.enable = true;
        startWithUserSession = "graphical";
      };

      home.packages = with pkgs; [
        emacs-lsp-booster
        fd
      ];

      xdg.configFile = {
        "emacs/early-init.el".source = ./_early-init.el;
        "emacs/init.el".source = ./_init.el;
      };
    };
}
