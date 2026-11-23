\ This let's us run the game on an actual Spectrum Next game in vForth-next
\ Copyright (c) 2024 Rob Probin
\ Written 26 December 2024 by Rob Probin
\ GPLv3 license

NEEDS LAYER2
NEEDS LAYER12
needs .border
needs .at
needs .paper
needs .ink

MARKER CAVES_BASE

0 0 5 BGR constant KRED
0 5 0 BGR constant KGRN
2 0 0 BGR constant KBLU
2 5 5 BGR constant KWHT






: clear_screen
    CLS
;

: setup_env
    \ 28MHz
    \ 3 SPEED!
    \ https://remysharp.com/til/spectrum/next-layer-resolutions
    LAYER2 large  7 .border 0 .ink KWHT .paper CLS
    10 22 .at KRED .ink ." Hello"
;

: close_down 
    LAYER12
;

: ~key key ;

: ~key? key? ;

\ could be shared
0 value flash

: _interframe
;

: make_picture
    depth_check
    _render_all
    _interframe
;

: test
    setup_env
    key
    close_down
;
