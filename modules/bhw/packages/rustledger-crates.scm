;;; Generated, not tangled: the crates of rustledger (tools.scm), from its
;;; Cargo.lock.  After a version change in tools.scm, delete everything
;;; below the module form, then, in a checkout of rustledger at that tag:
;;;
;;;   guix import -i ~/src/guix-bhw/modules/bhw/packages/rustledger-crates.scm \
;;;     crate --lockfile=Cargo.lock rustledger
;;;
;;; and move the define-cargo-inputs form last, after the crates it names.
;;; Every locked crate is here, Windows, macOS and WebAssembly ones too:
;;; Cargo wants them all present, and compiles only those for Linux.

(define-module (bhw packages rustledger-crates)
  #:use-module (guix build-system cargo)
  #:export (lookup-cargo-inputs))

(define rust-addr2line-0.26.1
  (crate-source "addr2line" "0.26.1"
                "0ymjl1lj3zwc5c5zbjr21c7jzpklj8l04irn76fnf3lzj9vpycar"))

(define rust-addr2line-0.27.1
  (crate-source "addr2line" "0.27.1"
                "1m192k4g1n77m8vwm8iqs6ppf8vbn9k5n03lyyqif5pbj1w1frz5"))

(define rust-adler2-2.0.1
  (crate-source "adler2" "2.0.1"
                "1ymy18s9hs7ya1pjc9864l30wk8p2qfqdi7mhhcc5nfakxbij09j"))

(define rust-agcli-0.19.0
  (crate-source "agcli" "0.19.0"
                "1lb02h0xgwnc2rlwn16pvfcdi1a8gd104zr55sqxsxp8pf498qyp"))

(define rust-ahash-0.8.15
  (crate-source "ahash" "0.8.15"
                "06853kp3sn0xlf0qhpi4gn08gh33yiz437hjydys3a43v2wc069h"))

(define rust-aho-corasick-1.1.5
  (crate-source "aho-corasick" "1.1.5"
                "1fhjkp2nbs7gg4y1b68hpc8028rpax8aiscfh9b60q78m4pn90n9"))

(define rust-aligned-vec-0.6.4
  (crate-source "aligned-vec" "0.6.4"
                "16vnf78hvfix5cwzd5xs5a2g6afmgb4h7n6yfsc36bv0r22072fw"))

(define rust-alloca-0.4.0
  (crate-source "alloca" "0.4.0"
                "1x6p4387rz6j7h342kp3b7bgvqzyl9mibf959pkfk9xflrgd19z5"))

(define rust-allocator-api2-0.2.22
  (crate-source "allocator-api2" "0.2.22"
                "05504n260ykbrm1ppwp4n26facx4ifs7x2vpvp6b29z8ybd15cjp"))

(define rust-anes-0.1.6
  (crate-source "anes" "0.1.6"
                "16bj1ww1xkwzbckk32j2pnbn5vk6wgsl3q4p3j9551xbcarwnijb"))

(define rust-anstream-1.0.1
  (crate-source "anstream" "1.0.1"
                "1sw8y7arvc7fhn770i2b1x53pkp25y50gwayl7h135k2jk79gh45"))

(define rust-anstyle-1.0.15
  (crate-source "anstyle" "1.0.15"
                "1mxkpqqgz4ww5222pnsjlai5l3grq8jz87z5fdwfyarm9cs9wykc"))

(define rust-anstyle-parse-1.0.1
  (crate-source "anstyle-parse" "1.0.1"
                "1h8d9p3zc6f1g9qzlx3nycn27ml1riag87fwgap4m2qqs8iilmx0"))

(define rust-anstyle-query-1.1.5
  (crate-source "anstyle-query" "1.1.5"
                "1p6shfpnbghs6jsa0vnqd8bb8gd7pjd0jr7w0j8jikakzmr8zi20"))

(define rust-anstyle-wincon-3.0.11
  (crate-source "anstyle-wincon" "3.0.11"
                "0zblannm70sk3xny337mz7c6d8q8i24vhbqi42ld8v7q1wjnl7i9"))

(define rust-anyhow-1.0.105
  (crate-source "anyhow" "1.0.105"
                "00nrrzik3z7jyc4x4ga1mkhp31j19lfx9yjwkbb86mmqi70k3f9c"))

(define rust-arbitrary-1.5.0
  (crate-source "arbitrary" "1.5.0"
                "1v8a080p8z746w8pi7lggaa5791qpk1i9mb313sj2cy3gk4jmiiv"))

(define rust-archery-1.2.3
  (crate-source "archery" "1.2.3"
                "0pw18fg7037ipfmha8klpjblwj8297z50kwhxbdjc6bv2kp5bjik"))

(define rust-arrayvec-0.7.9
  (crate-source "arrayvec" "0.7.9"
                "0pb7z6bfckqqrznj702y32wclzgi591h3bgk7jg3w4kfs07lm9j7"))

(define rust-async-trait-0.1.92
  (crate-source "async-trait" "0.1.92"
                "0rqn5iga1hlv2lm8xzav1zhar46jb4dvx89i6kfv93kb53maxxl2"))

(define rust-autocfg-1.5.1
  (crate-source "autocfg" "1.5.1"
                "0lqasy5i30flcgih1b50kvsk6z32g09r1q4ql7q81pj6228jy0zj"))

(define rust-backtrace-0.3.77
  (crate-source "backtrace" "0.3.77"
                "0kyjvr93ss0dj7qhbf63n4h37m7s887i711np0vqaa7k2w125x22"))

(define rust-backtrace-ext-0.2.1
  (crate-source "backtrace-ext" "0.2.1"
                "0l4xacjnx4jrn9k14xbs2swks018mviq03sp7c1gn62apviywysk"))

(define rust-base64-0.23.1
  (crate-source "base64" "0.23.1"
                "19cdw4vh3d8qndbxjmbf6ddvmpicyddg704b4fjxjlchz7ncs1xc"))

(define rust-bigdecimal-0.4.11
  (crate-source "bigdecimal" "0.4.11"
                "0ls69lmy7gs923a9vgpc16j0kxdy2b863pli97zgrpzlrgcg78wg"))

(define rust-bit-set-0.11.1
  (crate-source "bit-set" "0.11.1"
                "0739d91jr6k2rbmbcsh26sx6srd40rcl7wkv9yj597r2wia77n2n"))

(define rust-bit-vec-0.10.2
  (crate-source "bit-vec" "0.10.2"
                "1842f2ls7gd8lg12y9af6lswp3w716rxcp549kbi3r1bwzqkll3j"))

(define rust-bitflags-1.3.2
  (crate-source "bitflags" "1.3.2"
                "12ki6w8gn1ldq7yz9y680llwk5gmrhrzszaa17g1sbrw2r2qvwxy"))

(define rust-bitflags-2.13.2
  (crate-source "bitflags" "2.13.2"
                "01hbgjwvid66850fzi76mvn5f2bqycx6sf165ng1kfjqq9bl1v9x"))

(define rust-blake3-1.8.9
  (crate-source "blake3" "1.8.9"
                "1mk4cbarp61njvjbvvvg3sw9jgfz77zp76djzw03v6yxhzl7kzk8"))

(define rust-block-buffer-0.10.4
  (crate-source "block-buffer" "0.10.4"
                "0w9sa2ypmrsqqvc20nhwr75wbb5cjr4kkyhpjm1z1lv2kdicfy1h"))

(define rust-block-buffer-0.12.1
  (crate-source "block-buffer" "0.12.1"
                "1ak0cvmxz3yifqmzv6aba9606brsz7d5g3piv5xdcvjsx7dwgxnj"))

(define rust-borsh-1.8.1
  (crate-source "borsh" "1.8.1"
                "02p2lhz49944wc6j5dzr42y1mkrv0znbicg3cl61b9bbda25sg2m"))

(define rust-borsh-derive-1.8.1
  (crate-source "borsh-derive" "1.8.1"
                "0mlzrbwzcr7qaky1iap09m0nrzp6crjd79sinj4iz808cxjzxk8j"))

(define rust-bstr-1.14.0
  (crate-source "bstr" "1.14.0"
                "0522ikahbmb862gvcd3ic1gsh1d9dqi14ikw0s409g672263k056"))

(define rust-bumpalo-3.20.4
  (crate-source "bumpalo" "3.20.4"
                "1nrq69ym33pmydashsxw1447a0r3v1q87drch9xzpchyzmkcz847"))

(define rust-bytecheck-0.8.3
  (crate-source "bytecheck" "0.8.3"
                "0a9cy6jax6g35svm5f0n9qp30mi106nb03nddf5avw2lqzm3wcr6"))

(define rust-bytecheck-derive-0.8.3
  (crate-source "bytecheck_derive" "0.8.3"
                "0saf9vj4a1q92mvlz6skfg0sl7d6adf94wvqdgqamvm9r8c7kl26"))

(define rust-bytemuck-1.25.2
  (crate-source "bytemuck" "1.25.2"
                "15rp2m7j7kq22s76cbjwmrkd5r8lvacnm0mnrj013cnzka22x0wm"))

(define rust-bytes-1.12.2
  (crate-source "bytes" "1.12.2"
                "0z6xjs7a66qmhag9nlvv8m4wnk370c8cg8l4qqr8fbay06yzwvbp"))

(define rust-cast-0.3.0
  (crate-source "cast" "0.3.0"
                "1dbyngbyz2qkk0jn2sxil8vrz3rnpcj142y184p9l4nbl9radcip"))

(define rust-cc-1.13.0
  (crate-source "cc" "1.13.0"
                "0kizvkpv2p1pcafxycf7p0lxgvjgbgyzlglghjg0vzg8k8lybd2k"))

(define rust-cfg-aliases-0.2.2
  (crate-source "cfg_aliases" "0.2.2"
                "09rm3dv28gbsal7w6q76lg2nfyn8wp789ska9b8vr1w750xfhygh"))

(define rust-cfg-if-1.0.5
  (crate-source "cfg-if" "1.0.5"
                "0026j56901nzjraap3da0a8njw42j66zcxnn6s2s9aa5bcblhxjf"))

(define rust-chacha20-0.10.2
  (crate-source "chacha20" "0.10.2"
                "01hvvbgdmqkcgs2s4f12s9wa5h2gbq05rqvypv61azlwd55mxhv5"))

(define rust-ciborium-0.2.2
  (crate-source "ciborium" "0.2.2"
                "03hgfw4674im1pdqblcp77m7rc8x2v828si5570ga5q9dzyrzrj2"))

(define rust-ciborium-io-0.2.2
  (crate-source "ciborium-io" "0.2.2"
                "0my7s5g24hvp1rs1zd1cxapz94inrvqpdf1rslrvxj8618gfmbq5"))

(define rust-ciborium-ll-0.2.2
  (crate-source "ciborium-ll" "0.2.2"
                "1n8g4j5rwkfs3rzfi6g1p7ngmz6m5yxsksryzf5k72ll7mjknrjp"))

(define rust-clap-4.6.10
  (crate-source "clap" "4.6.10"
                "1cq4kgcrk7rxk74fknr0ys7llhhr5xsn2lz1gsashg41cslnq1jh"))

(define rust-clap-builder-4.6.10
  (crate-source "clap_builder" "4.6.10"
                "141m6d4mgr6rn7bkiv146b6ffqs4vy4a77z0hk6b7vzldv4rgvd0"))

(define rust-clap-complete-4.6.12
  (crate-source "clap_complete" "4.6.12"
                "0j3q33q3kalkglzi94j4aiznjz3jq4cspl8l3ka1h07jhc1j0dba"))

(define rust-clap-complete-nushell-4.6.3
  (crate-source "clap_complete_nushell" "4.6.3"
                "0c91i57qlh6r2k3ri5r0vpdgdqrq68m8ayxmykj5r1vcdsvcfwi5"))

(define rust-clap-derive-4.6.9
  (crate-source "clap_derive" "4.6.9"
                "1mqc10w212v411pm03kmaiabv71b51g95005qsl9r6wl3zqp9hdl"))

(define rust-clap-lex-1.1.2
  (crate-source "clap_lex" "1.1.2"
                "0y9asv286gc92n02i11f5h15h91ljizjx4cz3j5dz8dkfqw1p4p0"))

(define rust-clipboard-win-5.5.0
  (crate-source "clipboard-win" "5.5.0"
                "0vxznji1ba2kzd5hbxp2b3flf6h4v1fcl95b05y5szrfhg3yyxlv"))

(define rust-cobs-0.3.0
  (crate-source "cobs" "0.3.0"
                "18f0kxxa1fqb8pz2dxwssnhsrvhrs5j4p8xllgin5d7h36sn3a8g"))

(define rust-colorchoice-1.0.6
  (crate-source "colorchoice" "1.0.6"
                "13inlk6l128nw8r0426fhhqjdg88vjcq53y0z9p5pj1lhjai2zwg"))

(define rust-console-0.16.7
  (crate-source "console" "0.16.7"
                "0gnhn10pkgjlngm6ag9ydjrp2rndkgimbgvdd23g5s8r8h8dgmy6"))

(define rust-console-error-panic-hook-0.1.7
  (crate-source "console_error_panic_hook" "0.1.7"
                "1g5v8s0ndycc10mdn6igy914k645pgpcl8vjpz6nvxkhyirynsm0"))

(define rust-const-oid-0.10.3
  (crate-source "const-oid" "0.10.3"
                "16is3l224m0m7lc2zqhmnfhv8mljkv1274v8k6hj32imhjld95dy"))

(define rust-constant-time-eq-0.6.2
  (crate-source "constant_time_eq" "0.6.2"
                "1dspvd3vvml6bff86h3gmagrf55lk3v4fvc1nx045647w0fpykhl"))

(define rust-cookie-0.18.3
  (crate-source "cookie" "0.18.3"
                "12jzc4ihcd1dabk7xfga55b8kcdbsjal7gcqdxf7vv7f61n2spym"))

(define rust-cookie-store-0.22.1
  (crate-source "cookie_store" "0.22.1"
                "01jjqwlg3v76b627ar6mm8bgshjv51kag16swg5cc3k1rw1w3chm"))

(define rust-core-detect-1.0.0
  (crate-source "core_detect" "1.0.0"
                "0j0xp1j6f9lrp4ybylc3d0zdg8jq2hkmr1122qyil14qk84q13vz"))

(define rust-countme-3.0.1
  (crate-source "countme" "3.0.1"
                "0dn62hhvgmwyxslh14r4nlbvz8h50cp5mnn1qhqsw63vs7yva13p"))

(define rust-cpp-demangle-0.4.5
  (crate-source "cpp_demangle" "0.4.5"
                "0lr2ysbjxr1r9jjhc4dhhmz876ma1bnmibiajx608dfpfk5pkfzj"))

(define rust-cpp-demangle-0.5.1
  (crate-source "cpp_demangle" "0.5.1"
                "1vwx8a999mpqywx0736v54909y52x77w1myjsr6cnmpa69630rq6"))

(define rust-cpufeatures-0.2.17
  (crate-source "cpufeatures" "0.2.17"
                "10023dnnaghhdl70xcds12fsx2b966sxbxjq5sxs49mvxqw5ivar"))

(define rust-cpufeatures-0.3.1
  (crate-source "cpufeatures" "0.3.1"
                "0rkm1l35jy1z1yfg723fddsxc7vr0gc1hhfvc138hnqiwc58p8jw"))

(define rust-cranelift-assembler-x64-0.138.1
  (crate-source "cranelift-assembler-x64" "0.138.1"
                "10hr5mmdb18ibwl2q45n9v3bm9r9abyrl1liqhdcnj3v75q0cgqy"))

(define rust-cranelift-assembler-x64-meta-0.138.1
  (crate-source "cranelift-assembler-x64-meta" "0.138.1"
                "0wm7qgjhx29jcxsmwagvkqy6abknysi01lisrg9nx48m0c0lfg7v"))

(define rust-cranelift-bforest-0.138.1
  (crate-source "cranelift-bforest" "0.138.1"
                "1sjifcqfpjgnsnk9l482ydkyfs6vanzbg4wig250fm6id7k6v5ii"))

(define rust-cranelift-bitset-0.138.1
  (crate-source "cranelift-bitset" "0.138.1"
                "0bqjw4y4n7d844iwy3qpcaf0lgy36i61ppcqrji1ymg8s6q2ryzp"))

(define rust-cranelift-codegen-0.138.1
  (crate-source "cranelift-codegen" "0.138.1"
                "1kd7shw92xllqnkppdb4wpbvyi0y1pgawskdqz6xqcim5k4r42iq"))

(define rust-cranelift-codegen-meta-0.138.1
  (crate-source "cranelift-codegen-meta" "0.138.1"
                "1gn3fw09i370gnczz6mrk720w9s0lkkf67nl7302nc47s12nfl9g"))

(define rust-cranelift-codegen-shared-0.138.1
  (crate-source "cranelift-codegen-shared" "0.138.1"
                "1vnb79h0a0dc8brhc9a9am8hgkhbw1iz0cw55bqp1j0kwb5kmhrw"))

(define rust-cranelift-control-0.138.1
  (crate-source "cranelift-control" "0.138.1"
                "0h7ml4k24019z0yn3n155cvqy4yv8jz7r0jg8sa5qppgzgp2bi61"))

(define rust-cranelift-entity-0.138.1
  (crate-source "cranelift-entity" "0.138.1"
                "170s4dm3c8wq6lc16ih5zgm4h72xm0vf6s0b0j63xby0c7pdsa9k"))

(define rust-cranelift-frontend-0.138.1
  (crate-source "cranelift-frontend" "0.138.1"
                "0y13pm080c09brjr9p6ziglrr26hrfnfmybzhd4jnx6ayawkap1b"))

(define rust-cranelift-isle-0.138.1
  (crate-source "cranelift-isle" "0.138.1"
                "1vz6899h0bhn4l1vy91y3lbc9qbjkrmg2svg3g1cvgybj3higwfy"))

(define rust-cranelift-native-0.138.1
  (crate-source "cranelift-native" "0.138.1"
                "1ng4pirgb79bxapdadkain0l9w0llrjpjjknm2xa8s68axiis51z"))

(define rust-cranelift-srcgen-0.138.1
  (crate-source "cranelift-srcgen" "0.138.1"
                "0fifggpzx0l5igkdbrfaynqkq0ca7m3acf06gqksk4chd38j3j7d"))

(define rust-crc32fast-1.5.6
  (crate-source "crc32fast" "1.5.6"
                "0ib9brzcw1m9i48941zxx1figfq662qzzd1qcfrb0wgangyfi6px"))

(define rust-criterion-0.8.2
  (crate-source "criterion" "0.8.2"
                "1wwq9pfildrkqgb5pq3mwmv297kvvsizkx7m6sjzk4i4mar4c04m"))

(define rust-criterion-plot-0.8.2
  (crate-source "criterion-plot" "0.8.2"
                "1si9mrnzgs0123mr6d5pmhxq29rxph2q6pbvwjal6mav9wphmn6q"))

(define rust-crossbeam-channel-0.5.17
  (crate-source "crossbeam-channel" "0.5.17"
                "1wcy7y77hw7z5m140114iqxb90gsq062djd9zpkndisvgcrcrc4q"))

(define rust-crossbeam-deque-0.8.8
  (crate-source "crossbeam-deque" "0.8.8"
                "06kip6ay8wcx5y4flg6wxbnyd44ay8308c8lf8y3iglh6v3kybv2"))

(define rust-crossbeam-epoch-0.9.21
  (crate-source "crossbeam-epoch" "0.9.21"
                "17bdp2linl0milbmx00s3bda3fphgc85im1gqwa3p6hhhw39hx6w"))

(define rust-crossbeam-utils-0.8.23
  (crate-source "crossbeam-utils" "0.8.23"
                "1ilan2nw7fvka8hki80fr57a5dgd4mvcsvwq60437j6yvlwyw7m3"))

(define rust-crunchy-0.2.4
  (crate-source "crunchy" "0.2.4"
                "1mbp5navim2qr3x48lyvadqblcxc1dm0lqr0swrkkwy2qblvw3s6"))

(define rust-crypto-common-0.1.7
  (crate-source "crypto-common" "0.1.7"
                "02nn2rhfy7kvdkdjl457q2z0mklcvj9h662xrq6dzhfialh2kj3q"))

(define rust-crypto-common-0.2.2
  (crate-source "crypto-common" "0.2.2"
                "0lql5wjlrjkd3r0w32rwbgqfmgg84ms3h65ldnlckmkc3nb4qvnf"))

(define rust-csv-1.4.0
  (crate-source "csv" "1.4.0"
                "0f7r2ip0rbi7k377c3xmsh9xd69sillffhpfmbgnvz3yrxl9vkaj"))

(define rust-csv-core-0.1.13
  (crate-source "csv-core" "0.1.13"
                "10lppd3fdb1i5npgx9xqjs5mjmy2qbdi8n16i48lg03ak4k3qjkh"))

(define rust-debugid-0.8.0
  (crate-source "debugid" "0.8.0"
                "13f15dfvn07fa7087pmacixqqv0lmj4hv93biw4ldr48ypk55xdy"))

(define rust-deranged-0.5.9
  (crate-source "deranged" "0.5.9"
                "13nj445c8frp617vx84g1m5yp1gg63sg09gscbf907xdw8nfg7cy"))

(define rust-dhat-0.3.3
  (crate-source "dhat" "0.3.3"
                "09xq763lpf0kdv4fzbdgxkd4sgv3p08dwrz41kg37qi88vc13kcq"))

(define rust-digest-0.10.7
  (crate-source "digest" "0.10.7"
                "14p2n6ih29x81akj097lvz7wi9b6b9hvls0lwrv7b6xwyy0s5ncy"))

(define rust-digest-0.11.3
  (crate-source "digest" "0.11.3"
                "1hnmhd4rkybr11292w42pz9ppzx1h49glrhqg107k4s1b2xnvpgi"))

(define rust-dirs-7.0.0
  (crate-source "dirs" "7.0.0"
                "13yd3nyg81jrqqk8vlnvdsi5dx31xqghk8sclawqjbn8ncix8mwd"))

(define rust-dirs-sys-0.5.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "dirs-sys" "0.5.0"
                "1aqzpgq6ampza6v012gm2dppx9k35cdycbj54808ksbys9k366p0"))

