require_relative 'lib/app/scrapper'
require 'google_drive'

# Création du scrapper
scrapper = Scrapper.new

# Scrappe les données du Val d’Oise
scrapper.scrape_val_doise

# Menu interactif
puts "------------------------------------------------"
puts "| Sauvegarde des emails du Val d'Oise           |"
puts "| Choisis le format de sauvegarde               |"
puts "------------------------------------------------"
puts "1 - Sauvegarder en JSON"
puts "2 - Sauvegarder en CSV"
puts "3 - Sauvegarder en Google Spreadsheet"
puts "q - Quitter"
print "👉 Entrez votre choix : "

choice = gets.chomp

case choice
when "1"
  scrapper.save_as_JSON("db/emails.json")
when "2"
  scrapper.save_as_csv("db/emails.csv")
when "3"
  session = GoogleDrive::Session.from_config("config.json")
  scrapper.save_as_spreadsheet(session, "TON_SPREADSHEET_KEY")
when "q"
  puts "👋 Au revoir !"
else
  puts "❌ Choix invalide."
end
