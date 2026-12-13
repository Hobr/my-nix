{ config, ... }:
let
  inherit (config.meta.git) name email;
in
{
  flake.modules.homeManager.mail = {
    programs.aerc = {
      enable = true;

      extraConfig = {
        general = {
          unsafe-accounts-conf = true;
          pgp-provider = "gpg";
        };

        ui = {
          mouse-enabled = true;
          threading-enabled = true;
          dirlist-tree = true;
          fuzzy-complete = true;
          border-char-vertical = "│";
          border-char-horizontal = "─";
        };

        viewer = {
          alternatives = "text/plain,text/html";
          always-show-mime = true;
        };

        compose = {
          reply-to-self = false;
          empty-subject-warning = true;
          no-attachment-warning = "^[^>]*attach(ed|ment)|附件";
        };

        filters = ''
          text/plain=colorize
          text/calendar=calendar
          message/delivery-status=colorize
          message/rfc822=colorize
          text/html=html | colorize
        '';

        openers = {
          "text/html" = "xdg-open";
          "application/pdf" = "xdg-open";
          "image/*" = "xdg-open";
        };
      };
    };

    accounts.email.accounts = {
      hobr = {
        primary = true;
        address = email;
        userName = email;
        realName = name;
        passwordCommand = "cat /run/secrets/mail_hobr_password";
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
        aerc.enable = true;
      };

      qq = {
        address = "mkowes@vip.qq.com";
        userName = "mkowes@vip.qq.com";
        realName = name;
        passwordCommand = "cat /run/secrets/mail_qq_password";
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
        folders = {
          sent = "Sent Messages";
          drafts = "Drafts";
          trash = "Deleted Messages";
        };
        aerc.enable = true;
      };

      gmail = {
        address = "hobrimttxx@gmail.com";
        userName = "hobrimttxx@gmail.com";
        realName = name;
        flavor = "gmail.com";
        passwordCommand = "cat /run/secrets/mail_gmail_password";
        folders = {
          sent = "[Gmail]/Sent Mail";
          drafts = "[Gmail]/Drafts";
          trash = "[Gmail]/Trash";
        };
        aerc.enable = true;
      };

      outlook = {
        address = "hobrlight@outlook.com";
        userName = "hobrlight@outlook.com";
        realName = name;
        flavor = "outlook.office365.com";
        passwordCommand = "cat /run/secrets/mail_outlook_password";
        folders = {
          sent = "Sent";
          drafts = "Drafts";
          trash = "Deleted";
        };
        aerc.enable = true;
      };
    };
  };
}
