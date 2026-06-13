-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : ven. 12 juin 2026 à 17:59
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gestion_hotel`
--

-- --------------------------------------------------------

--
-- Structure de la table `chambre`
--

CREATE TABLE `chambre` (
  `id_chambre` int(11) NOT NULL,
  `numero_chambre` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `prix` decimal(15,2) NOT NULL,
  `statut` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `chambre`
--

INSERT INTO `chambre` (`id_chambre`, `numero_chambre`, `type`, `prix`, `statut`) VALUES
(1, 101, 'Simple', 350.00, 'Occupée'),
(2, 102, 'Double', 550.00, 'Occupée'),
(3, 201, 'Suite', 900.00, 'Disponible'),
(4, 202, 'Familiale', 750.00, 'Réservée');

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `id_client` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `tel` varchar(50) NOT NULL,
  `email` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`id_client`, `nom`, `prenom`, `tel`, `email`) VALUES
(1, 'elbahi', 'fatimazahra', '0622222222', 'fati@gmail.com'),
(2, 'Alaoui', 'Sara', '0611111111', 'sara@gmail.com'),
(3, 'amiri', 'zidane', '0600000000', 'zidane@gmail.com'),
(4, 'elyamani', 'Salma', '0689898989', 'salma@gmail.com');

-- --------------------------------------------------------

--
-- Structure de la table `paiement`
--

CREATE TABLE `paiement` (
  `_Id_paiement_` int(11) NOT NULL,
  `_date_paiement_` datetime NOT NULL,
  `montant` decimal(10,2) NOT NULL,
  `mode_paiement` varchar(50) NOT NULL,
  `id_reservation` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `paiement`
--

INSERT INTO `paiement` (`_Id_paiement_`, `_date_paiement_`, `montant`, `mode_paiement`, `id_reservation`) VALUES
(1, '2026-06-10 10:30:00', 1650.00, 'Carte bancaire', 1),
(2, '2026-06-11 12:00:00', 700.00, 'Espèces', 2),
(3, '2026-06-12 10:00:00', 2250.00, 'Virement', 3);

-- --------------------------------------------------------

--
-- Structure de la table `reservation_`
--

CREATE TABLE `reservation_` (
  `id_reservation` int(11) NOT NULL,
  `date_reservation` datetime NOT NULL,
  `date_arrivee_` datetime NOT NULL,
  `date_depart` datetime NOT NULL,
  `id_chambre` int(11) NOT NULL,
  `id_client` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `reservation_`
--

INSERT INTO `reservation_` (`id_reservation`, `date_reservation`, `date_arrivee_`, `date_depart`, `id_chambre`, `id_client`) VALUES
(1, '2026-06-10 10:00:00', '2026-06-15 14:00:00', '2026-06-18 12:00:00', 2, 1),
(2, '2026-06-11 11:30:00', '2026-06-20 14:00:00', '2026-06-22 12:00:00', 1, 2),
(3, '2026-06-12 09:15:00', '2026-06-25 14:00:00', '2026-06-28 12:00:00', 4, 3);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `chambre`
--
ALTER TABLE `chambre`
  ADD PRIMARY KEY (`id_chambre`);

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`id_client`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `paiement`
--
ALTER TABLE `paiement`
  ADD PRIMARY KEY (`_Id_paiement_`),
  ADD KEY `id_reservation` (`id_reservation`);

--
-- Index pour la table `reservation_`
--
ALTER TABLE `reservation_`
  ADD PRIMARY KEY (`id_reservation`),
  ADD KEY `id_chambre` (`id_chambre`),
  ADD KEY `id_client` (`id_client`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `paiement`
--
ALTER TABLE `paiement`
  ADD CONSTRAINT `paiement_ibfk_1` FOREIGN KEY (`id_reservation`) REFERENCES `reservation_` (`id_reservation`);

--
-- Contraintes pour la table `reservation_`
--
ALTER TABLE `reservation_`
  ADD CONSTRAINT `reservation__ibfk_1` FOREIGN KEY (`id_chambre`) REFERENCES `chambre` (`id_chambre`),
  ADD CONSTRAINT `reservation__ibfk_2` FOREIGN KEY (`id_client`) REFERENCES `client` (`id_client`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
