;; [[id:20261206T093026.534590][Helpers:1]]
(define-module (tests helpers)
  #:use-module (guix store)
  #:use-module (guix monads)
  #:use-module (guix gexp)
  #:use-module (guix derivations)
  #:use-module (ice-9 textual-ports)
  #:use-module (srfi srfi-1)
  #:use-module (srfi srfi-64)
  #:export (built
            file-text
            all-lower?
            string-contains-all?
            exit-with-results))

(define (built obj)
  "Build the file-like OBJ (a package, a computed file, ...) and return its
store file name."
  (with-store store
    (run-with-store store
      (mlet %store-monad ((lowered (lower-object obj)))
        (if (derivation? lowered)
            (mbegin %store-monad
              (built-derivations (list lowered))
              (return (derivation->output-path lowered)))
            (return lowered))))))

(define (file-text file)
  "The text of FILE."
  (call-with-input-file file get-string-all))

(define (all-lower? objects)
  "True if each of OBJECTS lowers to a derivation or a store item, without
building it.  One store connection, so that lowering shares its caches."
  (with-store store
    (every (lambda (obj) (run-with-store store (lower-object obj)))
           objects)))

(define (string-contains-all? str . parts)
  (every (lambda (part) (string-contains str part)) parts))

(define (exit-with-results suite)
  "End SUITE, then exit with 0 if none of its tests failed, 1 otherwise."
  (let ((failures (test-runner-fail-count (test-runner-current))))
    (test-end suite)
    (exit (zero? failures))))
;; Helpers:1 ends here
