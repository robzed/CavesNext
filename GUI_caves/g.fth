rp@ 40 + value rp0
\ ." Default stack = " rp0 . cr

true value DBG-trigger

: DBG-ALWAYS
  begin
    cr ." DBG:" .s ." [Q]uit [G]o [0123]Dump .[s] [?]help"
    key dup [char] q = if drop QUIT then
        dup [char] 0 = if 1 pick 16 dump then
        dup [char] 1 = if 2 pick 16 dump then
        dup [char] 2 = if 3 pick 16 dump then
        dup [char] 3 = if 4 pick 16 dump then
        dup [char] s = if .s then
    ( --- ) [char] g =
  until cr
;

: DBG DBG-trigger if DBG-ALWAYS then ;
: DBG-ON true to DBG-trigger ;
: DBG-OFF false to DBG-trigger ! ;
: .DBG ( caddr len -- ) 
  DBG-trigger if 
    type DBG-ALWAYS
  else
    2drop
  then
; 

include pForth_GUI_loader.fth

depth if 
  ." ============ WARNING Stack not empty =========" cr .s 
  bye
then

run


