;; [[id:20261101T152258.423869][Packages tests:1]]
(use-modules (srfi srfi-1)
             (srfi srfi-64)
             (guix packages)
             (guix grafts)
             (guix utils)
             (tests helpers)
             (bhw packages matrix))

(test-begin "packages-matrix")

(define packages
  (list tuwunel livekit-server))

(test-assert "aarch64 only"
  (every (lambda (p) (equal? '("aarch64-linux") (package-supported-systems p)))
         packages))

(test-assert "they lower for aarch64"
  (parameterize ((%current-system "aarch64-linux")
                 (%graft? #f))
    (all-lower? packages)))

(exit-with-results "packages-matrix")
;; Packages tests:1 ends here
