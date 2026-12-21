;; [[id:20261101T152257.998314][Emacs packages:1]]
(define-module (bhw packages emacs)
  #:use-module (gnu packages crypto)
  #:use-module ((gnu packages emacs) #:select (emacs-next-lucid))
  #:use-module (gnu packages emacs-build)
  #:use-module (gnu packages emacs-xyz)
  #:use-module ((gnu packages finance) #:select (emacs-hledger-mode))
  #:use-module ((gnu packages pdf) #:select (mupdf))
  #:use-module (gnu packages pkg-config)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module ((guix utils) #:select (cc-for-target
                                       strip-keyword-arguments
                                       substitute-keyword-arguments))
  #:use-module (guix build-system cargo)
  #:use-module ((bhw packages exc-crates) #:select (lookup-cargo-inputs))
  #:use-module (guix build-system emacs)
  #:use-module (guix build-system gnu)
  #:use-module ((guix licenses) #:prefix license:)
  #:export (elisp
            fork
            rewriting
            %emacs
            %emacs-packages-not-in-guix
            %emacs-packages-from-guix
            %emacs-replacements
            emacs-rewrite))

(define (github-url repo)
  (string-append "https://github.com/" repo))

(define (github-source repo commit hash name version)
  "The checkout of github.com/REPO at COMMIT, whose hash is HASH, named
after NAME and VERSION."
  (origin
    (method git-fetch)
    (uri (git-reference (url (github-url repo)) (commit commit)))
    (file-name (git-file-name name version))
    (sha256 (base32 hash))))

