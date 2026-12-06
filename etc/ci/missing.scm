;; [[id:20261206T093026.537938][missing.scm:1]]
;; guix repl -- etc/ci/missing.scm CACHE DIRECTORY, after
;; guix build --no-grafts -m etc/manifest.scm: write to DIRECTORY/items the
;; store items of the closure of that manifest's packages and of what they
;; propagate (all a profile of them holds) that neither of Guix's build
;; farms has a substitute of, which CACHE must serve, and to
;; DIRECTORY/upload those of them that CACHE lacks too.  Items that are not
;; in the store (a failed build) are left out.
(use-modules (guix store)
             (guix monads)
             (guix gexp)
             (guix grafts)
             (guix derivations)
             (guix narinfo)
             (guix profiles)
             (guix substitutes)
             (ice-9 match)
             (srfi srfi-1))

(define %farms
  '("https://ci.guix.gnu.org" "https://bordeaux.guix.gnu.org"))

(define (narinfo-paths cache items)
  "The items among ITEMS that CACHE has a narinfo for, or #f if it cannot be
reached."
  (false-if-exception (map narinfo-path (lookup-narinfos cache items))))

(define (write-lines file lines)
  (call-with-output-file file
    (lambda (port)
      (for-each (lambda (line) (display line port) (newline port)) lines))))

(match (command-line)
  ((_ cache directory)
   (with-store store
     (parameterize ((%graft? #f))
       (let* ((manifest (load (canonicalize-path "etc/manifest.scm")))
              (outputs
               (filter-map
                (lambda (entry)
                  (let ((drv (run-with-store store
                               (lower-object (manifest-entry-item entry)))))
                    (let ((item (derivation->output-path
                                 drv (manifest-entry-output entry))))
                      (and (valid-path? store item) item))))
                (manifest-transitive-entries manifest)))
              (closure (requisites store outputs))
              (answers (filter-map (lambda (farm) (narinfo-paths farm closure))
                                   %farms))
              (farmed (if (null? answers)
                          (error "no build farm answered")
                          (concatenate answers)))
              (items (lset-difference string=? closure farmed))
              (cached (or (narinfo-paths cache items) '())))
         (unless (file-exists? directory) (mkdir directory))
         (write-lines (string-append directory "/items") items)
         (write-lines (string-append directory "/upload")
                      (lset-difference string=? items cached))
         (format #t "~a items for ~a, ~a of them to upload~%"
                 (length items) cache
                 (length (lset-difference string=? items cached))))))))
;; missing.scm:1 ends here
