#Requires AutoHotkey v1.1.0+
;==============================================================
; LParamUtils — Extracts and builds X/Y coordinates from LPARAM values
;
; GitHub: https://github.com/SevenKeyboard/lparam-utils
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_LParamUtils
{
    static _ := VersionManager_LParamUtils._init()
    _init()    {
        global
        LPARAMUTILS_VERSION := "1.0.1"
    }
}
GET_X_LPARAM(lParam)    {
    return (lParam<<48>>48)
}
GET_Y_LPARAM(lParam)    {
    return (lParam<<32>>48)
}
MAKELPARAM(l, h)    {
    varSetCapacity(var,32,0), numput(h,numPut(l,&var,0,"Short"),"Short")
    return numGet(&var,"Ptr")
}