(define* (elisp name version repo commit hash
                #:key (inputs '()) lisp-directory (phases #f)
                (include #f) (license license:gpl3+) synopsis)
  "The Emacs package NAME from github.com/REPO at COMMIT.  INPUTS are
packages, propagated as dependencies.  INCLUDE, a gexp, replaces the
regexps of the files to install."
  (let ((version (git-version version "0" commit))
        (url (github-url repo)))
    (package
      (name (string-append "emacs-" name))
      (version version)
      (source (github-source repo commit hash name version))
      (build-system emacs-build-system)
      (arguments
       (append (list #:tests? #f)
               (if lisp-directory (list #:lisp-directory lisp-directory) '())
               (if include (list #:include include) '())
               (if phases (list #:phases phases) '())))
      (propagated-inputs inputs)
      (home-page url)
      (synopsis synopsis)
      (description (string-append synopsis "."))
      (license license))))

(define* (fork base repo commit hash #:key version (inputs '()))
  "Guix's package BASE, built from github.com/REPO at COMMIT instead, as
VERSION if given, with the packages INPUTS added to what it propagates.
Tests are off: Guix wrote them for its own version.  Phases that capture
the original version (#$version) still see that one."
  (let ((version (or version (git-version (package-version base) "1" commit))))
    (package
      (inherit base)
      (version version)
      (source (github-source repo commit hash (package-name base) version))
      (arguments
       (append (list #:tests? #f)
               (strip-keyword-arguments '(#:tests?) (package-arguments base))))
      (propagated-inputs
       (append (package-propagated-inputs base) inputs))
      (home-page (github-url repo)))))

(define (rewriting replacements)
  "A procedure replacing, throughout a package's graph, every package named
like one of REPLACEMENTS by it."
  (package-input-rewriting/spec
   (map (lambda (p) (cons (package-name p) (const p))) replacements)))

;; Installed flat, as package.el's recipes (MELPA's, straight's, elpaca's)
;; install them: each Lisp file of DIRECTORY moves up beside the package's
;; main file, where the autoloads see it and byte-compilation finds it.
(define (flattening directory)
  #~(modify-phases %standard-phases
      (add-after 'unpack 'flatten
        (lambda _
          (for-each (lambda (file)
                      (rename-file file (basename file)))
                    (find-files #$directory "\\.el$"))))))
;; Emacs packages:1 ends here

;; [[id:20261101T152257.994958][Packages Guix lacks:1]]
(define-public emacs-textui
  (elisp "textui" "0.9.0" "yibie/textui"
         "f3bf19109a1e5304ffcadd61809e975b47350e7c"
         "079dja76qnbp78ji9xhnxr7i616fc25aabgz6qwxjjh9pa8iwaf3"
         #:synopsis "Text user interface components"))

;; ghostel downloads its native module (libghostty) into
;; `ghostel-module-directory' on first use.  It looks for etc/ (terminfo,
;; shell integration) next to its Lisp files, which are in lisp/: flat,
;; with etc/ beside them, as MELPA's recipe installs it.  patch-el-files
;; fails on a "/bin/sh\\" in its Lisp, and the shells it starts are the
;; user's, from PATH: it is skipped, as MELPA's build has none.
(define-public emacs-ghostel
  (elisp "ghostel" "0.68.0" "dakra/ghostel"
         "a9f353b53783b040b80c7096239f1088fb942c81"
         "0lmbbyfn1k281fjq5krjz1kkvlqsqf1mgfrx58v49q76dv37qm98"
         #:inputs (list emacs-compat)
         #:phases #~(modify-phases #$(flattening "lisp")
                      (delete 'patch-el-files))
         #:include #~(cons "^etc/" %default-include)
         #:synopsis "Terminal emulator powered by libghostty"))

(define-public emacs-evil-ghostel
  (elisp "evil-ghostel" "0.68.0" "dakra/ghostel"
         "a9f353b53783b040b80c7096239f1088fb942c81"
         "0lmbbyfn1k281fjq5krjz1kkvlqsqf1mgfrx58v49q76dv37qm98"
         #:inputs (list emacs-evil emacs-ghostel)
         #:lisp-directory "extensions/evil-ghostel"
         #:synopsis "Evil integration for ghostel"))

(define-public emacs-sly-overlay
  (elisp "sly-overlay" "1.0.1" "fosskers/sly-overlay"
         "345b554ad005421b447b2e64c34314ee79f5f8b9"
         "1vyv0dgz9lsaqbgnfh57kvxfh9nsnvkhiq2xghigajc215pp122r"
         #:inputs (list emacs-sly)
         #:license license:lgpl3+
         #:synopsis "Overlay Common Lisp evaluation results"))

(define-public emacs-citar-org-node
  (elisp "citar-org-node" "0.2.6" "krisbalintona/citar-org-node"
         "b6f8e9db9bbff7675299bc3babb62db7e73bdc60"
         "1nliz0lyknvp4amn2r48hrwmhnc62inz6qzjsaqdsy6mpn3qg0jr"
         #:inputs (list emacs-citar emacs-org-node emacs-ht)
         #:synopsis "Citar notes as org-node nodes"))

;; ct.el, the colour library biome draws with.  ct.el requires ct-hct after
;; defining ct-clamp, which ct-hct's constants call as it loads; compiling
;; ct.el loads ct-hct without evaluating that definition, so the compiler
;; gets one of its own (MELPA's build ignores the error).
(define-public emacs-ct
  (elisp "ct" "0.3" "neeasade/ct.el"
         "99c34adf2c2242444467f69ae2aee7dd7eaae594"
         "0xaib4n9yqffdky6h5vqdc4fd2gjq90hy18spicjdx6gb3hmmrmn"
         #:inputs (list emacs-dash emacs-hsluv)
         #:phases
         #~(modify-phases %standard-phases
             (add-after 'unpack 'define-ct-clamp-for-compilation
               (lambda _
                 (substitute* "ct.el"
                   (("^;; uses ct-clamp" all)
                    (string-append
                     all "\n(eval-when-compile
  (defun ct-clamp (value &optional min max)
    (min (or max 100.0) (max (or min 0.0) value))))"))))))
         #:license license:expat
         #:synopsis "Colour tools"))

(define-public emacs-biome
  (elisp "biome" "0.3.0" "SqrtMinusOne/biome"
         "1d6a909efd209f9d9e4ed80ad64b04749bee9c9a"
         "0q9gypc7j6nxnfllwrl98n2xwlwrarb5fmg5ysxd74c057vvps3a"
         #:inputs (list emacs-compat emacs-ct emacs-request emacs-transient)
         #:synopsis "Open-Meteo's forecasts in Emacs"))

;; nnmatrix, a Gnus back end for Matrix.  This is its Lisp alone: the
;; end-to-end encryption proxy is the binary nnmatrix-e2ee.el keeps in
;; var/cache/nnmatrix-e2ee/, a release's (checked against its SHA256SUMS)
;; or one built from e2ee/ with cargo.  Its repository's object IDs are
;; SHA-256, which the builtin:git-download of CI's guix-daemon (Guix
;; 1.5.0's binary) cannot fetch, and a fetch in the build cannot resolve
;; hosts there; so the source is GitHub's archive of the commit, which
;; the daemon downloads itself.  The git hash is that of the checkout,
;; for git-fetch once CI's daemon knows SHA-256.
(define-public emacs-nnmatrix
  (let* ((commit "1ca44f177b26b8f35baf084dda191d22bc9d9e3676a9f62effc89142be9d2237")
         (base (elisp "nnmatrix" "0.1.0" "bhwdev/nnmatrix" commit
                      "0j9h9g66nkcvgj9rxzphvsr8g74kwykw94pmxcbsgwxjyl8c0k8w"
                      #:inputs (list emacs-plz)
                      ;; patch-el-files would make (executable-find
                      ;; "nnmatrix-e2ee"), "cargo" and "guix" store paths,
                      ;; and fails on programs not among the inputs.
                      #:phases #~(modify-phases %standard-phases
                                   (delete 'patch-el-files))
                      #:synopsis
                      "Gnus back end for Matrix, with end-to-end encryption")))
    (package
      (inherit base)
      (source (origin
                (method url-fetch)
                (uri (string-append (github-url "bhwdev/nnmatrix")
                                    "/archive/" commit ".tar.gz"))
                (file-name (string-append "emacs-nnmatrix-"
                                          (package-version base) ".tar.gz"))
                (sha256
                 (base32
                  "0dyacg7igsp5m4l82f8g36dkwffck127xlxjpkd9fsc2rypl0ava")))))))

;; sodium.el is a dynamic module over libsodium, which it would build with
;; make in its own directory on first use; here the package builds it and
;; installs it beside the Lisp.  keepassxc.el's build loads it.
(define-public emacs-sodium
  (let ((base (elisp "sodium" "0.2" "dakra/sodium.el"
                     "fd6fcb0ee87aba2e9dd5dd0c41d50db93e38799e"
                     "1as10va53x5j013683a849x8d5a6v7l79prg2nqqgcn73npsi3ad"
                     #:synopsis "Emacs bindings for libsodium")))
    (package
      (inherit base)
      (arguments
       (list #:tests? #f
             #:include #~(cons "^sodium-module\\.so$" %default-include)
             #:exclude #~(cons* "^sodium-box-demo\\.el$" "^sodium-lint\\.el$"
                                %default-exclude)
             #:phases
             #~(modify-phases %standard-phases
                 (add-before 'install 'build-module
                   (lambda _
                     (invoke "make" "sodium-module.so"
                             (string-append "CC=" #$(cc-for-target))))))))
      (native-inputs (list pkg-config))
      (inputs (list libsodium)))))

;; emureader2, a fork of emureader, shows documents (PDF, EPUB, DOCX and
;; the rest of what MuPDF reads) through a dynamic module over MuPDF, and
;; takes notes on them in Org (emureader2-noter, its port of org-noter).
;; Its Lisp loads from the Emacs configuration, whose
;; site-lisp/emureader2 is a subtree of github.com/bhwdev/emureader2; this
;; builds the module alone, from a commit pushed there, into
;; share/emacs/site-lisp/, which the profile's subdirs.el puts on the load
;; path.  It draws on canvas images, through Emacs 32's `canvas_data'
;; (%emacs), which the vendored render/emacs-module.h declares.
(define-public emacs-emureader2-module
  (let* ((commit "d4649f9dd17c378fcc9aae5407708675d343f3ef")
         (version (git-version "0.4.0.2" "0" commit)))
    (package
      (name "emacs-emureader2-module")
      (version version)
      (source (github-source "bhwdev/emureader2" commit
                             "1lz4p528f4i7k3ryiigv0vqr93fhxmz6ndy24635744vj3h6901z"
                             name version))
      (build-system gnu-build-system)
      (arguments
       (list #:tests? #f
             ;; USE_PKGCONFIG=no: link -lmupdf from the inputs, as the
             ;; Makefile does when it sees guix (not in the build container).
             #:make-flags #~(list (string-append "CC=" #$(cc-for-target))
                                  "USE_PKGCONFIG=no")
             #:phases
             #~(modify-phases %standard-phases
                 (delete 'configure)
                 (replace 'build
                   (lambda* (#:key make-flags #:allow-other-keys)
                     (apply invoke "make" "module" make-flags)))
                 (replace 'install
                   (lambda _
                     (install-file "emureader2-dyn.so"
                                   (string-append
                                    #$output
                                    "/share/emacs/site-lisp/emureader2-module")))))))
      (inputs (list mupdf))
      (home-page "https://github.com/bhwdev/emureader2")
      (synopsis "Dynamic module of emureader2, a fork of emureader")
      (description "emureader2's MuPDF module: pages rendered onto canvas
images, text selection, search.")
      (license license:gpl3+))))

;; Talks to a running KeePassXC over its browser-integration protocol.
(define-public emacs-keepassxc
  (elisp "keepassxc" "0.3" "dakra/keepassxc.el"
         "2f255417d03464ec04bfcf2e712e803cc70a2f4a"
         "0x7jyvd3cf8khsaxc539dzk0hbgrd5rxydrprhgdjrw4wi58nifz"
         #:inputs (list emacs-sodium emacs-transient)
         #:synopsis "KeePassXC client and auth-source backend"))

;; au-themes, from NonGNU ELPA, here at its release tag v0.5.1.  Its themes
;; are Modus themes, and (require 'modus-themes) from the load path, where
;; Emacs 31's own Modus (etc/themes) is not: Guix's emacs-modus-themes comes
;; with it, and its autoloads put it before etc/themes on
;; `custom-theme-load-path', so modus-vivendi is Guix's too from then on.
(define-public emacs-au-themes
  (elisp "au-themes" "0.5.1" "szymonwilczek/au-themes"
         "b1d4d057b3fdfbb23ba02e9d50ee71033e1b4851"
         "0m1fybwvp12g7vfimhgvdmgxw444valv673iryhgsgl5zsrw4qfk"
         #:inputs (list emacs-modus-themes)
         #:synopsis "Sensory-safe themes for autism and neurodivergence"))

;; ETAF, the three libraries exc.el draws its grid with: packages/NAME of
;; github.com/emacs-taf/etaf, into which ecss's and ebox's own repositories
;; were merged (2026-11-28, archived since).
(define %etaf-commit "c0da865bdb38df6176e7cb25e0b33e75b4fe8403")
(define %etaf-hash "09y4x90ljvp5qkwd75pxvjlr53gacnr0fby31d95f6av1cvwbfap")

(define-public emacs-ecss
  (elisp "ecss" "0.1.5" "emacs-taf/etaf" %etaf-commit %etaf-hash
         #:lisp-directory "packages/ecss"
         #:phases (flattening "lisp")
         #:synopsis "CSS selectors and cascade over Lisp data"))

(define-public emacs-ebox
  (elisp "ebox" "3.1.19" "emacs-taf/etaf" %etaf-commit %etaf-hash
         #:inputs (list emacs-ecss)
         #:lisp-directory "packages/ebox"
         #:phases (flattening "lisp")
         #:synopsis "Pixel-exact box model renderer"))

(define-public emacs-etaf
  (elisp "etaf" "0.3.25" "emacs-taf/etaf" %etaf-commit %etaf-hash
         #:inputs (list emacs-ebox emacs-ecss)
         #:lisp-directory "packages/etaf"
         #:phases (flattening "lisp")
         #:synopsis "Text application framework"))

(define emacs-exc-lisp
  (elisp "exc" "0.5.2" "yibie/exc.el"
         "d7f51d586a4d548182ceec5126ce514799c3f47b"
         "0pxd48cp5xvr1f8zijh02gncfw3ffcxysdp41bss4qs82g753w2s"
         #:inputs (list emacs-etaf emacs-ebox emacs-ecss)
         #:synopsis "Spreadsheet with Excel formulas, charts and xlsx files"))

;; exc.el reads and writes xlsx through a Rust dynamic module, prebuilt in
;; its repository only for macOS.  Its crates, from its Cargo.lock, are
;; (bhw packages exc-crates)'s; the umya-spreadsheet it patches is
;; vendored in the repository.
(define-public exc-xlsx-module
  (package
    (name "exc-xlsx-module")
    (version (package-version emacs-exc-lisp))
    (source (package-source emacs-exc-lisp))
    (build-system cargo-build-system)
    (arguments
     (list #:install-source? #f
           ;; The tests link against Emacs's module API.
           #:tests? #f
           #:phases
           #~(modify-phases %standard-phases
               (add-after 'unpack 'chdir
                 (lambda _ (chdir "plugins/xlsx")))
               (replace 'install
                 (lambda _
                   (install-file "target/release/libexc_xlsx_module.so"
                                 (string-append #$output "/lib")))))))
    (inputs (lookup-cargo-inputs 'exc-xlsx-module))
    (home-page (package-home-page emacs-exc-lisp))
    (synopsis "Emacs module reading and writing xlsx workbooks for exc")
    (description "Emacs module reading and writing xlsx workbooks for exc.")
    (license license:gpl3+)))

;; With its plugins flat, but for the example plugin, and the module built
;; above in place of the macOS one, where exc-xlsx.el looks for it.
(define-public emacs-exc
  (package
    (inherit emacs-exc-lisp)
    (arguments
     (list #:tests? #f
           #:include #~(cons "^exc-xlsx-module\\.so$" %default-include)
           #:exclude #~(cons "^exc-example-plugin\\.el$" %default-exclude)
           #:phases
           #~(modify-phases #$(flattening "plugins")
               (add-before 'install 'install-module
                 (lambda _
                   (copy-file #$(file-append exc-xlsx-module
                                             "/lib/libexc_xlsx_module.so")
                              "exc-xlsx-module.so"))))))))

(define-public emacs-org-table-widget
  (elisp "org-table-widget" "0.3.1" "yibie/org-table-widget"
         "f18d93761924c4cbd4e91e1d6bd7058fa866e3b1"
         "0gnicb50lxv1wi63l8hd6lxi79k08g5gmv0l4c0dkimcpkim26ap"
         #:inputs (list emacs-textui)
         #:synopsis "Widgets for Org tables"))

(define %emacs-packages-not-in-guix
  (list emacs-ghostel
        emacs-evil-ghostel
        emacs-sly-overlay
        emacs-citar-org-node
        emacs-biome
        emacs-nnmatrix
        emacs-keepassxc
        emacs-au-themes
        emacs-exc
        emacs-org-table-widget))
;; Packages Guix lacks:1 ends here

;; [[id:20261207T214130.480541][Packages from Guix:1]]
;; The packages the configuration asks for, from Guix.  embark-consult
;; and citar-embark ship in emacs-embark and emacs-citar; org is a
;; replacement.  Documents and notes on them are emureader2's
;; (emacs/site-lisp/emureader2), whose module is emacs-emureader2-module.
(define %emacs-packages-from-guix
  (list emacs-gcmh emacs-keyfreq emacs-helpful emacs-dirvish
        emacs-puni emacs-vertico
        emacs-orderless emacs-consult
        emacs-embark emacs-marginalia emacs-corfu emacs-cape
        emacs-winum emacs-evil
        emacs-evil-nerd-commenter emacs-evil-numbers
        emacs-evil-traces emacs-evil-collection
        emacs-evil-mc emacs-apheleia emacs-tempel
        emacs-eglot-tempel emacs-dtrt-indent
        emacs-visual-fill-column emacs-undo-fu-session emacs-vundo
        emacs-avy emacs-expreg emacs-diredfl emacs-git-link
        emacs-git-modes emacs-transient
        emacs-cond-let emacs-magit emacs-closql emacs-forge emacs-agitjo
        emacs-ghub emacs-jinx
        emacs-eros emacs-plz
        emacs-macrostep emacs-package-lint
        emacs-sly emacs-sly-asdf emacs-sly-stepper
        emacs-sly-macrostep emacs-csv-mode
        emacs-cdlatex emacs-markdown-mode emacs-edit-indirect
        emacs-hledger-mode emacs-citar emacs-parsebib
        emacs-citeproc emacs-htmlize
        emacs-org-cliplink emacs-org-re-reveal emacs-ob-async
        emacs-ox-pandoc emacs-org-node emacs-org-contacts
        emacs-anki-editor emacs-org-transclusion emacs-lexic
        emacs-webfeeder emacs-org-edna emacs-org-msg
        emacs-transmission
        emacs-casual emacs-claude-code-ide emacs-guix
        emacs-geiser emacs-geiser-guile))
;; Packages from Guix:1 ends here

;; [[id:20261101T152257.990316][Replacements:1]]
;; Org from main, at a pinned commit: the configuration uses
;; org-latex-preview, which Org 9 does not have.  Org 10 needs compat,
;; which Org's repository carries as a submodule.  Guix's make-autoloads
;; phase passes ORGVERSION=#$version, the version Guix's emacs-org was
;; defined with, and `org-version' comes from it, so it is replaced.
(define-public emacs-org-10
  (hidden-package
   (let ((org (fork emacs-org "emacs-straight/org-mode"
                    "fb9d11dc947320ef37e60fb022ceaf8ccebceb27"
                    "0jk4zps51zxhj036vswdlhsf875ddg59wgb483v6aiddlfa8386n"
                    #:version "10.0-pre"
                    #:inputs (list emacs-compat))))
     (package
       (inherit org)
       (arguments
        (substitute-keyword-arguments (package-arguments org)
          ((#:phases phases)
           #~(modify-phases #$phases
               (replace 'make-autoloads
                 (lambda _
                   (invoke "make" "-C" ".." "autoloads"
                           "ORGVERSION=10.0-pre")))))))))))

;; claude-code-ide's MCP HTTP server, which serves the emacs-tools tools,
;; calls web-server's `ws-'-prefixed accessors (`ws-process').  Upstream
;; has had them since 2020 but has released nothing since 0.1.2, Guix's,
;; whose accessors are unprefixed (`process'), so the server never starts.
;; Upstream's HEAD keeps the old names as obsolete aliases.
(define-public emacs-web-server-next
  (hidden-package
   (fork emacs-web-server "eschulte/emacs-web-server"
         "6357a1c2d1718778503f7ee0909585094117525b"
         "1dp4ajfd4ikqdr2lkmjijw431d3hi07izaw54fn5zw8mp9dk225y")))

;; emacsql without MariaDB and PostgreSQL in its closure (about 200 MiB):
;; Guix's writes their mysql and psql into emacsql-mysql.el and
;; emacsql-psql.el, which forge never loads, as closql stores its objects
;; through Emacs's own SQLite.  Those two look for the programs on PATH
;; here, as upstream's do.
(define-public emacs-emacsql-sqlite-only
  (hidden-package
   (package
     (inherit emacs-emacsql)
     (arguments
      (substitute-keyword-arguments (package-arguments emacs-emacsql)
        ((#:phases phases)
         #~(modify-phases #$phases
             (delete 'fix-executable-paths)))))
     (inputs '()))))

;; The Emacs the configuration runs: Guix's emacs-next-lucid, a snapshot of
;; Emacs master (32.0.50) with the Lucid toolkit, under which, unlike GTK's,
;; Emacs outlives the X display it has frames on (WSLg's, when it goes).
;; It has canvas images (bug#80281, Emacs 32): an image with a pixel buffer
;; that a dynamic module writes into (`canvas_data') and `canvas-refresh'
;; redraws, which emureader2 draws its pages on.  Its own Lisp is native
;; code, compiled as it is built (--with-native-compilation=aot); so is
;; every Emacs package's, by it (emacs-rewrite).
(define %emacs emacs-next-lucid)

;; Each replacement, with Org 10 inside it as well (none has Org among its
;; inputs).
(define %emacs-replacements
  (list emacs-org-10
        emacs-web-server-next
        emacs-emacsql-sqlite-only))

;; P, whose own build compiles the Emacs Lisp it installs but to byte code
;; only (emacs-guix: a Makefile, not emacs-build-system), with
;; that Lisp compiled to native code as well, by the Emacs among its inputs.
;; Each file with a .elc, the files `load' swaps for a .eln, in each
;; directory of share/emacs/site-lisp/: the load path has that directory,
;; so Emacs looks for FILE.eln, in lib/emacs/native-site-lisp/ under its
;; `comp-native-version-dir'.
(define (with-native-lisp p)
  (package/inherit p
    (arguments
     (substitute-keyword-arguments (package-arguments p)
       ((#:phases phases #~%standard-phases)
        #~(modify-phases #$phases
            (add-after 'install 'compile-lisp-natively
              (lambda* (#:key outputs #:allow-other-keys)
                (setenv "HOME" (getcwd))
                (invoke
                 "emacs" "--batch" "-Q" "--eval"
                 (format
                  #f "~s"
                  `(let* ((out ,(assoc-ref outputs "out"))
                          (site (expand-file-name "share/emacs/site-lisp/" out))
                          (eln (expand-file-name
                                comp-native-version-dir
                                (expand-file-name "lib/emacs/native-site-lisp/"
                                                  out)))
                          (dirs (seq-filter (function file-directory-p)
                                            (directory-files site t "\\`[^.]"))))
                     (setq load-path (append dirs load-path))
                     ;; The inputs' Lisp, in subdirectories of their site-lisp.
                     (dolist (dir (copy-sequence load-path))
                       (when (file-directory-p dir)
                         (let ((default-directory dir))
                           (normal-top-level-add-subdirs-to-load-path))))
                     (make-directory eln t)
                     (dolist (dir dirs)
                       (dolist (file (directory-files dir t "\\.el\\'"))
                         (when (file-exists-p (concat file "c"))
                           (message "Compiling %s natively" file)
                           (native-compile
                            file
                            (expand-file-name
                             (concat (file-name-base file) ".eln")
                             eln))))))))))))))))

;; P without its tests, which fail under %emacs (Emacs 32) on what the
;; test expects of Emacs 31, not on the package: flycheck's spec of
;; `flycheck-eglot--convert-diagnostic' gets Eglot's message as "  raw",
;; not "raw"; el-mock's `preserve-stacktrace' finds a closure in the frame
;; where the symbol was (2026-12-07, Emacs at 2b02641).
(define (without-tests p)
  (package/inherit p
    (arguments
     (substitute-keyword-arguments (package-arguments p)
       ((#:tests? _ #t) #f)))))

;; P, org-re-reveal, whose Lisp requires ox-html and ox-ascii alone and
;; sets `org-structure-template-alist', org.el's, as it loads: since Org's
;; c525af6 ("Get rid of (require 'org)", 2026-12-05) ox does not load org.el,
;; and compiling it fails on the void variable.  It requires Org itself.
(define (requiring-org p)
  (package/inherit p
    (arguments
     (substitute-keyword-arguments (package-arguments p)
       ((#:phases phases #~%standard-phases)
        #~(modify-phases #$phases
            (add-after 'unpack 'require-org
              (lambda _
                (substitute* "org-re-reveal.el"
                  (("^\\(require 'ox-html\\)" all)
                   (string-append "(require 'org)\n" all)))))))))))

;; Guix compiles Emacs packages with emacs-minimal, which has no native
;; compilation, or with emacs or emacs-no-x, whose native code no other
;; Emacs loads: each looks for it under its own `comp-native-version-dir'.
;; Compiled by %emacs instead, as the Guix manual's
;; --with-input=emacs-minimal=emacs would, every package's Lisp is native
;; code that %emacs loads.
(define %emacs-compilers '("emacs-minimal" "emacs" "emacs-no-x"))

;; Applied to every Emacs package: the replacements, so that one
;; propagating the original of a replacement gets the replacement instead
;; of conflicting with it in the profile; emacs-guix with its
;; native code, two packages without tests, org-re-reveal requiring Org;
;; then %emacs as the compiler throughout.  Each package this
;; changes has no substitute on Guix's farms, so CI builds it
;; ((bhw substitutes)).
(define emacs-rewrite
  (compose (package-input-rewriting/spec
            (map (lambda (name) (cons name (const %emacs)))
                 %emacs-compilers))
           (package-input-rewriting/spec
            `(("emacs-guix" . ,with-native-lisp)
              ("emacs-flycheck" . ,without-tests)
              ("emacs-el-mock" . ,without-tests)
              ("emacs-org-re-reveal" . ,requiring-org)))
           (rewriting %emacs-replacements)))
;; Replacements:1 ends here
