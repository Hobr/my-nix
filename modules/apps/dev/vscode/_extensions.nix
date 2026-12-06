{ lib, pkgs, ... }:
let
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
  programs.vscode.profiles.default.extensions = with latestVscodeExtensions; [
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

    # .NET
    ms-dotnettools.csdevkit
    ms-dotnettools.csharp
    vytautassurvila.csharp-ls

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
}
