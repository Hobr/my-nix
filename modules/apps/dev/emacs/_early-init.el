;;; early-init.el --- Fast startup and clean UI -*- lexical-binding: t; -*-

;; 启动阶段放宽 GC 阈值, 启动完成后恢复
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024)
                  gc-cons-percentage 0.1)))

;; 插件由 Nix 声明式管理, 禁用 package.el 启动扫描
(setq package-enable-at-startup nil
      inhibit-startup-screen t
      frame-inhibit-implied-resize t)

;; 避免启动闪烁工具栏与滚动条
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)

;;; early-init.el ends here
