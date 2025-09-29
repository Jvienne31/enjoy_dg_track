# 🥏 Journal de développement — Application Disc Golf

## 📅 29 septembre 2025

### ✅ Installation Flutter
- Téléchargement manuel du SDK depuis flutter.dev
- Ajout au PATH via PowerShell :
  ```powershell
  [Environment]::SetEnvironmentVariable("Path", $Env:Path + ";C:\flutter\bin", "User")
  ```
- Résolution de l’erreur Android licenses :
  ```bash
  flutter doctor --android-licenses
  ```
- Vérification avec :
  ```bash
  flutter doctor
  ```

---

### 🏠 Écran d’accueil (`HomeScreen`)
- Création du widget `HomeScreen` dans [`main.dart`](https://main.dart)
- Ajout de deux boutons :
  - “Commencer une partie”
  - “Créer un parcours”
- Barre de navigation en bas avec 4 icônes : Accueil, Parcours, Partie, Stats

---

### 🗺️ Écran “Créer un parcours” (`CreateCourseScreen`)
- Création d’un widget `CreateCourseScreen` avec :
  - Champ texte pour nom du trou
  - Sélecteur de par (±)
  - Toggle GPS
  - Bouton “Ajouter le trou”
  - Liste des trous ajoutés
  - Bouton “Enregistrer le parcours”
- Navigation ajoutée dans le bouton “Créer un parcours” :
  ```dart
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => CreateCourseScreen()),
  );
  ```

---

### 📸 Maquettes visuelles générées
- Écran d’accueil
- Création de parcours
- Démarrage de partie
- Partie en cours (avec trajectoire)
- Fin de partie (scores + stats)
- Statistiques (graphiques + heatmap)

---

### 🔜 Prochaines étapes
- [ ] Ajouter l’écran “Commencer une partie” avec sélection des joueurs
- [ ] Intégrer Google Maps dans `CreateCourseScreen`
- [ ] Implémenter le suivi GPS des lancers
- [ ] Stocker les parcours et parties localement (Hive ou SQLite)
- [ ] Générer des statistiques visuelles (fl_chart)