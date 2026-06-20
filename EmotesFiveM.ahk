#NoEnv
#SingleInstance Force
SetBatchLines, -1
SetWorkingDir %A_ScriptDir%
SendMode Input
FileEncoding, UTF-8

; ==============================================================================
; DÉMARRAGE EN TANT QU'ADMINISTRATEUR (UAC AUTOMATIQUE)
; ==============================================================================
; Indispensable pour pouvoir simuler des touches dans FiveM/GTA5 s'ils sont lancés en admin
if not A_IsAdmin
{
    Run *RunAs "%A_ScriptFullPath%"
    ExitApp
}

; ==============================================================================
; CONFIGURATION
; ==============================================================================
; Utilisation systématique de chemins absolus pour éviter les conflits de répertoire de travail
CacheFile := A_ScriptDir . "\emotes_cache.csv"
IniFile := A_ScriptDir . "\settings.ini"

; Déclaration des variables globales
global LastW := 600
global LastH := 520
global EmotesArray := {}
global EmoteCount := 0
global SelectedCategory := "Toutes"
global Favorites := {}
global TargetMode := "Auto"
global TargetCustom := ""
global ChatKey := "t"
global ChatDelay := 100
global KeyDelay := 10
global KeyDuration := 10

; ==============================================================================
; INITIALISATION & CHARGEMENT DES PARAMÈTRES
; ==============================================================================
; Détection automatique des écrans pour le premier lancement
SysGet, MonitorCount, MonitorCount
if (MonitorCount > 1) {
    SysGet, Mon2, Monitor, 2
    DefaultX := Mon2Left + 50
    DefaultY := Mon2Top + 100
} else {
    DefaultX := 50
    DefaultY := 100
}

; Lecture des paramètres de la fenêtre
IniRead, GuiX, %IniFile%, Window, X, %DefaultX%
IniRead, GuiY, %IniFile%, Window, Y, %DefaultY%
IniRead, GuiW, %IniFile%, Window, W, 600
IniRead, GuiH, %IniFile%, Window, H, 520
IniRead, AlwaysOnTop, %IniFile%, Window, AlwaysOnTop, 1

; Lecture des paramètres de ciblage et de frappe
IniRead, TargetMode, %IniFile%, Target, Mode, Auto
IniRead, TargetCustom, %IniFile%, Target, Custom, % ""
IniRead, ChatKey, %IniFile%, Target, ChatKey, t
IniRead, ChatDelay, %IniFile%, Target, ChatDelay, 100
IniRead, KeyDelay, %IniFile%, Target, KeyDelay, 10
IniRead, KeyDuration, %IniFile%, Target, KeyDuration, 10

; Chargement de la liste des favoris depuis le fichier INI (ASCII uniquement)
IniRead, FavsString, %IniFile%, Favorites, List, % ""
Loop, parse, FavsString, |
{
    if (A_LoopField != "") {
        Favorites[A_LoopField] := 1
    }
}

; S'assurer que le fichier cache local existe
if (!FileExist(CacheFile)) {
    FileAppend, , %CacheFile%, UTF-8
}

; ==============================================================================
; CRÉATION DE L'INTERFACE (GUI)
; ==============================================================================
Gui, +Resize +MinSize500x300
if (AlwaysOnTop) {
    Gui, +AlwaysOnTop
}

; Style sombre moderne (Dark Mode)
Gui, Color, 18181A, 242426
Gui, Font, s10 cE2E2E5, Segoe UI

; Barre de recherche
Gui, Add, Edit, x10 y12 w290 h26 vSearchInput gFilterList cE2E2E5 Background333336 +Left -Multi HWNDhSearch

; Case à cocher "Toujours au-dessus"
Gui, Font, s9
Gui, Add, CheckBox, x310 y15 vAlwaysOnTopCheck gToggleAlwaysOnTop Checked%AlwaysOnTop% cE2E2E5, Toujours devant

; Volet de gauche : Catégories (TreeView)
Gui, Font, s9 cE2E2E5
Gui, Add, TreeView, x10 y48 w160 h400 vCategoryTree gTreeViewEvent Background242426 cE2E2E5 -Buttons -Lines HWNDhTreeView

