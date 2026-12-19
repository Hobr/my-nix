{
  flake.modules.nixos.locale =
    { pkgs, ... }:
    {
      # 时区
      time.timeZone = "Asia/Shanghai";

      # 语言
      i18n = {
        defaultLocale = "zh_CN.UTF-8";
        supportedLocales = [
          "zh_CN.UTF-8/UTF-8"
          "en_US.UTF-8/UTF-8"
          "ja_JP.UTF-8/UTF-8"
        ];
      };

      # 键盘布局
      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };

      # 字体
      fonts = {
        enableDefaultPackages = true;

        packages = with pkgs; [
          maple-mono.NF-CN-unhinted
          sarasa-gothic

          noto-fonts
          noto-fonts-cjk-sans
          noto-fonts-cjk-serif
          noto-fonts-color-emoji

          source-han-sans
          source-han-mono
          source-han-serif

          source-sans
          source-sans-pro

          lxgwPackages.neo-zhisong
          xiaomiPackages.misans

          (windows-fonts.overrideAttrs (old: {
            src = pkgs.requireFile {
              name = "Atlas.iso";
              hash = "sha256-6uvwGf2LBsvh7oRAznKSZ80H7KkDal4NGciRDw2Sdfs=";
              message = ''
                先导入本地镜像: nix store add-file /data/ISO/Atlas.iso
              '';
            };

            nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.wimlib ];

            unpackPhase = ''
              runHook preUnpack
              tempdir=$(mktemp -d)
              7z x "$src" -o"$tempdir" sources/install.wim
              mkdir -p fonts
              wimextract "$tempdir/sources/install.wim" 1 '/Windows/Fonts/*.ttf' '/Windows/Fonts/*.ttc' --dest-dir=fonts --no-acls
              runHook postUnpack
            '';

            installPhase = ''
              runHook preInstall
              install -Dm444 fonts/* -t "$out/share/fonts/truetype/microsoft"
              runHook postInstall
            '';
          }))
        ];

        fontconfig = {
          enable = true;
          defaultFonts = {
            serif = [
              "LXGW Neo ZhiSong Screen"
              "Source Han Serif SC"
            ];
            sansSerif = [
              "MiSans"
              "Source Han Sans SC"
            ];
            monospace = [
              "Maple Mono NF CN"
              "Sarasa Mono SC"
            ];
            emoji = [
              "Noto Color Emoji"
            ];
          };
        };
      };
    };
}