(define rust-displaydoc-0.2.7
  (crate-source "displaydoc" "0.2.7"
                "1a42mwpgpwcqq2qqgkcc630wvsc2p2dkmgacjnclginwfz9js8y6"))

(define rust-document-features-0.2.12
  (crate-source "document-features" "0.2.12"
                "0qcgpialq3zgvjmsvar9n6v10rfbv6mk6ajl46dd4pj5hn3aif6l"))

(define rust-dyn-clone-1.0.20
  (crate-source "dyn-clone" "1.0.20"
                "0m956cxcg8v2n8kmz6xs5zl13k2fak3zkapzfzzp7pxih6hix26h"))

(define rust-edit-0.1.5
  (crate-source "edit" "0.1.5"
                "02dan6bg9pcj42ny48g8fq9f76w30c826n4gihy1d1s7fq78cr7k"))

(define rust-either-1.19.0
  (crate-source "either" "1.19.0"
                "1gjq21g0sgk5ylpj85zafcinwhh3jj91i6drhb4278vw2v17370f"))

(define rust-embedded-io-0.4.0
  (crate-source "embedded-io" "0.4.0"
                "1v9wrc5nsgaaady7i3ya394sik5251j0iq5rls7mrx7fv696h6pg"))

(define rust-embedded-io-0.6.1
  (crate-source "embedded-io" "0.6.1"
                "0v901xykajh3zffn6x4cnn4fhgfw3c8qpjwbsk6gai3gaccg3l7d"))

(define rust-encode-unicode-1.0.0
  (crate-source "encode_unicode" "1.0.0"
                "1h5j7j7byi289by63s3w4a8b3g6l5ccdrws7a67nn07vdxj77ail"))

(define rust-encoding-rs-0.8.44
  (crate-source "encoding_rs" "0.8.44"
                "1xb9w64hibnyh68sfh9qll8h43k3716j5nzr0jdqdaq4wxsk29c9"))

(define rust-endian-type-0.2.0
  (crate-source "endian-type" "0.2.0"
                "1wk235wxf0kqwlbjp3racbl55jwzmh52fg8cbjf1lr93vbdhm6w6"))

(define rust-equator-0.4.2
  (crate-source "equator" "0.4.2"
                "1z760z5r0haxjyakbqxvswrz9mq7c29arrivgq8y1zldhc9v44a7"))

(define rust-equator-macro-0.4.2
  (crate-source "equator-macro" "0.4.2"
                "1cqzx3cqn9rxln3a607xr54wippzff56zs5chqdf3z2bnks3rwj4"))

(define rust-equivalent-1.0.3
  (crate-source "equivalent" "1.0.3"
                "09nqddaa84mix3vil6r02jlmya3qypi4j45dhzb8yphf83ap9l80"))

(define rust-errno-0.3.15
  (crate-source "errno" "0.3.15"
                "0xj7g0gdrgylxchyzxpfvvb5322j87zbhgal3pjr1fyfyiw6wpg3"))

(define rust-error-code-3.4.0
  (crate-source "error-code" "3.4.0"
                "1dv1fs1h1zkgvpvck23cgw61jji3rysdm26579j5ldm8sjpl6lqb"))

(define rust-fastrand-2.5.0
  (crate-source "fastrand" "2.5.0"
                "08q2r30y62winysimnlpbvw9kiwn0rmdlidqlmzd6z90mv764z6s"))

(define rust-find-msvc-tools-0.1.17
  (crate-source "find-msvc-tools" "0.1.17"
                "0xxj4p6sfr061zv4dqpq7vpfv59ll74ga1q6xfl0jwcfg2dhnnzk"))

(define rust-findshlibs-0.10.2
  (crate-source "findshlibs" "0.10.2"
                "0r3zy2r12rxzwqgz53830bk38r6b7rl8kq2br9n81q7ps2ffbfa0"))

(define rust-fixedbitset-0.4.2
  (crate-source "fixedbitset" "0.4.2"
                "101v41amgv5n9h4hcghvrbfk5vrncx1jwm35rn5szv4rk55i7rqc"))

(define rust-flate2-1.1.11
  (crate-source "flate2" "1.1.11"
                "1i44w2j9sw5lqvkrw0d0d3dnn84zrz3nzlsyyrq6wr3b68l4jvb2"))

(define rust-fluent-uri-0.1.4
  (crate-source "fluent-uri" "0.1.4"
                "03ah2qajw5l1zbc81kh1n8g7n24mfxbg6vqyv9ixipg1vglh9iqp"))

(define rust-fnv-1.0.7
  (crate-source "fnv" "1.0.7"
                "1hc2mcqha06aibcaza94vbi81j6pr9a1bbxrxjfhc91zin8yr7iz"))

(define rust-foldhash-0.2.0
  (crate-source "foldhash" "0.2.0"
                "1nvgylb099s11xpfm1kn2wcsql080nqmnhj1l25bp3r2b35j9kkp"))

(define rust-form-urlencoded-1.2.3
  (crate-source "form_urlencoded" "1.2.3"
                "0vph40jb1qvkvl52aigslr0hvbg1dhiwdwaxg48i5yxgkqcqk95g"))

(define rust-format-num-pattern-0.9.7
  (crate-source "format_num_pattern" "0.9.7"
                "10v3bw5p5wbmz34vs3cprzxbfs1q15115985v4ym838ia6acrkvd"))

(define rust-futures-0.3.34
  (crate-source "futures" "0.3.34"
                "18yhwmbdalhz2z9i1vm10hy2v0cfm82dkgcb6vr2msxazfix4ccs"))

(define rust-futures-channel-0.3.34
  (crate-source "futures-channel" "0.3.34"
                "1i4kwcanpaphn1ax62ci3nx176kglxqx0gnhzqpqdr1rkpbf7ydi"))

(define rust-futures-core-0.3.34
  (crate-source "futures-core" "0.3.34"
                "0pjgv4fx0np6hrs5sz5a2phabwv0z70yr51v03injbi44bjrkmlj"))

(define rust-futures-io-0.3.34
  (crate-source "futures-io" "0.3.34"
                "1v9z6wj92ra18kpv0xig21hgpzrvcwmcr8fszyzh64yyay0zmh2k"))

(define rust-futures-sink-0.3.34
  (crate-source "futures-sink" "0.3.34"
                "07cfvrgc3vxk6sw5g8a8dnrm1mzg6d5mwy08ywa1sgyhyxml4i0r"))

(define rust-futures-task-0.3.34
  (crate-source "futures-task" "0.3.34"
                "1zfilqs8nwlfqz4prk7ihvpp5avvzins87ibzlxzq5fhs7ipshfd"))

(define rust-futures-util-0.3.34
  (crate-source "futures-util" "0.3.34"
                "1g3r9ghzq7c2fh34lis43i72xavk9p84npgfwgb5vfpqcwjajl0d"))

(define rust-fxprof-processed-profile-0.8.1
  (crate-source "fxprof-processed-profile" "0.8.1"
                "0mx5xnbx8ph2zy6asx74lqlvag7hxhwzw33pc4m9c2pclch4y8r5"))

(define rust-generic-array-0.14.7
  (crate-source "generic-array" "0.14.7"
                "16lyyrzrljfq424c3n8kfwkqihlimmsg5nhshbbp48np3yjrqr45"))

(define rust-getrandom-0.2.17
  (crate-source "getrandom" "0.2.17"
                "1l2ac6jfj9xhpjjgmcx6s1x89bbnw9x6j9258yy6xjkzpq0bqapz"))

(define rust-getrandom-0.3.4
  (crate-source "getrandom" "0.3.4"
                "1zbpvpicry9lrbjmkd4msgj3ihff1q92i334chk7pzf46xffz7c9"))

(define rust-getrandom-0.4.3
  (crate-source "getrandom" "0.4.3"
                "16b0202fkdwz3p2cyll82dv24ljbn0wiyy829v4lwbkbflyqh3ih"))

(define rust-gimli-0.33.0
  (crate-source "gimli" "0.33.0"
                "0v0jgyxdakhn8z74dvm9l38a0bwvfhrc9b3wiigq0ncmz11z1xqb"))

(define rust-gimli-0.34.0
  (crate-source "gimli" "0.34.0"
                "047xmabk4x75a2i47m860d7z9p8bryrbz5jk7di1iia9ngqclcqh"))

(define rust-glob-0.3.4
  (crate-source "glob" "0.3.4"
                "02zby4rsidb2ksrnysyrsaap7rk6wpp7vl5chflndafhl5gaisz4"))

(define rust-half-2.7.1
  (crate-source "half" "2.7.1"
                "0jyq42xfa6sghc397mx84av7fayd4xfxr4jahsqv90lmjr5xi8kf"))

(define rust-hashbrown-0.14.5
  (crate-source "hashbrown" "0.14.5"
                "1wa1vy1xs3mp11bn3z9dv0jricgr6a2j0zkf1g19yz3vw4il89z5"))

(define rust-hashbrown-0.16.1
  (crate-source "hashbrown" "0.16.1"
                "004i3njw38ji3bzdp9z178ba9x3k0c1pgy8x69pj7yfppv4iq7c4"))

(define rust-hashbrown-0.17.2
  (crate-source "hashbrown" "0.17.2"
                "1g1194xfmdlc8wl098vwg4cqxfh51jwsxyk28glb5zx5lqhslpkk"))

(define rust-heck-0.5.0
  (crate-source "heck" "0.5.0"
                "1sjmpsdl8czyh9ywl3qcsfsq9a307dg4ni2vnlwgnzzqhc4y0113"))

(define rust-hermit-abi-0.5.3
  (crate-source "hermit-abi" "0.5.3"
                "115jzi6ixx2nhkzbr2ijj36634agz32n6ilz2rg7vk5s1vb94xg1"))

(define rust-home-0.5.12
  (crate-source "home" "0.5.12"
                "13bjyzgx6q9srnfvl43dvmhn93qc8mh5w7cylk2g13sj3i3pyqnc"))