; Volet de droite : Liste des Émotes (ListView)
Gui, Add, ListView, x180 y48 w410 h400 vEmoteList gListViewEvent AltSubmit +Grid +Multi Background242426 cE2E2E5 HWNDhListView, Nom|Commande|Description|Categorie

; Boutons d'action
Gui, Font, s9 Bold
Gui, Add, Button, x10 y455 w120 h32 vLaunchBtn gLaunchEmote Default, 🚀 Lancer
Gui, Font, s9 Normal
Gui, Add, Button, x135 y455 w90 h32 vAddBtn gOpenAddDialog, ➕ Ajouter
Gui, Add, Button, x395 y455 w110 h32 vSettingsBtn gOpenSettingsDialog, ⚙️ Paramètres
Gui, Add, Button, x510 y455 w80 h32 vCloseBtn gGuiClose, ❌ Fermer

; Barre d'état personnalisée (Status Bar)
Gui, Font, s8 c88888A
Gui, Add, Text, x10 y495 w580 h20 vStatusText, Chargement des émotes...

; Application des styles et thèmes modernes (Explorer / Cue Banner)
DllCall("SendMessage", "Ptr", hSearch, "UInt", 0x1501, "Ptr", 1, "WStr", "🔍 Rechercher une émote...")
DllCall("UxTheme.dll\SetWindowTheme", "Ptr", hTreeView, "WStr", "Explorer", "Ptr", 0)
DllCall("UxTheme.dll\SetWindowTheme", "Ptr", hListView, "WStr", "Explorer", "Ptr", 0)

; Chargement des données et construction du TreeView et ListView
LoadEmotes()

; Affichage de la fenêtre à la position et taille sauvegardées
ShowX := (GuiX = "ERROR" || GuiX = "") ? DefaultX : GuiX
ShowY := (GuiY = "ERROR" || GuiY = "") ? DefaultY : GuiY
ShowW := (GuiW = "ERROR" || GuiW = "") ? 600 : GuiW
ShowH := (GuiH = "ERROR" || GuiH = "") ? 520 : GuiH
Gui, Show, x%ShowX% y%ShowY% w%ShowW% h%ShowH%, Panel d'Emotes FiveM
return

; ==============================================================================
; ÉVÉNEMENTS CLAVIER / ACCÈS RAPIDE / CONTEXT MENU
; ==============================================================================
; Ctrl+F pour focus la recherche
#IfWinActive Panel d'Emotes FiveM
~^f::
GuiControl, Focus, SearchInput
return

; Touche Bas dans la recherche pour descendre dans la liste
#IfWinActive Panel d'Emotes FiveM
$Down::
GuiControlGet, focusedControl, FocusV
if (focusedControl = "SearchInput") {
    GuiControl, Focus, EmoteList
    LV_Modify(1, "+Select +Focus")
} else {
    Send, {Down}
}
return
#If

; Menu contextuel clic droit pour ajouter/retirer des favoris ou supprimer l'émote
GuiContextMenu:
if (A_GuiControl != "EmoteList")
    return
Row := A_EventInfo

Menu, FavMenu, Add
Menu, FavMenu, DeleteAll

if (Row) {
    LV_GetText(FavCmd, Row, 2)
    if (Favorites[FavCmd] = 1) {
        Menu, FavMenu, Add, Retirer des favoris, RemoveFromFavs
    } else {
        Menu, FavMenu, Add, Ajouter aux favoris, AddToFavs
    }
    Menu, FavMenu, Add, Supprimer l'emote (Definitif), DeleteEmoteEvent
    Menu, FavMenu, Add
}

Menu, FavMenu, Add, Ajouter une emote, OpenAddDialog
Menu, FavMenu, Show, %A_GuiX%, %A_GuiY%
return

; ==============================================================================
; SOUS-ROUTINES (EVENTS & ACTIONS)
; ==============================================================================

; Ajouter aux favoris
AddToFavs:
Row := LV_GetNext(0)
if (!Row)
    return
LV_GetText(FavCmd, Row, 2)
Favorites[FavCmd] := 1
SaveFavorites()
RefreshList()
return

; Retirer des favoris
RemoveFromFavs:
Row := LV_GetNext(0)
if (!Row)
    return
