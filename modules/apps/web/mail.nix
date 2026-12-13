{ config, ... }:
let
  inherit (config.meta.git) name email;
in
{
  flake.modules.homeManager.mail =
    { pkgs, ... }:
    {
      programs.thunderbird = {
        enable = true;
        package = pkgs.thunderbird-bin;
        languagePacks = [ "zh-CN" ];

        policies = {
          DisableTelemetry = true;
          DisableAppUpdate = true;
          DontCheckDefaultClient = true;
          OfferToSaveLogins = true;
        };

        profiles.hobr = {
          isDefault = true;
          unifiedFolders.enable = true;
          accountsOrder = [
            "hobr"
            "gmail"
            "qq"
            "outlook"
          ];
        };

        settings = {
          "extensions.strictCompatibility" = false;
          "mail.biff.show_alert" = true;
          "mail.biff.use_system_alert" = true;
          "mail.compose.default_to_paragraph" = false;
          "mail.pane_config.dynamic" = 2;
          "mail.shell.checkDefaultClient" = false;
          "mail.tabs.drawInTitlebar" = true;
          "mailnews.default_sort_type" = 18;
          "mailnews.default_sort_order" = 2;
          "mailnews.mark_message_read.delay" = true;
          "mailnews.mark_message_read.delay.interval" = 3;
          "mailnews.message_display.disable_remote_image" = true;
          "mailnews.start_page.enabled" = false;
          "privacy.donottrackheader.enabled" = true;
          "toolkit.telemetry.enabled" = false;
        };
      };

      accounts.email.accounts = {
        hobr = {
          primary = true;
          address = email;
          userName = email;
          realName = name;
          imap = {
            host = "imap.qiye.aliyun.com";
            port = 993;
            tls.enable = true;
          };
          smtp = {
            host = "smtp.qiye.aliyun.com";
            port = 465;
            tls.enable = true;
          };
          thunderbird.enable = true;
        };

        gmail = {
          address = "hobrimttxx@gmail.com";
          userName = "hobrimttxx@gmail.com";
          realName = name;
          flavor = "gmail.com";
          thunderbird.enable = true;
        };

        outlook = {
          address = "hobrlight@outlook.com";
          userName = "hobrlight@outlook.com";
          realName = name;
          flavor = "outlook.office365.com";
          thunderbird.enable = true;
        };

        qq = {
          address = "mkowes@vip.qq.com";
          userName = "mkowes@vip.qq.com";
          realName = name;
          imap = {
            host = "imap.qq.com";
            port = 993;
            tls.enable = true;
          };
          smtp = {
            host = "smtp.qq.com";
            port = 465;
            tls.enable = true;
          };
          thunderbird.enable = true;
        };
      };
    };
}
