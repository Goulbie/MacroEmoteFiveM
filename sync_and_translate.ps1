$SheetList = @(
    @{ name = "Postures"; gid = "0" }
    @{ name = "Danses"; gid = "966714761" }
    @{ name = "Actions"; gid = "224329056" }
    @{ name = "Objets"; gid = "220752815" }
    @{ name = "Emotes Standard"; gid = "100001" }
    @{ name = "Emotes avec Accessoires"; gid = "100002" }
    @{ name = "Emotes de Danse"; gid = "100003" }
    @{ name = "Emotes Partagees"; gid = "100004" }
    @{ name = "Emotes pour Animaux"; gid = "100005" }
)

# Word translation map
$wordMap = @{
    # Basic walk styles / postures
    "aiming" = "visée"
    "angry" = "colère"
    "burning" = "brûlant"
    "dead" = "mort"
    "drunk" = "ivre"
    "dumb" = "bête"
    "electrocuted" = "électrocuté"
    "excited" = "excité"
    "frustrated" = "frustré"
    "grumpy" = "grincheux"
    "happy" = "joyeux"
    "high" = "défoncé"
    "injured" = "blessé"
    "joyful" = "joyeux"
    "mouthbreather" = "bouche bée"
    "neverblink" = "sans cligner"
    "oneeye" = "borgne"
    "scheme" = "manigance"
    "shocked" = "choqué"
    "sleeping" = "dormir"
    "smug" = "suffisant"
    "speculative" = "spéculatif"
    "stressed" = "stressé"
    "suggestive" = "suggestif"
    "talking" = "parler"
    "twitch" = "tic"
    "sulking" = "bouder"
    "weird" = "bizarre"
    "alien" = "alien"
    "armored" = "blindé"
    "arrogant" = "arrogant"
    "butch" = "robuste"
    "bigfoot" = "bigfoot"
    "buzzed" = "éméché"
    "brave" = "courageux"
    "casey" = "casey"
    "casual" = "décontracté"
    "chichi" = "maniéré"
    "confident" = "confiant"
    "cop" = "policier"
    "coward" = "lâche"
    "chubbymale" = "homme enrobé"
    "chubbyfemale" = "femme enrobée"
    "chubby" = "enrobé"
    "dave" = "dave"
    "defaultfemale" = "femme par défaut"
    "defaultmale" = "homme par défaut"
    "default" = "par défaut"
    "depressed" = "déprimé"
    "dreyfuss" = "dreyfuss"
    "fat" = "gros"
    "femme" = "féminin"
    "fire" = "pompier"
    "flee" = "fuir"
    "floyd" = "floyd"
    "franklin" = "franklin"
    "gangster" = "gangster"
    "generic" = "générique"
    "grooving" = "rythmé"
    "guard" = "garde"
    "handcuffs" = "menotté"
    "heels" = "talons"
    "hiking" = "randonnée"
    "hipster" = "hipster"
    "hobo" = "SDF"
    "hurry" = "pressé"
    "intimidation" = "intimidation"
    "janitor" = "concierge"
    "jimmy" = "jimmy"
    "jog" = "jogging"
    "lamar" = "lamar"
    "lester" = "lester"
    "maneater" = "séductrice"
    "michael" = "michael"
    "money" = "riche"
    "muscle" = "musclé"
    "nervous" = "nerveux"
    "patricia" = "patricia"
    "paramedic" = "secouriste"
    "posh" = "chic"
    "quick" = "rapide"
    "ron" = "ron"
    "runner" = "coureur"
    "sad" = "triste"
    "sassy" = "insolent"
    "scared" = "effrayé"
    "sexy" = "sexy"
    "shady" = "louche"
    "slow" = "lent"
    "stripper" = "strip-teaseur"
    "swagger" = "frimeur"
    "tense" = "tendu"
    "tough" = "robuste"
    "toolbelt" = "ceinture d'outils"
    "trash" = "éboueur"
    "tracey" = "tracey"
    "trevor" = "trevor"
    "veryslow" = "très lent"
    "wide" = "large"
    "zombie" = "zombie"
    "dance" = "danse"
    "salsa" = "salsa"
    "club" = "club"
    "drink" = "boisson"
    "poledance" = "danse de poteau"
    "hiphop" = "hip hop"
    "disco" = "disco"
    "strip" = "strip-tease"
    "umbrella" = "parapluie"
    "coffee" = "café"
    "notepad" = "bloc-notes"
    "gift" = "cadeau"
    "cake" = "gâteau"
    "box" = "boîte"
    "beer" = "bière"
    "cigar" = "cigare"
    "cigarette" = "cigarette"
    "phone" = "téléphone"
    "selfie" = "selfie"
    "camera" = "caméra"
    "guitar" = "guitare"
    "book" = "livre"
    "card" = "carte"
    "food" = "nourriture"
    "clean" = "nettoyer"
    "broom" = "balai"
    "mop" = "serpillière"
    "wash" = "laver"
    "sleep" = "dormir"
    "lie" = "s'allonger"
    "sit" = "s'asseoir"
    "stand" = "se tenir debout"
    "lean" = "s'adosser"
    "wave" = "saluer"
    "cheer" = "encourager"
    "thumbsup" = "pouce en l'air"
    "thumbsdown" = "pouce en bas"
    "shrug" = "hausser les épaules"
    "agree" = "acquiescer"
    "disagree" = "désapprouver"
    "search" = "chercher"
    "inspect" = "inspecter"
    "repair" = "réparer"
    "kneel" = "s'agenouiller"
    "crossarms" = "bras croisés"
    "dog" = "chien"
    "cat" = "chat"
    "bark" = "aboyer"
    "beg" = "mendier"
    "eat" = "manger"
    "pee" = "uriner"
    "poop" = "déféquer"
    "puke" = "vomir"
    "handshake" = "poignée de main"
    "hug" = "câlin"
    "highfive" = "taper m'en cinq"
    "fistbump" = "check poing"
    "slap" = "gifle"
    "salute" = "salut"
    "point" = "pointer"
    "laugh" = "rire"
    "cry" = "pleurer"
    "right" = "droite"
    "left" = "gauche"
    "shoulder" = "épaule"
    "hold" = "tenir"
    "with" = "avec"
    "rain" = "pluie"
    "male" = "homme"
    "female" = "femme"
    "big" = "grand"
    "small" = "petit"
    "little" = "petit"
    "crazy" = "fou"
    "funny" = "drôle"
    "cool" = "cool"
    "electric" = "électrique"
    "acoustic" = "acoustique"
    "heavy" = "lourd"
    "light" = "léger"
    "double" = "double"
    "single" = "simple"
    "air" = "air"
    "baby" = "bébé"
    "kid" = "enfant"
    "boy" = "garçon"
    "girl" = "fille"
    "man" = "homme"
    "woman" = "femme"
    "lady" = "dame"
    "gentleman" = "gentleman"
    "king" = "roi"
    "queen" = "reine"
    "prince" = "prince"
    "princess" = "princesse"
    "police" = "police"
    "officer" = "officier"
    "sheriff" = "shérif"
    "soldier" = "soldat"
    "army" = "armée"
    "military" = "militaire"
    "medic" = "secouriste"
    "doctor" = "docteur"
    "nurse" = "infirmier"
    "fireman" = "pompier"
    "pilot" = "pilote"
    "driver" = "chauffeur"
    "player" = "joueur"
    "winner" = "vainqueur"
    "loser" = "perdant"
}

