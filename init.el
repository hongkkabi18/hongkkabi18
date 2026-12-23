;;; -*- lexical-binding: t -*-

;; Don't show the splash screen
(setq inhibit-startup-message t)  ; Comment at end of line!

;; Turn off some unneeded UI elements
(global-display-line-numbers-mode 1)
(menu-bar-mode -1)  ; Leave this one on if you're a beginner!
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; function
(defun my-c++-plain-buffer ()
  (electric-indent-mode -1)
  (c-toggle-electric-state -1)
  (auto-fill-mode -1))

(add-hook 'c++-mode-hook #'my-c++-plain-buffer)
(add-hook 'c++-mode-hook #'lsp)
(setq lsp-enable-on-type-formatting nil)
(setq lsp-enable-indentation nil)
(setq lsp-clients-clangd-executable "/usr/bin/clangd")

(add-hook 'c++-mode-hook #'my-c++-plain-buffer)
(add-hook 'c++-mode-hook #'lsp)

;;MELPA
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;; Comment/uncomment this line to enable MELPA Stable if desired.
;; See `package-archive-priorities` and `package-pinned-packages`.
;; Most users will not need or want to do this.
;; (add-to-list 'package-archives
;;              '("melpa-stable" . "https://stable.melpa.org/packages/") t)
(package-initialize)


;; I don't know this!
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(modus-operandi-tinted))
 '(package-selected-packages '(company eglot flycheck highlight-symbol lsp-ui)))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
