-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Wrz 03, 2025 at 02:46 PM
-- Wersja serwera: 10.4.28-MariaDB
-- Wersja PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `restauracja`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `dostawca`
--

CREATE TABLE `dostawca` (
  `id_dostawcy` int(11) NOT NULL,
  `imie` int(20) NOT NULL,
  `nazwisko` int(20) NOT NULL,
  `nr_telefonu` int(11) NOT NULL,
  `email` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `faktura`
--

CREATE TABLE `faktura` (
  `id_faktury` int(11) NOT NULL,
  `sposob_platnosci` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `klient`
--

CREATE TABLE `klient` (
  `id_klienta` int(11) NOT NULL,
  `imie` varchar(20) NOT NULL,
  `nazwisko` int(20) NOT NULL,
  `num_zamowienia` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(40) NOT NULL,
  `Cena` float NOT NULL,
  `Opis` varchar(150) NOT NULL,
  `zdjecie` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id`, `nazwa`, `Cena`, `Opis`, `zdjecie`) VALUES
(6, 'Pizza Diavola', 16.99, 'ciasta na pizzę, sosu pomidorowego, ostrego salami (często spianata), sera mozzarella i papryczek chili lub płatków chili', 'diavola.jpg'),
(8, 'Pizza Pepperoni', 15.99, 'Sos pomidorowy,ser,pepperoni,papryka,oliwki,cebula', 'pizzap.jpg'),
(9, 'carbonara', 14.99, 'ser mozzarella, sos śmietanowy, boczek, jajko.', 'carbonara.jpg');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `pracownicy`
--

CREATE TABLE `pracownicy` (
  `id` int(11) NOT NULL,
  `imie` varchar(20) NOT NULL,
  `nazwisko` varchar(20) NOT NULL,
  `stanowisko` varchar(20) NOT NULL,
  `miejscowosc` varchar(20) NOT NULL,
  `nr_telefon` int(11) NOT NULL,
  `email` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `zamowienia`
--

CREATE TABLE `zamowienia` (
  `id_zamowienia` int(11) NOT NULL,
  `nazwa_jedzenia` varchar(20) NOT NULL,
  `miejscowosc` varchar(20) NOT NULL,
  `ulica` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `zamowienia`
--

INSERT INTO `zamowienia` (`id_zamowienia`, `nazwa_jedzenia`, `miejscowosc`, `ulica`) VALUES
(3, '', '0', '0'),
(4, '', '0', '0'),
(5, '', '0', '0'),
(6, '', '0', '0'),
(7, '', '0', '0'),
(8, '', '0', '0'),
(9, '', '0', '0'),
(10, '', '0', '0'),
(11, '', '0', '0'),
(12, 'Pizza Diavola', '0', '0'),
(13, 'Pizza Diavola', '0', '0'),
(14, 'Pizza Diavola', '0', '0'),
(15, 'Pizza Diavola', '0', '0'),
(18, '', '', ''),
(19, '', '', ''),
(20, '', '', ''),
(21, '', '', ''),
(22, '', '', ''),
(23, '', '', ''),
(24, '', '', ''),
(25, '', '', ''),
(26, '', '', ''),
(27, '[value-2]', '[value-3]', '[value-4]'),
(28, '', '', ''),
(34, 'carbonara', 'toszek', 'wiejska'),
(35, 'carbonara', 'toszek', 'wiejska'),
(36, 'carbonara', 'toszek', 'wiejska'),
(37, 'carbonara', 'toszek', 'wiejska'),
(38, 'Pizza Diavola', 'toszek', 'wiejska'),
(39, 'Pizza Diavola', 'toszek', 'wiejska'),
(40, 'Pizza Diavola', 'toszek', 'wiejska'),
(41, 'Pizza Diavola', 'toszek', 'wiejska'),
(42, 'Pizza Diavola', 'toszek', 'wiejska'),
(43, 'Pizza Pepperoni', 'toszek', 'wiejska'),
(44, '', '', ''),
(45, 'Pizza Diavola', 'toszek', 'wiejska'),
(46, 'Pizza Diavola', 'toszek', 'wiejska'),
(47, 'Pizza Diavola', 'toszek', 'wiejska'),
(48, '', '', '');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `dostawca`
--
ALTER TABLE `dostawca`
  ADD PRIMARY KEY (`id_dostawcy`);

--
-- Indeksy dla tabeli `faktura`
--
ALTER TABLE `faktura`
  ADD PRIMARY KEY (`id_faktury`);

--
-- Indeksy dla tabeli `klient`
--
ALTER TABLE `klient`
  ADD PRIMARY KEY (`id_klienta`),
  ADD KEY `num_zamowienia` (`num_zamowienia`);

--
-- Indeksy dla tabeli `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `pracownicy`
--
ALTER TABLE `pracownicy`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `zamowienia`
--
ALTER TABLE `zamowienia`
  ADD PRIMARY KEY (`id_zamowienia`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dostawca`
--
ALTER TABLE `dostawca`
  MODIFY `id_dostawcy` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faktura`
--
ALTER TABLE `faktura`
  MODIFY `id_faktury` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `klient`
--
ALTER TABLE `klient`
  MODIFY `id_klienta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `pracownicy`
--
ALTER TABLE `pracownicy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `zamowienia`
--
ALTER TABLE `zamowienia`
  MODIFY `id_zamowienia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
