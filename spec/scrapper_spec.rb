# On charge RSpec pour écrire les tests
require 'rspec'
require 'json'
require 'csv'

# On importe la classe Scrapper
require_relative '../lib/app/scrapper'

# Début du bloc de tests pour la classe Scrapper
RSpec.describe Scrapper do
  # Données de test (hash ville => email)
  let(:data) do
    {
      "ABLEIGES" => "mairie.ableiges95@wanadoo.fr",
      "AINCOURT" => "mairie.aincourt@wanadoo.fr"
    }
  end

  # Création d'un objet Scrapper avec les données de test
  let(:scrapper) { Scrapper.new(data) }

  # Test pour la méthode save_as_JSON
  describe "#save_as_JSON" do
    it "sauvegarde les données dans un fichier JSON" do
      file_path = "db/test_emails.json"   # Fichier temporaire pour le test
      scrapper.save_as_JSON(file_path)    # Appel de la méthode

      # Vérifie que le fichier existe
      expect(File).to exist(file_path)

      # Vérifie que le contenu est bien du JSON et contient les données
      content = JSON.parse(File.read(file_path))
      expect(content["ABLEIGES"]).to eq("mairie.ableiges95@wanadoo.fr")
    end
  end

  # Test pour la méthode save_as_csv
  describe "#save_as_csv" do
    it "sauvegarde les données dans un fichier CSV" do
      file_path = "db/test_emails.csv"    # Fichier temporaire pour le test
      scrapper.save_as_csv(file_path)     # Appel de la méthode

      # Vérifie que le fichier existe
      expect(File).to exist(file_path)

      # Vérifie que le contenu CSV contient bien les données
      rows = CSV.read(file_path)
      expect(rows[1]).to eq(["ABLEIGES", "mairie.ableiges95@wanadoo.fr"])
    end
  end

  # Test pour la méthode save_as_spreadsheet
  # ⚠️ Ce test nécessite une configuration Google Drive valide (config.json)
  # Ici on ne fait qu’un test "mock" pour vérifier que la méthode existe
  describe "#save_as_spreadsheet" do
    it "répond à la méthode save_as_spreadsheet" do
      expect(scrapper).to respond_to(:save_as_spreadsheet)
    end
  end
end
