;; [[id:20261101T152257.928839][Emacs packages tests:1]]
(use-modules (srfi srfi-1)
             (srfi srfi-64)
             (ice-9 match)
             (guix packages)
             ((guix build utils) #:select (find-files))
             ((gnu packages emacs-xyz)
              #:select (emacs-claude-code-ide emacs-modus-themes))
             (tests helpers)
             (bhw packages emacs))

(test-begin "packages-emacs")

(test-equal "Org reports 10.0-pre" "10.0-pre"
  (let* ((files (find-files (built emacs-org-10) "^org-version\\.el$"))
         (text (file-text (car files))))
    (and (string-contains text "\"10.0-pre\"") "10.0-pre")))

(define (inputs-named name package)
  "The packages called NAME among PACKAGE's inputs, direct or not."
  (filter-map (match-lambda
                ((_ (? package? p) . _)
                 (and (string=? (package-name p) name) p))
                (_ #f))
              (package-transitive-inputs package)))

;; Installed where the profile's subdirs.el puts it on the load path:
;; (require 'emureader2-dyn) finds it.
(test-assert "emureader2's module is built into a load-path directory"
  (file-exists? (string-append (built emacs-emureader2-module)
                               "/share/emacs/site-lisp/emureader2-module"
                               "/emureader2-dyn.so")))

(define (lisp-directory package main)
  "The directory holding MAIN, a file name, in PACKAGE's build."
  (dirname (car (find-files (built package)
                            (lambda (file stat)
                              (string=? (basename file) main))))))

;; Its MCP HTTP server, behind the emacs-tools tools, calls `ws-process'.
(test-assert "claude-code-ide gets a web-server with the ws- accessors"
  (let* ((web-server (car (inputs-named
                           "emacs-web-server"
                           (emacs-rewrite emacs-claude-code-ide))))
         (dir (lisp-directory web-server "web-server.el")))
    (string-contains (file-text (string-append dir "/web-server.el"))
                     ":accessor ws-process")))

;; Its themes (require 'modus-themes) from the load path, where Emacs 31's
;; own Modus is not: compiled, they found Guix's.
(test-assert "au-themes' themes compile against Guix's modus-themes"
  (and (file-exists? (string-append (lisp-directory emacs-au-themes
                                                    "au-themes.el")
                                    "/au-mysterium-theme.elc"))
       (equal? (map package-version
                    (inputs-named "emacs-modus-themes" emacs-au-themes))
               (list (package-version emacs-modus-themes)))))

(test-assert "ETAF's modules are beside its main files"
  (every (match-lambda
           ((package main module)
            (file-exists? (string-append (lisp-directory package main)
                                         "/" module))))
         (list (list emacs-ecss "ecss.el" "ecss-cascade.elc")
               (list emacs-ebox "ebox.el" "ebox-file.elc")
               (list emacs-etaf "etaf.el" "etaf-view.elc"))))

(test-assert "exc's plugins and xlsx module are beside exc.el, autoloaded"
  (let ((dir (lisp-directory emacs-exc "exc.el")))
    (and (every (lambda (file)
                  (file-exists? (string-append dir "/" file)))
                '("exc-xlsx.elc" "exc-csv.elc" "exc-xlsx-module.so"))
         (not (file-exists? (string-append dir "/exc-example-plugin.el")))
         (string-contains (file-text (string-append dir "/exc-autoloads.el"))
                          "exc-xlsx-find-file"))))

(test-assert "every package lowers"
  (all-lower?
   (append %emacs-replacements
           (map emacs-rewrite %emacs-packages-not-in-guix)
           (list emacs-textui emacs-sodium emacs-lucid-canvas))))

;; ghostel's Lisp is in lisp/ upstream, installed flat.
(test-assert "ghostel's and better-jumper's commands are autoloaded"
  (every (match-lambda
           ((package main command)
            (let ((dir (lisp-directory package main)))
              (string-contains
               (file-text (string-append dir "/" (basename main ".el")
                                         "-autoloads.el"))
               command))))
         (list (list emacs-ghostel "ghostel.el" "(autoload 'ghostel ")
               (list emacs-better-jumper "better-jumper.el"
                     "better-jumper-mode"))))

(test-assert "ghostel's etc/ is beside its Lisp"
  (file-exists? (string-append (lisp-directory emacs-ghostel "ghostel.el")
                               "/etc/terminfo")))

(test-assert "ct.el compiles, though ct-hct calls ct-clamp as it loads"
  (file-exists? (string-append (lisp-directory emacs-ct "ct.el")
                               "/ct.elc")))

;; Same name and version as Guix's, so out of name lookups.
(test-assert "the variants of Guix packages are hidden"
  (every (lambda (p) (assoc-ref (package-properties p) 'hidden?))
         (list emacs-org-10 emacs-web-server-next emacs-lucid-canvas)))

(exit-with-results "packages-emacs")
;; Emacs packages tests:1 ends here
