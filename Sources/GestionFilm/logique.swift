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
