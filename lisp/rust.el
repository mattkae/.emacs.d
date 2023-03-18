
(use-package rust-mode
  :ensure t
  :config
  (setq rust-format-on-save t))

(use-package eglot
  :ensure t
  :after (rust-mode)
  :config
  (add-hook 'rust-mode-hook 'eglot-ensure))

(provide 'rust)