LV_GetText(FavCmd, Row, 2)
Favorites[FavCmd] := 0
SaveFavorites()
RefreshList()
return

; Suppression d'une émote invalide du cache local
DeleteEmoteEvent:
CommandsToDelete := "|"
NamesToDelete := ""
DelCount := 0
Row := 0
Loop
{
    Row := LV_GetNext(Row)
    if (!Row)
        break
    LV_GetText(cmd, Row, 2)
    LV_GetText(name, Row, 1)
    CleanName := RegExReplace(name, "^[⭐\*]\s*")
    
    CommandsToDelete .= cmd . "|"
    if (DelCount < 5) {
        NamesToDelete .= CleanName . ", "
    }
    DelCount++
}

if (DelCount = 0)
    return

if (DelCount = 1) {
    CleanNames := SubStr(NamesToDelete, 1, -2)
    SingleCmd := SubStr(CommandsToDelete, 2, -1)
    MsgBox, 260, Confirmer la suppression, Voulez-vous vraiment supprimer definitivement l'emote "%CleanNames%" (%SingleCmd%) de votre cache local ?
} else {
    CleanNames := SubStr(NamesToDelete, 1, -2)
    if (DelCount > 5) {
        CleanNames .= " et d'autres..."
    }
    MsgBox, 260, Confirmer la suppression, Voulez-vous vraiment supprimer definitivement ces %DelCount% emotes (%CleanNames%) de votre cache local ?
}

IfMsgBox, Yes
{
    DeleteEmotes(CommandsToDelete)
}
return

; Ouverture de la boîte de dialogue d'ajout d'émote
OpenAddDialog:
Gui, 2:Destroy
Gui, 2:+Owner1 +AlwaysOnTop
Gui, 2:Color, 18181A, 242426
Gui, 2:Font, s10 cE2E2E5, Segoe UI

Gui, 2:Add, Text, x10 y15, Nom de l'emote :
Gui, 2:Add, Edit, x150 y12 w200 h24 vNewName cE2E2E5 Background333336 HWNDhNewName

Gui, 2:Add, Text, x10 y45, Commande (ex: /e wave) :
Gui, 2:Add, Edit, x150 y42 w200 h24 vNewCmd cE2E2E5 Background333336 HWNDhNewCmd

Gui, 2:Add, Text, x10 y75, Description (optionnelle) :
Gui, 2:Add, Edit, x150 y72 w200 h24 vNewDesc cE2E2E5 Background333336 HWNDhNewDesc

Gui, 2:Add, Text, x10 y105, Categorie (optionnelle) :
Gui, 2:Add, ComboBox, x150 y102 w200 h24 vNewCat cE2E2E5 Background333336, Postures|Danses|Actions|Objets|Emotes Standard|Emotes avec Accessoires|Emotes de Danse|Emotes Partagees|Emotes pour Animaux|Expressions

Gui, 2:Add, Button, x90 y145 w100 h30 gAddEmoteConfirm Default, 💾 Valider
Gui, 2:Add, Button, x210 y145 w100 h30 g2GuiClose, ❌ Annuler

; Injecter les invites textuelles (Cue Banners)
DllCall("SendMessage", "Ptr", hNewName, "UInt", 0x1501, "Ptr", 1, "WStr", "Ex: Faire un coucou")
DllCall("SendMessage", "Ptr", hNewCmd, "UInt", 0x1501, "Ptr", 1, "WStr", "Ex: /e wave")
DllCall("SendMessage", "Ptr", hNewDesc, "UInt", 0x1501, "Ptr", 1, "WStr", "Ex: Saluer les autres joueurs")

Gui, 2:Show, w370 h190, Ajouter une Emote
return

2GuiClose:
2GuiEscape:
Gui, 2:Destroy
return

AddEmoteConfirm:
Gui, 2:Submit, NoHide

NewName := Trim(NewName)
NewCmd := Trim(NewCmd)
NewDesc := Trim(NewDesc)
NewCat := Trim(NewCat)

if (NewName = "" || NewCmd = "") {
    MsgBox, 48, Erreur, Le nom et la commande sont obligatoires.
    return
}

; Ajouter le slash / s'il est absent
if (SubStr(NewCmd, 1, 1) != "/") {
    NewCmd := "/" . NewCmd
}

