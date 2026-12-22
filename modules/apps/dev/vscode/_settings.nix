{
  programs.vscode.profiles.default.userSettings = {
    "[c]"."editor.defaultFormatter" = "ms-vscode.cpptools";
    "[cpp]"."editor.defaultFormatter" = "ms-vscode.cpptools";
    "[css]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
    "[html]"."editor.defaultFormatter" = "vscode.html-language-features";
    "[javascript]"."editor.defaultFormatter" = "vscode.typescript-language-features";
    "[json]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
    "[jsonc]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
    "[lua]"."editor.defaultFormatter" = "JohnnyMorganz.stylua";
    "[yaml]"."editor.defaultFormatter" = "redhat.vscode-yaml";

    "[markdown]"."editor.defaultFormatter" = "DavidAnson.vscode-markdownlint";

    "[typst]"."editor.wordSeparators" = "`~!@#$%^&*()=+[{]}\\|;:'\",.<>/?";
    "[typst-code]"."editor.wordSeparators" = "`~!@#$%^&*()=+[{]}\\|;:'\",.<>/?";

    "editor.bracketPairColorization.enabled" = true;
    "[elixir]"."editor.language.colorizedBracketPairs" = [
      [
        "{"
        "}"
      ]
      [
        "["
        "]"
      ]
      [
        "("
        ")"
      ]
    ];

    "nix.enableLanguageServer" = true;
    "nix.serverPath" = "nixd";
    "nix.formatterPath" = "nixfmt";
    "nix.serverSettings" = {
      nixd = {
        formatting.command = [ "nixfmt" ];
        nixpkgs.expr = "import <nixpkgs> { }";
        options = {
          nixos.expr = "(builtins.getFlake \"/mnt/data/Project/my-nix\").nixosConfigurations.handsonic.options";
          home-manager.expr = "(builtins.getFlake \"/mnt/data/Project/my-nix\").nixosConfigurations.handsonic.options.home-manager.users.type.getSubOptions []";
        };
      };
    };

    "editor.cursorSmoothCaretAnimation" = "on";
    "editor.formatOnType" = false;
    "editor.inlineSuggest.enabled" = true;
    "editor.inlineSuggest.showToolbar" = "always";
    "editor.minimap.autohide" = "mouseover";
    "editor.minimap.showSlider" = "always";
    "editor.renderControlCharacters" = true;
    "editor.renderWhitespace" = "all";
    "editor.suggestSelection" = "first";
    "editor.unicodeHighlight.nonBasicASCII" = false;
    "editor.wordWrap" = "on";

    "terminal.integrated.copyOnSelection" = true;
    "terminal.integrated.cursorBlinking" = true;
    "terminal.integrated.cursorStyle" = "line";
    "terminal.integrated.enableVisualBell" = true;

    "diffEditor.maxComputationTime" = 0;
    "diffEditor.ignoreTrimWhitespace" = false;
    "diffEditor.renderSideBySide" = true;
    "diffEditor.hideUnchangedRegions.enabled" = true;

    "window.menuBarVisibility" = "compact";
    "window.titleBarStyle" = "custom";
    "window.commandCenter" = false;

    "workbench.startupEditor" = "newUntitledFile";
    "workbench.layoutControl.enabled" = false;
    "workbench.browser.openLocalhostLinks" = false;

    "git.autofetch" = true;
    "git.confirmSync" = false;
    "git.enableSmartCommit" = true;

    "explorer.confirmDelete" = false;
    "explorer.confirmDragAndDrop" = false;

    "extensions.ignoreRecommendations" = false;
    "files.autoSave" = "onFocusChange";
    "security.workspace.trust.untrustedFiles" = "open";
    "update.mode" = "none";

    "github.copilot.nextEditSuggestions.enabled" = true;
    "gitlens.views.commitDetails.files.layout" = "tree";

    "python.languageServer" = "Pylance";
    "tinymist.formatterMode" = "typstyle";
    "eslint.format.enable" = true;
    "npm.packageManager" = "pnpm";
    "breadcrumbs.enabled" = true;
    "redhat.telemetry.enabled" = false;

    "zig.zls.enabled" = "on";

    "search.exclude" = {
      "**/venv" = true;
      "**/.direnv" = true;
      "**/.venv" = true;
      "**/.cargo" = true;
    };

    "tombi.env" = {
      TOMBI_SCHEMA_TRUSTED_HOSTS = "www.schemastore.org";
    };

    "yaml.disableSchemaDetection" = [
      "**/.github/workflows/*.yml"
      "**/.github/workflows/*.yaml"
      "**/.gitea/workflows/*.yml"
      "**/.gitea/workflows/*.yaml"
      "**/.forgejo/workflows/*.yml"
      "**/.forgejo/workflows/*.yaml"
    ];

    "terminal.integrated.commandsToSkipShell" = [
      "github.copilot.terminal.suggestCommand"
    ];

    "github.copilot.enable" = {
      "*" = true;
      "plaintext" = false;
      "markdown" = true;
      "scminput" = false;
    };

    "accessibility.signals.terminalBell" = {
      "sound" = "on";
    };

    "files.watcherExclude" = {
      "**/.git/objects/**" = true;
      "**/.git/subtree-cache/**" = true;
      "**/node_modules/*/**" = true;
    };
  };
}
