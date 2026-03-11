# On charge les librairies nécessaires
require 'nokogiri'   # Pour analyser le HTML
require 'open-uri'   # Pour ouvrir les pages web
require 'json'
require 'csv'
require 'google_drive'

class Scrapper
  attr_accessor :data

  # Initialisation : on commence avec un hash vide
  def initialize
    @data = {}
  end

  # Méthode pour scrapper les e-mails des mairies du Val d’Oise
  def scrape_val_doise
    # URL de la page listant les communes du Val d’Oise
    url = "https://www.annuaire-des-mairies.com/val-d-oise.html"

    # On ouvre la page et on la parse avec Nokogiri
    page = Nokogiri::HTML(URI.open(url))

    # On récupère tous les liens vers les pages des communes
    links = page.css("a.lientxt")

    # Pour chaque lien, on va chercher l’e‑mail de la mairie
    links.each do |link|
      city_name = link.text.strip   # Nom de la ville
      city_url = "https://www.annuaire-des-mairies.com" + link['href']  # URL de la page de la ville

      # On ouvre la page de la ville
      city_page = Nokogiri::HTML(URI.open(city_url))

      # On cherche l’e‑mail dans la page (souvent dans un <td>)
      email = city_page.css("td:contains('@')").text.strip

      # On ajoute au hash
      @data[city_name] = email
    end
  end

  # Sauvegarde au format JSON
  def save_as_JSON(file_path)
    File.open(file_path, "w") do |f|
      f.write(JSON.pretty_generate(@data))
    end
    puts "✅ Données sauvegardées dans #{file_path} au format JSON."
  end

  # Sauvegarde au format CSV
  def save_as_csv(file_path)
    CSV.open(file_path, "w") do |csv|
      csv << ["Ville", "Email"]
      @data.each do |city, email|
        csv << [city, email]
      end
    end
    puts "✅ Données sauvegardées dans #{file_path} au format CSV."
  end

  # Sauvegarde dans un Google Spreadsheet
  def save_as_spreadsheet(session, spreadsheet_key)
    ws = session.spreadsheet_by_key(spreadsheet_key).worksheets[0]
    row = 1
    @data.each do |city, email|
      ws[row, 1] = city
      ws[row, 2] = email
      row += 1
    end
    ws.save
    puts "✅ Données sauvegardées dans Google Spreadsheet."
  end
end
