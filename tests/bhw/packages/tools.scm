;; [[id:20261101T152257.925552][Tools tests:1]]
(use-modules (srfi srfi-1)
             (srfi srfi-64)
             (ice-9 popen)
             (ice-9 textual-ports)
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

(test-assert "ty and sqlite-vec lower"
  (all-lower? (list ty sqlite-vec)))

(exit-with-results "packages-tools")
;; Tools tests:1 ends here
