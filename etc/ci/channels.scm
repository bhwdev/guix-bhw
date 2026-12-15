;; [[id:20261206T093026.538652][channels.scm:1]]
;; guix repl -- etc/ci/channels.scm READY COMMIT OUT: from READY,
;; guix-pull-ready's list (Guix at a commit its build farm has built),
;; write to OUT those channels and this one at COMMIT: what CI builds with,
;; and the list the laptop's guix pull follows once CI has built it.
(use-modules (guix channels)
             (ice-9 match)
             (ice-9 pretty-print))

(define bhw
  (channel
    (name 'bhw)
    (url "https://github.com/bhwdev/guix-bhw")
    (introduction
     (make-channel-introduction
      "62a49256ac515f1c69f1916f0ca0f650271ed0c6"
      (openpgp-fingerprint
       "65F6 51E8 3146 3420 D414  BEFD C784 4C0B 25E7 A49F")))))

(define (read-channels file)
  "The channels FILE evaluates to, with (guix channels) in scope, as
guix pull evaluates it."
  (let ((module (make-fresh-user-module)))
    (module-use! module (resolve-interface '(guix channels)))
    (call-with-input-file file
      (lambda (port) (eval (read port) module)))))

(define (write-channels file channels)
  (call-with-output-file file
    (lambda (port)
      (pretty-print `(list ,@(map channel->code channels)) port))))

(match (command-line)
  ((_ ready commit out)
   (write-channels out
                   (append (read-channels ready)
                           (list (channel (inherit bhw) (commit commit)))))))
;; channels.scm:1 ends here
