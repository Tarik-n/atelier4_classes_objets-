// 1. Classe Livre avec deux attributs String
class Livre {
  String titre;
  String auteur;
  int _pages; // 5. attribut privé
  static int totalLivres = 0; // 6. propriété statique

  // 2. Constructeur
  Livre(this.titre, this.auteur, [this._pages = 200]) {
    totalLivres++;
  }

  // 5. Getter pour lire _pages
  int get pages => _pages;

  // 3. Méthode pour afficher les infos
  void afficherInfos() {
    print("Titre: $titre, Auteur: $auteur, Pages: $_pages");
  }

  // 7. Méthode statique pour afficher le nombre de livres créés
  static void afficherTotalLivres() {
    print("Nombre total de livres créés: $totalLivres");
  }
}

// 8. Classe Roman qui hérite de Livre
class Roman extends Livre {
  String genre; // attribut supplémentaire

  // Constructeur
  Roman(String titre, String auteur, this.genre, [int pages = 200])
    : super(titre, auteur, pages);

  // 9. Méthode pour afficher aussi le genre
  @override
  void afficherInfos() {
    super.afficherInfos();
    print("Genre: $genre");
  }
}

// 4 et 10. Fonction main()
void main() {
  // Création de plusieurs objets Livre
  var livre1 = Livre("Le Petit Prince", "Antoine de Saint-Exupéry");
  var livre2 = Livre("L'Étranger", "Albert Camus", 180);
  var livre3 = Livre("1984", "George Orwell", 250);

  print("=== LIVRES ===");
  livre1.afficherInfos();
  livre2.afficherInfos();
  livre3.afficherInfos();

  // Création de plusieurs objets Roman
  var roman1 = Roman("Sherlock Holmes", "Arthur Conan Doyle", "Policier", 300);
  var roman2 = Roman("Les Misérables", "Victor Hugo", "Drame", 400);

  print("\n=== ROMANS ===");
  roman1.afficherInfos();
  roman2.afficherInfos();

  print("\n=== TOTAL ===");
  Livre.afficherTotalLivres();
}
