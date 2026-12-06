;; [[id:20261101T152257.922901][Fonts tests:1]]
(use-modules (ice-9 ftw)
             ((gnu packages fontutils) #:select (fontconfig))
             (ice-9 popen)
             (ice-9 textual-ports)
             (srfi srfi-1)
             (srfi srfi-64)
             (tests helpers)
             (bhw packages fonts))

(test-begin "packages-fonts")

(define narrow
  (string-append (built font-iosevka-term-slab-narrow) "/share/fonts/truetype"))

(define styles
  (sort (scandir narrow (lambda (file) (string-suffix? ".ttf" file)))
        string<?))

(test-equal "the default face's font is its six styles"
  (map (lambda (style) (string-append "IosevkaTermSlabNarrow-" style ".ttf"))
       '("Bold" "BoldItalic" "Light" "LightItalic" "Medium" "MediumItalic"))
  styles)

;; The languages fontconfig finds a font to cover, from its code points.
(define (languages file)
  (let* ((pipe (open-pipe* OPEN_READ
                           (string-append (built fontconfig) "/bin/fc-query")
                           "--format=%{lang}" file))
         (text (get-string-all pipe)))
    (close-pipe pipe)
    (string-split text #\|)))

(test-assert "each style has Chinese, Greek and English; no Japanese or Korean"
  (every (lambda (style)
           (let ((covered (languages (string-append narrow "/" style))))
             (and (every (lambda (lang) (member lang covered))
                         '("zh-cn" "el" "en"))
                  (not (member "ja" covered))
                  (not (member "ko" covered)))))
         styles))

(exit-with-results "packages-fonts")
;; Fonts tests:1 ends here
