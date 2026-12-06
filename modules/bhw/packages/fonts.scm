;; [[id:20261101T152257.983184][Fonts:1]]
(define-module (bhw packages fonts)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix build-system font)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module ((gnu packages compression) #:select (7zip))
  #:use-module ((gnu packages python) #:select (python))
  #:use-module ((gnu packages python-xyz) #:select (python-fonttools))
  #:export (font-iosevka-term-slab-narrow))

;; Sarasa Term SC: ten flat .ttf files, one per weight and slant, three of
;; which give the Chinese glyphs.
(define sarasa-term-sc
  (let ((version "1.0.44"))
    (origin
      (method url-fetch)
      (uri (string-append
            "https://github.com/be5invis/Sarasa-Gothic/releases/download/v"
            version "/SarasaTermSC-TTF-" version ".7z"))
      (sha256
       (base32
        "032pz036c5w63l0vi9cqf9x8smvhz1prf2776szbag9drl98bmkd")))))

;; font-build-system installs every .ttf under the source directory: the
;; six, merged in place.  Sarasa's are unpacked beside it, not in it.
(define font-iosevka-term-slab-narrow
  (package
    (name "font-iosevka-term-slab-narrow")
    (version "34.9.2")
    (source (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/bhwdev/guix-bhw/releases/download/"
                    name "-" version "/" name "-" version ".tar.xz"))
              (sha256
               (base32
                "1nqw0dx8xkzgn4kr6fa2jb0f2a8x80imf8fwch3wki23gcxl6z4a"))))
    (build-system font-build-system)
    (arguments
     (list
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'merge-chinese
            (lambda _
              (let ((sarasa (string-append (dirname (getcwd)) "/sarasa")))
                (mkdir sarasa)
                (with-directory-excursion sarasa
                  (invoke "7z" "x" #$sarasa-term-sc "SarasaTermSC-Light.ttf"
                          "SarasaTermSC-Regular.ttf" "SarasaTermSC-Bold.ttf"))
                (for-each
                 (lambda (cjk style)
                   (invoke "python3"
                           #$(local-file "aux-files/merge-cjk.py")
                           (string-append sarasa "/SarasaTermSC-" cjk ".ttf")
                           (string-append "IosevkaTermSlabNarrow-" style ".ttf")
                           (string-append "IosevkaTermSlabNarrow-" style
                                          "Italic.ttf")))
                 '("Light" "Regular" "Bold")
                 '("Light" "Medium" "Bold"))))))))
    (native-inputs (list 7zip python python-fonttools))
    (home-page "https://github.com/be5invis/Iosevka")
    (synopsis "Iosevka Term Slab, narrowed, with Sarasa Gothic's Chinese")
    (description "Iosevka's Term Slab at 456 units of 1000 a character, in
Light, Medium and Bold, upright and italic, built from source with its
easily confused characters told apart, and with Sarasa Term SC's Chinese
glyphs merged in, scaled to two of its characters' width.")
    (license license:silofl1.1)))
;; Fonts:1 ends here
