//
//  menu.swift
//  GestionFilm
//
//  Created by Flavien on 04/02/2026.
//


import Foundation

func afficherDetails(_ film: Film) {
    print("📽️ \(film.titre) (\(film.annee)) - \(film.genre) | Note : \(film.note)/10")
}

@MainActor
func executerMenu() {
    var actif = true
    
    while actif {
        print("\n--- GESTIONNAIRE DE FILMS ---")
        print("1. Liste | 2. Chercher | 3. Filtrer | 4. Stats | 5. Ajouter | 6. Quitter | 7. Extraire la liste en CSV")
        print("Choix : ", terminator: "")
        
        guard let saisie = readLine() else { continue }
        
        switch saisie {
        case "1":
            films.forEach { afficherDetails($0) }
        case "2":
            print("Titre ? ", terminator: "")
            if let t = readLine(), let f = trouverFilm(parTitre: t, dans: films) { afficherDetails(f) }
        case "3":
            print("Genre ? ", terminator: "")
            if let g = readLine() { filtrerParGenre(g, dans: films).forEach { afficherDetails($0) } }
        case "4":
            let moy = calculerMoyenne(de: films)
            print("Nombre de films : \(films.count)")
            print("Moyenne générale : \(String(format: "%.2f", moy))/10")
        case "5":
            print("Titre : "); let t = readLine() ?? ""
            print("Année : "); let a = Int(readLine() ?? "") ?? 2026
            print("Note : "); let n = Double(readLine() ?? "") ?? 0.0
            print("Genre : "); let g = readLine() ?? ""
            ajouterFilm(titre: t, annee: a, note: n, genre: g, vers: &films)
        case "6":
            print("Au revoir !")
            actif = false
        case "7":
            print("Génération du fichier CSV...")
            saveCSV(films)
        default:
            print("Option inconnue.")
        }
    }
}
