;; [[id:20261206T093026.539279][manifest.scm:1]]
;; guix build -m etc/manifest.scm: what CI builds and serves substitutes
;; of, (bhw substitutes).
(use-modules (guix profiles)
             (bhw substitutes))

(packages->manifest %substitutes)
;; manifest.scm:1 ends here
