;; [[id:20261101T152257.988693][Tools:1]]
(define-module (bhw packages tools)
  #:use-module ((gnu packages base) #:select (glibc))
  #:use-module ((gnu packages build-tools) #:select (uv))
  #:use-module ((gnu packages gcc) #:select (gcc))
  #:use-module ((gnu packages bash) #:select (bash-minimal))
  #:use-module ((gnu packages compression) #:select (unzip zlib))
  #:use-module ((gnu packages elf) #:select (patchelf))
  #:use-module ((gnu packages haskell-xyz) #:select (ghc-pandoc pandoc))
  #:use-module ((gnu packages sqlite) #:select (sqlite))
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module (guix build-system cargo)
  #:use-module (guix build-system copy)
  #:use-module (guix build-system gnu)
  #:use-module (guix build-system trivial)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module ((gnu packages bootstrap) #:select (glibc-dynamic-linker))
  #:use-module ((bhw packages rustledger-crates)
                #:select (lookup-cargo-inputs)))

;; Guix's uv, with zlib and libgcc_s/libstdc++ on LD_LIBRARY_PATH for the
;; wheels and the CPython it runs.  Only uv and its children see them.
(define-public uv-with-libraries
  (package
    (inherit uv)
    (source #f)
    (build-system trivial-build-system)
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils))
          (let ((bin (string-append #$output "/bin")))
            (mkdir-p bin)
            (for-each
             (lambda (program)
               (let ((wrapper (string-append bin "/" program)))
                 (call-with-output-file wrapper
                   (lambda (port)
                     (format port "#!~a/bin/sh
export LD_LIBRARY_PATH=~a/lib:~a/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
exec ~a/bin/~a \"$@\"~%"
                             #$bash-minimal #$zlib (ungexp gcc "lib")
                             #$uv program)))
                 (chmod wrapper #o755)))
             '("uv" "uvx"))
            ;; Completions and manual pages.
            (for-each (lambda (dir)
                        (symlink (string-append #$uv "/" dir)
                                 (string-append #$output "/" dir)))
                      '("etc" "share"))))))
    (native-inputs '())
    (inputs '())
    (propagated-inputs '())
    (properties '((hidden? . #t)))
    (description "Guix's uv, with zlib and GCC's runtime libraries on
@env{LD_LIBRARY_PATH} for the manylinux wheels and Python builds it runs.")))

;; Astral's static musl build: no loader, no libraries.
(define-public ty
  (package
    (name "ty")
    (version "1.5.0")
    (source (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/astral-sh/ty/releases/download/"
                    version "/ty-x86_64-unknown-linux-musl.tar.gz"))
              (sha256
               (base32
                "08q01az5dgh03z9js9lsld3qvh9y5mhf2gxaawb7iclrc86rlfay"))))
    (build-system copy-build-system)
    (arguments (list #:install-plan #~'(("ty" "bin/"))))
    (supported-systems '("x86_64-linux"))
    (home-page "https://github.com/astral-sh/ty")
    (synopsis "Python type checker and language server")
    (description "Astral's Python type checker, from its static release
binary.")
    (license (list license:expat license:asl2.0))))

;; No musl build of deno; the glibc one gets Guix's loader, glibc and
;; libgcc_s, through patchelf.  Stripped, it would lose the snapshot
;; appended to it.  yt-dlp runs YouTube's JavaScript challenges with it.
(define-public deno
  (package
    (name "deno")
    (version "2.9.10")
    (source (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/denoland/deno/releases/download/v"
                    version "/deno-x86_64-unknown-linux-gnu.zip"))
              (sha256
               (base32
                "0qrbrc4jx24fckq931z9mh4273rrfsc6c90ws1b1rl20547krrlc"))))
    (build-system copy-build-system)
    (arguments
     (list #:install-plan #~'(("deno" "bin/"))
           #:strip-binaries? #f
           #:phases
           #~(modify-phases %standard-phases
               ;; One bare file, no directory to enter.
               (replace 'unpack
                 (lambda* (#:key source #:allow-other-keys)
                   (invoke "unzip" source)))
               (add-after 'install 'patch-elf
                 (lambda* (#:key inputs #:allow-other-keys)
                   (define (directory-of file)
                     (dirname (search-input-file inputs file)))
                   (invoke "patchelf"
                           "--set-interpreter"
                           (search-input-file inputs #$(glibc-dynamic-linker))
                           "--set-rpath"
                           (string-append (directory-of "/lib/libc.so.6") ":"
                                          (directory-of "/lib/libgcc_s.so.1"))
                           (string-append #$output "/bin/deno")))))))
    (native-inputs (list patchelf unzip))
    (inputs (list `(,gcc "lib") glibc))
    (supported-systems '("x86_64-linux"))
    (home-page "https://deno.com")
    (synopsis "JavaScript and TypeScript runtime")
    (description "Deno, from its release binary.")
    (license license:expat)))

;; org-similar's vec0.so.  The file must be called vec0.so: Emacs loads
;; only allowlisted names, and SQLite derives the entry point from it.
;; x86-64-v3 (AVX2, FMA), not native: it is built for substitutes, on
;; whatever machine CI runs on.
(define-public sqlite-vec
  (package
    (name "sqlite-vec")
    (version "0.1.9")
    (source (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/asg017/sqlite-vec/releases/download/v"
                    version "/sqlite-vec-" version "-amalgamation.tar.gz"))
              (sha256
               (base32
                "0qfghc9an92hxvc2jf7fnzjmz417hb7x6vwja1q0q27z9b5ngk9s"))))
    (build-system gnu-build-system)
    (arguments
     (list #:tests? #f
           #:phases
           #~(modify-phases %standard-phases
               (replace 'unpack
                 (lambda* (#:key source #:allow-other-keys)
                   (invoke "tar" "xzf" source)))
               (delete 'configure)
               ;; The relaxed float flags let GCC vectorise the distance
               ;; reductions.
               (replace 'build
                 (lambda _
                   (invoke "gcc" "-O3" "-march=x86-64-v3" "-fPIC" "-shared"
                           "-fno-math-errno" "-fno-trapping-math"
                           "-fassociative-math" "-fno-signed-zeros"
                           "-DSQLITE_VEC_ENABLE_AVX"
                           "sqlite-vec.c" "-o" "vec0.so" "-lm")))
               (replace 'install
                 (lambda _
                   (install-file "vec0.so"
                                 (string-append #$output
                                                "/lib/sqlite-vec")))))))
    (inputs (list sqlite))
    (supported-systems '("x86_64-linux"))
    (home-page "https://github.com/asg017/sqlite-vec")
    (synopsis "Vector search SQLite extension")
    (description "sqlite-vec's loadable extension, as vec0.so.")
    (license (list license:expat license:asl2.0))))
;; Tools:1 ends here

;; [[id:20261101T152257.988693][Tools:2]]
;; Guix's pandoc without GHC in its closure, the executable copied with the
;; store names of GHC libraries in it blanked, the library's data files
;; beside it.
(define-public pandoc-slim
  (hidden-package
   (package
     (inherit pandoc)
     (source #f)
     (build-system trivial-build-system)
     (arguments
      (list
       #:modules '((guix build utils))
       #:builder
       #~(begin
           (use-modules (guix build utils) (ice-9 iconv)
                        ((rnrs io ports)
                         #:select (get-bytevector-all put-bytevector)))
           (define store (string-append (%store-directory) "/"))
           (define (blank-ghc-names! text)
             ;; Each /gnu/store/HASH-ghc-... in TEXT, its hash made e's,
             ;; the length kept.
             (let loop ((start 0))
               (let ((i (string-contains text "-ghc-" start)))
                 (when i
                   (let ((from (- i 32 (string-length store))))
                     (when (and (>= from 0)
                                (string=? store (substring text from (- i 32))))
                       (substring-fill! text (- i 32) i #\e)))
                   (loop (+ i 5))))))
           (let* ((data (dirname (dirname (car (find-files #$ghc-pandoc
                                                           "^abbreviations$")))))
                  (datadir (string-append #$output "/share/pandoc"))
                  (bin (string-append #$output "/bin/pandoc"))
                  ;; Latin-1, one character a byte: string-contains is C.
                  (text (bytevector->string
                         (call-with-input-file
                             (string-append #$pandoc "/bin/pandoc")
                           get-bytevector-all #:binary #t)
                         "ISO-8859-1")))
             (blank-ghc-names! text)
             (mkdir-p (dirname bin))
             (call-with-output-file bin
               (lambda (port)
                 (put-bytevector port (string->bytevector text "ISO-8859-1")))
               #:binary #t)
             (chmod bin #o755)
             (copy-recursively data datadir)
             (for-each (lambda (dir)
                         (copy-recursively (string-append #$pandoc "/" dir)
                                           (string-append #$output "/" dir)))
                       '("etc" "share/man"))
             (wrap-program bin
               #:sh (string-append #$bash-minimal "/bin/bash")
               `("pandoc_datadir" = (,datadir)))))))
     (inputs (list bash-minimal ghc-pandoc pandoc))
     (native-inputs '())
     (propagated-inputs '())
     (synopsis "Pandoc, without GHC in its closure"))))
;; Tools:2 ends here

;; [[id:20261101T152257.988693][Tools:3]]
;; Its crates, from its Cargo.lock, are (bhw packages rustledger-crates)'s.
(define-public rustledger
  (package
    (name "rustledger")
    (version "0.25.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
              (url "https://github.com/rustledger/rustledger")
              (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1lp4njpmnp1q4zv28cdjkfqz4j02rqg86yk5bfq9n2yv5zwjp55m"))))
    (build-system cargo-build-system)
    (arguments
     (list #:install-source? #f
           ;; Upstream's suite wants the default features; the channel's
           ;; tests run the programs.
           #:tests? #f
           #:cargo-build-flags
           ''("--release" "--no-default-features"
              "-p" "rustledger" "-p" "rustledger-lsp")
           #:phases
           #~(modify-phases %standard-phases
               (replace 'install
                 (lambda _
                   (let ((bin (string-append #$output "/bin")))
                     (for-each (lambda (program)
                                 (install-file
                                  (string-append "target/release/" program)
                                  bin))
                               '("rledger" "rledger-lsp"))
                     ;; bean-check, bean-query, ..., which beancount-mode runs.
                     (invoke (string-append bin "/rledger")
                             "compat" "install" "--prefix" bin)))))))
    (inputs (lookup-cargo-inputs 'rustledger))
    (home-page "https://rustledger.github.io")
    (synopsis "Beancount accounting tools and language server in Rust")
    (description "Rustledger checks, queries, formats and reports on Beancount
ledgers.  This package has its command, @command{rledger}, wrappers for it
named as Beancount's commands, and its language server,
@command{rledger-lsp}.")
    (license license:gpl3)))
;; Tools:3 ends here