(define rust-http-1.6.0
  (crate-source "http" "1.6.0"
                "01bwhmdilbfw6wznrrsikz44yfig4nncicx5za11fbc0hb8c4zd0"))

(define rust-httparse-1.10.1
  (crate-source "httparse" "1.10.1"
                "11ycd554bw2dkgw0q61xsa7a4jn1wb1xbfacmf3dbwsikvkkvgvd"))

(define rust-hybrid-array-0.4.15
  (crate-source "hybrid-array" "0.4.15"
                "05wsyp2n5gyf49qk51mblj9qyb15aay74m6fwmf74mpv1pqn9y17"))

(define rust-icu-collections-2.4.0
  (crate-source "icu_collections" "2.4.0"
                "1p85w6wf2bfyv1ffbgzln8n440nczv8kw9k3iknhy56kl110l2gy"))

(define rust-icu-locale-core-2.4.0
  (crate-source "icu_locale_core" "2.4.0"
                "1h44m6jbiff814wpllybb93010nhlb7l28acvk82hrbwq5brpli5"))

(define rust-icu-locale-fallback-2.4.0
  (crate-source "icu_locale_fallback" "2.4.0"
                "0g54g2m49svh5piax3c4s5r62skn3f9had19nrys72jxp7jrlvj0"))

(define rust-icu-locale-fallback-data-2.4.0
  (crate-source "icu_locale_fallback_data" "2.4.0"
                "0z58pb7xfwzwsmlili3kiqkd5f9ciwlgiga03ax3fdjw1jyyncin"))

(define rust-icu-normalizer-2.4.0
  (crate-source "icu_normalizer" "2.4.0"
                "16f5hzppvfl136p72ikfdpblljnqjilan8vzzs3mq83g9263njj0"))

(define rust-icu-normalizer-data-2.4.0
  (crate-source "icu_normalizer_data" "2.4.0"
                "1g4cir7jji6wlv98rkmrqv5a3jz9n46f5jd0gyizfhblzf5hiw10"))

(define rust-icu-properties-2.4.0
  (crate-source "icu_properties" "2.4.0"
                "17rpgbrwk5963yaqizl2xq3przhxdi1qdgwqz1y8y5an3jckva1f"))

(define rust-icu-properties-data-2.4.0
  (crate-source "icu_properties_data" "2.4.0"
                "1kyzmmgm1jqlfcpqr3nc0wqvnhz7a21khq81wlzicayhhapjk3xr"))

(define rust-icu-provider-2.4.0
  (crate-source "icu_provider" "2.4.0"
                "05458rwq7bnw05z1b7dfiyda0wdr56rr0481izp8ii9naqqrjc21"))

(define rust-icu-segmenter-2.4.0
  (crate-source "icu_segmenter" "2.4.0"
                "0457qxr9gjkqymm4yr740fwp3k169v8kp6zc3ccam0azc3f9bcb1"))

(define rust-icu-segmenter-data-2.4.0
  (crate-source "icu_segmenter_data" "2.4.0"
                "18xrchfahqfw1yvilba8s8byrqyykwq0f88m953lfmnh98lpsfli"))

(define rust-id-arena-2.3.0
  (crate-source "id-arena" "2.3.0"
                "0m6rs0jcaj4mg33gkv98d71w3hridghp5c4yr928hplpkgbnfc1x"))

(define rust-idna-1.1.0
  (crate-source "idna" "1.1.0"
                "1pp4n7hppm480zcx411dsv9wfibai00wbpgnjj4qj0xa7kr7a21v"))

(define rust-idna-adapter-1.2.2
  (crate-source "idna_adapter" "1.2.2"
                "0557p76l8hj35r9zn1yv7c6x1c0qbrsffmg80n0yy8361ly3fs6b"))

(define rust-imbl-7.0.2
  (crate-source "imbl" "7.0.2"
                "1v2g3z3sm0pk2pqkmwa4kmx8jfrfrj468l5qk29ysqxlp4rdifj6"))

(define rust-imbl-sized-chunks-0.2.0
  (crate-source "imbl-sized-chunks" "0.2.0"
                "1im99y02lklvq9brfn403fvfhjcml6gp961jjmbzhlr56fz1621a"))

(define rust-indexmap-2.14.2
  (crate-source "indexmap" "2.14.2"
                "0mf86hbjkkcd82cpq683bblbs0zwa8ndla96ci8p1ji6bl7ijknc"))

(define rust-inferno-0.11.21
  (crate-source "inferno" "0.11.21"
                "126v1njhhx1shw0ammn3ngxxp20dmlb78p1xd9brks2zszhjja93"))

(define rust-insta-1.49.0
  (crate-source "insta" "1.49.0"
                "1k91zskbkqjj97rhb7dkpms9py6i6c868frz1g0qcjvy50p3szdn"))

(define rust-is-ci-1.2.0
  (crate-source "is_ci" "1.2.0"
                "0ifwvxmrsj4r29agfzr71bjq6y1bihkx38fbzafq5vl0jn1wjmbn"))

(define rust-is-terminal-0.4.17
  (crate-source "is-terminal" "0.4.17"
                "0ilfr9n31m0k6fsm3gvfrqaa62kbzkjqpwcd9mc46klfig1w2h1n"))

(define rust-is-terminal-polyfill-1.70.2
  (crate-source "is_terminal_polyfill" "1.70.2"
                "15anlc47sbz0jfs9q8fhwf0h3vs2w4imc030shdnq54sny5i7jx6"))

(define rust-itertools-0.13.0
  (crate-source "itertools" "0.13.0"
                "11hiy3qzl643zcigknclh446qb9zlg4dpdzfkjaa9q9fqpgyfgj1"))

(define rust-itertools-0.14.0
  (crate-source "itertools" "0.14.0"
                "118j6l1vs2mx65dqhwyssbrxpawa90886m3mzafdvyip41w2q69b"))

(define rust-itoa-1.0.19
  (crate-source "itoa" "1.0.19"
                "1m44ca6ihrapjhlfy1vn4zj207qyhizbv0c1iwgnr6ksc575gl9v"))

(define rust-ittapi-0.4.0
  (crate-source "ittapi" "0.4.0"
                "1cb41dapbximlma0vnar144m2j2km44g8g6zmv6ra4y42kk6z6bb"))

(define rust-ittapi-sys-0.4.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "ittapi-sys" "0.4.0"
                "1z7lgc7gwlhcvkdk6bg9sf1ww4w0b41blp90hv4a4kq6ji9kixaj"))

(define rust-jiff-1.1.0
  (crate-source "jiff" "1.1.0"
                "14pgfai2p12lyljg2dy0ylp9b84wnxw3laqf2qk3jvg1si5x97ip"))

(define rust-jiff-core-1.1.0
  (crate-source "jiff-core" "1.1.0"
                "0ycb0fy6qr6j8yfkbahkfiiv6v7dfs3cvbqlwsp5ix5l2k1nzx0d"))

(define rust-jiff-static-1.1.0
  (crate-source "jiff-static" "1.1.0"
                "1wy185brcq17zs1764ha6db0v1g1ivpb101wbf2vbvyk972jkdr7"))

(define rust-jiff-tzdb-1.0.0
  (crate-source "jiff-tzdb" "1.0.0"
                "1z1srzss9rngld9aarrkb8a7gjwj8gc1symv6d5a8xd8d0dimrqj"))

(define rust-jiff-tzdb-platform-1.0.0
  (crate-source "jiff-tzdb-platform" "1.0.0"
                "03j24mjzbgs8yphn0p4pmfki8lsh0p478wlw337zda6gmy2b4rfw"))

(define rust-js-sys-0.3.107
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "js-sys" "0.3.107"
                "0fjdb084avbdxqb6n14lzszwn91wg88npasfym7bz2q9ahhrvh4d"))

(define rust-lazy-static-1.5.1
  (crate-source "lazy_static" "1.5.1"
                "1yqaqmp510xw2ldpw88mx9b5s5qj8flb4rw0wd9ks1zpk9j0z1r0"))

(define rust-leb128-0.2.7
  (crate-source "leb128" "0.2.7"
                "0liyf0c906vrgkwq33mjkj83fdsair2cipvxyvp9lsrdawfzyfy8"))

(define rust-leb128fmt-0.1.0
  (crate-source "leb128fmt" "0.1.0"
                "1chxm1484a0bly6anh6bd7a99sn355ymlagnwj3yajafnpldkv89"))

(define rust-libc-0.2.191
  (crate-source "libc" "0.2.191"
                "02i4j7pjh129y92rijaia4576131fa2xjsii1dc3c1fnlv4qgkb5"))

(define rust-libm-0.2.16
  (crate-source "libm" "0.2.16"
                "10brh0a3qjmbzkr5mf5xqi887nhs5y9layvnki89ykz9xb1wxlmn"))

(define rust-libmimalloc-sys-0.1.49
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libmimalloc-sys" "0.1.49"
                "1sdqq31sbf8dbdng8fsyzl2c5xxphn6dvr6ggik6zhg18cpsaiba"))

(define rust-libredox-0.1.25
  (crate-source "libredox" "0.1.25"
                "078pc91l1c1w9hbzi7m4ph5qjnk4i2zgsqhg4hx80yh7yv591zv1"))

(define rust-linux-raw-sys-0.12.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "linux-raw-sys" "0.12.1"
                "0lwasljrqxjjfk9l2j8lyib1babh2qjlnhylqzl01nihw14nk9ij"))

(define rust-linux-raw-sys-0.4.15
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "linux-raw-sys" "0.4.15"
                "1aq7r2g7786hyxhv40spzf2nhag5xbw2axxc1k8z5k1dsgdm4v6j"))

(define rust-litemap-0.8.3
  (crate-source "litemap" "0.8.3"
                "1bpgpj87560hmckh3875fbahpmfxbk4g8pzns84h3ykf3nfx3na7"))

(define rust-litrs-1.1.0
  (crate-source "litrs" "1.1.0"
                "0xc15nqb4hw0k9m0m4bdm55cj6gynbr7jrg6msgm5kj7isbi9dh2"))

(define rust-lock-api-0.4.14
  (crate-source "lock_api" "0.4.14"
                "0rg9mhx7vdpajfxvdjmgmlyrn20ligzqvn8ifmaz7dc79gkrjhr2"))

(define rust-lock-api-0.5.0
  (crate-source "lock_api" "0.5.0"
                "1bsr9bn8b8fh1nq077l4yris6lizar4q7v6nykf175hpv8i1pnb5"))

(define rust-log-0.4.35
  (crate-source "log" "0.4.35"
                "0p002750b2hab9bnlxxrvk5g9dvyaf23kiy39s6wsi6s29nzh5ax"))

(define rust-logos-0.16.1
  (crate-source "logos" "0.16.1"
                "0pvws33khp431y6x9ykligqlpd28440w5y0ghzm00xm832imab7b"))

(define rust-logos-codegen-0.16.1
  (crate-source "logos-codegen" "0.16.1"
                "0w49rzls4a7yw00zpj30y8y5ii0ql6nh8zd52z8504sf52mgzcsq"))

(define rust-logos-derive-0.16.1
  (crate-source "logos-derive" "0.16.1"
                "0cdaz299mk22vnkvwpzakfs6lw90a89kz0l38fppxha7ay2sklsj"))

(define rust-lsp-server-0.10.0
  (crate-source "lsp-server" "0.10.0"
                "0mknzz022b8w7flxh05yypicgbqc8mwn32gjxqkf8wg5y8qmmqiy"))

(define rust-lsp-types-0.97.0
  (crate-source "lsp-types" "0.97.0"
                "0wb0yr2cdhlndjkcfyabr17ib0nvqa4v3zl5qm3aq13wl583adak"))

(define rust-mach2-0.6.0
  (crate-source "mach2" "0.6.0"
                "0asmmmvsvf9ipn2jszazhhlrqv8qgcglwdh0n3r470pna70hirns"))

(define rust-macro-string-0.3.0
  (crate-source "macro-string" "0.3.0"
                "1lmvvpm5v6b3rwj76f6f62yidg77s0dylwd64fialqrgpddklyvf"))

(define rust-matchers-0.2.0
  (crate-source "matchers" "0.2.0"
                "1sasssspdj2vwcwmbq3ra18d3qniapkimfcbr47zmx6750m5llni"))

(define rust-memchr-2.8.3
  (crate-source "memchr" "2.8.3"
                "161xa63ipfanf8v3nb82xd5hqgydv55nzw59wyngqbz6alfaz2yg"))

(define rust-memfd-0.6.6
  (crate-source "memfd" "0.6.6"
                "140dpk6m2idq4kb2x1cqksqk6yingqlqcvx56qapz5k9kcn4p02p"))

(define rust-memmap2-0.9.12
  (crate-source "memmap2" "0.9.12"
                "0my158ms3h2akj1l8bzabwjz1v9jkw8klcg82am2bk4yb8as233b"))

(define rust-memoffset-0.9.1
  (crate-source "memoffset" "0.9.1"
                "12i17wh9a9plx869g7j4whf62xw68k5zd4k0k5nh6ys5mszid028"))

(define rust-miette-7.6.0
  (crate-source "miette" "7.6.0"
                "1dwjnnpcff4jzpf5ns1m19di2p0n5j31zmjv5dskrih7i3nfz62z"))

(define rust-miette-derive-7.6.0
  (crate-source "miette-derive" "7.6.0"
                "12w13a67n2cc37nzidvv0v0vrvf4rsflzxz6slhbn3cm9rqjjnyv"))

(define rust-mimalloc-0.1.52
  (crate-source "mimalloc" "0.1.52"
                "0qkqr4yga7fkyqwnn89d2xp346q54n4fpm91rzxd2jni52xkjh9d"))

(define rust-minicov-0.3.8
  (crate-source "minicov" "0.3.8"
                "0kg2bajhhzwafpvhqpvfaddrwy6z0ggvqlirdpb0b5jnj6jbcsa8"))

(define rust-miniz-oxide-0.9.1
  (crate-source "miniz_oxide" "0.9.1"
                "0k2bgjzk2sbsynpsv4wizwxbqp6vs7g08y5anbkrh3l6a15bqgxn"))

(define rust-mintex-0.1.4
  (crate-source "mintex" "0.1.4"
                "0dnmh1l2n8zmf9p0s4jn6lsjgqqfaqnbnzz6s9z0mdyngvhv61f5"))

(define rust-mio-1.2.5
  (crate-source "mio" "1.2.5"
                "0jlwrib8a3yp5h4j9s8z6qyh9k50lp8fjh38rmrsbc027y81lli0"))

(define rust-multiversion-no-op-1.0.0
  (crate-source "multiversion_no_op" "1.0.0"
                "03d2k7xk7vky38q48h08miw4jca34ymckggnrqggn60vlddvagvl"))

(define rust-munge-0.4.7
  (crate-source "munge" "0.4.7"
                "032sj47l2174dirkjkhi18x92wlgdqdld4b4l5n9bfly4lgl05sy"))

(define rust-munge-macro-0.4.7
  (crate-source "munge_macro" "0.4.7"
                "0cgrm4q8a6qm0802d08pacbv2mpcq4c47hrxc3avannlrdfg4s25"))

(define rust-nibble-vec-0.1.0
  (crate-source "nibble_vec" "0.1.0"
                "0hsdp3s724s30hkqz74ky6sqnadhp2xwcj1n1hzy4vzkz4yxi9bp"))

(define rust-nix-0.26.4
  (crate-source "nix" "0.26.4"
                "06xgl4ybb8pvjrbmc3xggbgk3kbs1j0c4c0nzdfrmpbgrkrym2sr"))

(define rust-nix-0.31.4
  (crate-source "nix" "0.31.4"
                "1xz7bg7jb612vcn77vz43rkaw96qrl8iz0fsfhr4yfwd2kl1rj1b"))

(define rust-nix-0.32.0
  (crate-source "nix" "0.32.0"
                "1p0vb0zv2aam7kw6qfd6p7xcdszc2p3zwrzan869kx019z9hwwvp"))

