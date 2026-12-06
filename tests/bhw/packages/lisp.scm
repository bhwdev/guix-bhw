;; [[id:20261101T152257.924058][Lisp tests:1]]
(use-modules (srfi srfi-1)
             (srfi srfi-64)
             (ice-9 popen)
             (ice-9 rdelim)
             (ice-9 textual-ports)
             ((guix build utils) #:select (delete-file-recursively))
             (tests helpers)
             (bhw packages lisp))

(test-begin "packages-lisp")

(test-assert "Rove has the source locations cl-mcp's run-tests reads"
  (string-contains
   (file-text (string-append (built sbcl-rove-for-cl-mcp)
                             "/share/common-lisp/sbcl/rove/core/result.lisp"))
   "#:assertion-source-location"))

(test-assert "the workers' system is compiled into the store"
  (file-exists? (string-append (built sbcl-cl-mcp)
                               "/lib/common-lisp/sbcl/cl-mcp/src/worker/main.fasl")))

(test-assert "Rove's none reporter, which run-tests loads, is compiled into the store"
  (file-exists? (string-append (built sbcl-rove-for-cl-mcp)
                               "/lib/common-lisp/sbcl/rove/reporter/none.fasl")))

;; The evaluated form's value appears nowhere in the requests.
(define responses
  (let* ((home (mkdtemp "/tmp/cl-mcp-home-XXXXXX"))
         (port (mkstemp (string-append home "/requests-XXXXXX")))
         (requests (port-filename port)))
    (for-each
     (lambda (line) (display line port) (newline port))
     '("{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\",\"params\":{\"protocolVersion\":\"2025-06-18\",\"capabilities\":{},\"clientInfo\":{\"name\":\"bhw-rig\",\"version\":\"0\"}}}"
       "{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\"}"
       "{\"jsonrpc\":\"2.0\",\"id\":2,\"method\":\"tools/call\",\"params\":{\"name\":\"repl-eval\",\"arguments\":{\"code\":\"(concatenate 'string \\\"evaluated-\\\" \\\"in-a-worker\\\")\"}}}"))
    (close-port port)
    (let* ((pipe (with-input-from-file requests
                   (lambda ()
                     (open-pipe* OPEN_READ "env" "-i"
                                 (string-append "HOME=" home)
                                 "MCP_LOG_LEVEL=error"
                                 (string-append (built cl-mcp-stdio)
                                                "/bin/cl-mcp-stdio")))))
           (lines (let loop ((acc '()))
                    (let ((line (read-line pipe)))
                      (if (eof-object? line)
                          (reverse acc)
                          (loop (cons line acc)))))))
      (close-pipe pipe)
      (delete-file-recursively home)
      lines)))

(test-assert "stdout carries JSON-RPC and nothing else"
  (and (pair? responses)
       (every (lambda (line)
                (and (string-prefix? "{" line)
                     (string-contains line "\"jsonrpc\":\"2.0\"")))
              responses)))

(test-assert "initialize: the server names itself"
  (any (lambda (line)
         (string-contains-all? line "\"id\":1" "\"serverInfo\"" "\"cl-mcp\""))
       responses))

(test-assert "repl-eval: a worker evaluates"
  (any (lambda (line)
         (string-contains-all? line "\"id\":2" "evaluated-in-a-worker"))
       responses))

(exit-with-results "packages-lisp")
;; Lisp tests:1 ends here
