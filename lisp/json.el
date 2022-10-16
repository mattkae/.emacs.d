
;;; Code:
(add-to-list 'auto-mode-alist '(".eslintrc'" . json-mode))

(require 'flycheck)
(flycheck-add-mode 'json-jslint 'json-mode)

(defun my-json-mode-hook ()
	"Turn off eglot in JSON mode."
	(require 'eglot)
	(flymake-mode 0)
	)

(add-hook 'json-mode-hook 'my-json-mode-hook)

(provide 'json)
;;; json.el ends here