(define rust-nu-ansi-term-0.50.3
  (crate-source "nu-ansi-term" "0.50.3"
                "1ra088d885lbd21q1bxgpqdlk1zlndblmarn948jz2a40xsbjmvr"))

(define rust-num-bigint-0.4.8
  (crate-source "num-bigint" "0.4.8"
                "0ry3xjal8f5xhdinani268ci13h14mf7j4w0y1gflfzhw3knk7n8"))

(define rust-num-conv-0.2.2
  (crate-source "num-conv" "0.2.2"
                "0hg4f9bwmy7cwpxdkm165dmkfc8jhkkayci234jsmi5ssb33j5sj"))

(define rust-num-enum-0.7.6
  (crate-source "num_enum" "0.7.6"
                "09kg0c2y08npdv0c9dbm4m9a9wz8w2qaiqqxl4gj3v22hj1wl2sx"))

(define rust-num-enum-derive-0.7.6
  (crate-source "num_enum_derive" "0.7.6"
                "1y0x9z49s27vdas6mglqbv02sgkdmbr8ns2kwspzrp2ra81rh2b8"))

(define rust-num-format-0.4.4
  (crate-source "num-format" "0.4.4"
                "1hvjmib117jspyixfr76f900mhz5zfn71dnyqg9iywb339vxjlm6"))

(define rust-num-integer-0.1.47
  (crate-source "num-integer" "0.1.47"
                "02z1p3azy6p10n99skrab4a6hhfd4amf2i9gm8sxqd1p9dfxkqkw"))

(define rust-num-traits-0.2.19
  (crate-source "num-traits" "0.2.19"
                "0h984rhdkkqd4ny9cif7y2azl3xdfb7768hb9irhpsch4q3gq787"))

(define rust-object-0.40.0
  (crate-source "object" "0.40.0"
                "170br99f2pl58gaadjmpxbmpwj3zi5jjvq3nc4wx9l5rc41rl8nx"))

(define rust-once-cell-1.21.4
  (crate-source "once_cell" "1.21.4"
                "0l1v676wf71kjg2khch4dphwh1jp3291ffiymr2mvy1kxd5kwz4z"))

(define rust-once-cell-polyfill-1.70.2
  (crate-source "once_cell_polyfill" "1.70.2"
                "1zmla628f0sk3fhjdjqzgxhalr2xrfna958s632z65bjsfv8ljrq"))

(define rust-oorandom-11.1.5
  (crate-source "oorandom" "11.1.5"
                "07mlf13z453fq01qff38big1lh83j8l6aaglf63ksqzzqxc0yyfn"))

(define rust-option-ext-0.2.0
  (crate-source "option-ext" "0.2.0"
                "0zbf7cx8ib99frnlanpyikm1bx8qn8x602sw1n7bg6p9x94lyx04"))

(define rust-owo-colors-4.4.2
  (crate-source "owo-colors" "4.4.2"
                "05qijxzp9nmvfvxjv13z3ba7122ys8px3v3p6h4pk6skbrhiv5c7"))

(define rust-page-size-0.6.0
  (crate-source "page_size" "0.6.0"
                "1nj0rrwpvagagssljbm29ww1iyrrg15p1q4sk70r2cfi9qcv5m9h"))

(define rust-parking-lot-0.12.5
  (crate-source "parking_lot" "0.12.5"
                "06jsqh9aqmc94j2rlm8gpccilqm6bskbd67zf6ypfc0f4m9p91ck"))

(define rust-parking-lot-0.13.0
  (crate-source "parking_lot" "0.13.0"
                "09njdx4da5163x3h43x0qpkrmhrg89ir0mc4hxbvgl71liy97kx9"))

(define rust-parking-lot-core-0.10.0
  (crate-source "parking_lot_core" "0.10.0"
                "09lqs4hjq55zz70gbiszx2wpz366h2pzq42hh6kqmhcc0rhg1zww"))

(define rust-parking-lot-core-0.9.12
  (crate-source "parking_lot_core" "0.9.12"
                "1hb4rggy70fwa1w9nb0svbyflzdc69h047482v2z3sx2hmcnh896"))

(define rust-percent-encoding-2.3.2
  (crate-source "percent-encoding" "2.3.2"
                "083jv1ai930azvawz2khv7w73xh8mnylk7i578cifndjn5y64kwv"))

(define rust-petgraph-0.6.5
  (crate-source "petgraph" "0.6.5"
                "1ns7mbxidnn2pqahbbjccxkrqkrll2i5rbxx43ns6rh6fn3cridl"))

(define rust-pin-project-lite-0.2.19
  (crate-source "pin-project-lite" "0.2.19"
                "1zhg936sbx39c5mxhs1y9b2xdg3wd2bfxmzzyb9and0v0bawh87i"))

(define rust-plotters-0.3.7
  (crate-source "plotters" "0.3.7"
                "0ixpy9svpmr2rkzkxvvdpysjjky4gw104d73n7pi2jbs7m06zsss"))

(define rust-plotters-backend-0.3.7
  (crate-source "plotters-backend" "0.3.7"
                "0ahpliim4hrrf7d4ispc2hwr7rzkn6d6nf7lyyrid2lm28yf2hnz"))

(define rust-plotters-svg-0.3.7
  (crate-source "plotters-svg" "0.3.7"
                "0w56sxaa2crpasa1zj0bhxzihlapqfkncggavyngg0w86anf5fji"))

(define rust-portable-atomic-1.15.0
  (crate-source "portable-atomic" "1.15.0"
                "11csag858ndk5w4yz17h91vy53ynh67r2903gwwdn2cnilzbdj05"))

(define rust-portable-atomic-util-0.2.8
  (crate-source "portable-atomic-util" "0.2.8"
                "059729m166s1ccvqfyj6lv0wz5kr4qh6yb2gphf3mk5yyfvkxaqh"))

(define rust-postcard-1.2.0
  (crate-source "postcard" "1.2.0"
                "1jhzbwv3czblgdrcci6mih5fq38w2xx2c7yihxf9ilgnzpfb6cal"))

(define rust-potential-utf-0.1.6
  (crate-source "potential_utf" "0.1.6"
                "0qbndl2fpphq7mph41m11vaixs05xrh1s451wxlgap4fdnybjgnq"))

(define rust-powerfmt-0.2.1
  (crate-source "powerfmt" "0.2.1"
                "0n293rvnpisjmxdqhq6zmrvcdql7j1c4zrcy5053vrv5x6wr8qsa"))

(define rust-pprof-0.15.0
  (crate-source "pprof" "0.15.0"
                "11xi8bm2bcas75zf11cnv0bijkr1v3pzhaq37dksgvvmfsj1v81q"))

(define rust-ppv-lite86-0.2.21
  (crate-source "ppv-lite86" "0.2.21"
                "1abxx6qz5qnd43br1dd9b2savpihzjza8gb4fbzdql1gxp2f7sl5"))

(define rust-prettyplease-0.3.0
  (crate-source "prettyplease" "0.3.0"
                "1h203bs7923vf7508nsxh8i7jx1lq7qm89pnzb10yi9ffm60zzib"))

(define rust-proc-macro-crate-3.5.0
  (crate-source "proc-macro-crate" "3.5.0"
                "0kv1g1d1zjwxlgcaba2qlshzyy32j03xic8rskqlcr5mnblsfyz6"))

(define rust-proc-macro2-1.0.107
  (crate-source "proc-macro2" "1.0.107"
                "1nb6ly8kp65f724kj73ippc7lvydss24sm2vagk6qpklpg4pwplq"))

(define rust-proptest-1.12.0
  (crate-source "proptest" "1.12.0"
                "186g52z5077c7q1xqm6v0kw43wqpwgxhj074qx8swpmirh200lxq"))

(define rust-ptr-meta-0.3.2
  (crate-source "ptr_meta" "0.3.2"
                "1h0cyxzaw3m9mj0gr6d59p7mxwkn3cwgg3k2x3dir4lcp4bahgbl"))

(define rust-ptr-meta-derive-0.3.2
  (crate-source "ptr_meta_derive" "0.3.2"
                "1l6b3zzdc6r8acwr2aqwx9l22i8b898rsz3svgadb1gi6ajrr38w"))

(define rust-pulley-interpreter-51.0.1
  (crate-source "pulley-interpreter" "51.0.1"
                "0karv90bp810xd8j1k32x7g5v8w6xc01iw8hawcs611p745a0ic3"))

(define rust-pulley-macros-51.0.1
  (crate-source "pulley-macros" "51.0.1"
                "0l9jqikc54y7r1g5vpff2j6in80mx5xyi0pl3421qqm6zc5vqmkq"))

(define rust-pure-rust-locales-0.8.2
  (crate-source "pure-rust-locales" "0.8.2"
                "03cak4k53a8iiz9ra0ydz2dfmx578qgwi23d1jlswhbm5nnpb5l6"))

(define rust-quick-error-1.2.3
  (crate-source "quick-error" "1.2.3"
                "1q6za3v78hsspisc197bg3g7rpc989qycy8ypr8ap8igv10ikl51"))

(define rust-quick-xml-0.26.0
  (crate-source "quick-xml" "0.26.0"
                "1kckgj8qscpi23y62zrfmni73k6h78nvhs3z9myiwq9q7g3b2l3z"))

(define rust-quote-1.0.47
  (crate-source "quote" "1.0.47"
                "00ch0yyzvv6s671ik0kcsbw8nigdaj2g3fr61kcahwx48aqlvgqz"))

(define rust-r-efi-5.3.0
  (crate-source "r-efi" "5.3.0"
                "03sbfm3g7myvzyylff6qaxk4z6fy76yv860yy66jiswc2m6b7kb9"))

(define rust-r-efi-6.0.0
  (crate-source "r-efi" "6.0.0"
                "1gyrl2k5fyzj9k7kchg2n296z5881lg7070msabid09asp3wkp7q"))

(define rust-radix-trie-0.3.1
  (crate-source "radix_trie" "0.3.1"
                "0w5a45y8ybcm6xmsyyhgrbw5mqjgq03vjl56nij1skqq62g897lk"))

(define rust-rancor-0.1.3
  (crate-source "rancor" "0.1.3"
                "0wi5gplf0v6hvcv23g1m4cx2kdikdnn9qg9pdzb5bnzws1148lwv"))

(define rust-rand-0.10.4
  (crate-source "rand" "0.10.4"
                "04cv998yj3apwm1hcizych49yl6bhbzc613g8s8aavkyqrvs4vwg"))

(define rust-rand-0.8.8
  (crate-source "rand" "0.8.8"
                "0k3d9psya5icpiylff1w1wjbnc3q4pb1953n1iw7gbr61ggcfn70"))

(define rust-rand-0.9.5
  (crate-source "rand" "0.9.5"
                "0hbvllk8g28mqjld6hqmckk69w296qpzg95whm3didsyg46ivvxr"))

(define rust-rand-chacha-0.3.1
  (crate-source "rand_chacha" "0.3.1"
                "123x2adin558xbhvqb8w4f6syjsdkmqff8cxwhmjacpsl1ihmhg6"))

(define rust-rand-chacha-0.9.0
  (crate-source "rand_chacha" "0.9.0"
                "1jr5ygix7r60pz0s1cv3ms1f6pd1i9pcdmnxzzhjc3zn3mgjn0nk"))

(define rust-rand-core-0.10.1
  (crate-source "rand_core" "0.10.1"
                "0s9wiacxrr100icl7i41308gcj85nlcclrc5jx1jd6p10dhigf33"))

(define rust-rand-core-0.6.4
  (crate-source "rand_core" "0.6.4"
                "0b4j2v4cb5krak1pv6kakv4sz6xcwbrmy2zckc32hsigbrwy82zc"))

(define rust-rand-core-0.9.5
  (crate-source "rand_core" "0.9.5"
                "0g6qc5r3f0hdmz9b11nripyp9qqrzb0xqk9piip8w8qlvqkcibvn"))

(define rust-rand-xorshift-0.5.0
  (crate-source "rand_xorshift" "0.5.0"
                "1krcvzh8zb8ps8hy86lkj1wcr9zqcmp2xq0j60r72a731gw6mak0"))

(define rust-rand-xoshiro-0.7.0
  (crate-source "rand_xoshiro" "0.7.0"
                "0h9dv9mn703zb2z5dys7vc4rzy3az8xg99fc5m8zbnh0axkg80zp"))

(define rust-rayon-1.12.0
  (crate-source "rayon" "1.12.0"
                "0vcj63xgnk72c30vdrak7dhl53snnaqv9x2faf1d94hzg1kb2fgv"))

(define rust-rayon-core-1.13.0
  (crate-source "rayon-core" "1.13.0"
                "14dbr0sq83a6lf1rfjq5xdpk5r6zgzvmzs5j6110vlv2007qpq92"))

(define rust-redox-syscall-0.5.18
  (crate-source "redox_syscall" "0.5.18"
                "0b9n38zsxylql36vybw18if68yc9jczxmbyzdwyhb9sifmag4azd"))

(define rust-redox-syscall-0.9.5
  (crate-source "redox_syscall" "0.9.5"
                "1zb8g34sfgrbvja7lgay2isggkj461qf86mdchawn7ml8mc8f32q"))

(define rust-redox-users-0.5.3
  (crate-source "redox_users" "0.5.3"
                "1h4g0g0zlyvqf40kf420812bcw5g9gqvjrqc9cly2yhszz06bp30"))

(define rust-ref-cast-1.0.27
  (crate-source "ref-cast" "1.0.27"
                "1hv5sf0j7b65gz2g57c3wp0fzr5r3807dywf6fap455lwjs0yi3y"))

(define rust-ref-cast-impl-1.0.27
  (crate-source "ref-cast-impl" "1.0.27"
                "0fnzgkvddgl9xs3884x5ypi9rd0dgc1p5vd1k4b74lw49ybdiv4j"))

(define rust-regalloc2-0.15.4
  (crate-source "regalloc2" "0.15.4"
                "1q64m8jzjvygw7dcgfcvksfkgxshcis4f04ir6m2jyh1r2prlvzr"))

(define rust-regex-1.13.2
  (crate-source "regex" "1.13.2"
                "0mq8jm4w2by1xsxwh8s04xqqyamzj4bn0khvm99yf4lccc7ay1wq"))

(define rust-regex-automata-0.4.19
  (crate-source "regex-automata" "0.4.19"
                "0n0i8kyv1lbpvb1i6a5x7mrybaml5q8p680s19m50mzlgpq0xmj1"))

(define rust-regex-syntax-0.8.12
  (crate-source "regex-syntax" "0.8.12"
                "1xplhpgv7827jixdkhh17y899s8irsh5hwmrrb1y9898d9p080nr"))

(define rust-rend-0.5.4
  (crate-source "rend" "0.5.4"
                "0h322w0nak1s3jwprm6i0sdn2bj1520xc47y0qa8fvpr0w3sffv6"))

(define rust-rgb-0.8.53
  (crate-source "rgb" "0.8.53"
                "1i0c55whln68zs6f5qqrkbg1mzai0p3qk1mwkwzdgr9i3dw4pcs7"))

(define rust-ring-0.17.14
  (crate-source "ring" "0.17.14"
                "1dw32gv19ccq4hsx3ribhpdzri1vnrlcfqb2vj41xn4l49n9ws54"))

(define rust-rkyv-0.8.18
  (crate-source "rkyv" "0.8.18"
                "16fkq8jyzckzjm10cv6wa5yab5vxgd7ra1hlmda085yany9n0xyr"))

(define rust-rkyv-derive-0.8.18
  (crate-source "rkyv_derive" "0.8.18"
                "0vmhkfnz6b7dn1qzckqjdy39fg525salhinn8jfq7pf799hfy98w"))

(define rust-rmp-0.8.15
  (crate-source "rmp" "0.8.15"
                "033rwyzxyj5f7iviacvcz1y2wmlbadw1cma2anrwkckjsdrbxa2b"))

(define rust-rmp-serde-1.3.1
  (crate-source "rmp-serde" "1.3.1"
                "0md1cx5w0hwc40nb55z3c4j26b4npkmp06k8s5vvbycfikp1py3j"))

