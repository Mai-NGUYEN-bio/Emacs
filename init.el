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
(add-hook 'emacs-lisp-mode-hook #'rainbow-mode)

(custom-set-faces
 '(tab-line ((t (:background "#000000" :foreground "#aaaaaa"))))
 '(tab-line-tab ((t (:background "#4477aa"
				 :foreground "#ffffff"
				 :weight bold))))
 '(tab-line-tab-current ((t (:background "#228855"
					  :foreground "#ffffff"
					  :weight bold))))
 '(tab-line-tab-inactive ((t (:background "#303030"
					  :foreground "#aaaaaa")))))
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




  
