;; [[id:20261101T152257.928839][Emacs packages tests:1]]
(use-modules (srfi srfi-1)
             (srfi srfi-26)
             (srfi srfi-64)
             (ice-9 ftw)
             (ice-9 match)
             (guix packages)
             ((guix build utils) #:select (find-files))
             ((gnu packages emacs-xyz)
              #:select (emacs-citar emacs-claude-code-ide emacs-guix
                        emacs-forge emacs-modus-themes emacs-vertico
                        emacs-webfeeder))
             (tests helpers)
             (bhw packages emacs))

(test-begin "packages-emacs")

(test-equal "Org reports 10.0-pre" "10.0-pre"
  (let* ((files (find-files (built (emacs-rewrite emacs-org-10))
                            "^org-version\\.el$"))
         (text (file-text (car files))))
    (and (string-contains text "\"10.0-pre\"") "10.0-pre")))

;; A substitution that no longer matches changes nothing and says nothing.
(test-assert "Org loads its exporter only to export"
  (let ((lines (string-split
                (file-text
                 (car (find-files (built (emacs-rewrite emacs-org-10))
                                  "^org-table-export\\.el$")))
                #\newline)))
    (and (member "(eval-when-compile (require 'ox))" lines)
         (not (member "(require 'ox)" lines)))))

(define (inputs-named name package)
  "The packages called NAME among PACKAGE's inputs, direct or not."
  (filter-map (match-lambda
                ((_ (? package? p) . _)
                 (and (string=? (package-name p) name) p))
                (_ #f))
              (package-transitive-inputs package)))

(define (lisp-directory package main)
  "The directory holding MAIN, a file name, in the build of PACKAGE as Home
installs it (emacs-rewrite)."
  (dirname (car (find-files (built (emacs-rewrite package))
                            (lambda (file stat)
                              (string=? (basename file) main))))))

;; (require 'emureader2-dyn) finds the module there.  Autoloaded, the hook
;; and advice of its saveplace would load it at the first file visited.
(test-assert "emureader2's module is beside its Lisp, its commands autoloaded"
  (let* ((dir (lisp-directory emacs-emureader2 "emureader2.el"))
         (autoloads (file-text (string-append dir
                                              "/emureader2-autoloads.el"))))
    (and (file-exists? (string-append dir "/emureader2-dyn.so"))
         (string-contains autoloads "(autoload 'emureader2-mode ")
         (string-contains autoloads "(autoload 'emureader2-noter ")
         (not (string-contains autoloads "save-place-")))))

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
               (list emacs-ekp "ekp.el" "ekp-buffer.elc")
               (list emacs-ebox "ebox.el" "ebox-file.elc")
               (list emacs-etaf "etaf.el" "etaf-view.elc"))))

;; Where ekp looks for them; without them it warns as it loads, and does
;; not hyphenate.
(test-assert "ekp's hyphenation dictionaries are beside its Lisp"
  (file-exists? (string-append (lisp-directory emacs-ekp "ekp.el")
                               "/dictionaries/hyph_en_US.dic")))

(test-assert "exc's plugins and xlsx module are beside exc.el, autoloaded"
  (let ((dir (lisp-directory emacs-exc "exc.el")))
    (and (every (lambda (file)
                  (file-exists? (string-append dir "/" file)))
                '("exc-xlsx.elc" "exc-csv.elc" "exc-xlsx-module.so"))
         (not (file-exists? (string-append dir "/exc-example-plugin.el")))
         (string-contains (file-text (string-append dir "/exc-autoloads.el"))
                          "exc-xlsx-find-file"))))

(define %rewritten
  ;; Every Emacs package as Home installs it, what CI builds.
  (map emacs-rewrite
       (append %emacs-replacements %emacs-packages-not-in-guix
               %emacs-packages-from-guix)))

(test-assert "every package lowers"
  (all-lower? (append %rewritten
                      (map emacs-rewrite (list emacs-textui emacs-sodium)))))

;; ghostel's Lisp is in lisp/ upstream, installed flat.
(test-assert "ghostel's commands are autoloaded"
  (string-contains
   (file-text (string-append (lisp-directory emacs-ghostel "ghostel.el")
                             "/ghostel-autoloads.el"))
   "(autoload 'ghostel "))

(test-assert "ghostel's etc/ is beside its Lisp"
  (file-exists? (string-append (lisp-directory emacs-ghostel "ghostel.el")
                               "/etc/terminfo")))

(test-assert "ct.el compiles, though ct-hct calls ct-clamp as it loads"
  (file-exists? (string-append (lisp-directory emacs-ct "ct.el")
                               "/ct.elc")))

;; Same name and version as Guix's, so out of name lookups.
(test-assert "the variants of Guix packages are hidden"
  (every (lambda (p) (assoc-ref (package-properties p) 'hidden?))
         (list emacs-org-10 emacs-web-server-next emacs-emacsql-sqlite-only)))

;; Guix's emacsql has MariaDB's and PostgreSQL's clients written into it.
(test-assert "forge's emacsql has neither MariaDB nor PostgreSQL among its inputs"
  (let ((emacsqls (inputs-named "emacs-emacsql" (emacs-rewrite emacs-forge))))
    (and (pair? emacsqls)
         (every (lambda (emacsql)
                  (not (any (lambda (name) (pair? (inputs-named name emacsql)))
                            '("mariadb" "postgresql"))))
                emacsqls))))

;; Guix compiles Emacs packages with emacs-minimal (no native compilation),
;; emacs or emacs-no-x; %emacs loads none of their native code.
(test-equal "every Emacs package is compiled by %emacs" '()
  (let ((compilers '("emacs-minimal" "emacs" "emacs-no-x")))
    (filter-map (lambda (p)
                  (and (any (match-lambda
                              ((_ (? package? d) . _)
                               (member (package-name d) compilers))
                              (_ #f))
                            (bag-direct-inputs (package->bag p)))
                       (package-full-name p)))
                (package-closure %rewritten))))

(define emacs-native-version-dir
  ;; %emacs's `comp-native-version-dir': where it looks for each .eln,
  ;; under lib/emacs/native-site-lisp/ for a package's.
  (let ((native-lisp (car (find-files (built %emacs) "^native-lisp$"
                                      #:directories? #t))))
    (car (scandir native-lisp (negate (cut member <> '("." "..")))))))

(define (native-files package)
  "The .eln files of PACKAGE as Home installs it, where %emacs looks."
  (let ((dir (string-append (built (emacs-rewrite package))
                            "/lib/emacs/native-site-lisp/"
                            emacs-native-version-dir)))
    (if (file-exists? dir)
        (map basename (find-files dir "\\.eln$"))
        '())))

;; vertico was compiled by emacs-minimal, webfeeder by emacs, citar by
;; emacs-no-x; Org 10 is a replacement; emacs-guix is compiled by its own
;; build (with-native-lisp).
(test-assert "each package's Lisp is native code where %emacs looks"
  (every (match-lambda
           ((package eln) (member eln (native-files package))))
         (list (list emacs-vertico "vertico.eln")
               (list emacs-webfeeder "webfeeder.eln")
               (list emacs-citar "citar.eln")
               (list emacs-org-10 "org.eln")
               (list emacs-guix "guix.eln"))))

(exit-with-results "packages-emacs")
;; Emacs packages tests:1 ends here
