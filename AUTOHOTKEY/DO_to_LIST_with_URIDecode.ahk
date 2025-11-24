#Requires AutoHotkey v2.0

; ==========================================
; Script : Convertit .do encodé (%3F...) en _list
; Combo : AltGr + L
; ==========================================

<^>!l:: {
    ; Étape 1 : Copier la sélection
    Send("^c")
    Sleep(200)

    texte := A_Clipboard
    if !texte
        return

    ; Étape 2 : Décoder les caractères encodés en URL (comme %3F → ?)
    texte := UriDecode(texte)

    ; Étape 3 : Remplacer .do ou .do?... par _list
    texte := RegExReplace(texte, "\.do(\?.*)?$", "_list")

    ; Étape 4 : Coller le texte modifié
    A_Clipboard := texte
    Sleep(100)
    Send("^v")
}

; ==========================================
; Fonction : UriDecode (décodage des %xx)
; ==========================================
UriDecode(str) {
    Loop {
        if !RegExMatch(str, "i)(%[0-9A-F]{2})", &m)
            break
        hex := SubStr(m[1], 2)
        str := StrReplace(str, m[1], Chr("0x" . hex))
    }
    return str
}
