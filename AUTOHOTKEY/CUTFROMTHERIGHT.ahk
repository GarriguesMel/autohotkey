#Requires AutoHotkey v2.0

; ==========================================
; Script : Supprime tout le texte à droite du curseur
; Combo : Alt + S (Ctrl + Shift + End puis Suppr)
; Compatible : Windows 10 / 11 — tous champs texte classiques
; ==========================================

!s:: {
    ; Étape 1 : Sélectionner tout à droite du curseur
    Send("^+{End}")

    ; Étape 2 : Supprimer la sélection
    Send("{Delete}")
}