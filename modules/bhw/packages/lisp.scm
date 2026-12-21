;; [[id:20261101T152257.984514][Lisp:1]]
(define-module (bhw packages lisp)
  #:use-module ((gnu packages bash) #:select (bash-minimal))
  #:use-module ((gnu packages lisp) #:select (sbcl))
  #:use-module ((gnu packages lisp-check) #:select (sbcl-rove))
  #:use-module ((gnu packages lisp-xyz)
                #:select (sbcl-alexandria sbcl-bordeaux-threads sbcl-chunga
                          sbcl-cl-ppcre sbcl-eclector sbcl-flexi-streams
                          sbcl-hunchentoot sbcl-ironclad sbcl-named-readtables
                          sbcl-quri sbcl-usocket sbcl-yason))
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module (guix profiles)
  #:use-module (guix build-system asdf)
  #:use-module (guix build-system trivial)
  #:use-module ((guix licenses) #:prefix license:)
  #:export (sbcl-rove-for-cl-mcp
            sbcl-cl-mcp
            cl-mcp-stdio))
;; Lisp:1 ends here

;; [[id:20261101T152257.984514][Lisp:2]]
(define sbcl-rove-for-cl-mcp
  (let ((commit "c4e6b7445edc6e7547461963fd004f72a96020e2")
        (revision "4"))
    (package
      (inherit sbcl-rove)
      ;; Out of name lookups, which would pick it over Guix's Rove.
      (properties `((hidden? . #t) ,@(package-properties sbcl-rove)))
      (version (git-version "0.10.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/fukamachi/rove")
               (commit commit)))
         (file-name (git-file-name "cl-rove" version))
         (sha256
          (base32 "1bjh3k50l3n8qldibpf4ypirdf1h1isdwykjj69h2z7z4zi46lrb"))))
      (arguments
       (list #:asd-systems ''("rove" "rove/reporter/none")
             ;; The suite assumes Quicklisp, Roswell, /bin/sh and curl.
             ;; Without Quicklisp's silent quickload, Rove loads a fixture
             ;; with plain ASDF, whose warnings (a recursive OPERATE inside
             ;; test-op) and compiler output fail the tests that expect
             ;; none; rove.ros reads QL symbols; the installer tests run sh
             ;; and curl.
             #:tests? #f)))))
;; Lisp:2 ends here

;; [[id:20261101T152257.984514][Lisp:3]]
(define sbcl-cl-mcp
  (let ((commit "bdbdc12000a29eb158ed3d99c43c169e8476222a")
        (revision "2"))
    (package
      (name "sbcl-cl-mcp")
      (version (git-version "4.0.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/cl-ai-project/cl-mcp")
               (commit commit)))
         (file-name (git-file-name "cl-mcp" version))
         (sha256
          (base32 "1yxmfslxgcg2kynqzf9hxgcv9j8m7nlmac3ppiw82pi9nyafg8gp"))))
      (build-system asdf-build-system/sbcl)
      (arguments
       (list #:asd-systems ''("cl-mcp" "cl-mcp/worker")
             #:tests? #f))
      ;; Coalton's support is an extension, loaded only when enabled: not
      ;; among them.
      (inputs
       (list sbcl-alexandria sbcl-bordeaux-threads sbcl-chunga sbcl-cl-ppcre
             sbcl-eclector sbcl-flexi-streams sbcl-hunchentoot sbcl-ironclad
             sbcl-named-readtables sbcl-quri sbcl-usocket sbcl-yason))
      (home-page "https://github.com/cl-ai-project/cl-mcp")
      (synopsis "Model Context Protocol server for Common Lisp")
      (description "cl-mcp exposes a Common Lisp image to AI agents over the
Model Context Protocol: evaluation in worker processes, system loading, test
runs, code intelligence and structure-aware editing of Lisp source.")
      (license license:expat))))
;; Lisp:3 ends here

;; [[id:20261101T152257.984514][Lisp:4]]
(define cl-mcp-profile
  (profile
   (name "cl-mcp")
   (content (packages->manifest (list sbcl sbcl-cl-mcp sbcl-rove-for-cl-mcp)))
   (hooks '())
   (locales? #f)))

(define cl-mcp-stdio
  (package
    (name "cl-mcp-stdio")
    (version (package-version sbcl-cl-mcp))
    (source #f)
    (build-system trivial-build-system)
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils))
          (let ((program (string-append #$output "/bin/cl-mcp-stdio")))
            (mkdir-p (dirname program))
            (call-with-output-file program
              (lambda (port)
                (format port "#!~a/bin/bash
# cl-mcp over stdio: JSON-RPC 2.0 on stdout, everything else on stderr.
set -eo pipefail
# Before set -u: it reads variables a client may leave unset.
GUIX_PROFILE=~a
. \"$GUIX_PROFILE/etc/profile\"
unset GUIX_PROFILE
set -u
export MCP_PROJECT_ROOT=\"${MCP_PROJECT_ROOT:-$PWD}\"
export MCP_LOG_LEVEL=\"${MCP_LOG_LEVEL:-info}\"
exec ~a/bin/sbcl --noinform --non-interactive \\
  --eval '(require :asdf)' \\
  --eval '(asdf:initialize-source-registry
            (list :source-registry (list :directory (uiop:getcwd))
                  :inherit-configuration))' \\
  --eval '(let ((*standard-output* *error-output*))
            (asdf:load-system :cl-mcp))' \\
  --eval '(cl-mcp:run :transport :stdio)'~%"
                        #$bash-minimal #$cl-mcp-profile #$cl-mcp-profile)))
            (chmod program #o555)))))
    (home-page (package-home-page sbcl-cl-mcp))
    (synopsis "Start cl-mcp for an MCP client over stdio")
    (description "@command{cl-mcp-stdio} starts cl-mcp on SBCL with its
libraries from a profile of their own and serves the Model Context Protocol
over standard input and output.")
    (license license:expat)))
;; Lisp:4 ends here