(define rust-ropey-1.6.1
  (crate-source "ropey" "1.6.1"
                "1dckf3likfi1my2ilqwhq2ifsm9iq8cayg6ws7fpa6nd1d11whck"))

(define rust-rowan-0.17.0
  (crate-source "rowan" "0.17.0"
                "0qgdjm6j5f742w0jx2phb531hi47idhbdzm28gx5kyl2hp2p9d8l"))

(define rust-rust-decimal-1.43.0
  (crate-source "rust_decimal" "1.43.0"
                "0fnd56zidby90qy98ffkmx7rjcvng7ssdglz37f43b6wflp2flvn"))

(define rust-rust-decimal-macros-1.40.0
  (crate-source "rust_decimal_macros" "1.40.0"
                "06858hhh4kgdkwm0rz2gfddby7ss8d8dpzf66nhcg4p84zqad9bl"))

(define rust-rustc-demangle-0.1.28
  (crate-source "rustc-demangle" "0.1.28"
                "1sr083jamg89zcxmchia1pdn584smsy2r32kk9q30a5vm3zmcjxp"))

(define rust-rustc-hash-1.1.0
  (crate-source "rustc-hash" "1.1.0"
                "1qkc5khrmv5pqi5l5ca9p5nl5hs742cagrndhbrlk3dhlrx3zm08"))

(define rust-rustc-hash-2.1.4
  (crate-source "rustc-hash" "2.1.4"
                "0dlkln5c9gdqciq2m6201gh5wl0x66yviv700ykldralapghshna"))

(define rust-rustix-0.38.44
  (crate-source "rustix" "0.38.44"
                "0m61v0h15lf5rrnbjhcb9306bgqrhskrqv7i1n0939dsw8dbrdgx"))

(define rust-rustix-1.1.6
  (crate-source "rustix" "1.1.6"
                "1ajqv2zxmfms30hhvp5bdzpixn5xqnz7s871vpa56h99wm16grz5"))

(define rust-rustix-linux-procfs-0.1.1
  (crate-source "rustix-linux-procfs" "0.1.1"
                "0mi0w4zgw263gaf2ss5a2qg38hcqvh979wjqqzrc85max7vlpj1g"))

(define rust-rustls-0.23.48
  (crate-source "rustls" "0.23.48"
                "1y63jmf7rrgd8g0hba4k08f64hr33rsrqh23cw2bpi5s2f7xxj46"))

(define rust-rustls-pki-types-1.16.0
  (crate-source "rustls-pki-types" "1.16.0"
                "1yv38vs71zaxmmx8cx0w8gm0sgi5yn96bzqw3z3dh1kvvvvkabqh"))

(define rust-rustls-webpki-0.103.17
  (crate-source "rustls-webpki" "0.103.17"
                "1m9zhn7hxx8xkn16833cd6634z6l045rf72sr8zq453wi057d873"))

(define rust-rustversion-1.0.23
  (crate-source "rustversion" "1.0.23"
                "07z2a843fs80fawwflj9jwn49k9b0bd0dhhbvy0ar69vaxd72m6g"))

(define rust-rusty-fork-0.3.1
  (crate-source "rusty-fork" "0.3.1"
                "1qkf9rvz2irb1wlbkrhrns8n9hnax48z1lgql5nqyr2fyagzfsyc"))

(define rust-rustyline-19.0.0
  (crate-source "rustyline" "19.0.0"
                "17jl5gmvib5hp1ryii4jlh85mi43j7gki4a1sapzxmf2h6yxdqan"))

(define rust-rustyline-derive-0.13.0
  (crate-source "rustyline-derive" "0.13.0"
                "0nhq8k18ixy1nzfd1pqd804bld60yiam6zvb439m6ly9n19acibb"))

(define rust-ryu-1.0.23
  (crate-source "ryu" "1.0.23"
                "0zs70sg00l2fb9jwrf6cbkdyscjs53anrvai2hf7npyyfi5blx4p"))

(define rust-safe-arch-0.7.4
  (crate-source "safe_arch" "0.7.4"
                "08sk47n1kcm5w2di6bpgi2hsw8r2caz2230pwqvbdqfv5pl2vc4n"))

(define rust-same-file-1.0.6
  (crate-source "same-file" "1.0.6"
                "00h5j1w87dmhnvbv9l8bic3y7xxsnjmssvifw2ayvgx9mb1ivz4k"))

(define rust-schemars-1.2.3
  (crate-source "schemars" "1.2.3"
                "0vnzz8smh3ixzy297898mwzfx0r5aadz2vxsbafwlxsaywk8hl5b"))

(define rust-schemars-derive-1.2.3
  (crate-source "schemars_derive" "1.2.3"
                "0sgwpzi91y6ibw7ns4wpqzgm9ddnmi7q8ia62am62zgsjhhakhz1"))

(define rust-scopeguard-1.2.0
  (crate-source "scopeguard" "1.2.0"
                "0jcz9sd47zlsgcnm1hdw0664krxwb5gczlif4qngj2aif8vky54l"))

(define rust-semver-1.0.28
  (crate-source "semver" "1.0.28"
                "1kaimrpy876bcgi8bfj0qqfxk77zm9iz2zhn1hp9hj685z854y4a"))

(define rust-serde-1.0.229
  (crate-source "serde" "1.0.229"
                "1fp04fq4a79bpm61xz1zy0pbz4kpc7d771zii1k3inmszq55jj21"))

(define rust-serde-core-1.0.229
  (crate-source "serde_core" "1.0.229"
                "0j1ajiha76h3nmd976il9li6975k121xa7jb39ws8n0yqp4s5p37"))

(define rust-serde-derive-1.0.229
  (crate-source "serde_derive" "1.0.229"
                "0j4k63i7h1bikxwz2c89ig0hrwbnl9mz1czn85xx99x5cc9dg9g7"))

(define rust-serde-derive-internals-0.30.0
  (crate-source "serde_derive_internals" "0.30.0"
                "1gd9n45na7n79nr54ghfl79rygkbzw2ybk3wyr6nlp83rry16lpq"))

(define rust-serde-json-1.0.154
  (crate-source "serde_json" "1.0.154"
                "1mjby21g8fxhrsfp73yz8wg6n2f4h23ah0nczds409l53f5wrsg7"))

(define rust-serde-repr-0.1.21
  (crate-source "serde_repr" "0.1.21"
                "01l987ghc17h1y9cf9xbzmcs77575mbrjf4ca2h70g15vqlicfwd"))

(define rust-serde-spanned-1.1.3
  (crate-source "serde_spanned" "1.1.3"
                "10mpm2i41lx4jnp530fjk942myplsibbm302mx8cawcl6q57w64w"))

(define rust-serde-wasm-bindgen-0.6.5
  (crate-source "serde-wasm-bindgen" "0.6.5"
                "0sz1l4v8059hiizf5z7r2spm6ws6sqcrs4qgqwww3p7dy1ly20l3"))

(define rust-sha2-0.10.9
  (crate-source "sha2" "0.10.9"
                "10xjj843v31ghsksd9sl9y12qfc48157j1xpb8v1ml39jy0psl57"))

(define rust-sha2-0.11.3
  (crate-source "sha2" "0.11.3"
                "072jwg7zdqv4b9v2mlprss2idxmwijcgq8s4hfzn8a6563a86042"))

(define rust-sharded-slab-0.1.7
  (crate-source "sharded-slab" "0.1.7"
                "1xipjr4nqsgw34k7a2cgj9zaasl2ds6jwn89886kww93d32a637l"))

(define rust-shell-words-1.1.1
  (crate-source "shell-words" "1.1.1"
                "0xzd5p53xl0ndnk63r0by52rhdrh6pd37szfxszkg73zb6ffcvyw"))

(define rust-shlex-2.0.1
  (crate-source "shlex" "2.0.1"
                "1fjsll1cd7d2bcpdij9kd6w62rpbc7qqzvydvs021vsmr1cxvypq"))

(define rust-signal-hook-registry-1.4.9
  (crate-source "signal-hook-registry" "1.4.9"
                "0d4ah2is73j02mc6n1p738i2r6mjlwx85wp040icv4fjln1qjs78"))

(define rust-simd-adler32-0.3.10
  (crate-source "simd-adler32" "0.3.10"
                "1sny4y2qa5mwyxx5x59ln2p02vsdh92004njlslnx98imjc9489s"))

(define rust-simdutf8-0.1.5
  (crate-source "simdutf8" "0.1.5"
                "0vmpf7xaa0dnaikib5jlx6y4dxd3hxqz6l830qb079g7wcsgxag3"))

(define rust-similar-2.7.0
  (crate-source "similar" "2.7.0"
                "1aidids7ymfr96s70232s6962v5g9l4zwhkvcjp4c5hlb6b5vfxv"))

(define rust-similar-3.2.1
  (crate-source "similar" "3.2.1"
                "0cqppl11797hdm9rnkjhv0lkkgiljfd5b935ybsf1yp8kb0bxy6j"))

(define rust-slab-0.4.12
  (crate-source "slab" "0.4.12"
                "1xcwik6s6zbd3lf51kkrcicdq2j4c1fw0yjdai2apy9467i0sy8c"))

(define rust-smallvec-1.16.6
  (crate-source "smallvec" "1.16.6"
                "0nbvgy2346gisl3kj8hh2dxvplhgzysx2mgcj2frbpnm6ljm8i1j"))

(define rust-socket2-0.6.5
  (crate-source "socket2" "0.6.5"
                "1m7diygswpvlpvrxd6ap169nxgax014jr8220nqlr3bzyb3y5lf3"))

(define rust-spin-0.10.1
  (crate-source "spin" "0.10.1"
                "1lvxq2sdaissp7dzij94fsbrkxl9mmh2bcw0hr1vr38kncf22fh2"))

(define rust-stable-deref-trait-1.2.1
  (crate-source "stable_deref_trait" "1.2.1"
                "15h5h73ppqyhdhx6ywxfj88azmrpml9gl6zp3pwy2malqa6vxqkc"))

(define rust-str-indices-0.4.4
  (crate-source "str_indices" "0.4.4"
                "1rj7xrvv5m97qiqwqk1sqxazyggrw7h8kbb6vc438s08akn8k26h"))

(define rust-str-stack-0.1.1
  (crate-source "str_stack" "0.1.1"
                "0sh5xwkfss28b5994fsba89466b9g3z1q3g3s87nvmlrns464i3z"))

(define rust-strsim-0.11.1
  (crate-source "strsim" "0.11.1"
                "0kzvqlw8hxqb7y598w1s0hxlnmi84sg5vsipp3yg5na5d1rvba3x"))

(define rust-subtle-2.6.1
  (crate-source "subtle" "2.6.1"
                "14ijxaymghbl1p0wql9cib5zlwiina7kall6w7g89csprkgbvhhk"))

(define rust-supports-color-3.0.2
  (crate-source "supports-color" "3.0.2"
                "1mk7r2j6l7zmqk3pg7av0l6viq413lmk1vz4bjnf9lnq5liwfky6"))

(define rust-supports-hyperlinks-3.2.0
  (crate-source "supports-hyperlinks" "3.2.0"
                "14byz5m3mcfz8jcg3vd639sp5qvd6svs05di40qvik0i7d9bd5p3"))

(define rust-supports-unicode-3.0.0
  (crate-source "supports-unicode" "3.0.0"
                "1qpc344453x3ai4k9iygxnbk6lr2nw5jflj8ns5q3dbcmwq1lh5p"))

(define rust-symbolic-common-12.18.3
  (crate-source "symbolic-common" "12.18.3"
                "1zfwn177adywrsn4q6zibj60spgnx6xwjkd8hspyxn0i07cia9ik"))

(define rust-symbolic-demangle-12.18.3
  (crate-source "symbolic-demangle" "12.18.3"
                "0wf4mwhndrv4aqhmqnk72p7xrjbm6jdayib2ahq1klmlirqif84i"))

(define rust-syn-2.0.119
  (crate-source "syn" "2.0.119"
                "15vjy620l91a3q4n4f4gzhnflmdr6pnm38v2m6cpk86i8av32a47"))

(define rust-syn-3.0.10
  (crate-source "syn" "3.0.10"
                "0ygaz8ccgap0vb0faifk1xv1p2sayg490r038fab1c57lfzcrsaa"))

(define rust-synstructure-0.14.0
  (crate-source "synstructure" "0.14.0"
                "00kzyz38xqvs7x1dn6rp64y0ckly4m7ywf3qk3qkgqfzs3nh85wh"))

(define rust-target-lexicon-0.13.6
  (crate-source "target-lexicon" "0.13.6"
                "1nliw82yf6wixhv7pqkdhrrjhsxx01kcb00nv6r89ymblbipni4c"))

(define rust-tempfile-3.27.0
  (crate-source "tempfile" "3.27.0"
                "1gblhnyfjsbg9wjg194n89wrzah7jy3yzgnyzhp56f3v9jd7wj9j"))

(define rust-termcolor-1.4.1
  (crate-source "termcolor" "1.4.1"
                "0mappjh3fj3p2nmrg4y7qv94rchwi9mzmgmfflr8p2awdj7lyy86"))

(define rust-terminal-size-0.4.4
  (crate-source "terminal_size" "0.4.4"
                "0x4839vhhpzacc42rqj2wjhivlhlggzz3890b0c5pmyb3j11n2i3"))

(define rust-text-size-1.1.1
  (crate-source "text-size" "1.1.1"
                "0cwjbkl7w3xc8mnkhg1nwij6p5y2qkcfldgss8ddnawvhf3s32pi"))

(define rust-textwrap-0.16.4
  (crate-source "textwrap" "0.16.4"
                "0jfdxds0k50c3cy5a2s31l37lzp55r0iw75ry9vsb05w79navkvf"))

(define rust-thiserror-1.0.69
  (crate-source "thiserror" "1.0.69"
                "0lizjay08agcr5hs9yfzzj6axs53a2rgx070a1dsi3jpkcrzbamn"))

(define rust-thiserror-2.0.21
  (crate-source "thiserror" "2.0.21"
                "17hq1lh5dyr3bkc7zzjrbrp4qgkvhc48kgq1n5fdxkindaw2rr89"))

(define rust-thiserror-impl-1.0.69
  (crate-source "thiserror-impl" "1.0.69"
                "1h84fmn2nai41cxbhk6pqf46bxqq1b344v8yz089w1chzi76rvjg"))

(define rust-thiserror-impl-2.0.21
  (crate-source "thiserror-impl" "2.0.21"
                "0945n8agp7kg6n6b35yyjb4g5xv2q22vrw15h6jj1nw76a99flgy"))

(define rust-thousands-0.2.0
  (crate-source "thousands" "0.2.0"
                "0848gnkn7ah51lrx15z9zmn701ipn6gc4xbk4kfdlfahkypkpxiv"))

(define rust-thread-local-1.1.10
  (crate-source "thread_local" "1.1.10"
                "0w20g2pfdcp8pz3gds0bzksv6mxk802szca8qlr3701jdm69rn8s"))

(define rust-time-0.3.55
  (crate-source "time" "0.3.55"
                "0d6iyws47z50zlksf5m3cflxvjrcgfhjglhn112gmpahxjappf6d"))

(define rust-time-core-0.1.9
  (crate-source "time-core" "0.1.9"
                "028ix0ax7ixp1h1k5zsqwgw85w6y1q32irslma7ci6ddd5kr074y"))

(define rust-time-macros-0.2.32
  (crate-source "time-macros" "0.2.32"
                "11gdd3b81mj8i0h114qfjjzm8j2rz2mhr9byr0ksjbldli196s3y"))

(define rust-tinystr-0.8.5
  (crate-source "tinystr" "0.8.5"
                "06l0g5wy57a43bd1qvk92xd5dpnz3qk949vbx3wmhk8m73141j5b"))

(define rust-tinytemplate-1.2.1
  (crate-source "tinytemplate" "1.2.1"
                "1g5n77cqkdh9hy75zdb01adxn45mkh9y40wdr7l68xpz35gnnkdy"))

