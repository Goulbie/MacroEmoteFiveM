# Panel d'Émotes FiveM (AutoHotkey)

Ce script AutoHotkey (AHK) fournit une interface flottante (GUI) pour lister, rechercher et déclencher instantanément des émotes en jeu sur FiveM. Il se synchronise directement avec votre Google Sheet pour toujours avoir vos émotes préférées à portée de clic.

---

## Fonctionnalités clés
- **Synchronisation en un clic** : Télécharge automatiquement la liste des émotes directement depuis votre Google Sheet (via son lien de partage).
- **Recherche instantanée** : Filtre la liste des émotes en temps réel à mesure que vous tapez dans la barre de recherche.
- **Position de fenêtre mémorisée** : Placez le panel sur votre écran de gauche ou de droite ; le script s'en souviendra automatiquement et se réouvrira exactement au même endroit au prochain démarrage.
- **Option "Toujours devant"** : Permet de garder le panel au-dessus de vos autres fenêtres pour ne pas le perdre pendant le jeu.
- **Focus et navigation rapides** :
  - Appuyez sur `Ctrl + F` pour cibler immédiatement la barre de recherche.
  - Appuyez sur la touche `Flèche Bas` (Down) depuis la barre de recherche pour naviguer dans la liste.
  - Appuyez sur `Entrée` ou double-cliquez pour exécuter l'émote.
- **Détection automatique de FiveM** : Active la fenêtre du jeu et simule la commande de chat `/e <emote>` automatiquement.

---

## Installation et Utilisation

### 1. Prérequis
- Avoir **AutoHotkey** (AHK) installé sur votre PC (compatible v1.1+).
- S'assurer que votre Google Sheet est accessible via le lien d'export CSV public (ce qui est déjà le cas pour votre lien actuel).

### 2. Démarrage
1. Placez le fichier [EmotesFiveM.ahk](file:///C:/Users/Skunk/.gemini/antigravity/scratch/fivem-emote-tool/EmotesFiveM.ahk) dans le dossier de votre choix.
2. Double-cliquez sur `EmotesFiveM.ahk` pour lancer l'outil.
3. Lors du tout premier lancement, le script va télécharger les émotes de votre Google Sheet et créer un fichier de cache local nommé `emotes_cache.csv`.
4. Glissez la fenêtre sur votre écran de gauche et ajustez sa taille selon vos préférences.

### 3. Utilisation au quotidien
- **Rechercher une animation** : Tapez simplement une partie du nom, de la commande ou de la catégorie (ex: "gard", "cop", "smoke") dans la barre de recherche.
- **Lancer une animation** : 
  - Double-cliquez sur l'émote souhaitée dans la liste.
  - Ou sélectionnez l'émote avec les flèches du clavier et appuyez sur la touche **Entrée** (ou cliquez sur le bouton **Lancer**).
- **Mettre à jour la liste** : Si vous ajoutez de nouvelles émotes sur votre Google Sheet, cliquez simplement sur le bouton **Synchroniser Sheet** pour mettre à jour votre panel local.

---

## Dépannage (Troubleshooting)

### Le script ne parvient pas à activer la fenêtre de FiveM / GTA V
- **Exécution en Administrateur** : Si votre FiveM est lancé en tant qu'administrateur, Windows bloque la simulation de touches par des programmes standards. Pour résoudre ce problème, faites un clic droit sur le fichier `EmotesFiveM.ahk` et choisissez **Exécuter en tant qu'administrateur**.

### Comment modifier l'adresse du Google Sheet ?
- Si vous changez de tableur, ouvrez le fichier `EmotesFiveM.ahk` avec un éditeur de texte (comme le Bloc-notes) et modifiez la variable `SpreadsheetUrl` à la ligne 8 avec votre nouvelle adresse d'export CSV.
