;;; init.el --- Modern Emacs config with use-package -*- lexical-binding: t; -*-

(require 'use-package)
(setq use-package-always-ensure nil)

;; 基础设置与内置交互体验 (标准 Emacs 键位)
(use-package emacs
  :custom
  (use-short-answers t)
  (ring-bell-function 'ignore)
  (scroll-conservatively 101)
  (scroll-margin 3)
  (indent-tabs-mode nil)
  (tab-width 2)
  (word-wrap-by-category t)
  (which-key-idle-delay 0.4)
  :hook
  (prog-mode . display-line-numbers-mode)
  :init
  (setq custom-file (expand-file-name "custom.el" user-emacs-directory))
  (when (file-exists-p custom-file)
    (load custom-file 'noerror 'nomessage))

  ;; 备份与自动保存统一收进 ~/.cache/emacs/backups/, 不污染项目目录
  (let ((backup-dir (expand-file-name "emacs/backups/"
                                      (or (getenv "XDG_CACHE_HOME") "~/.cache"))))
    (make-directory backup-dir t)
    (setq backup-directory-alist `(("." . ,backup-dir))
          auto-save-file-name-transforms `((".*" ,backup-dir t))
          create-lockfiles nil))

  (set-language-environment "UTF-8")
  (prefer-coding-system 'utf-8)

  (which-key-mode 1)
  (recentf-mode 1)
  (savehist-mode 1)
  (save-place-mode 1)
  (global-auto-revert-mode 1)
  (delete-selection-mode 1)
  (electric-pair-mode 1)
  (pixel-scroll-precision-mode 1)
  (column-number-mode 1)
  (show-paren-mode 1))

;; 补全与搜索: Vertico + Orderless + Marginalia + Consult + Embark
(use-package vertico
  :custom
  (vertico-cycle t)
  :config
  (vertico-mode 1))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

(use-package marginalia
  :config
  (marginalia-mode 1))

(use-package nerd-icons-completion
  :after marginalia
  :config
  (nerd-icons-completion-mode 1)
  (nerd-icons-completion-marginalia-setup))

(use-package consult
  :bind
  (("C-s" . consult-line)
   ("C-x b" . consult-buffer)
   ("M-y" . consult-yank-pop)
   ("M-g g" . consult-goto-line)
   ("M-g i" . consult-imenu)
   ("M-s r" . consult-ripgrep)
   ("M-s f" . consult-fd)))

(use-package embark
  :bind
  ("C-." . embark-act))

(use-package embark-consult
  :after (embark consult))

;; 代码自动补全: Corfu + Cape + Nerd Icons
(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.15)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  (corfu-quit-no-match 'separator)
  :config
  (global-corfu-mode 1)
  (require 'corfu-popupinfo)
  (corfu-popupinfo-mode 1))

(use-package nerd-icons-corfu
  :after corfu
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(use-package cape
  :config
  (add-to-list 'completion-at-point-functions #'cape-dabbrev)
  (add-to-list 'completion-at-point-functions #'cape-file))

;; Tree-sitter 与语言模式
(use-package treesit-auto
  :custom
  (treesit-auto-install nil)
  :config
  (global-treesit-auto-mode 1))

(use-package nix-ts-mode
  :mode "\\.nix\\'")

(use-package markdown-mode
  :mode ("\\.md\\'" "\\.markdown\\'")
  :hook
  (markdown-mode . visual-line-mode))

;; Eglot LSP + emacs-lsp-booster
(use-package eglot
  :defer t
  :custom
  (eglot-autoshutdown t)
  :bind
  (:map eglot-mode-map
        ("C-c l r" . eglot-rename)
        ("C-c l a" . eglot-code-actions)
        ("C-c l f" . eglot-format))
  :config
  (add-to-list 'eglot-server-programs '((nix-mode nix-ts-mode) . ("nixd"))))

(use-package eglot-booster
  :after eglot
  :config
  (eglot-booster-mode 1))

;; Git + Direnv + 终端
(use-package magit
  :bind
  ("C-x g" . magit-status))

(use-package diff-hl
  :demand t
  :hook
  (magit-post-refresh . diff-hl-magit-post-refresh)
  :config
  (global-diff-hl-mode 1)
  (require 'diff-hl-flydiff)
  (diff-hl-flydiff-mode 1))

(use-package vterm
  :bind
  ("C-c t" . vterm))

(use-package envrc
  :hook
  (after-init . envrc-global-mode))

;; Org-mode + org-modern + org-appear
(use-package org
  :hook
  (org-mode . visual-line-mode)
  :bind
  (("C-c a" . org-agenda)
   ("C-c c" . org-capture))
  :custom
  (org-directory (expand-file-name "~/Document/org"))
  (org-startup-indented t)
  (org-hide-emphasis-markers t)
  (org-pretty-entities t)
  (org-src-fontify-natively t)
  (org-src-tab-acts-natively t)
  (org-return-follows-link t)
  :init
  (make-directory (expand-file-name "~/Document/org") t))

(use-package org-modern
  :after org
  :config
  (global-org-modern-mode 1))

(use-package org-appear
  :hook
  (org-mode . org-appear-mode))

;; Org-roam 双链笔记
(use-package org-roam
  :custom
  (org-roam-directory (expand-file-name "~/Document/org/roam"))
  (org-roam-database-connector 'sqlite-builtin)
  :bind
  (("C-c n f" . org-roam-node-find)
   ("C-c n i" . org-roam-node-insert)
   ("C-c n l" . org-roam-buffer-toggle)
   ("C-c n c" . org-roam-capture))
  :init
  (make-directory (expand-file-name "~/Document/org/roam") t)
  :config
  (org-roam-db-autosync-mode 1))

(use-package org-roam-ui
  :after org-roam
  :defer t)

;; PDF 阅读: pdf-tools (使用 Nix 预编译 epdfinfo)
(use-package pdf-loader
  :config
  (pdf-loader-install)
  (add-hook 'pdf-view-mode-hook (lambda () (display-line-numbers-mode -1))))

;;; init.el ends here
