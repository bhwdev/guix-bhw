;; [[id:20261227T012936.418697][fetch.scm:1]]
;; guix repl -- etc/ci/fetch.scm CHANNELS: bring Guix's cached checkouts to
;; the commits of the channel list CHANNELS, so that guix time-machine need
;; fetch nothing.  Each channel comes from its own URL or, when that fails,
;; from its mirror; three rounds, then exit 1.  guix time-machine
;; authenticates the commits, wherever they came from.
(use-modules (git)
             (guix channels)
             (guix git)
             (guix build utils)
             (ice-9 format)
             (ice-9 match)
             (srfi srfi-1))

(define %mirrors
  '(("https://codeberg.org/guix/guix.git"
     . "https://git.savannah.gnu.org/git/guix.git")))

(define %rounds 3)

(define (log-line format-string . arguments)
  (apply format (current-error-port)
         (string-append "fetch.scm: " format-string "~%") arguments)
  (force-output (current-error-port)))

(define (read-channels file)
  (let ((module (make-fresh-user-module)))
    (module-use! module (resolve-interface '(guix channels)))
    (call-with-input-file file
      (lambda (port) (eval (read port) module)))))

(define (fetch channel)
  "Whether Guix now has CHANNEL's commit in its cached checkout."
  (catch #t
    (lambda ()
      (update-cached-checkout (channel-url channel)
                              #:ref `(commit . ,(channel-commit channel)))
      #t)
    (lambda (key . arguments)
      (log-line "~a: ~a" (channel-url channel)
                (match (cons key arguments)
                  (('git-error error . _) (git-error-message error))
                  (error error)))
      #f)))

(define (fetch-from-mirror channel mirror)
  "Fetch CHANNEL's branches from MIRROR into its cached checkout, made if
there is none, whose origin stays CHANNEL's URL."
  (let ((directory (url-cache-directory (channel-url channel))))
    (define (git . arguments)
      (zero? (apply system* "git" "-C" directory arguments)))
    (log-line "~a: trying ~a" (channel-url channel) mirror)
    (mkdir-p directory)
    (and (or (file-exists? (string-append directory "/.git"))
             (and (git "init" "--quiet")
                  (git "remote" "add" "origin" (channel-url channel))))
         (git "fetch" "--quiet" "--no-tags" mirror
              "+refs/heads/master:refs/remotes/origin/master"
              "+refs/heads/keyring:refs/remotes/origin/keyring"))))

(define (fetch/mirror channel)
  (or (fetch channel)
      (match (assoc-ref %mirrors (channel-url channel))
        (#f #f)
        (mirror (and (fetch-from-mirror channel mirror)
                     (fetch channel))))))

(match (command-line)
  ((_ file)
   (let loop ((channels (read-channels file))
              (round 1))
     (match (remove fetch/mirror channels)
       (() (log-line "every channel fetched"))
       (missing
        (when (= round %rounds)
          (log-line "gave up on ~{~a~^, ~}" (map channel-url missing))
          (exit 1))
        (sleep (* 60 round))
        (loop missing (+ round 1)))))))
;; fetch.scm:1 ends here
