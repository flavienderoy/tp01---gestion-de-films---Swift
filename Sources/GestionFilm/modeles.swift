//
//  modeles.swift
//  GestionFilm
//
//  Created by Flavien on 04/02/2026.
//

import Foundation

typealias Film = (titre: String, annee: Int, note: Double, genre: String)

@MainActor var films: [Film] = [
    (titre: "Inception", annee: 2010, note: 8.8, genre: "Sci-Fi"),
    (titre: "Le Parrain", annee: 1972, note: 9.2, genre: "Crime"),
    (titre: "Interstellar", annee: 2014, note: 8.6, genre: "Sci-Fi"),
    (titre: "Parasite", annee: 2019, note: 8.5, genre: "Drame"),
    (titre: "Matrix", annee: 1999, note: 8.7, genre: "Sci-Fi"),
    (titre: "Alien", annee: 1979, note: 8.4, genre: "Horreur"),
    (titre: "Gladiator", annee: 2000, note: 8.5, genre: "Action"),
    (titre: "Coco", annee: 2017, note: 8.4, genre: "Animation"),
    (titre: "Seven", annee: 1995, note: 8.6, genre: "Crime"),
    (titre: "Joker", annee: 2019, note: 8.4, genre: "Drame")
]
