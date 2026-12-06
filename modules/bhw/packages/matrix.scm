;; [[id:20261101T152258.461937][Packages:1]]
(define-module (bhw packages matrix)
  #:use-module ((gnu packages compression) #:select (zstd))
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix build-system copy)
  #:use-module ((guix licenses) #:prefix license:)
  #:export (tuwunel
            livekit-server))

(define (github-release repository tag file)
  (string-append "https://github.com/" repository
                 "/releases/download/" tag "/" file))

(define* (release-binary name version repository file hash
                         #:key file-name license-file? unpack
                         (native-inputs '())
                         home-page synopsis description
                         (license license:asl2.0))
  "The package NAME: the static aarch64 program NAME from FILE, an asset of
github.com/REPOSITORY's release vVERSION whose hash is HASH, stored as
FILE-NAME if given.  UNPACK is an unpack phase for an asset that is no
tarball.  With LICENSE-FILE?, the archive's LICENSE is installed too."
  (package
    (name name)
    (version version)
    (source (origin
              (method url-fetch)
              (uri (github-release repository (string-append "v" version)
                                   file))
              (file-name file-name)
              (sha256 (base32 hash))))
    (build-system copy-build-system)
    (arguments
     (list #:install-plan
           #~'#$`((,name "bin/")
                  ,@(if license-file?
                        `(("LICENSE" ,(string-append "share/doc/" name "/")))
                        '()))
           #:strip-binaries? #f
           #:phases
           #~(modify-phases %standard-phases
               #$@(if unpack
                      (list #~(replace 'unpack #$unpack))
                      '())
               (delete 'install-license-files))))
    (native-inputs native-inputs)
    (supported-systems '("aarch64-linux"))
    (home-page home-page)
    (synopsis synopsis)
    (description description)
    (license license)))
;; Packages:1 ends here

;; [[id:20261101T152258.458195][tuwunel:1]]
(define tuwunel
  (let ((version "2.1.0"))
    (release-binary
     "tuwunel" version "matrix-construct/tuwunel"
     (string-append "v" version
                    "-release-default-aarch64-v8-linux-gnu-tuwunel.zst")
     "0jb071a2z0d42dfpdskcaxwf8bz208ffj9k9bwhkpfb0p7k7lrcy"
     #:unpack #~(lambda* (#:key source #:allow-other-keys)
                  (invoke "zstd" "-d" source "-o" "tuwunel")
                  (chmod "tuwunel" #o755))
     #:native-inputs (list zstd)
     #:home-page "https://tuwunel.chat"
     #:synopsis "Matrix homeserver"
     #:description "tuwunel, the Matrix homeserver in Rust descended from
conduwuit, from its static release binary.")))
;; tuwunel:1 ends here

;; [[id:20261101T152258.456427][LiveKit:1]]
(define livekit-server
  (let ((version "1.13.11"))
    (release-binary
     "livekit-server" version "livekit/livekit"
     (string-append "livekit_" version "_linux_arm64.tar.gz")
     "1dih10y3hf1dnmcw09931gs0g00sp6xz33vzcz8pjg3b3l4wxxia"
     #:license-file? #t
     #:home-page "https://livekit.io"
     #:synopsis "WebRTC selective forwarding unit"
     #:description "LiveKit's server, from its static release binary.")))
;; LiveKit:1 ends here
