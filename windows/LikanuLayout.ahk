; Likanu Custom Keyboard Layout
; Press Ctrl+Shift+L to toggle on/off
; System tray icon shows current state

#NoEnv
#SingleInstance Force
SetTitleMatchMode 2
SendMode Input

; Toggle state
global LayoutEnabled := true

; System tray menu
Menu, Tray, NoStandard
Menu, Tray, Add, Toggle Layout (Ctrl+Shift+L), ToggleLayout
Menu, Tray, Add
Menu, Tray, Add, Exit, ExitScript
Menu, Tray, Default, Toggle Layout (Ctrl+Shift+L)
Menu, Tray, Click, 1
UpdateTrayIcon()

; Toggle hotkey (Ctrl+Shift+L)
^+l::
ToggleLayout:
    LayoutEnabled := !LayoutEnabled
    UpdateTrayIcon()
    if (LayoutEnabled) {
        TrayTip, Likanu Layout, Layout Enabled, 1, 1
    } else {
        TrayTip, Likanu Layout, Layout Disabled (normal QWERTY), 1, 1
    }
return

UpdateTrayIcon() {
    if (LayoutEnabled) {
        Menu, Tray, Tip, Likanu Layout (ENABLED)
        Menu, Tray, Icon, Shell32.dll, 16 ; Green checkmark
    } else {
        Menu, Tray, Tip, Likanu Layout (DISABLED)
        Menu, Tray, Icon, Shell32.dll, 77 ; Gray circle
    }
}

ExitScript:
ExitApp

; === Letter mappings ===
#If LayoutEnabled

f::Send ¯
a::Send o
p::Send ʜ
t::Send ʌ
k::Send x
w::Send ɕ
l::Send ʋ
j::Send ɂ
m::Send ɞ
n::Send ƨ
s::Send ɤ
h::Send ɵ
c::Send ɛ
i::Send ı
e::Send ȷ
u::Send ſ
o::Send ʃ

; Unmapped letters (suppress)
q::return
r::return
y::return
d::return
g::return
z::return
x::return
v::return
b::return

; Punctuation
+'"'::Send ｢
+{::Send ‹
+}::Send ›
,::Send ､
.::Send :
+`;::Send –
+/::Send ≈
+1::Send ʭ

; Shift + vowels
+a::Send ¯
+i::Send ¯ı
+e::Send ¯ȷ
+u::Send ¯ſ
+o::Send ¯ʃ

#If

; Keep important shortcuts working regardless
^a::Send ^a
^c::Send ^c
^v::Send ^v
^x::Send ^x
^z::Send ^z
^s::Send ^s
^f::Send ^f
^p::Send ^p
^n::Send ^n
^o::Send ^o
^w::Send ^w
^t::Send ^t
^q::Send ^q
