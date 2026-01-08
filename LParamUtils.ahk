#Requires AutoHotkey v2.0.0+
;==============================================================
; LParamUtils — Extracts and builds X/Y coordinates from LPARAM values
;
; GitHub: https://github.com/SevenKeyboard/lparam-utils
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_LParamUtils
{
    static _ := this._init()
    static _init()    {
        global
        LPARAMUTILS_VERSION := "1.0.1"
    }
}
GET_X_LPARAM(lParam)    => (lParam<<48>>48)
GET_Y_LPARAM(lParam)    => (lParam<<32>>48)
MAKELPARAM(l, h)        => (lp:=(l&0xFFFF)|((h&0xFFFF)<<16), A_PtrSize==8?lp:lp<<32>>32)