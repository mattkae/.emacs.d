
;;; Code:
(defun setup-text-mode ()
  "Disable word wrap in text mode."
  (setq word-wrap t)
)

(add-hook 'text-mode-hook 'setup-text-mode)
(provide 'text)
;; text.el ends here
