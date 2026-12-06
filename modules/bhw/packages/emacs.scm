;; [[id:20261101T152257.998314][Emacs packages:1]]
(define-module (bhw packages emacs)
  #:use-module (gnu packages crypto)
  #:use-module ((gnu packages emacs) #:select (emacs-lucid))
  #:use-module (gnu packages emacs-build)
  #:use-module (gnu packages emacs-xyz)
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
            %emacs-packages-not-in-guix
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
         "71f17de750e52e89f2182937c60f02096f4858ac"
         "0p8c8fvjz8cszhcjbzj02fr43gycb8l5dzjj61nxg65m214gww8c"
         #:inputs (list emacs-compat)
         #:phases #~(modify-phases #$(flattening "lisp")
                      (delete 'patch-el-files))
         #:include #~(cons "^etc/" %default-include)
         #:synopsis "Terminal emulator powered by libghostty"))

(define-public emacs-evil-ghostel
  (elisp "evil-ghostel" "0.68.0" "dakra/ghostel"
         "71f17de750e52e89f2182937c60f02096f4858ac"
         "0p8c8fvjz8cszhcjbzj02fr43gycb8l5dzjj61nxg65m214gww8c"
         #:inputs (list emacs-evil emacs-ghostel)
         #:lisp-directory "extensions/evil-ghostel"
         #:synopsis "Evil integration for ghostel"))

(define-public emacs-better-jumper
  (elisp "better-jumper" "1.0.1" "gilbertw1/better-jumper"
         "b1bf7a3c8cb820d942a0305e0e6412ef369f819c"
         "0cq99w9lpd9sg7hb6i9r6qirq626xcgzyjbk438h8qrjgm3xigh4"
         #:synopsis "Configurable jump list"))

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

;; ematrix-e2ee.el downloads that release's binary (checked against its
;; SHA256SUMS) into var/cache/ematrix-e2ee/ on the first connect.
(define-public emacs-ematrix
  (elisp "ematrix" "0.2.2" "bhwdev/ematrix"
         "c07c78d5b3436b8d11f5724c9460b36b6bd683de"
         "1paxp2m3kj6v94m0nhcqr4kjmasrn5k3llv89cidnmp0wkcvykw3"
         #:inputs (list emacs-persist emacs-plz emacs-svg-lib emacs-taxy
                        emacs-taxy-magit-section emacs-transient)
         ;; patch-el-files would make (executable-find "ematrix-e2ee") and
         ;; "cargo" store paths, and fails on programs not among the inputs.
         #:phases #~(modify-phases %standard-phases (delete 'patch-el-files))
         #:synopsis "Matrix client with end-to-end encryption"))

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
;; path.  It draws on canvas images, through the canvas patch's
;; `canvas_data' (emacs-lucid-canvas), which the vendored
;; render/emacs-module.h declares.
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

;; ETAF, the three libraries exc.el draws its grid with.
(define-public emacs-ecss
  (elisp "ecss" "0.1.3" "emacs-taf/ecss"
         "c1872baffdae79ca2f6b6de84fa231c4cbf08ddd"
         "14k195pxqqysmwqx6rqp84s3d4wwyn4mbd575xx7sg3x4j9mnkr1"
         #:phases (flattening "lisp")
         #:synopsis "CSS selectors and cascade over Lisp data"))

(define-public emacs-ebox
  (elisp "ebox" "3.1.9" "emacs-taf/ebox"
         "7a2eb7a3d4d8a13f3f1ae23e0749b602c7a1954b"
         "0da9gh2968kwyx4mxs204blnz6skj6cd1mc9qi58dc8rqmjf1b2k"
         #:inputs (list emacs-ecss)
         #:phases (flattening "lisp")
         #:synopsis "Pixel-exact box model renderer"))

(define-public emacs-etaf
  (elisp "etaf" "0.3.14" "emacs-taf/etaf"
         "38153df521039cbaf287e2288cba8074053cb9ed"
         "107ibfbrsrlx7r7fr46qczixv44agzr0j3n96lkhn3sj8xzn5f52"
         #:inputs (list emacs-ebox emacs-ecss)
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
         "9dc95fd19ed06642ed34849d2bfa7323809633f7"
         "0ydl13zgja6c6mjxy6ay52yqyfx3vfwalsczpv7imwqj73922l4f"
         #:inputs (list emacs-textui)
         #:synopsis "Widgets for Org tables"))

(define %emacs-packages-not-in-guix
  (list emacs-ghostel
        emacs-evil-ghostel
        emacs-better-jumper
        emacs-sly-overlay
        emacs-citar-org-node
        emacs-biome
        emacs-ematrix
        emacs-keepassxc
        emacs-au-themes
        emacs-exc
        emacs-org-table-widget))
;; Packages Guix lacks:1 ends here

;; [[id:20261101T152257.990316][Replacements:1]]
;; Org from main, at a pinned commit: the configuration uses
;; org-latex-preview, which Org 9 does not have.  Org 10 needs compat,
;; which Org's repository carries as a submodule.  Guix's make-autoloads
;; phase passes ORGVERSION=#$version, the version Guix's emacs-org was
;; defined with, and `org-version' comes from it, so it is replaced.
(define-public emacs-org-10
  (hidden-package
   (let ((org (fork emacs-org "emacs-straight/org-mode"
                    "4c976322ed609ea9169034750f02f4acafb7f150"
                    "0bvbphar1v6x3brr0plnfs585rz7zs71awrrkv3ds0h94r1v9gqp"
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

;; The canvas image type (bug#80281), part of Emacs 32, as its authors'
;; patch for Emacs 31: an image with a pixel buffer that a dynamic module
;; writes into (`canvas_data') and `canvas-refresh' redraws, with no new
;; image object per frame.  emureader2 draws its pages on canvases.  The
;; patch's etc/NEWS hunk was written against a later NEWS than 31.1's and
;; is all that fails to apply; the announcement is all it adds, so it is
;; dropped.
(define emacs-canvas-patch
  (origin
    (method url-fetch)
    (uri (string-append "https://raw.githubusercontent.com/minad/"
                        "emacs-canvas-patch/"
                        "0e434de1ee80c951ee27045117c8ddadb370c832"
                        "/canvas-31.patch"))
    (file-name "emacs-canvas-31.patch")
    (sha256 (base32 "07n8j5nckcqn1c6jgk990ja43qbrx05z7x2y6r5jnjy28cnrn4i7"))))

;; Guix's emacs-lucid with canvas images, and without two test files.
;; test/lisp/eshell/eshell-tests-unload.el, until Guix skips it, segfaults
;; the build, here and on Cuirass (since 2026-08), so Guix has no
;; substitute.  Eshell unloads its core modules from a timer running
;; `eshell-unload-modules', native code in esh-module.eln, which unloads
;; esh-module itself; a GC before it returns frees and dlcloses that .eln,
;; and Emacs returns into unmapped memory.  Only unloading Eshell does that.
;; test/src/emacs-module-tests.el, deleted as Debian does, hangs the build
;; now and then (bug#50902): its module--test-assertions--* tests each run
;; an Emacs that aborts, and on 2026-11-26 the run went silent right after
;; the four aborts until the daemon killed it an hour later.  The file
;; holds the canvas patch's own tests (mod-test-canvas/*) as well: the
;; build tests the patch no more.
(define-public emacs-lucid-canvas
  (hidden-package
   (package/inherit emacs-lucid
     (arguments
      (substitute-keyword-arguments (package-arguments emacs-lucid)
        ((#:phases phases)
         #~(modify-phases #$phases
             (add-after 'unpack 'apply-canvas-patch
               (lambda _
                 (invoke "sh" "-c"
                         (string-append
                          "awk '/^diff --git /{skip = ($3 == \"a/etc/NEWS\")}"
                          " !skip' " #$emacs-canvas-patch " > canvas.patch"))
                 (invoke "patch" "-p1" "--no-backup-if-mismatch"
                         "-i" "canvas.patch")
                 (delete-file "canvas.patch")))
             (add-before 'check 'delete-unreliable-tests
               (lambda _
                 (for-each delete-file
                           '("test/lisp/eshell/eshell-tests-unload.el"
                             "test/src/emacs-module-tests.el")))))))))))

;; Each replacement, with Org 10 inside it as well (neither has Org among
;; its inputs).
(define %emacs-replacements
  (list emacs-org-10
        emacs-web-server-next))

;; Applied to every Emacs package, so that one propagating the original of
;; a replacement gets the replacement instead of conflicting with it in
;; the profile.
(define emacs-rewrite (rewriting %emacs-replacements))
;; Replacements:1 ends here
