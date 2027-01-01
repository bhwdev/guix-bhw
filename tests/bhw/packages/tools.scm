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

;; Two pushes of one clone, the second while the server holds the first's.
;; Guix's own either has the second rejected (a second apart) or loses the
;; remote's older packs (0.3 s apart).
(define overlapping-pushes "
set -eu
W=$1; PATH=$2/bin:$PATH; HOME=$W; GNUPGHOME=$W/gpg
export PATH HOME GNUPGHOME; unset XDG_CONFIG_HOME GIT_DIR
trap 'gpgconf --kill all' EXIT
mkdir -m 700 $GNUPGHOME
gpg -q --batch --passphrase '' --quick-gen-key t@example.org default default never
key=$(gpg --list-keys --with-colons | awk -F: '/^fpr/ {print $10; exit}')
git config --global user.name t
git config --global user.email t@example.org
git config --global user.signingkey $key
git config --global gcrypt.participants $key
git config --global init.defaultBranch master
git init -q --bare $W/remote
git init -q $W/clone
cd $W/clone
git remote add origin gcrypt::file://$W/remote
for i in 1 2 3; do
    git commit -q --allow-empty -m $i
    git push -q origin master
done
printf '#!/bin/sh\\nsleep 2\\n' > $W/remote/hooks/pre-receive
chmod +x $W/remote/hooks/pre-receive
git commit -q --allow-empty -m 4
git push origin master & first=$!
sleep $3
git push origin master
wait $first
git clone -q gcrypt::file://$W/remote $W/copy
test $(git -C $W/copy rev-list --count HEAD) = 4
# With its scratch ref gone, a push fails.
sed 's/^\\tPUT \"$URL\" \"$Manifestfile\"/\\tgit update-ref -d \"$Gref\"\\n&/' \\
    $2/bin/git-remote-gcrypt > $W/git-remote-gcrypt
! cmp -s $2/bin/git-remote-gcrypt $W/git-remote-gcrypt
chmod +x $W/git-remote-gcrypt
git commit -q --allow-empty -m 5
! PATH=$W:$PATH git push -q origin master
test $(git --git-dir=$W/remote ls-tree master | wc -l) = 5
")

(test-equal "overlapping gcrypt pushes lose nothing" '(0 0)
  (let ((gcrypt (built git-remote-gcrypt-locking)))
    (map (lambda (gap)
           (let* ((dir (mkdtemp (string-append (or (getenv "TMPDIR") "/tmp")
                                               "/gcrypt-XXXXXX")))
                  (status (system* "sh" "-c" overlapping-pushes "sh"
                                   dir gcrypt gap)))
             (system* "rm" "-rf" dir)
             (status:exit-val status)))
         '("0.3" "1"))))

(exit-with-results "packages-tools")
;; Tools tests:1 ends here
