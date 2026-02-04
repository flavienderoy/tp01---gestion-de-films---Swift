//
//  logique.swift
//  GestionFilm
//
//  Created by Flavien on 04/02/2026.
//

import Foundation

func ajouterFilm(titre: String, annee: Int, note: Double, genre: String, vers liste: inout [Film]) {
    liste.append((titre, annee, note, genre))
}

func trouverFilm(parTitre titre: String, dans liste: [Film]) -> Film? {
    return liste.first { $0.titre.lowercased() == titre.lowercased() }
}

func filtrerParGenre(_ genre: String, dans liste: [Film]) -> [Film] {
    return liste.filter { $0.genre.lowercased() == genre.lowercased() }
}

func calculerMoyenne(de liste: [Film]) -> Double {
    guard !liste.isEmpty else { return 0.0 }
    let somme = liste.map { $0.note }.reduce(0, +)
    return somme / Double(liste.count)
}

func exportToCSV(_ liste: [Film]) -> String {
    // En-tête du fichier
    var csvString = "Title,Year,Rating,Genre\n"
    
    for film in liste {
        // Remplace les virgules dans le titre par des points-virgules pour ne pas casser le CSV
        let titrePropre = film.titre.replacingOccurrences(of: ",", with: ";")
        csvString += "\(titrePropre),\(film.annee),\(film.note),\(film.genre)\n"
    }
    return csvString
}

func saveCSV(_ liste: [Film]) {
    let contenu = exportToCSV(liste)
    
    // On définit le chemin (à la racine du projet)
    let chemin = FileManager.default.currentDirectoryPath + "/films_export.csv"
    let url = URL(fileURLWithPath: chemin)
    
    do {
        try contenu.write(to: url, atomically: true, encoding: .utf8)
        print("✅ Fichier exporté avec succès ici : \(chemin)")
    } catch {
        print("❌ Erreur de sauvegarde : \(error.localizedDescription)")
    }
}
