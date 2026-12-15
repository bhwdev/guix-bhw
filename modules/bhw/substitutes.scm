;; [[id:20261206T093026.539906][Manifest:1]]
(define-module (bhw substitutes)
  #:use-module (bhw packages emacs)
  #:use-module (bhw packages fonts)
  #:use-module (bhw packages lisp)
  #:use-module (bhw packages tools)
  #:export (%substitutes))

;; What CI builds for x86_64-linux and serves substitutes of: the
;; channel's packages, as the laptop's Home installs them, and the Guix
;; packages it installs whose graph emacs-rewrite changes, which Guix's
;; build farms therefore lack: every Emacs package, compiled to native
;; code by the configuration's Emacs (and so mu, which emacs-consult-mu
;; propagates).  That Emacs is Guix's, with Guix's substitutes.
(define %substitutes
  (append (map emacs-rewrite
               (append %emacs-replacements
                       %emacs-packages-not-in-guix
                       %emacs-packages-from-guix))
          (list emacs-emureader2-module
                font-iosevka-term-slab-narrow
                cl-mcp-stdio
                uv-with-libraries ty deno sqlite-vec pandoc-slim)))
;; Manifest:1 ends here