if (NewCat = "") {
    NewCat := "Standard"
}

; Nettoyer les virgules pour ne pas corrompre le CSV
NewName := RegExReplace(NewName, ",", " ")
NewCmd := RegExReplace(NewCmd, ",", " ")
NewDesc := RegExReplace(NewDesc, ",", " ")
NewCat := RegExReplace(NewCat, ",", " ")

NewLine := "local," . NewName . "," . NewCmd . "," . NewDesc . "," . NewCat

; Lire le fichier cache existant pour s'assurer qu'on ne corrompt pas la dernière ligne
FileRead, FileContent, %CacheFile%
if (!ErrorLevel && FileContent != "") {
    LastChar := SubStr(FileContent, 0)
    if (LastChar != "`n" && LastChar != "`r") {
        NewLine := "`r`n" . NewLine
    }
}

FileAppend, %NewLine%`r`n, %CacheFile%, UTF-8
if (ErrorLevel) {
    MsgBox, 48, Erreur, Impossible d'ajouter l'emote au fichier cache local.
    return
}

Gui, 2:Destroy
LoadEmotes()
MsgBox, 64, Succes, L'emote "%NewName%" a ete ajoutee avec succes !
return

; Filtrage de la liste lors de la saisie dans la barre de recherche
FilterList:
RefreshList()
return

; Événement de sélection de catégorie dans le TreeView
TreeViewEvent:
if (A_GuiEvent = "S") {
    TV_GetText(SelectedCategory, A_EventInfo)
    RefreshList()
}
return

; Gestion de l'option "Toujours devant"
ToggleAlwaysOnTop:
Gui, Submit, NoHide
if (AlwaysOnTopCheck) {
    Gui, +AlwaysOnTop
    IniWrite, 1, %IniFile%, Window, AlwaysOnTop
} else {
    Gui, -AlwaysOnTop
    IniWrite, 0, %IniFile%, Window, AlwaysOnTop
}
return

; Clic ou double-clic dans la liste
ListViewEvent:
if (A_GuiEvent = "DoubleClick") {
    GoSub, LaunchEmote
}
return

; Envoi de l'émote au jeu FiveM
LaunchEmote:
Row := LV_GetNext(0)
if (!Row) {
    return
}
LV_GetText(EmoteName, Row, 1)
LV_GetText(EmoteCmd, Row, 2)

