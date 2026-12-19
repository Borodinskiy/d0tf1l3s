;; Place to store customizations that were made inside emacs via
;; `customize` command
(setq custom-file "~/.config/emacs/custom.el")
(load-file custom-file)

;; Making le terminale
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(show-paren-mode 1)
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)
(ido-mode 1)
(ido-everywhere 1)

(global-set-key (kbd "C-,") 'duplicate-line)

(require 'package)
(add-to-list 'package-archives
			 '("melpa" . "https://melpa.org/packages/") t)

;; Easy package management (^(c) ts ^(tm))

(defvar package-contents-refreshed nil)

(defun package-refresh-contents-once ()
  (when (not package-contents-refreshed)
	(setq package-contents-refreshed t)
	(package-refresh-contents)))

(defun check-and-require (&rest packages)
  (dolist (package packages)
	(when (not (package-installed-p package))
	  (package-refresh-contents-once)
	  (package-install package))
	(require package)))

;; Packages to install
(check-and-require
 'gdscript-mode
 'magit
 'gruber-darker-theme
 )
