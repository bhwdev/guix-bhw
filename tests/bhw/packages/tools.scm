;; [[id:20261101T152257.925552][Tools tests:1]]
(use-modules (srfi srfi-1)
             (srfi srfi-26)
             (srfi srfi-64)
             (ice-9 popen)
             (ice-9 textual-ports)
             (guix store)
             (tests helpers)
             (bhw packages tools))

(test-begin "packages-tools")

(test-assert "the uv wrapper sets LD_LIBRARY_PATH for uv and uvx"
  (let ((out (built uv-with-libraries)))
    (every (lambda (program)
             (let ((text (file-text (string-append out "/bin/" program))))
               (string-contains-all? text
                                     "export LD_LIBRARY_PATH=/gnu/store/"
                                     "-zlib-"
                                     "-gcc-"
                                     (string-append "/bin/" program " \"$@\""))))
           '("uv" "uvx"))))

;; Its loader and libraries from the store, not /lib64.
(test-assert "deno runs"
  (let* ((port (open-pipe* OPEN_READ
                           (string-append (built deno) "/bin/deno")
                           "--version"))
         (text (get-string-all port)))
    (and (zero? (status:exit-val (close-pipe port)))
         (string-prefix? "deno " text))))

;; Unbalanced by a cent, it must say so.
(test-equal "rledger checks a ledger, and bean-check is it" '(0 0 1)
  (let* ((dir (mkdtemp (string-append (or (getenv "TMPDIR") "/tmp")
                                      "/rustledger-XXXXXX")))
         (check (lambda (program amount)
                  (let ((file (string-append dir "/a.bean")))
                    (call-with-output-file file
                      (lambda (port)
                        (format port "2026-01-01 open Assets:A
2026-01-01 open Income:B
2026-01-02 * \"x\"
  Assets:A  1.00 CAD
  Income:B  ~a CAD~%" amount)))
                    (status:exit-val
                     (apply system*
                            (string-append (built rustledger) "/bin/" (car program))
                            (append (cdr program) (list "-q" file))))))))
    (list (check '("rledger" "check") "-1.00")
          (check '("bean-check") "-1.00")
          (check '("bean-check") "-1.01"))))

(test-assert "ty and sqlite-vec lower"
  (all-lower? (list ty sqlite-vec)))

(define slim-pandoc (built pandoc-slim))

(test-assert "the slim pandoc keeps no GHC library alive"
  (not (any (cut string-contains <> "-ghc-")
            (with-store store (references store slim-pandoc)))))

(define (pandoc . args)
  "PANDOC-SLIM's exit code and output, run with ARGS."
  (let* ((port (apply open-pipe* OPEN_READ
                      (string-append slim-pandoc "/bin/pandoc") args))
         (text (get-string-all port)))
    (cons (status:exit-val (close-pipe port)) text)))

;; Its templates and reference documents are its own data directory's.
(test-assert "and converts with its own data files"
  (let* ((dir (mkdtemp (string-append (or (getenv "TMPDIR") "/tmp")
                                      "/slim-pandoc-XXXXXX")))
         (md (string-append dir "/slim.md"))
         (docx (string-append dir "/slim.docx")))
    (call-with-output-file md
      (lambda (port) (display "# One\n\nSome *text*.\n" port)))
    (and (equal? 0 (car (pandoc "--print-default-data-file" "reference.docx")))
         (string-contains (cdr (pandoc "-s" "-f" "markdown" "-t" "html" md))
                          "<h1 id=\"one\">One</h1>")
         (equal? 0 (car (pandoc md "-o" docx)))
         (file-exists? docx))))

(exit-with-results "packages-tools")
;; Tools tests:1 ends here
