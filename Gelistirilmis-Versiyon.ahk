; makro_hy_x6.ahk -- AutoHotkey v2
#Requires AutoHotkey v2.0
#SingleInstance Force

; ==========================================================
; Ayarlar
; ==========================================================
enabled := true
tooltipDuration := 1200

; ==========================================================
; Yardımcı Fonksiyonlar
; ==========================================================

ShowTempTip(text, ms := tooltipDuration) {
    ToolTip(text)
    SetTimer(() => ToolTip(), -ms)
}

NotifyStartup() {
    ShowTempTip("Mouse Kısayolları devrede")
}

WarnIfAdminMismatch() {
    if WinActive("ahk_exe devenv.exe") && !A_IsAdmin {
        ShowTempTip("Visual Studio yönetici modunda. AutoHotkey'i de yönetici olarak çalıştır.", 2500)
    }
}

CopySelection() {
    ; Ctrl+C gönder
    Send("^c")

    ; Bazı uygulamaların panoyu doldurması zaman alabilir.
    Sleep(100)

    ShowTempTip("İçerik kopyalandı")
    return true
}

PasteClipboard() {
    ; Herhangi bir clipboard formatı var mı?
    hasClipboard :=
        DllCall("IsClipboardFormatAvailable", "UInt", 1)   ; CF_TEXT
     || DllCall("IsClipboardFormatAvailable", "UInt", 13)  ; CF_UNICODETEXT
     || DllCall("IsClipboardFormatAvailable", "UInt", 2)   ; CF_BITMAP
     || DllCall("IsClipboardFormatAvailable", "UInt", 8)   ; CF_DIB
     || DllCall("IsClipboardFormatAvailable", "UInt", 15)  ; CF_HDROP (Dosya)
     || DllCall("IsClipboardFormatAvailable", "UInt", 49301) ; PNG (çoğu uygulama)

    if !hasClipboard {
        ShowTempTip("Yapıştırılacak içerik bulunmuyor")
        return false
    }

    Send("^v")
    ShowTempTip("İçerik yapıştırıldı")
    return true
}

; ==========================================================
; Başlangıç
; ==========================================================

NotifyStartup()

; ==========================================================
; F8 = Aktif / Pasif
; ==========================================================

F8::{

    global enabled

    enabled := !enabled

    if enabled
        ShowTempTip("Mouse Kısayolları: DEVREDE")
    else
        ShowTempTip("Mouse Kısayolları: DEVRE DIŞI")
}

; ==========================================================
; Visual Studio
; ==========================================================

#HotIf enabled && WinActive("ahk_exe devenv.exe")

XButton1::{
    WarnIfAdminMismatch()
    Send("{F5}")
}

XButton2::{
    CopySelection()
}

q::{
    PasteClipboard()
}

#HotIf

; ==========================================================
; VS Code
; ==========================================================

#HotIf enabled && WinActive("ahk_exe code.exe")

XButton2::{
    CopySelection()
}

XButton1::{
    PasteClipboard()
}

#HotIf

; ==========================================================
; Chrome / Edge / Firefox / Brave
; ==========================================================

#HotIf enabled && (
    WinActive("ahk_exe chrome.exe")
 || WinActive("ahk_exe msedge.exe")
 || WinActive("ahk_exe firefox.exe")
 || WinActive("ahk_exe brave.exe")
)

XButton2::{
    CopySelection()
}

XButton1::{
    PasteClipboard()
}

#HotIf

; ==========================================================
; Genel Kullanım
; ==========================================================

#HotIf enabled

; ÜST TUŞ (XButton2) = Kopyala
XButton2::{
    CopySelection()
}

; ALT TUŞ (XButton1) = Yapıştır
XButton1::{
    PasteClipboard()
}

#HotIf