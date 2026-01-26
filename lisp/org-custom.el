;
;;; Code:

(require 'org)
(defun org-custom-hook()
  "Custom org mode hook."
  (setq org-hide-emphasis-markers t)

  (let* ((variable-tuple
          (cond ((x-list-fonts "Iosevka")   '(:font "Iosevka"))
                ((x-list-fonts "Monaco")   '(:font "Monaco"))
                ((x-list-fonts "Source Sans Pro") '(:font "Source Sans Pro"))))
         (base-font-color     (face-foreground 'default nil 'default))
         (headline           `(:inherit default :weight normal :foreground ,base-font-color :extend t :background nil :box nil)))

    (custom-theme-set-faces
     'user
     `(org-level-8 ((t (,@headline ,@variable-tuple))))
     `(org-level-7 ((t (,@headline ,@variable-tuple))))
     `(org-level-6 ((t (,@headline ,@variable-tuple))))
     `(org-level-5 ((t (,@headline ,@variable-tuple))))
     `(org-level-4 ((t (,@headline ,@variable-tuple :height 1.0))))
     `(org-level-3 ((t (,@headline ,@variable-tuple :height 1.1))))
     `(org-level-2 ((t (,@headline ,@variable-tuple :height 1.2 :weight bold))))
     `(org-level-1 ((t (,@headline ,@variable-tuple :height 1.3 :weight bold))))
     `(org-document-title ((t (,@headline ,@variable-tuple :height 1.3 :weight bold))))))


  ;; (use-package org-bullets
  ;;   :ensure t
  ;;   :config
  ;;   (org-bullets-mode 1)
  ;;   )

 (use-package org-modern
   :ensure t
   :config
   (global-org-modern-mode))

  (setq org-ellipsis "…")
  (set-face-attribute 'org-ellipsis nil :inherit 'default :box nil)

  (setq
   ;; Edit settings
   org-auto-align-tags nil
   org-tags-column 0
   org-catch-invisible-edits 'show-and-error
   org-special-ctrl-a/e t
   org-insert-heading-respect-content t

   ;; Org styling, hide markup etc.
   org-hide-emphasis-markers t
   org-pretty-entities t
   org-agenda-tags-column 0)
  
  (org-indent-mode 1)
  (visual-line-mode 1))

(setq org-directory "~/OrgRoam")

(setq org-agenda-files '("~/OrgRoam" "~/OrgRoam/daily"))
(setq org-default-notes-file (concat org-directory "/inbox.org"))

(setq org-todo-keywords
	    '((sequence "TODO" "PROGRESS" "|" "DONE")))


(setq org-return-follows-link  t)

(add-hook 'org-mode-hook 'org-custom-hook)

(setq org-src-fontify-natively t)

(setq-default org-startup-indented t
                  org-pretty-entities t
                  org-use-sub-superscripts "{}"
                  org-hide-emphasis-markers t
                  org-startup-with-inline-images t
                  org-image-actual-width '(300))
(setq org-blank-before-new-entry '((heading . t) (plain-list-item . nil)))

;; (use-package org-alert
;;   :ensure t
;;   :config
;;   (setq org-alert-interval 36000 ; Once per hour!
;;       alert-default-style 'libnotify)
;;   (org-alert-enable))

(defun my/org-roam-dailies-previous-file ()
  "Return filename of the most recent existing org-roam daily before today."
  (let* ((dir (file-name-as-directory org-roam-directory))
         (time (current-time))
         (found nil)
         (i 1))
    (while (and (not found) (< i 366))
      (let* ((date (format-time-string "%Y-%m-%d"
                                       (time-subtract time (days-to-time i))))
             (file (expand-file-name (concat date ".org") dir)))
        (when (file-exists-p file)
          (setq found file)))
      (setq i (1+ i)))
    found))


(use-package org-roam
  :ensure t
  :custom
  (org-roam-directory "~/OrgRoam")
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert)
         ("C-c n g" . org-roam-graph)
         ("C-c n j" . org-roam-dailies-goto-today)
         ("C-c n t" . org-roam-tag-add)
         ("C-c n a" . org-roam-alias-add)
         ("C-c n c" . org-capture)
         ("C-c n r" . org-roam-refile))
  :config
  (setq org-roam-node-display-template (concat "${title:*} " (propertize "${tags}" 'face 'org-tag)))
  (setq org-roam-dailies-capture-templates
      '(("d" "default" entry
         "* %?"
         :target (file+head "%<%Y-%m-%d>.org"
                            "#+title: %<%Y-%m-%d> 📰 \n#+filetags: :dailies: \n\n[[file:%(my/org-roam-dailies-previous-file)][← Previous Day]]\n\n* Tasks 🎯\n\n"))))
  (setq org-roam-capture-templates
        '(("d" "default" plain
           "%?"
           :if-new (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}\n")
           :unnarrowed t)
          ("i" "issue" plain
           "\n\n* Links 🔗\n- *Ticket*: \n- *JIRA*: \n- *Pull Request*: \n\n* Goals ⚽\n\n* TODOs 🔏\n\n* Observations 🔭 \n\n* Code structure 🏠\n\n* Possible Solutions 🤔\n\n* Resources 🔧\n\n"
           :if-new (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title} 🎫\n #+filetags: :issues:ticket:project:canonical\n")
           :unnarrowed t)
          ("b" "book" plain
           "\n\n* Overview \n\n* Rating \n\n* Links \n "
           :if-new (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title} 📚\n #+filetags: :books\n")
           :unnarrowed t)))
  (org-roam-setup)
  )

(setq org-capture-templates
      '(("t" "Todo" entry (file+headline org-default-notes-file "Tasks")
         "* TODO %?\n DEADLINE: %t")
        ("n" "Quick Notes" entry (file+headline org-default-notes-file "Quick Notes")
         "* %?\n Created on %U\n  %i")))

(defun org-archive-done-tasks ()
  "Archive all done tasks in an org subtree"
  (interactive)
  (org-map-entries
   (lambda ()
     (org-archive-subtree)
     (setq org-map-continue-from (org-element-property :begin (org-element-at-point))))
   "/DONE" 'tree))

(use-package org-download
  :ensure t)

(setq org-log-repeat nil)

(defun mk/org-clock-active-p ()
  "Return non-nil if a clock is currently running."
  (and (boundp 'org-clock-current-task)
       org-clock-current-task))

(defun mk/org-auto-clock-based-on-state ()
  "Automatically clock in/out based on TODO state changes."
  (when (derived-mode-p 'org-mode)
    (pcase org-state
      ("PROGRESS"
       (unless (mk/org-clock-active-p)
         (org-clock-in)))
      ("DONE"
       (when (mk/org-clock-active-p)
         (org-clock-out))))))

(add-hook 'org-after-todo-state-change-hook #'mk/org-auto-clock-based-on-state)
(setq org-clock-history-length 0)

(provide 'org-custom)
;;; org-custom.el ends here
