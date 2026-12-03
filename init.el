;; First Emacs config

(setq inhibit-startup-message t)   ; Don't show intro screen
(setq ring-bell-function nil)      ; Turn off the audio error cues
(setq visible-bell t)              ; Flash when error

(tool-bar-mode -1)
(global-display-line-numbers-mode 1)

(load-theme 'modus-vivendi t)

(hl-line-mode 1)
(blink-cursor-mode -1)

;; Interface display setting
(global-tab-line-mode 1)
(tab-bar-mode 1)
(horizontal-scroll-bar-mode 1)

;; Color
;(add-hook 'emacs-lisp-mode-hook #'rainbow-mode)

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(tab-line ((t (:background "#000000" :foreground "#aaaaaa"))))
 '(tab-line-tab ((t (:background "#4477aa" :foreground "#ffffff" :weight bold))))
 '(tab-line-tab-current ((t (:background "#228855" :foreground "#ffffff" :weight bold))))
 '(tab-line-tab-inactive ((t (:background "#303030" :foreground "#aaaaaa")))))
;; Info display setting
(add-hook 'dired-mode-hook
	  #'dired-hide-details-mode)

;;which window display content
(setq dired-dwin-target nil)

;;double-window width
(setq window-size-fixed nil)

(defun python-coding-window-layout ()
  (when (= (length (window-list)) 2)
    (let ((left-window (car (window-list))))
      (with-selected-window left-window
	(window-resize left-window
		       (- (floor (* (frame-width) 0.25))
			  (window-total-width left-window))
		       t)))))

;;(add-hook 'window-configuration-change-hook
;;	    #'python-coding-window-layout)

(require 'package)
(add-to-list 'package-archives '("gnu"   . "https://elpa.gnu.org/packages/"))
(add-to-list 'package-archives '("melpa" . "https://releases.melpa.org/packages/"))
(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(use-package gnu-elpa-keyring-update
  :ensure t)

(use-package use-package
  :config
  (setq use-package-always-ensure t)
  (setq use-package-expand-minimally t)
  ;; Gather loading statistics, use M-x use-package-report to summarise
  (setq use-package-compute-statistics t)
  ;; On some systems we have problems communicating with ELPA (https://emacs.stackexchange.com/a/62210)
  (setq gnutls-algorithm-priority "NORMAL:-VERS-TLS1.3")
  ;; Adding repositories along with priority https://emacs.stackexchange.com/a/2989/10100
  (setq package-archives
        '(("GNU ELPA"   . "https://elpa.gnu.org/packages/")
          ("NonGNU ELPA"  . "https://elpa.nongnu.org/nongnu/")
          ("MELPA Stable" . "https://releases.melpa.org/packages/")
          ("MELPA Snapshots" . "https://snapshots.melpa.org/packages/")
          ("MELPA"  . "https://melpa.org/packages/"))
         ; ("jcs elpa" . "https://jcs-emacs.github.io/jcs-elpa/packages/"))
        package-archive-priorities
        '(("MELPA Snapshots" . 10)
          ("GNU ELPA" . 5)
          ("NonGNU ELPA" . 5)
          ("MELPA" . 4)
          ("MELPA Stable" . 3))))
         ; ("jcs elpa" . 0))))

(use-package magit
  :ensure t
  :custom
   (magit-repository-directories
   `(("~/Desktop/AFMSlicer" . 3)))
  ;; Don't want auto-fill-mode enabled for the following modes, probably a smarter way of doing this under :hooks
  ;; perhaps?
  (remove-hook 'git-commit-mode #'turn-on-auto-fill)
  (remove-hook 'forge-post-mode #'turn-on-auto-fill)
  :config
  (add-to-list 'after-save-hook 'magit-after-save-refresh-status t)
  (add-to-list 'magit-status-sections-hook 'magit-insert-worktrees t)
 ; (setq auth-sources '("~/.authinfo.gpg"))
  (setq magit-display-buffer-function 'magit-display-buffer-fullframe-status-v1)
  (setq magit-bury-buffer-function 'magit-restore-window-configuration)
  (setq magit-pull-or-fetch t)
  (setq magit-log-margin '(t "%F %R" magit-log-margin-width t 18))
  (setq magit-process-finish-apply-ansi-colors t)
  ;; :hook
  :bind (:map magit-mode-map (("C-c m C" . magit-clone)
                              ("C-c m B" . magit-clone-bare)
                              ("C-c m F" . magit-pull-from-upstream)
                              ("C-c m P" . magit-push-current-to-upstream)
                              ("C-c m R" . magit-file-rename)
                              ("C-c m f" . forge-pull)
                              ("C-c m d r" . magit-diff-range)
                              ("C-c m d s" . magit-diff-staged)
                              ("C-c m l l" . magit-log)
                              ("C-c m l f" . magit-log-buffer-file)
                              ("C-c m l o" . magit-log-other))))

  
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(magit rainbow-mode gnu-elpa-keyring-update compat)))