# Explicit phrase translations
$phrases = @{
    "Umbrella 2 - Right Shoulder" = "Parapluie 2 - Épaule Droite"
    "Umbrella 3 - Rain Check" = "Parapluie 3 - Sous la Pluie"
    "Umbrella 4 - Hold Left" = "Parapluie 4 - Main Gauche"
    "Indicate Ahead (big dog)" = "Indiquer l'avant (Grand Chien)"
    "Indicate High (big dog)" = "Indiquer le haut (Grand Chien)"
}

function Translate-Text($name, $cmd) {
    if ($name -eq "abusable = true" -or $name -eq "abusable=true" -or [string]::IsNullOrEmpty($name)) {
        if ($cmd -match "/walk\s+(\w+)") {
            $name = $Matches[1]
        }
    }
    
    $name = $name.Trim()
    if ($phrases.ContainsKey($name)) {
        return $phrases[$name]
    }
    
    # Split into words and tokens
    $tokens = [System.Text.RegularExpressions.Regex]::Split($name, "([\s_\-\(\)\d\+=\*\&\/]+)")
    $translatedTokens = @()
    
    foreach ($token in $tokens) {
        if ([string]::IsNullOrEmpty($token)) { continue }
        
        if ($token -match "^[\s_\-\(\)\d\+=\*\&\/]+$") {
            $translatedTokens += $token
            continue
        }
        
        $tokenLower = $token.ToLower()
        if ($wordMap.ContainsKey($tokenLower)) {
            $trans = $wordMap[$tokenLower]
            # Match casing
            if ($token -match "^[A-Z][A-Z]+$") {
                $trans = $trans.ToUpper()
            } elseif ($token -match "^[A-Z][a-z]") {
                # Title Case
                $trans = (Get-Culture).TextInfo.ToTitleCase($trans)
            }
            $translatedTokens += $trans
        } else {
            $translatedTokens += $token
        }
    }
    
    $result = -join $translatedTokens
    $result = $result -replace "\s+", " "
    return $result.Trim()
}

