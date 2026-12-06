;; [[id:20261206T093026.539906][Manifest:1]]
(define-module (bhw substitutes)
  #:use-module ((gnu packages emacs-xyz)
                #:select (emacs-citar emacs-claude-code-ide
                          emacs-org-re-reveal emacs-org-transclusion))
  #:use-module (bhw packages emacs)
  #:use-module (bhw packages fonts)
  #:use-module (bhw packages lisp)
  #:use-module (bhw packages tools)
  #:export (%substitutes))

;; What CI builds for x86_64-linux and serves substitutes of: the
;; channel's packages, as the laptop's Home installs them, and the Guix
;; packages it installs whose graph emacs-rewrite changes (Org 10, a newer
;; web-server in place of Guix's), which Guix's build farms therefore lack.
(define %substitutes
  (append %emacs-replacements
          (map emacs-rewrite
               (append %emacs-packages-not-in-guix
                       (list emacs-citar emacs-claude-code-ide
                             emacs-org-re-reveal emacs-org-transclusion)))
          (list emacs-lucid-canvas
                emacs-emureader2-module
                font-iosevka-term-slab-narrow
                cl-mcp-stdio
                uv-with-libraries ty deno sqlite-vec)))
;; Manifest:1 ends here
