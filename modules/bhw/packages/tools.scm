;; [[id:20261101T152257.988693][Tools:1]]
(define-module (bhw packages tools)
  #:use-module ((gnu packages base) #:select (glibc))
  #:use-module ((gnu packages build-tools) #:select (uv))
  #:use-module ((gnu packages gcc) #:select (gcc))
  #:use-module ((gnu packages bash) #:select (bash-minimal))
  #:use-module ((gnu packages compression) #:select (unzip zlib))
  #:use-module ((gnu packages elf) #:select (patchelf))
  #:use-module ((gnu packages sqlite) #:select (sqlite))
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix build-system copy)
  #:use-module (guix build-system gnu)
  #:use-module (guix build-system trivial)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module ((gnu packages bootstrap) #:select (glibc-dynamic-linker)))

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
    (version "0.0.112")
    (source (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/astral-sh/ty/releases/download/"
                    version "/ty-x86_64-unknown-linux-musl.tar.gz"))
              (sha256
               (base32
                "1aypqwnsrjc1nzqd5c9pp04hmyb51wycs4wlg677kdxaaxygc6mb"))))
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
    (version "2.9.8")
    (source (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/denoland/deno/releases/download/v"
                    version "/deno-x86_64-unknown-linux-gnu.zip"))
              (sha256
               (base32
                "02a6di7pipc30k49kpa96g4wfb57zpx4yn0brjxhg62lq9drg478"))))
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