$categoryMap = @{
    "Posture" = "Postures"
    "Posture " = "Postures"
    "Postures" = "Postures"
    "Expressions" = "Expressions"
    "Danse" = "Emotes de Danse"
    "Danse " = "Emotes de Danse"
    "Emotes de Danse" = "Emotes de Danse"
    "Animal" = "Emotes pour Animaux"
    "Animal " = "Emotes pour Animaux"
    "Emotes pour Animaux" = "Emotes pour Animaux"
    "Standard" = "Emotes Standard"
    "Standard " = "Emotes Standard"
    "Action" = "Emotes Standard"
    "Emotes Standard" = "Emotes Standard"
    "Partagée" = "Emotes Partagees"
    "Partagée " = "Emotes Partagees"
    "Partage" = "Emotes Partagees"
    "Emotes Partagees" = "Emotes Partagees"
    "Objet" = "Emotes avec Accessoires"
    "Accessoire" = "Emotes avec Accessoires"
    "Emotes avec Accessoires" = "Emotes avec Accessoires"
}

$newLines = @()
$newLines += ",Nom de l'animation,Commande,Description,Catégorie"

$wc = New-Object System.Net.WebClient
$wc.Encoding = [System.Text.Encoding]::UTF8

foreach ($sheet in $SheetList) {
    $Url = "https://docs.google.com/spreadsheets/d/1lk7VHyA2zbCuOLnKvhZ8TMOz3ciSKQUFs61jjaFS5Gk/export?format=csv&gid=$($sheet.gid)"
    Write-Host "Downloading $($sheet.name)..."
    try {
        $csvData = $wc.DownloadString($Url)
        $emotes = ConvertFrom-Csv -InputObject $csvData -Header "Col1","Name","Cmd","Desc","Cat"
        
        $count = 0
        foreach ($e in $emotes) {
            if ([string]::IsNullOrEmpty($e.Cmd) -or $e.Cmd -eq "Commande") {
                continue
            }
            if (-not $e.Cmd.StartsWith("/")) {
                continue
            }
            
            # Normalize category using sheet name as default fallback
            $catToUse = if ([string]::IsNullOrWhiteSpace($e.Cat)) { $sheet.name } else { $e.Cat }
            
            $normalizedCat = $catToUse
            if ($categoryMap.ContainsKey($catToUse)) {
                $normalizedCat = $categoryMap[$catToUse]
            }
            
            # Translate name
            $translatedName = Translate-Text $e.Name $e.Cmd
            
            # Generate description if empty
            $finalDesc = $e.Desc
            if ([string]::IsNullOrWhiteSpace($e.Desc)) {
                if ($normalizedCat -eq "Postures") {
                    $finalDesc = "Style de marche : $translatedName"
                } elseif ($normalizedCat -eq "Expressions") {
                    $finalDesc = "Expression faciale : $translatedName"
                } elseif ($normalizedCat -eq "Emotes de Danse") {
                    $finalDesc = "Danse : $translatedName"
                } elseif ($normalizedCat -eq "Emotes pour Animaux") {
                    $finalDesc = "Action pour animal : $translatedName"
                } elseif ($normalizedCat -eq "Emotes Partagees") {
                    $finalDesc = "Animation partagée : $translatedName"
                } elseif ($normalizedCat -eq "Emotes Standard") {
                    $finalDesc = "Animation standard : $translatedName"
                } elseif ($normalizedCat -eq "Emotes avec Accessoires") {
                    $finalDesc = "Animation avec accessoire : $translatedName"
                }
            }
            
            # Escape values
            $escapeCol1 = if ($e.Col1 -like "*,*") { "`"$($e.Col1)`"" } else { $e.Col1 }
            $escapeName = if ($translatedName -like "*,*") { "`"$translatedName`"" } else { $translatedName }
            $escapeCmd = if ($e.Cmd -like "*,*") { "`"$($e.Cmd)`"" } else { $e.Cmd }
            $escapeDesc = if ($finalDesc -like "*,*") { "`"$finalDesc`"" } else { $finalDesc }
            $escapeCat = if ($normalizedCat -like "*,*") { "`"$normalizedCat`"" } else { $normalizedCat }
            
            $newLines += "$escapeCol1,$escapeName,$escapeCmd,$escapeDesc,$escapeCat"
            $count++
        }
        Write-Host "Processed $count emotes from $($sheet.name)."
    } catch {
        Write-Host "Error processing $($sheet.name): $_"
    }
}

$newLines | Set-Content -Path "emotes_cache.csv" -Encoding utf8
Write-Host "Sync and translation complete!"
