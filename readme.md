# README – Projet Gestion d’Hôtel

## 1. Présentation du projet

Ce projet a pour objectif de concevoir et implémenter une base de données relationnelle pour la gestion d’un hôtel, afin de centraliser les informations sur les clients, les réservations, les chambres et les paiements.

---

## 2. Problématique

L'hôtel rencontrait plusieurs difficultés :

- Les informations des clients étaient dispersées.
- Certaines réservations étaient dupliquées ou contenaient des erreurs.
- Le suivi des chambres disponibles était difficile.
- Les paiements étaient enregistrés manuellement.
- La consultation des séjours était lente.
- La production des statistiques demandait beaucoup de temps.

---

## 3. Objectifs

- Centraliser les données de l'hôtel.
- Faciliter la gestion des clients.
- Automatiser la gestion des réservations.
- Suivre la disponibilité des chambres.
- Enregistrer les paiements.
- Produire des statistiques fiables.

---

## 4. Acteurs du système

### Client

- Réserver une chambre.
- Effectuer un paiement.

### Réceptionniste

- Gérer les clients.
- Gérer les réservations.
- Consulter les chambres disponibles.
- Attribuer une chambre.
- Enregistrer les paiements.
- Modifier ou annuler une réservation.
- Consulter les séjours.

### Administrateur

- Gérer les chambres.
- Consulter les statistiques.
- Administrer la base de données.

---

## 5. Règles de gestion

- Un client peut effectuer plusieurs réservations.
- Chaque réservation appartient à un seul client.
- Chaque réservation concerne une seule chambre.
- Une chambre peut être réservée plusieurs fois à des dates différentes.
- Chaque paiement est lié à une seule réservation.

---

## 6. Base de données

La base de données est composée de 4 tables :

- CLIENT
- CHAMBRE
- RESERVATION
- PAIEMENT

---

## 7. Implémentation technique

Environnement utilisé :

- SGBD : MySQL
- Serveur local : XAMPP
- Interface : phpMyAdmin

Le script SQL contient :

- Création de la base de données.
- Création des tables.
- Définition des clés primaires.
- Définition des clés étrangères.
- Contraintes d’intégrité.
- Insertion de données de test.
- Requêtes d’exploitation.

---

## 8. Livrables

- database.sql
- README.md
- MCD.pdf / MCD.png
- MLD.pdf / MLD.pn

---

## 9. Conclusion

Cette base de données permet une gestion plus efficace et mieux organisée de l’hôtel.
