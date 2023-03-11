
;;; Code:
(use-package eglot
  :ensure t)

(use-package go-mode
  :ensure t
  :after (eglot)
  :config
  (add-hook 'go-mode-hook 'eglot-ensure))

(provide 'go)
;;; go.el ends here.
