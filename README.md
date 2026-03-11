# Sauvegarde des e‑mails du Val d’Oise

## 📖 Introduction
Ce projet a pour objectif de **scrapper les adresses e‑mail des mairies du Val d’Oise** depuis le site [annuaire-des-mairies.com](https://www.annuaire-des-mairies.com), puis de les sauvegarder dans différents formats :  
- **JSON**  
- **CSV**  
- **Google Spreadsheet**

Le projet est entièrement réalisé en **Ruby orienté objet (POO)**, avec une classe par fichier.

---

## 📂 Structure du projet

scrapping_stock/
├── lib/
│   └── app/
│       └── scrapper.rb      # Classe Scrapper (scrapping + sauvegarde)
├── db/
│   ├── emails.csv           # Fichier CSV généré
│   ├── emails.json          # Fichier JSON généré
├── spec/
│   ├── spec_helper.rb       # Configuration RSpec
│   └── scrapper_spec.rb     # Tests unitaires
├── app.rb                   # Point d’entrée avec menu interactif
├── README.md                # Documentation du projet
├── Gemfile                  # Dépendances Ruby
└── Gemfile.lock


---

## ⚙️ Installation

1. Installer les dépendances :

   bundle install

2. Configurer Google Drive (optionnel) :

   . Crée un projet Google Cloud et active l’API Google Drive.

   . Télécharge ton fichier config.json (OAuth credentials).

   . Place-le à la racine du projet.   

3. Lance le programme principal :

   ruby app.rb

4. Un menu interactif s’affiche :

  ------------------------------------------------
| Sauvegarde des emails du Val d'Oise           |
| Choisis le format de sauvegarde               |
------------------------------------------------
1 - Sauvegarder en JSON
2 - Sauvegarder en CSV
3 - Sauvegarder en Google Spreadsheet
q - Quitter
👉 Entrez votre choix :

5. Les tests sont écrits avec RSpec. Pour les lancer :
  
   rspec

6. Dépendances

 . nokogiri → Scrapping HTML

 . open-uri → Ouverture des pages web

 . json → Sauvegarde en JSON

 . csv → Sauvegarde en CSV

 . google_drive → Sauvegarde dans Google Spreadsheet

 . rspec → Tests unitaires