(define rust-tinyvec-1.13.3
  (crate-source "tinyvec" "1.13.3"
                "1vphg4gnlpykjy5h4v7r8nl38ij4zr9qyh7qd34ddvwjyqaa6g7x"))

(define rust-tokio-1.54.1
  (crate-source "tokio" "1.54.1"
                "18wn0c3yvy6ld8yis0fw6rqkc4rwnmv5mav4fan6zljqa8jx6bxm"))

(define rust-tokio-macros-2.7.2
  (crate-source "tokio-macros" "2.7.2"
                "03kvy2r5gr4zccm4vdx8vvv3q69kbjc1b006rs11aibz74m3lxvq"))

(define rust-toml-1.2.3+spec-1.1.0
  (crate-source "toml" "1.2.3+spec-1.1.0"
                "0wyhhdmlk1ynnja8azr2pd92x7pvyglpdzl9xr1zmhc5jipg5c96"))

(define rust-toml-datetime-1.1.3+spec-1.1.0
  (crate-source "toml_datetime" "1.1.3+spec-1.1.0"
                "0jbfdgsl0vw6f394cifqm62d8q0aiiima891v2i7c8fdhg42agqp"))

(define rust-toml-edit-0.25.21+spec-1.1.0
  (crate-source "toml_edit" "0.25.21+spec-1.1.0"
                "1946x2mzf8x8f05cfw4i7qzj3ij83qjmrc36xi1z6nyy8smpsjc8"))

(define rust-toml-parser-1.1.7+spec-1.1.0
  (crate-source "toml_parser" "1.1.7+spec-1.1.0"
                "06j3yfigg3h1jyxhcyf8vqrb3xbrc5p35a4ipp1nd5ws0ip8vchb"))

(define rust-toml-writer-1.2.0+spec-1.1.0
  (crate-source "toml_writer" "1.2.0+spec-1.1.0"
                "0fp14qh313y31pqddn2bhk01l7ygx70f9fxfhgpma77i01vvp780"))

(define rust-tracing-0.1.44
  (crate-source "tracing" "0.1.44"
                "006ilqkg1lmfdh3xhg3z762izfwmxcvz0w7m4qx2qajbz9i1drv3"))

(define rust-tracing-attributes-0.1.31
  (crate-source "tracing-attributes" "0.1.31"
                "1np8d77shfvz0n7camx2bsf1qw0zg331lra0hxb4cdwnxjjwz43l"))

(define rust-tracing-core-0.1.36
  (crate-source "tracing-core" "0.1.36"
                "16mpbz6p8vd6j7sf925k9k8wzvm9vdfsjbynbmaxxyq6v7wwm5yv"))

(define rust-tracing-log-0.2.0
  (crate-source "tracing-log" "0.2.0"
                "1hs77z026k730ij1a9dhahzrl0s073gfa2hm5p0fbl0b80gmz1gf"))

(define rust-tracing-subscriber-0.3.23
  (crate-source "tracing-subscriber" "0.3.23"
                "06fkr0qhggvrs861d7f74pn3i3a10h5jsp4n70jj9ys5b675fzyb"))

(define rust-ts-rs-12.0.1
  (crate-source "ts-rs" "12.0.1"
                "1n1if87wnpdg3p7gzibkn0l79cax29cgbaallm3isaarcq350q3m"))

(define rust-ts-rs-macros-12.0.1
  (crate-source "ts-rs-macros" "12.0.1"
                "1ajjnsl39fz492mrqpjkkrrh8s5shl5ghjv7kvpqhydwa7m0xn9q"))

(define rust-typed-path-0.13.0
  (crate-source "typed-path" "0.13.0"
                "07jy8i3k23d02g9g30xyr5f0mbxijjb38brdcqlg1l4c7n19is4w"))

(define rust-typenum-1.20.1
  (crate-source "typenum" "1.20.1"
                "086s9ly0906kw5yw41249fba97w5zfxf03pyfwdkffvcprqfixdn"))

(define rust-unarray-0.1.4
  (crate-source "unarray" "0.1.4"
                "154smf048k84prsdgh09nkm2n0w0336v84jd4zikyn6v6jrqbspa"))

(define rust-unicode-ident-1.0.27
  (crate-source "unicode-ident" "1.0.27"
                "0qv54hz0sxmspjyr162z3435pnyylzjjhx3j4k1s359pqgb59ix2"))

(define rust-unicode-normalization-0.1.26
  (crate-source "unicode-normalization" "0.1.26"
                "0pd8b0kx8kf0zkfzhr1xn3q5kfwwgsn07q8ykaxb722j7nq3zkbm"))

(define rust-unicode-segmentation-1.13.3
  (crate-source "unicode-segmentation" "1.13.3"
                "1a47zaq83p386r3baq4m018xd5q4q0grdg56i1x042dzn71x7xf6"))

(define rust-unicode-width-0.1.14
  (crate-source "unicode-width" "0.1.14"
                "1bzn2zv0gp8xxbxbhifw778a7fc93pa6a1kj24jgg9msj07f7mkx"))

(define rust-unicode-width-0.2.3
  (crate-source "unicode-width" "0.2.3"
                "0mymrsdklcgys4fndds2h2hasij36gyalcqy4nghb4k9hxqq8wfa"))

(define rust-untrusted-0.9.0
  (crate-source "untrusted" "0.9.0"
                "1ha7ib98vkc538x0z60gfn0fc5whqdd85mb87dvisdcaifi6vjwf"))

(define rust-ureq-3.5.2
  (crate-source "ureq" "3.5.2"
                "17d5smds1k1hih531x35mxjp97vwd04xp0k4m5k1za4wc77wxi9s"))

(define rust-ureq-proto-0.7.2
  (crate-source "ureq-proto" "0.7.2"
                "0mqb442lzzvy3qp8f849b4whxz7yq3bzns0jzbs3wj1yarfkgffa"))

(define rust-url-2.5.9
  (crate-source "url" "2.5.9"
                "06ivkcv3ljdrp34vlr8n2byyzk7m43q4r3g8ggqhwb5lgd0d437h"))

(define rust-utf-types-1.0.0
  (crate-source "utf_types" "1.0.0"
                "1dhbsnxfxxbg9a13anjfax5i7jyd51nkngs5g1r3c2lqhr944frs"))

(define rust-utf8-iter-1.1.0
  (crate-source "utf8_iter" "1.1.0"
                "1w7d0f7xc46qfmb7m6zy5y6in1mblmzbhcyhx766zhkiwp9xjfxg"))

(define rust-utf8-zero-0.8.1
  (crate-source "utf8-zero" "0.8.1"
                "0vjsmwd1k2wwlsn1phi7mrcjxn4bv8fzk24caxyaw2slr51s1h5q"))

(define rust-utf8parse-0.2.2
  (crate-source "utf8parse" "0.2.2"
                "088807qwjq46azicqwbhlmzwrbkz7l4hpw43sdkdyyk524vdxaq6"))

(define rust-uuid-1.29.3
  (crate-source "uuid" "1.29.3"
                "0r1v5bh3xrdqgrywfmg9yqplyjm018a5gs0345qvvx52zxfv251w"))

(define rust-valuable-0.1.1
  (crate-source "valuable" "0.1.1"
                "0r9srp55v7g27s5bg7a2m095fzckrcdca5maih6dy9bay6fflwxs"))

(define rust-version-check-0.9.5
  (crate-source "version_check" "0.9.5"
                "0nhhi4i5x89gm911azqbn7avs9mdacw2i3vcz3cnmz3mv4rqz4hb"))

(define rust-wait-timeout-0.2.1
  (crate-source "wait-timeout" "0.2.1"
                "04azqv9mnfxgvnc8j2wp362xraybakh2dy1nj22gj51rdl93pb09"))

(define rust-walkdir-2.5.1
  (crate-source "walkdir" "2.5.1"
                "00sl8ykyfwcpr9xwdjh1nawdkjhz0238a398h94n1i2jfidjjbml"))

(define rust-wasi-0.11.1+wasi-snapshot-preview1
  (crate-source "wasi" "0.11.1+wasi-snapshot-preview1"
                "0jx49r7nbkbhyfrfyhz0bm4817yrnxgd3jiwwwfv0zl439jyrwyc"))

(define rust-wasip2-1.0.4+wasi-0.2.12
  (crate-source "wasip2" "1.0.4+wasi-0.2.12"
                "11wl7lqwq4pbmlmzr6n7bwz0hzy1z6sxc4554bkmrr86w4vznzmn"))

(define rust-wasm-bindgen-0.2.130
  (crate-source "wasm-bindgen" "0.2.130"
                "071xi9mqha1vdrxsjgndjgcf0azkl8g5yahkn2qbiiynvla1q650"))

(define rust-wasm-bindgen-futures-0.4.80
  (crate-source "wasm-bindgen-futures" "0.4.80"
                "00f5mq5rx8wzbq98svcjbb4r79i7k15d08nb1kb8ldmmghrf052y"))

(define rust-wasm-bindgen-macro-0.2.130
  (crate-source "wasm-bindgen-macro" "0.2.130"
                "1ncfybmdiczbsjz8a257a13k8n7dnl15khvgjrkbzgcslc11m4vf"))

(define rust-wasm-bindgen-macro-support-0.2.130
  (crate-source "wasm-bindgen-macro-support" "0.2.130"
                "0fm58fh6gkhlmi15rhzvcgz35x5s6kkvi9ik3s1vsmg4h11bb91c"))

(define rust-wasm-bindgen-shared-0.2.130
  (crate-source "wasm-bindgen-shared" "0.2.130"
                "17iq85zyk1z7hq533c0apj5ix0y0ks35fbszxv31cl3jk0vrq7rv"))

(define rust-wasm-bindgen-test-0.3.80
  (crate-source "wasm-bindgen-test" "0.3.80"
                "08pm3jj6xpymwahs3drcl7pp1w1q2msd482baymh2zp0mp016jav"))

(define rust-wasm-bindgen-test-macro-0.3.80
  (crate-source "wasm-bindgen-test-macro" "0.3.80"
                "1h21jbdpzm0fg7gxnm8ws6fw40r45qd6460hs9bqw9jv9jm73013"))

(define rust-wasm-bindgen-test-shared-0.2.130
  (crate-source "wasm-bindgen-test-shared" "0.2.130"
                "062rj23gb9yv7x2vygfk2k1ajxxfar2qkch2flv340ms5776bcws"))

(define rust-wasm-compose-0.263.0
  (crate-source "wasm-compose" "0.263.0"
                "1d3msx93wjgfvxc8bp4jv1wnyghfjbdgr52g4m6r9xc9xbqg6v2m"))

(define rust-wasm-encoder-0.263.0
  (crate-source "wasm-encoder" "0.263.0"
                "07x8a7idawqyapjil86mnpf5rvrrn1zblgrc5nzalbm0mqk3m20b"))

(define rust-wasm-encoder-0.264.0
  (crate-source "wasm-encoder" "0.264.0"
                "1ba0vvaq1iq4apzrbi3j2lkyza1d69mmhrpp75bk3fzyh334hj2p"))

(define rust-wasm-metadata-0.263.0
  (crate-source "wasm-metadata" "0.263.0"
                "0kbpjq16q108rc1lg43d9bnf2bh6xw6pafnpfpkvw4r4yjbs55w9"))

(define rust-wasm-metadata-0.264.0
  (crate-source "wasm-metadata" "0.264.0"
                "1ws1557d76zkp0pzql46wclm7ismsmgsfs736mhh5yx02ryb6dbq"))

(define rust-wasmparser-0.263.0
  (crate-source "wasmparser" "0.263.0"
                "1jqg22xbcwcfcai4pq5v87d8rqhk8alb03l2vw33c5dfajha0psg"))

(define rust-wasmparser-0.264.0
  (crate-source "wasmparser" "0.264.0"
                "0912ng4vgnbp01i6yc0fhqlckplls671pisl736ihzvpkr87vxpy"))

(define rust-wasmprinter-0.263.0
  (crate-source "wasmprinter" "0.263.0"
                "09ha63w51i2w5qj6vshikrfg1hv5hxbh5qxslxk8i9l3qgnkl35l"))

(define rust-wasmtime-51.0.1
  (crate-source "wasmtime" "51.0.1"
                "1j8lamia36pn2yynzj50mgcidx06yy8ckwzasmkw0175pbvxgr2g"))

(define rust-wasmtime-environ-51.0.1
  (crate-source "wasmtime-environ" "51.0.1"
                "1y2552aklz1s0waka4zg8x4hxqa81ad9bivbkdprayyl1wg1a8g1"))

(define rust-wasmtime-internal-component-macro-51.0.1
  (crate-source "wasmtime-internal-component-macro" "51.0.1"
                "0ncwjahfziyrc182m7229v7802pfh1di5hnjh3f0c7x0mz5f2ygg"))

(define rust-wasmtime-internal-component-util-51.0.1
  (crate-source "wasmtime-internal-component-util" "51.0.1"
                "17nrcfqcl8zjm5jckya7abkb2p7cw4c874jlqlizavlph5zh1nsn"))

(define rust-wasmtime-internal-core-51.0.1
  (crate-source "wasmtime-internal-core" "51.0.1"
                "1z8y98r8qrhijyhm0pkyi0rqgh1lyy7fvx1ry3146hwac3c0kjq7"))

(define rust-wasmtime-internal-cranelift-51.0.1
  (crate-source "wasmtime-internal-cranelift" "51.0.1"
                "0k021yip86g3kajwdk2g6p18kcq5p5wkqaga4pnbmd7d2l6ik38m"))

(define rust-wasmtime-internal-fiber-51.0.1
  (crate-source "wasmtime-internal-fiber" "51.0.1"
                "0bzc483sls6vrqljkynxgf7dqqpd8n9mjcqspzqhr8n8q0x7ib59"))

(define rust-wasmtime-internal-jit-debug-51.0.1
  (crate-source "wasmtime-internal-jit-debug" "51.0.1"
                "0wrdj09j4xrlq2higbxfzh83w6xhklwfm3ic3m1jc1pzxygfalr1"))

(define rust-wasmtime-internal-jit-icache-coherence-51.0.1
  (crate-source "wasmtime-internal-jit-icache-coherence" "51.0.1"
                "01z08vnl9c7nvwwmnkh6axcscvrprgx9wks070mv4f70ais57d95"))

(define rust-wasmtime-internal-unwinder-51.0.1
  (crate-source "wasmtime-internal-unwinder" "51.0.1"
                "1y6xxcnq9g0wx4dyjl98zfh63s3c1q1chw6xwh7348xyspj74krg"))

(define rust-wasmtime-internal-versioned-export-macros-51.0.1
  (crate-source "wasmtime-internal-versioned-export-macros" "51.0.1"
                "0c50nynsr5jgk5ygbgjxgmqkrnrxcgkbsw8pksgww10ra1yj3whs"))

(define rust-wasmtime-internal-wit-bindgen-51.0.1
  (crate-source "wasmtime-internal-wit-bindgen" "51.0.1"
                "19xs97jc4aigp588vl1hmra1q8mb2i8mb832xqz5agd6q88sdndr"))

(define rust-wasmtime-wasi-51.0.1
  (crate-source "wasmtime-wasi" "51.0.1"
                "04ahawzxs2m4m686cf25bs3ds0jlqb4s0k6sk1wmq36mjlxrw2d5"))

(define rust-wasmtime-wasi-io-51.0.1
  (crate-source "wasmtime-wasi-io" "51.0.1"
                "133i8l1rblrljn00c7ppnkp92mflhbm271fmpcibydry25rwi2md"))

(define rust-wast-264.0.0
  (crate-source "wast" "264.0.0"
                "1x9f6mq6a0v92rki5p8z5icys99s3ga1w4f64mr0l5zb9z18x39r"))

(define rust-wast-35.0.2
  (crate-source "wast" "35.0.2"
                "0s2d43g326dw21bygpalzjnr1fi83lx4afimg1h5hilrnkql1w9f"))

(define rust-wat-1.264.0
  (crate-source "wat" "1.264.0"
                "14vgjlpqkrkgaha443ficl6k8kvlfyih8c9a59kxvx7mxlsnnfsh"))

