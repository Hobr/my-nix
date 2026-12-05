{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.dev.editor;
  user = config.sys.user.name;

  latestVscodeExtensions =
    lib.zipAttrsWith
      (
        _: publishers:
        lib.zipAttrsWith (
          _: candidates: lib.head (lib.sort (a: b: lib.versionOlder b.version a.version) candidates)
        ) publishers
      )
      (
        with pkgs;
        [
          vscode-marketplace
          vscode-marketplace-universal
          vscode-marketplace-release
          vscode-marketplace-release-universal
          open-vsx
          open-vsx-universal
          open-vsx-release
          open-vsx-release-universal
        ]
      );
in
{
  options.sys.dev.editor = {
    vscode = mkEnableOption "vscode";
  };

  config = {
    home-manager.users.${user} = {
      # Visual Studio Code
      programs.vscode = {
        enable = cfg.vscode;
        package = pkgs.vscode.override {
          commandLineArgs = [
            "--password-store=gnome-libsecret"
          ];
        };
        mutableExtensionsDir = false;

        profiles.default = {
          enableExtensionUpdateCheck = false;
          enableUpdateCheck = false;
          enableMcpIntegration = true;

          extensions = with latestVscodeExtensions; [
            # 显示
            ms-ceintl.vscode-language-pack-zh-hans
            wayou.vscode-todo-highlight
            albert.tabout
            usernamehw.errorlens

            # 工具
            christian-kohler.path-intellisense
            # ms-vscode.remote-server
            # ms-vscode-remote.remote-ssh

            # 环境
            editorconfig.editorconfig
            formulahendry.code-runner

            # Git
            eamodio.gitlens
            donjayamanne.githistory

            # Rust
            rust-lang.rust-analyzer
            # drkryz.rustautomod
            # cordx56.rustowl-vscode
            # viper-admin.prusti-assistant
            # verus-lang.verus-analyzer
            # dioxuslabs.dioxus

            # Python
            ms-python.vscode-pylance
            ms-python.python
            ms-python.isort
            ms-python.debugpy
            charliermarsh.ruff

            # CPP
            # ms-vscode.cpptools
            # ms-vscode.cpptools-themes
            # ms-vscode.cpptools-extension-pack
            # jeff-hykin.better-cpp-syntax
            # llvm-vs-code-extensions.lldb-dap
            # vadimcn.vscode-lldb

            # JS
            ms-vscode.js-debug
            dbaeumer.vscode-eslint
            esbenp.prettier-vscode
            oxc.oxc-vscode
            astro-build.astro-vscode
            # svelte.svelte-vscode
            # vue.volar
            # vitest.explorer
            # bradlc.vscode-tailwindcss

            # Golang
            golang.go

            # Dart/Flutter
            # dart-code.dart-code

            # Lisp
            # rheller.alive

            # Elixir
            # expertlsp.expert
            # pantajoe.vscode-elixir-credo
            # phoenixframework.phoenix

            # Zig
            # ziglang.vscode-zig

            # Nix
            jnoortheen.nix-ide
            arrterian.nix-env-selector
            mkhl.direnv

            # Kotlin
            jetbrains.kotlin-server

            # Java
            # vscjava.vscode-java-pack
            # redhat.java
            # vscjava.vscode-java-debug
            # vscjava.vscode-java-test
            # vscjava.vscode-maven
            # vscjava.vscode-java-dependency
            vscjava.vscode-gradle

            # Fortran
            # fortran-lang.linter-gfortran

            # Jupyter
            ms-toolsai.jupyter
            ms-toolsai.jupyter-keymap
            ms-toolsai.jupyter-renderers
            ms-toolsai.vscode-jupyter-slideshow
            ms-toolsai.vscode-jupyter-cell-tags
            google.colab

            # Quint
            informal.quint-vscode

            # Typst
            myriad-dreamin.tinymist

            # WIT
            bytecodealliance.wit-idl

            # Markdown
            davidanson.vscode-markdownlint

            # Arb(Translate)
            google.arb-editor

            # Docker
            # ms-azuretools.vscode-docker

            # Make
            # ms-vscode.cmake-tools
            # tboox.xmake-vscode
            # ms-vscode.makefile-tools

            # Just
            nefrob.vscode-just-syntax

            # Stylua
            johnnymorganz.stylua

            # Yaml
            redhat.vscode-yaml

            # Toml
            tombi-toml.tombi

            # XML
            dotjoshjohnson.xml

            # CSV
            mechatroner.rainbow-csv

            # RON
            a5huynh.vscode-ron

            # Fountain
            # piersdeseilligny.betterfountain

            # PDF
            tomoki1207.pdf

            # CI
            github.vscode-github-actions

            # AI
            google.google-antigravity
            # github.copilot-chat
          ];

          userSettings = {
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
            "nix.serverPath" = "nil";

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
            "breadcrumbs.enabled" = true;
            "redhat.telemetry.enabled" = true;

            "zig.zls.enabled" = "on";

            "search.exclude" = {
              "**/venv" = true;
              "**/.direnv" = true;
              "**/.venv" = true;
              "**/.cargo" = true;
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
        };
      };

      home.packages = with pkgs; [
        nano
        poppler-utils

        python3
        nodejs

        nil
      ];
    };
  };
}
