;;; init.el --- Modern Emacs config for coding and Org-mode -*- lexical-binding: t; -*-

;; Custom 独立存放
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

;; 基础交互体验 (标准 Emacs 键位)
(setq use-short-answers t
      ring-bell-function 'ignore
      scroll-conservatively 101
      scroll-margin 3
      indent-tabs-mode nil
      tab-width 2)

(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)

(which-key-mode 1)
(setq which-key-idle-delay 0.4)

(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(global-auto-revert-mode 1)
(delete-selection-mode 1)
(electric-pair-mode 1)
(pixel-scroll-precision-mode 1)
(column-number-mode 1)
(show-paren-mode 1)

(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;; 补全与搜索: Vertico + Orderless + Marginalia + Consult + Embark
(vertico-mode 1)
(setq vertico-cycle t)

(setq completion-styles '(orderless basic)
      completion-category-defaults nil
      completion-category-overrides '((file (styles partial-completion))))

(marginalia-mode 1)
(with-eval-after-load 'marginalia
  (nerd-icons-completion-marginalia-setup))
(nerd-icons-completion-mode 1)

(global-set-key (kbd "C-s") #'consult-line)
(global-set-key (kbd "C-x b") #'consult-buffer)
(global-set-key (kbd "M-y") #'consult-yank-pop)
(global-set-key (kbd "M-g g") #'consult-goto-line)
(global-set-key (kbd "M-g i") #'consult-imenu)
(global-set-key (kbd "M-s r") #'consult-ripgrep)
(global-set-key (kbd "M-s f") #'consult-fd)

(global-set-key (kbd "C-.") #'embark-act)
(with-eval-after-load 'embark
  (require 'embark-consult))

;; 代码自动补全: Corfu + Cape + Nerd Icons
(setq corfu-auto t
      corfu-auto-delay 0.15
      corfu-auto-prefix 2
      corfu-cycle t
      corfu-quit-no-match 'separator)
(global-corfu-mode 1)
(corfu-popupinfo-mode 1)

(with-eval-after-load 'corfu
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(add-to-list 'completion-at-point-functions #'cape-dabbrev)
(add-to-list 'completion-at-point-functions #'cape-file)

;; Tree-sitter 与语言模式
(setq treesit-auto-install nil)
(global-treesit-auto-mode 1)
(add-to-list 'auto-mode-alist '("\\.nix\\'" . nix-ts-mode))

;; Eglot LSP + emacs-lsp-booster
(setq eglot-autoshutdown t)
(with-eval-after-load 'eglot
  (eglot-booster-mode 1)
  (define-key eglot-mode-map (kbd "C-c l r") #'eglot-rename)
  (define-key eglot-mode-map (kbd "C-c l a") #'eglot-code-actions)
  (define-key eglot-mode-map (kbd "C-c l f") #'eglot-format))

;; Git + Direnv + 终端
(global-set-key (kbd "C-x g") #'magit-status)
(global-diff-hl-mode 1)
(diff-hl-flydiff-mode 1)
(with-eval-after-load 'magit
  (add-hook 'magit-post-refresh-hook #'diff-hl-magit-post-refresh))

(global-set-key (kbd "C-c t") #'vterm)
(envrc-global-mode 1)

;; Org-mode + org-modern + org-appear
(setq org-directory (expand-file-name "~/Document/org")
      org-startup-indented t
      org-hide-emphasis-markers t
      org-pretty-entities t
      org-src-fontify-natively t
      org-src-tab-acts-natively t
      org-return-follows-link t)
(make-directory org-directory t)

(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)

(global-org-modern-mode 1)
(add-hook 'org-mode-hook #'org-appear-mode)

;; Org-roam 双链笔记
(setq org-roam-directory (expand-file-name "roam" org-directory)
      org-roam-database-connector 'sqlite-builtin)
(make-directory org-roam-directory t)

(with-eval-after-load 'org-roam
  (org-roam-db-autosync-mode 1))

(global-set-key (kbd "C-c n f") #'org-roam-node-find)
(global-set-key (kbd "C-c n i") #'org-roam-node-insert)
(global-set-key (kbd "C-c n l") #'org-roam-buffer-toggle)
(global-set-key (kbd "C-c n c") #'org-roam-capture)

;; PDF 阅读: pdf-tools (使用 Nix 预编译 epdfinfo)
(pdf-loader-install)
(add-hook 'pdf-view-mode-hook (lambda () (display-line-numbers-mode -1)))

;;; init.el ends here