(define rust-web-sys-0.3.107
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "web-sys" "0.3.107"
                "125b0y934gyfwjkd60wnqjf2irmx250dar6vwinhzv7mdxcpklfp"))

(define rust-webpki-roots-1.0.12
  (crate-source "webpki-roots" "1.0.12"
                "15qjddsxq07bvzb8456m3r5zazp71slqsb9ck4f73a0n3hqcjrbj"))

(define rust-which-4.4.2
  (crate-source "which" "4.4.2"
                "1ixzmx3svsv5hbdvd8vdhd3qwvf6ns8jdpif1wmwsy10k90j9fl7"))

(define rust-wide-0.7.33
  (crate-source "wide" "0.7.33"
                "00yd2sg83xvfrjjlwndyk49fjx8jlmlrz8byigndig32rf7dmr8c"))

(define rust-wiggle-51.0.1
  (crate-source "wiggle" "51.0.1"
                "1ybf7z85zszlng0bkayi6g8dfzyccg5r00bdn8g9kn3v0z5wip1n"))

(define rust-wiggle-generate-51.0.1
  (crate-source "wiggle-generate" "51.0.1"
                "1gpp8axcm3mcaim90qify5bb4c0jwz077bgsa58k62pg78xgwfxi"))

(define rust-wiggle-macro-51.0.1
  (crate-source "wiggle-macro" "51.0.1"
                "0g9g1gnq0hagkrahbvc2hkhnjmmcxjj1bl6g0qn43y6gbjvhn7xi"))

(define rust-winapi-0.3.9
  (crate-source "winapi" "0.3.9"
                "06gl025x418lchw1wxj64ycr7gha83m44cjr5sarhynd9xkrm0sw"))

(define rust-winapi-i686-pc-windows-gnu-0.4.0
  (crate-source "winapi-i686-pc-windows-gnu" "0.4.0"
                "1dmpa6mvcvzz16zg6d5vrfy4bxgg541wxrcip7cnshi06v38ffxc"))

(define rust-winapi-util-0.1.11
  (crate-source "winapi-util" "0.1.11"
                "08hdl7mkll7pz8whg869h58c1r9y7in0w0pk8fm24qc77k0b39y2"))

(define rust-winapi-x86-64-pc-windows-gnu-0.4.0
  (crate-source "winapi-x86_64-pc-windows-gnu" "0.4.0"
                "0gqq64czqb64kskjryj8isp62m2sgvx25yyj3kpc2myh85w24bki"))

(define rust-windows-aarch64-gnullvm-0.52.6
  (crate-source "windows_aarch64_gnullvm" "0.52.6"
                "1lrcq38cr2arvmz19v32qaggvj8bh1640mdm9c2fr877h0hn591j"))

(define rust-windows-aarch64-msvc-0.52.6
  (crate-source "windows_aarch64_msvc" "0.52.6"
                "0sfl0nysnz32yyfh773hpi49b1q700ah6y7sacmjbqjjn5xjmv09"))

(define rust-windows-i686-gnu-0.52.6
  (crate-source "windows_i686_gnu" "0.52.6"
                "02zspglbykh1jh9pi7gn8g1f97jh1rrccni9ivmrfbl0mgamm6wf"))

(define rust-windows-i686-gnullvm-0.52.6
  (crate-source "windows_i686_gnullvm" "0.52.6"
                "0rpdx1537mw6slcpqa0rm3qixmsb79nbhqy5fsm3q2q9ik9m5vhf"))

(define rust-windows-i686-msvc-0.52.6
  (crate-source "windows_i686_msvc" "0.52.6"
                "0rkcqmp4zzmfvrrrx01260q3xkpzi6fzi2x2pgdcdry50ny4h294"))

(define rust-windows-link-0.2.1
  (crate-source "windows-link" "0.2.1"
                "1rag186yfr3xx7piv5rg8b6im2dwcf8zldiflvb22xbzwli5507h"))

(define rust-windows-sys-0.52.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.52.0"
                "0gd3v4ji88490zgb6b5mq5zgbvwv7zx1ibn8v3x83rwcdbryaar8"))

(define rust-windows-sys-0.61.2
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.61.2"
                "1z7k3y9b6b5h52kid57lvmvm05362zv1v8w0gc7xyv5xphlp44xf"))

(define rust-windows-targets-0.52.6
  (crate-source "windows-targets" "0.52.6"
                "0wwrx625nwlfp7k93r2rra568gad1mwd888h1jwnl0vfg5r4ywlv"))

(define rust-windows-x86-64-gnu-0.52.6
  (crate-source "windows_x86_64_gnu" "0.52.6"
                "0y0sifqcb56a56mvn7xjgs8g43p33mfqkd8wj1yhrgxzma05qyhl"))

(define rust-windows-x86-64-gnullvm-0.52.6
  (crate-source "windows_x86_64_gnullvm" "0.52.6"
                "03gda7zjx1qh8k9nnlgb7m3w3s1xkysg55hkd1wjch8pqhyv5m94"))

(define rust-windows-x86-64-msvc-0.52.6
  (crate-source "windows_x86_64_msvc" "0.52.6"
                "1v7rb5cibyzx8vak29pdrk8nx9hycsjs4w0jgms08qk49jl6v7sq"))

(define rust-winnow-1.0.5
  (crate-source "winnow" "1.0.5"
                "1vvs4zmisyxxp1igpjpi87z26d6wl3q98shcvx68gazhklcr6fwc"))

(define rust-wit-bindgen-0.57.1
  (crate-source "wit-bindgen" "0.57.1"
                "0vjk2jb593ri9k1aq4iqs2si9mrw5q46wxnn78im7hm7hx799gqy"))

(define rust-wit-bindgen-0.64.0
  (crate-source "wit-bindgen" "0.64.0"
                "1qgq6aivbksbaqqgcr1v1fkrb2cqg8bqcgz7ba3snipldj49f5nj"))

(define rust-wit-bindgen-core-0.64.0
  (crate-source "wit-bindgen-core" "0.64.0"
                "1l9n78v5pid9j1797wzg3zm7bddrmhfkdpjxc45al53lhjv6fs1w"))

(define rust-wit-bindgen-rust-0.64.0
  (crate-source "wit-bindgen-rust" "0.64.0"
                "0dw0rqq3qwr8zy3z4cqw91c368lbgcyblxym447976g4rq9kycwl"))

(define rust-wit-bindgen-rust-macro-0.64.0
  (crate-source "wit-bindgen-rust-macro" "0.64.0"
                "1svkjmjxhqxsw2lbh7l5apqlbx8bpp7f767rsd06w98illkwbg0a"))

(define rust-wit-component-0.263.0
  (crate-source "wit-component" "0.263.0"
                "1xsvjhlp9x99a5p6z3341ra7nlc6z3gijmbii2vl5fak0ccbv2a1"))

(define rust-wit-component-0.264.0
  (crate-source "wit-component" "0.264.0"
                "1rqnmwdq1iih1jhxlpxg255nl0dv7hh21flpifnwj08l2sxkk1h9"))

(define rust-wit-parser-0.263.0
  (crate-source "wit-parser" "0.263.0"
                "1wqkg6rbklf0i3wlcvvv96945ck6l0ylzc8ak1kcnqa2vglnqkc7"))

(define rust-wit-parser-0.264.0
  (crate-source "wit-parser" "0.264.0"
                "0d73r5ayc17h75i8mpgz1clybpqqxsridvgg924x18isi88mwan6"))

(define rust-witx-0.9.1
  (crate-source "witx" "0.9.1"
                "0jzgmayh2jjbv70jzfka38g4bk4g1fj9d0m70qkxpkdbbixg4rp3"))

(define rust-writeable-0.6.4
  (crate-source "writeable" "0.6.4"
                "1p3r4s4wbf3dksfpj3xyrn7id5p0f7r74mj6qx6ngjfd6cm2vn1s"))

(define rust-yoke-0.8.4
  (crate-source "yoke" "0.8.4"
                "1cs06ci8h7pdhr3wzwrnslmc0cb9fhd571awsbdvf063yvyg6zj1"))

(define rust-yoke-derive-0.8.4
  (crate-source "yoke-derive" "0.8.4"
                "0wbdvvdv9birwxrr9ynxj0k7as0f0ci7ihhck34yi09nvgibv3pc"))

(define rust-zerocopy-0.8.66
  (crate-source "zerocopy" "0.8.66"
                "0apldxqs5yj8qq99ldlsb8cbfjix9f2n1bq8qb38rz0lxrmaia6b"))

(define rust-zerocopy-derive-0.8.66
  (crate-source "zerocopy-derive" "0.8.66"
                "152zqmh8f9dw9r8aifajs9q24i3pz4108ybj8p5wzcyfjqxwm6zq"))

(define rust-zerofrom-0.1.8
  (crate-source "zerofrom" "0.1.8"
                "0wjjdj7gdmd0iq91gzkxl7dlv0nhkk80l4bmdpzh3a1yh48mmh0f"))

(define rust-zerofrom-derive-0.1.8
  (crate-source "zerofrom-derive" "0.1.8"
                "0jhdy4p9c6ja3dynsdck14g2iilq8ai5ch6nsi455x67ys1lcnzp"))

(define rust-zeroize-1.9.2
  (crate-source "zeroize" "1.9.2"
                "1an5zxp4cnc9gz1zyygxylndsmvmkzagqjndlkma3aq5925gzk45"))

(define rust-zeroize-derive-1.5.0
  (crate-source "zeroize_derive" "1.5.0"
                "0a7kq8srk81pn23xqn7c9jw1jpnfy41ffn802x1zrqqgpdf6al1w"))

(define rust-zerotrie-0.2.5
  (crate-source "zerotrie" "0.2.5"
                "0gss16krjzk22m57dz5hkdjg99ibj6pa41qr68na7w1jpp1nk8jf"))

(define rust-zerovec-0.11.9
  (crate-source "zerovec" "0.11.9"
                "0h3amsfmvqx93grkpy576z5r7nwfxx9bvvd8gq66g8g9rycjg2pm"))

(define rust-zerovec-derive-0.11.7
  (crate-source "zerovec-derive" "0.11.7"
                "0ypr1gq2nvb4mvwawcgyknbn408dsjcy3qhsrllxjf3pykdksx63"))

(define rust-zip-9.9.0
  (crate-source "zip" "9.9.0"
                "1jd9na0nhshb21ks7ghdy78d28j8vg5a9yr38zgnii57qkg3gnq7"))

(define rust-zlib-rs-0.6.9
  (crate-source "zlib-rs" "0.6.9"
                "1b2885zgfabfsn9i8xs9fh9j3l18w85h6wfk6kfxjxnpjn4r2xma"))

(define rust-zmij-1.0.23
  (crate-source "zmij" "1.0.23"
                "06zwri21nnrl34rwinmvbciap8yk1mrl8qfg9pff7lgspc56sri9"))

