
;;; Code:
(require 'eglot)
;;(add-hook 'emacs-lisp-mode-hook 'eglot-ensure)
(defun setup-lisp()
  "Set up the Lisp auto complete."
  (company-mode t)
  )

(add-hook 'emacs-lisp-mode-hook 'setup-lisp)
(provide 'lisp)
;;; lisp.el ends here