if (EmoteCmd != "") {
    ; Détection de la fenêtre de jeu configurée
    TargetWin := ""
    if (TargetMode = "Auto") {
        SetTitleMatchMode, RegEx
        if WinActive("ahk_class grcWindow") {
            TargetWin := "ahk_class grcWindow"
        } else if WinExist("ahk_class grcWindow") {
            TargetWin := "ahk_class grcWindow"
        } else if WinExist("ahk_exe i)FiveM.*_GTAProcess\.exe") {
            TargetWin := "ahk_exe i)FiveM.*_GTAProcess\.exe"
        } else if WinExist("ahk_exe i)GTA5\.exe") {
            TargetWin := "ahk_exe i)GTA5\.exe"
        } else if WinExist("ahk_exe i)FiveM\.exe") {
            TargetWin := "ahk_exe i)FiveM\.exe"
        }
    } else if (TargetMode = "FiveM") {
        TargetWin := "ahk_class grcWindow"
    } else if (TargetMode = "GTA5") {
        TargetWin := "ahk_exe GTA5.exe"
    } else if (TargetMode = "Custom") {
        TargetWin := TargetCustom
    }
    
    if (TargetWin != "") {
        ; Rendre le jeu actif
        WinActivate, %TargetWin%
        WinWaitActive, %TargetWin%, , 2
        if (ErrorLevel) {
            MsgBox, 48, Erreur, Impossible de cibler la fenetre du jeu.
            return
        }
        
        ; Configuration de frappe clavier ultra-fiable, rapide et optimisée (DirectInput)
        SetKeyDelay, %KeyDelay%, %KeyDuration%
        Sleep, 80
        
        ; Simuler la touche de chat configurée (ex: t ou /)
        SendEvent, %ChatKey%
        Sleep, %ChatDelay%
        
        ; Déterminer la commande à taper en fonction de la touche de chat
        TypedCmd := EmoteCmd
        if (ChatKey = "/" && SubStr(EmoteCmd, 1, 1) = "/") {
            TypedCmd := SubStr(EmoteCmd, 2) ; Enlever le premier /
        }
        
        ; Taper la commande (le format raw empêche l'interprétation des caractères spéciaux comme le /)
        SendEvent, {Raw}%TypedCmd%
        Sleep, 100
        
        ; Valider avec la touche Entrée
        SendEvent, {Enter}
    } else {
        DisplayTarget := TargetMode
        if (TargetMode = "Custom") {
            DisplayTarget := TargetCustom
        }
        MsgBox, 48, Jeu non trouve, Le jeu ne semble pas etre lance (Cible : "%DisplayTarget%").`nLancez le jeu d'abord !
    }
}
return





; Redimensionnement automatique de l'interface (avec correction graphique MoveDraw)
GuiSize:
if (A_EventInfo = 1) ; Fenêtre minimisée, on ignore
    return
NewW := A_GuiWidth
NewH := A_GuiHeight

LastW := NewW
LastH := NewH

GuiControl, MoveDraw, SearchInput, % "w" (NewW - 230)
GuiControl, MoveDraw, AlwaysOnTopCheck, % "x" (NewW - 200)
GuiControl, MoveDraw, CategoryTree, % "h" (NewH - 120)
GuiControl, MoveDraw, EmoteList, % "w" (NewW - 190) " h" (NewH - 120)
GuiControl, MoveDraw, LaunchBtn, % "y" (NewH - 65)
GuiControl, MoveDraw, AddBtn, % "y" (NewH - 65)
GuiControl, MoveDraw, SettingsBtn, % "x" (NewW - 205) " y" (NewH - 65)
GuiControl, MoveDraw, CloseBtn, % "x" (NewW - 90) " y" (NewH - 65)
GuiControl, MoveDraw, StatusText, % "x10 y" (NewH - 25) " w" (NewW - 20)
return

; Fermeture de la fenêtre (Sauvegarde la position et la taille)
GuiClose:
WinGetPos, CurrentX, CurrentY, , , Panel d'Emotes FiveM
if (CurrentX != "" && CurrentX > -30000) {
    IniWrite, %CurrentX%, %IniFile%, Window, X
    IniWrite, %CurrentY%, %IniFile%, Window, Y
    IniWrite, %LastW%, %IniFile%, Window, W
    IniWrite, %LastH%, %IniFile%, Window, H
}
ExitApp

; ==============================================================================
; FONCTIONS GLOBALES
; ==============================================================================

; Sauvegarde de la liste des favoris dans le fichier INI
SaveFavorites() {
    global Favorites, IniFile
    FavsString := ""
    for cmd, val in Favorites {
        if (val = 1) {
            FavsString .= cmd . "|"
        }
    }
    IniWrite, %FavsString%, %IniFile%, Favorites, List
}

; Supprime définitivement une émote du cache local
; Supprime définitivement une ou plusieurs émotes du cache local
DeleteEmotes(commands) {
    global CacheFile
    
    if (!FileExist(CacheFile)) {
        MsgBox, 48, Erreur, Le fichier cache local n'existe pas.
        return
    }
    
    ; Lecture de tout le fichier cache en mémoire (UTF-8)
    FileRead, FileContent, %CacheFile%
    if (ErrorLevel) {
        MsgBox, 48, Erreur, Impossible de lire le fichier cache local.`nVérifiez qu'il n'est pas ouvert dans un autre programme.
        return
    }
    
    NewContent := ""
    DeletedCount := 0
    
    Loop, parse, FileContent, `n, `r
    {
        Line := A_LoopField
        if (Line = "")
            continue
            
        ; Récupérer la commande (3ème colonne)
        Col3 := ""
        Loop, parse, Line, CSV
        {
            if (A_Index = 3) {
                Col3 := A_LoopField
                break
            }
        }
        
        ; Vérifier si la commande est dans notre liste à supprimer
        SearchStr := "|" . Col3 . "|"
        if (InStr(commands, SearchStr)) {
            DeletedCount++
            continue ; On ignore cette ligne
        }
        
        NewContent .= Line . "`r`n"
    }
    
    if (DeletedCount = 0) {
        MsgBox, 48, Info, Aucune emote correspondante trouvee dans le cache.
        return
    }
    
    ; Supprimer l'ancien cache
    FileDelete, %CacheFile%
    if (ErrorLevel) {
        MsgBox, 48, Erreur, Impossible de supprimer l'ancien fichier cache.`nIl est peut-être verrouillé.
        return
    }
    
    ; Écrire le nouveau cache en une seule fois
    FileAppend, %NewContent%, %CacheFile%, UTF-8
    if (ErrorLevel) {
        MsgBox, 48, Erreur, Impossible de mettre a jour le fichier cache local.
        return
    }
    
    LoadEmotes()
    MsgBox, 64, Succes, %DeletedCount% emotes ont ete supprimees avec succes !
}

; Charge les émotes du cache CSV vers la mémoire et met à jour l'interface
LoadEmotes() {
    global CacheFile, EmoteCount, EmotesArray, SelectedCategory
    EmotesArray := {}
    EmoteCount := 0
    
    if (!FileExist(CacheFile))
        return
        
    UniqueCategories := {}
    UniqueCategories["Toutes"] := 1
    
    Loop, read, %CacheFile%
    {
        Line := A_LoopReadLine
        if (Line = "")
            continue
            
        ; Parse des colonnes classique (compatibilité absolue)
        Col1 := "", Col2 := "", Col3 := "", Col4 := "", Col5 := ""
        Loop, parse, Line, CSV
        {
            if (A_Index = 1)
                Col1 := A_LoopField
            else if (A_Index = 2)
                Col2 := A_LoopField
            else if (A_Index = 3)
                Col3 := A_LoopField
            else if (A_Index = 4)
                Col4 := A_LoopField
            else if (A_Index = 5)
                Col5 := A_LoopField
        }
        
        EmoteName := Col2
        EmoteCmd := Col3
        EmoteDesc := Col4
        EmoteCat := Col5
        
        if (SubStr(EmoteCmd, 1, 1) = "/") {
            EmoteCount++
            EmotesArray[EmoteCount] := { "name": EmoteName, "cmd": EmoteCmd, "desc": EmoteDesc, "cat": EmoteCat }
            
            if (EmoteCat != "") {
                UniqueCategories[EmoteCat] := 1
            } else {
                UniqueCategories["Standard"] := 1
            }
        }
    }
    
    ; Reconstruire le TreeView des catégories
    TV_Delete()
    ParentID := TV_Add("📂 Toutes", 0, "Select Bold") ; Sélectionner "Toutes" par défaut
    TV_Add("🌟 Favoris", 0, "Bold") ; Ajouter la catégorie Favoris (avec émoji)
    
    for cat, val in UniqueCategories {
        if (cat != "Toutes" && cat != "* Favoris" && cat != "Favoris") {
            DisplayCat := cat
            if (cat = "Postures" || cat = "Posture")
                DisplayCat := "🚶 Postures"
            else if (cat = "Emotes de Danse" || cat = "Danses" || cat = "Danse")
                DisplayCat := "🕺 Danses"
            else if (cat = "Emotes Standard" || cat = "Standard")
                DisplayCat := "🎭 Standard"
            else if (cat = "Emotes avec Accessoires" || cat = "Accessoires" || cat = "Accessoire" || cat = "Objets" || cat = "Objet")
                DisplayCat := "📦 Accessoires"
            else if (cat = "Emotes Partagees" || cat = "Partagées" || cat = "Partagees")
                DisplayCat := "👫 Partagées"
            else if (cat = "Emotes pour Animaux" || cat = "Animaux" || cat = "Animal")
                DisplayCat := "🐶 Animaux"
            else if (cat = "Expressions" || cat = "Expression")
                DisplayCat := "😊 Expressions"
            
            TV_Add(DisplayCat)
        }
    }
    
    SelectedCategory := "📂 Toutes"
    RefreshList()
}

; Filtre et rafraîchit la ListView selon la catégorie sélectionnée et la recherche
RefreshList() {
    global EmotesArray, EmoteCount, SelectedCategory, Favorites, TargetMode, TargetCustom
    GuiControl, -Redraw, EmoteList
    LV_Delete()
    
    GuiControlGet, SearchInput
    SearchText := Trim(SearchInput)
    SearchLower := ToLower(SearchText)
    
    InternalCat := GetInternalCategory(SelectedCategory)
    
    Loop, % EmoteCount {
        emote := EmotesArray[A_Index]
        
        ; 1. Filtrage par Catégorie (ou favoris)
        if (InternalCat = "* Favoris") {
            if (Favorites[emote.cmd] != 1) {
                continue
            }
        }
        else if (InternalCat != "Toutes" && emote.cat != InternalCat) {
            if (emote.cat = "" && InternalCat = "Emotes Standard") {
                ; OK
            } else {
                continue
            }
        }
        
        ; 2. Filtrage par Recherche Textuelle
        if (SearchLower != "") {
            NameLower := ToLower(emote.name)
            CmdLower := ToLower(emote.cmd)
            DescLower := ToLower(emote.desc)
            CatLower := ToLower(emote.cat)
            
            if (!InStr(NameLower, SearchLower) && !InStr(CmdLower, SearchLower) && !InStr(DescLower, SearchLower) && !InStr(CatLower, SearchLower)) {
                continue
            }
        }
        
        ; Ajouter une étoile visuelle emoji devant le nom si l'émote est en favoris
        DisplayName := (Favorites[emote.cmd] = 1) ? "⭐ " . emote.name : emote.name
        
        LV_Add("", DisplayName, emote.cmd, emote.desc, emote.cat)
    }
    
    LV_ModifyCol(1, 115) ; Nom
    LV_ModifyCol(2, 70)  ; Commande
    LV_ModifyCol(3, 130) ; Description
    LV_ModifyCol(4, 80)  ; Catégorie
    GuiControl, +Redraw, EmoteList
    
    ; Mise à jour de la barre d'état
    FilteredCount := LV_GetCount()
    FriendlyTarget := ""
    if (TargetMode = "Auto")
        FriendlyTarget := "Automatique (Détection)"
    else if (TargetMode = "FiveM")
        FriendlyTarget := "FiveM"
    else if (TargetMode = "GTA5")
        FriendlyTarget := "GTA V"
    else if (TargetMode = "Custom")
        FriendlyTarget := TargetCustom
    else
        FriendlyTarget := TargetMode
        
    GuiControl,, StatusText, % "  " . FilteredCount . " émote(s) affichée(s) sur " . EmoteCount . " | Ciblage : " . FriendlyTarget
}

; Convertit une catégorie affichée avec émoji vers son nom interne de base de données
GetInternalCategory(DisplayCat) {
    if InStr(DisplayCat, "Posture")
        return "Postures"
    if InStr(DisplayCat, "Danse")
        return "Emotes de Danse"
    if InStr(DisplayCat, "Standard")
        return "Emotes Standard"
    if InStr(DisplayCat, "Accessoire") || InStr(DisplayCat, "Objet")
        return "Emotes avec Accessoires"
    if InStr(DisplayCat, "Partag")
        return "Emotes Partagees"
    if InStr(DisplayCat, "Anim")
        return "Emotes pour Animaux"
    if InStr(DisplayCat, "Expression")
        return "Expressions"
    if InStr(DisplayCat, "Favori")
        return "* Favoris"
    if InStr(DisplayCat, "Toute")
        return "Toutes"
    return DisplayCat
}

; Convertit une chaîne de caractères en minuscules
ToLower(str) {
    StringLower, out, str
    return out
}

; ==============================================================================
; BOÎTE DE DIALOGUE DES PARAMÈTRES (GUI 3)
; ==============================================================================
OpenSettingsDialog:
Gui, 3:Destroy
Gui, 3:+Owner1 +AlwaysOnTop
Gui, 3:Color, 18181A, 242426
Gui, 3:Font, s10 cE2E2E5, Segoe UI

Gui, 3:Add, GroupBox, x10 y10 w350 h120 cE2E2E5, Ciblage de la Fenêtre
Gui, 3:Add, Text, x20 y35, Mode de ciblage :
Gui, 3:Add, DropDownList, x150 y32 w190 vSetTargetMode gOnTargetModeChange, Automatique (Détection)|FiveM (Recommandé)|GTA V / Alt:V / RageMP|Personnalisé (Avancé)

Gui, 3:Add, Text, x20 y65 vLabelCustom, Fenêtre cible :
Gui, 3:Add, Edit, x150 y62 w190 vSetTargetCustom cE2E2E5 Background333336 HWNDhSetTargetCustom, %TargetCustom%

Gui, 3:Add, GroupBox, x10 y140 w350 h150 cE2E2E5, Paramètres de Frappe
Gui, 3:Add, Text, x20 y165, Touche de chat :
Gui, 3:Add, Edit, x150 y162 w60 vSetChatKey Limit5, %ChatKey%
Gui, 3:Add, Text, x220 y165, (ex: t ou /)

Gui, 3:Add, Text, x20 y195, Délai chat (ms) :
Gui, 3:Add, Edit, x150 y192 w60 vSetChatDelay Number, %ChatDelay%

Gui, 3:Add, Text, x20 y225, Délai touches (ms) :
Gui, 3:Add, Edit, x150 y222 w60 vSetKeyDelay Number, %KeyDelay%

Gui, 3:Add, Text, x20 y255, Durée touche (ms) :
Gui, 3:Add, Edit, x150 y252 w60 vSetKeyDuration Number, %KeyDuration%

Gui, 3:Add, Button, x90 y305 w100 h30 gSaveSettingsConfirm Default, 💾 Enregistrer
Gui, 3:Add, Button, x210 y305 w100 h30 g3GuiClose, ❌ Annuler

; Initialisation du mode de ciblage sélectionné
SelectedMode := "Automatique (Détection)"
if (TargetMode = "Auto")
    SelectedMode := "Automatique (Détection)"
else if (TargetMode = "FiveM")
    SelectedMode := "FiveM (Recommandé)"
else if (TargetMode = "GTA5")
    SelectedMode := "GTA V / Alt:V / RageMP"
else if (TargetMode = "Custom")
    SelectedMode := "Personnalisé (Avancé)"

GuiControl, ChooseString, SetTargetMode, %SelectedMode%
GoSub, OnTargetModeChange

; Injecter l'invite textuelle (Cue Banner)
DllCall("SendMessage", "Ptr", hSetTargetCustom, "UInt", 0x1501, "Ptr", 1, "WStr", "Ex: ahk_class grcWindow")

Gui, 3:Show, w370 h350, Paramètres de l'Application
return

3GuiClose:
3GuiEscape:
Gui, 3:Destroy
return

OnTargetModeChange:
GuiControlGet, SetTargetMode
if (SetTargetMode = "Personnalisé (Avancé)") {
    GuiControl, Enable, SetTargetCustom
} else {
    GuiControl, Disable, SetTargetCustom
}
return

SaveSettingsConfirm:
Gui, 3:Submit, NoHide

if (SetTargetMode = "Automatique (Détection)")
    TargetMode := "Auto"
else if (SetTargetMode = "FiveM (Recommandé)")
    TargetMode := "FiveM"
else if (SetTargetMode = "GTA V / Alt:V / RageMP")
    TargetMode := "GTA5"
else if (SetTargetMode = "Personnalisé (Avancé)")
    TargetMode := "Custom"
else
    TargetMode := "Auto"

TargetCustom := Trim(SetTargetCustom)
ChatKey := Trim(SetChatKey)
ChatDelay := SetChatDelay
KeyDelay := SetKeyDelay
KeyDuration := SetKeyDuration

if (ChatKey = "") {
    ChatKey := "t"
}

IniWrite, %TargetMode%, %IniFile%, Target, Mode
IniWrite, %TargetCustom%, %IniFile%, Target, Custom
IniWrite, %ChatKey%, %IniFile%, Target, ChatKey
IniWrite, %ChatDelay%, %IniFile%, Target, ChatDelay
IniWrite, %KeyDelay%, %IniFile%, Target, KeyDelay
IniWrite, %KeyDuration%, %IniFile%, Target, KeyDuration

Gui, 3:Destroy
RefreshList()
MsgBox, 64, Succès, Les paramètres ont été enregistrés avec succès !
return