(define-cargo-inputs
 lookup-cargo-inputs
 (rustledger =>
             (list rust-addr2line-0.26.1
                   rust-addr2line-0.27.1
                   rust-adler2-2.0.1
                   rust-agcli-0.19.0
                   rust-ahash-0.8.15
                   rust-aho-corasick-1.1.5
                   rust-aligned-vec-0.6.4
                   rust-alloca-0.4.0
                   rust-allocator-api2-0.2.22
                   rust-anes-0.1.6
                   rust-anstream-1.0.1
                   rust-anstyle-1.0.15
                   rust-anstyle-parse-1.0.1
                   rust-anstyle-query-1.1.5
                   rust-anstyle-wincon-3.0.11
                   rust-anyhow-1.0.105
                   rust-arbitrary-1.5.0
                   rust-archery-1.2.3
                   rust-arrayvec-0.7.9
                   rust-async-trait-0.1.92
                   rust-autocfg-1.5.1
                   rust-backtrace-0.3.77
                   rust-backtrace-ext-0.2.1
                   rust-base64-0.23.1
                   rust-bigdecimal-0.4.11
                   rust-bit-set-0.11.1
                   rust-bit-vec-0.10.2
                   rust-bitflags-1.3.2
                   rust-bitflags-2.13.2
                   rust-blake3-1.8.9
                   rust-block-buffer-0.10.4
                   rust-block-buffer-0.12.1
                   rust-borsh-1.8.1
                   rust-borsh-derive-1.8.1
                   rust-bstr-1.14.0
                   rust-bumpalo-3.20.4
                   rust-bytecheck-0.8.3
                   rust-bytecheck-derive-0.8.3
                   rust-bytemuck-1.25.2
                   rust-bytes-1.12.2
                   rust-cast-0.3.0
                   rust-cc-1.13.0
                   rust-cfg-if-1.0.5
                   rust-cfg-aliases-0.2.2
                   rust-chacha20-0.10.2
                   rust-ciborium-0.2.2
                   rust-ciborium-io-0.2.2
                   rust-ciborium-ll-0.2.2
                   rust-clap-4.6.10
                   rust-clap-builder-4.6.10
                   rust-clap-complete-4.6.12
                   rust-clap-complete-nushell-4.6.3
                   rust-clap-derive-4.6.9
                   rust-clap-lex-1.1.2
                   rust-clipboard-win-5.5.0
                   rust-cobs-0.3.0
                   rust-colorchoice-1.0.6
                   rust-console-0.16.7
                   rust-console-error-panic-hook-0.1.7
                   rust-const-oid-0.10.3
                   rust-constant-time-eq-0.6.2
                   rust-cookie-0.18.3
                   rust-cookie-store-0.22.1
                   rust-core-detect-1.0.0
                   rust-countme-3.0.1
                   rust-cpp-demangle-0.4.5
                   rust-cpp-demangle-0.5.1
                   rust-cpufeatures-0.2.17
                   rust-cpufeatures-0.3.1
                   rust-cranelift-assembler-x64-0.138.1
                   rust-cranelift-assembler-x64-meta-0.138.1
                   rust-cranelift-bforest-0.138.1
                   rust-cranelift-bitset-0.138.1
                   rust-cranelift-codegen-0.138.1
                   rust-cranelift-codegen-meta-0.138.1
                   rust-cranelift-codegen-shared-0.138.1
                   rust-cranelift-control-0.138.1
                   rust-cranelift-entity-0.138.1
                   rust-cranelift-frontend-0.138.1
                   rust-cranelift-isle-0.138.1
                   rust-cranelift-native-0.138.1
                   rust-cranelift-srcgen-0.138.1
                   rust-crc32fast-1.5.6
                   rust-criterion-0.8.2
                   rust-criterion-plot-0.8.2
                   rust-crossbeam-channel-0.5.17
                   rust-crossbeam-deque-0.8.8
                   rust-crossbeam-epoch-0.9.21
                   rust-crossbeam-utils-0.8.23
                   rust-crunchy-0.2.4
                   rust-crypto-common-0.1.7
                   rust-crypto-common-0.2.2
                   rust-csv-1.4.0
                   rust-csv-core-0.1.13
                   rust-debugid-0.8.0
                   rust-deranged-0.5.9
                   rust-dhat-0.3.3
                   rust-digest-0.10.7
                   rust-digest-0.11.3
                   rust-dirs-7.0.0
                   rust-dirs-sys-0.5.0
                   rust-displaydoc-0.2.7
                   rust-document-features-0.2.12
                   rust-dyn-clone-1.0.20
                   rust-edit-0.1.5
                   rust-either-1.19.0
                   rust-embedded-io-0.4.0
                   rust-embedded-io-0.6.1
                   rust-encode-unicode-1.0.0
                   rust-encoding-rs-0.8.44
                   rust-endian-type-0.2.0
                   rust-equator-0.4.2
                   rust-equator-macro-0.4.2
                   rust-equivalent-1.0.3
                   rust-errno-0.3.15
                   rust-error-code-3.4.0
                   rust-fastrand-2.5.0
                   rust-find-msvc-tools-0.1.17
                   rust-findshlibs-0.10.2
                   rust-fixedbitset-0.4.2
                   rust-flate2-1.1.11
                   rust-fluent-uri-0.1.4
                   rust-fnv-1.0.7
                   rust-foldhash-0.2.0
                   rust-form-urlencoded-1.2.3
                   rust-format-num-pattern-0.9.7
                   rust-futures-0.3.34
                   rust-futures-channel-0.3.34
                   rust-futures-core-0.3.34
                   rust-futures-io-0.3.34
                   rust-futures-sink-0.3.34
                   rust-futures-task-0.3.34
                   rust-futures-util-0.3.34
                   rust-fxprof-processed-profile-0.8.1
                   rust-generic-array-0.14.7
                   rust-getrandom-0.2.17
                   rust-getrandom-0.3.4
                   rust-getrandom-0.4.3
                   rust-gimli-0.33.0
                   rust-gimli-0.34.0
                   rust-glob-0.3.4
                   rust-half-2.7.1
                   rust-hashbrown-0.14.5
                   rust-hashbrown-0.16.1
                   rust-hashbrown-0.17.2
                   rust-heck-0.5.0
                   rust-hermit-abi-0.5.3
                   rust-home-0.5.12
                   rust-http-1.6.0
                   rust-httparse-1.10.1
                   rust-hybrid-array-0.4.15
                   rust-icu-collections-2.4.0
                   rust-icu-locale-core-2.4.0
                   rust-icu-locale-fallback-2.4.0
                   rust-icu-locale-fallback-data-2.4.0
                   rust-icu-normalizer-2.4.0
                   rust-icu-normalizer-data-2.4.0
                   rust-icu-properties-2.4.0
                   rust-icu-properties-data-2.4.0
                   rust-icu-provider-2.4.0
                   rust-icu-segmenter-2.4.0
                   rust-icu-segmenter-data-2.4.0
                   rust-id-arena-2.3.0
                   rust-idna-1.1.0
                   rust-idna-adapter-1.2.2
                   rust-imbl-7.0.2
                   rust-imbl-sized-chunks-0.2.0
                   rust-indexmap-2.14.2
                   rust-inferno-0.11.21
                   rust-insta-1.49.0
                   rust-is-terminal-0.4.17
                   rust-is-ci-1.2.0
                   rust-is-terminal-polyfill-1.70.2
                   rust-itertools-0.13.0
                   rust-itertools-0.14.0
                   rust-itoa-1.0.19
                   rust-ittapi-0.4.0
                   rust-ittapi-sys-0.4.0
                   rust-jiff-1.1.0
                   rust-jiff-core-1.1.0
                   rust-jiff-static-1.1.0
                   rust-jiff-tzdb-1.0.0
                   rust-jiff-tzdb-platform-1.0.0
                   rust-js-sys-0.3.107
                   rust-lazy-static-1.5.1
                   rust-leb128-0.2.7
                   rust-leb128fmt-0.1.0
                   rust-libc-0.2.191
                   rust-libm-0.2.16
                   rust-libmimalloc-sys-0.1.49
                   rust-libredox-0.1.25
                   rust-linux-raw-sys-0.4.15
                   rust-linux-raw-sys-0.12.1
                   rust-litemap-0.8.3
                   rust-litrs-1.1.0
                   rust-lock-api-0.4.14
                   rust-lock-api-0.5.0
                   rust-log-0.4.35
                   rust-logos-0.16.1
                   rust-logos-codegen-0.16.1
                   rust-logos-derive-0.16.1
                   rust-lsp-server-0.10.0
                   rust-lsp-types-0.97.0
                   rust-mach2-0.6.0
                   rust-macro-string-0.3.0
                   rust-matchers-0.2.0
                   rust-memchr-2.8.3
                   rust-memfd-0.6.6
                   rust-memmap2-0.9.12
                   rust-memoffset-0.9.1
                   rust-miette-7.6.0
                   rust-miette-derive-7.6.0
                   rust-mimalloc-0.1.52
                   rust-minicov-0.3.8
                   rust-miniz-oxide-0.9.1
                   rust-mintex-0.1.4
                   rust-mio-1.2.5
                   rust-multiversion-no-op-1.0.0
                   rust-munge-0.4.7
                   rust-munge-macro-0.4.7
                   rust-nibble-vec-0.1.0
                   rust-nix-0.26.4
                   rust-nix-0.31.4
                   rust-nix-0.32.0
                   rust-nu-ansi-term-0.50.3
                   rust-num-bigint-0.4.8
                   rust-num-conv-0.2.2
                   rust-num-format-0.4.4
                   rust-num-integer-0.1.47
                   rust-num-traits-0.2.19
                   rust-num-enum-0.7.6
                   rust-num-enum-derive-0.7.6
                   rust-object-0.40.0
                   rust-once-cell-1.21.4
                   rust-once-cell-polyfill-1.70.2
                   rust-oorandom-11.1.5
                   rust-option-ext-0.2.0
                   rust-owo-colors-4.4.2
                   rust-page-size-0.6.0
                   rust-parking-lot-0.12.5
                   rust-parking-lot-0.13.0
                   rust-parking-lot-core-0.9.12
                   rust-parking-lot-core-0.10.0
                   rust-percent-encoding-2.3.2
                   rust-petgraph-0.6.5
                   rust-pin-project-lite-0.2.19
                   rust-plotters-0.3.7
                   rust-plotters-backend-0.3.7
                   rust-plotters-svg-0.3.7
                   rust-portable-atomic-1.15.0
                   rust-portable-atomic-util-0.2.8
                   rust-postcard-1.2.0
                   rust-potential-utf-0.1.6
                   rust-powerfmt-0.2.1
                   rust-pprof-0.15.0
                   rust-ppv-lite86-0.2.21
                   rust-prettyplease-0.3.0
                   rust-proc-macro-crate-3.5.0
                   rust-proc-macro2-1.0.107
                   rust-proptest-1.12.0
                   rust-ptr-meta-0.3.2
                   rust-ptr-meta-derive-0.3.2
                   rust-pulley-interpreter-51.0.1
                   rust-pulley-macros-51.0.1
                   rust-pure-rust-locales-0.8.2
                   rust-quick-error-1.2.3
                   rust-quick-xml-0.26.0
                   rust-quote-1.0.47
                   rust-r-efi-5.3.0
                   rust-r-efi-6.0.0
                   rust-radix-trie-0.3.1
                   rust-rancor-0.1.3
                   rust-rand-0.8.8
                   rust-rand-0.9.5
                   rust-rand-0.10.4
                   rust-rand-chacha-0.3.1
                   rust-rand-chacha-0.9.0
                   rust-rand-core-0.6.4
                   rust-rand-core-0.9.5
                   rust-rand-core-0.10.1
                   rust-rand-xorshift-0.5.0
                   rust-rand-xoshiro-0.7.0
                   rust-rayon-1.12.0
                   rust-rayon-core-1.13.0
                   rust-redox-syscall-0.5.18
                   rust-redox-syscall-0.9.5
                   rust-redox-users-0.5.3
                   rust-ref-cast-1.0.27
                   rust-ref-cast-impl-1.0.27
                   rust-regalloc2-0.15.4
                   rust-regex-1.13.2
                   rust-regex-automata-0.4.19
                   rust-regex-syntax-0.8.12
                   rust-rend-0.5.4
                   rust-rgb-0.8.53
                   rust-ring-0.17.14
                   rust-rkyv-0.8.18
                   rust-rkyv-derive-0.8.18
                   rust-rmp-0.8.15
                   rust-rmp-serde-1.3.1
                   rust-ropey-1.6.1
                   rust-rowan-0.17.0
                   rust-rust-decimal-1.43.0
                   rust-rust-decimal-macros-1.40.0
                   rust-rustc-demangle-0.1.28
                   rust-rustc-hash-1.1.0
                   rust-rustc-hash-2.1.4
                   rust-rustix-0.38.44
                   rust-rustix-1.1.6
                   rust-rustix-linux-procfs-0.1.1
                   rust-rustls-0.23.48
                   rust-rustls-pki-types-1.16.0
                   rust-rustls-webpki-0.103.17
                   rust-rustversion-1.0.23
                   rust-rusty-fork-0.3.1
                   rust-rustyline-19.0.0
                   rust-rustyline-derive-0.13.0
                   rust-ryu-1.0.23
                   rust-safe-arch-0.7.4
                   rust-same-file-1.0.6
                   rust-schemars-1.2.3
                   rust-schemars-derive-1.2.3
                   rust-scopeguard-1.2.0
                   rust-semver-1.0.28
                   rust-serde-1.0.229
                   rust-serde-wasm-bindgen-0.6.5
                   rust-serde-core-1.0.229
                   rust-serde-derive-1.0.229
                   rust-serde-derive-internals-0.30.0
                   rust-serde-json-1.0.154
                   rust-serde-repr-0.1.21
                   rust-serde-spanned-1.1.3
                   rust-sha2-0.10.9
                   rust-sha2-0.11.3
                   rust-sharded-slab-0.1.7
                   rust-shell-words-1.1.1
                   rust-shlex-2.0.1
                   rust-signal-hook-registry-1.4.9
                   rust-simd-adler32-0.3.10
                   rust-simdutf8-0.1.5
                   rust-similar-2.7.0
                   rust-similar-3.2.1
                   rust-slab-0.4.12
                   rust-smallvec-1.16.6
                   rust-socket2-0.6.5
                   rust-spin-0.10.1
                   rust-stable-deref-trait-1.2.1
                   rust-str-indices-0.4.4
                   rust-str-stack-0.1.1
                   rust-strsim-0.11.1
                   rust-subtle-2.6.1
                   rust-supports-color-3.0.2
                   rust-supports-hyperlinks-3.2.0
                   rust-supports-unicode-3.0.0
                   rust-symbolic-common-12.18.3
                   rust-symbolic-demangle-12.18.3
                   rust-syn-2.0.119
                   rust-syn-3.0.10
                   rust-synstructure-0.14.0
                   rust-target-lexicon-0.13.6
                   rust-tempfile-3.27.0
                   rust-termcolor-1.4.1
                   rust-terminal-size-0.4.4
                   rust-text-size-1.1.1
                   rust-textwrap-0.16.4
                   rust-thiserror-1.0.69
                   rust-thiserror-2.0.21
                   rust-thiserror-impl-1.0.69
                   rust-thiserror-impl-2.0.21
                   rust-thousands-0.2.0
                   rust-thread-local-1.1.10
                   rust-time-0.3.55
                   rust-time-core-0.1.9
                   rust-time-macros-0.2.32
                   rust-tinystr-0.8.5
                   rust-tinytemplate-1.2.1
                   rust-tinyvec-1.13.3
                   rust-tokio-1.54.1
                   rust-tokio-macros-2.7.2
                   rust-toml-1.2.3+spec-1.1.0
                   rust-toml-datetime-1.1.3+spec-1.1.0
                   rust-toml-edit-0.25.21+spec-1.1.0
                   rust-toml-parser-1.1.7+spec-1.1.0
                   rust-toml-writer-1.2.0+spec-1.1.0
                   rust-tracing-0.1.44
                   rust-tracing-attributes-0.1.31
                   rust-tracing-core-0.1.36
                   rust-tracing-log-0.2.0
                   rust-tracing-subscriber-0.3.23
                   rust-ts-rs-12.0.1
                   rust-ts-rs-macros-12.0.1
                   rust-typed-path-0.13.0
                   rust-typenum-1.20.1
                   rust-unarray-0.1.4
                   rust-unicode-ident-1.0.27
                   rust-unicode-normalization-0.1.26
                   rust-unicode-segmentation-1.13.3
                   rust-unicode-width-0.1.14
                   rust-unicode-width-0.2.3
                   rust-untrusted-0.9.0
                   rust-ureq-3.5.2
                   rust-ureq-proto-0.7.2
                   rust-url-2.5.9
                   rust-utf8-zero-0.8.1
                   rust-utf8-iter-1.1.0
                   rust-utf8parse-0.2.2
                   rust-utf-types-1.0.0
                   rust-uuid-1.29.3
                   rust-valuable-0.1.1
                   rust-version-check-0.9.5
                   rust-wait-timeout-0.2.1
                   rust-walkdir-2.5.1
                   rust-wasi-0.11.1+wasi-snapshot-preview1
                   rust-wasip2-1.0.4+wasi-0.2.12
                   rust-wasm-bindgen-0.2.130
                   rust-wasm-bindgen-futures-0.4.80
                   rust-wasm-bindgen-macro-0.2.130
                   rust-wasm-bindgen-macro-support-0.2.130
                   rust-wasm-bindgen-shared-0.2.130
                   rust-wasm-bindgen-test-0.3.80
                   rust-wasm-bindgen-test-macro-0.3.80
                   rust-wasm-bindgen-test-shared-0.2.130
                   rust-wasm-compose-0.263.0
                   rust-wasm-encoder-0.263.0
                   rust-wasm-encoder-0.264.0
                   rust-wasm-metadata-0.263.0
                   rust-wasm-metadata-0.264.0
                   rust-wasmparser-0.263.0
                   rust-wasmparser-0.264.0
                   rust-wasmprinter-0.263.0
                   rust-wasmtime-51.0.1
                   rust-wasmtime-environ-51.0.1
                   rust-wasmtime-internal-component-macro-51.0.1
                   rust-wasmtime-internal-component-util-51.0.1
                   rust-wasmtime-internal-core-51.0.1
                   rust-wasmtime-internal-cranelift-51.0.1
                   rust-wasmtime-internal-fiber-51.0.1
                   rust-wasmtime-internal-jit-debug-51.0.1
                   rust-wasmtime-internal-jit-icache-coherence-51.0.1
                   rust-wasmtime-internal-unwinder-51.0.1
                   rust-wasmtime-internal-versioned-export-macros-51.0.1
                   rust-wasmtime-internal-wit-bindgen-51.0.1
                   rust-wasmtime-wasi-51.0.1
                   rust-wasmtime-wasi-io-51.0.1
                   rust-wast-35.0.2
                   rust-wast-264.0.0
                   rust-wat-1.264.0
                   rust-web-sys-0.3.107
                   rust-webpki-roots-1.0.12
                   rust-which-4.4.2
                   rust-wide-0.7.33
                   rust-wiggle-51.0.1
                   rust-wiggle-generate-51.0.1
                   rust-wiggle-macro-51.0.1
                   rust-winapi-0.3.9
                   rust-winapi-i686-pc-windows-gnu-0.4.0
                   rust-winapi-util-0.1.11
                   rust-winapi-x86-64-pc-windows-gnu-0.4.0
                   rust-windows-link-0.2.1
                   rust-windows-sys-0.52.0
                   rust-windows-sys-0.61.2
                   rust-windows-targets-0.52.6
                   rust-windows-aarch64-gnullvm-0.52.6
                   rust-windows-aarch64-msvc-0.52.6
                   rust-windows-i686-gnu-0.52.6
                   rust-windows-i686-gnullvm-0.52.6
                   rust-windows-i686-msvc-0.52.6
                   rust-windows-x86-64-gnu-0.52.6
                   rust-windows-x86-64-gnullvm-0.52.6
                   rust-windows-x86-64-msvc-0.52.6
                   rust-winnow-1.0.5
                   rust-wit-bindgen-0.57.1
                   rust-wit-bindgen-0.64.0
                   rust-wit-bindgen-core-0.64.0
                   rust-wit-bindgen-rust-0.64.0
                   rust-wit-bindgen-rust-macro-0.64.0
                   rust-wit-component-0.263.0
                   rust-wit-component-0.264.0
                   rust-wit-parser-0.263.0
                   rust-wit-parser-0.264.0
                   rust-witx-0.9.1
                   rust-writeable-0.6.4
                   rust-yoke-0.8.4
                   rust-yoke-derive-0.8.4
                   rust-zerocopy-0.8.66
                   rust-zerocopy-derive-0.8.66
                   rust-zerofrom-0.1.8
                   rust-zerofrom-derive-0.1.8
                   rust-zeroize-1.9.2
                   rust-zeroize-derive-1.5.0
                   rust-zerotrie-0.2.5
                   rust-zerovec-0.11.9
                   rust-zerovec-derive-0.11.7
                   rust-zip-9.9.0
                   rust-zlib-rs-0.6.9
                   rust-zmij-1.0.23)))
