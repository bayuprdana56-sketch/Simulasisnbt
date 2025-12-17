-- phpMyAdmin SQL Dump
-- version 4.8.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Bulan Mei 2023 pada 04.04
-- Versi server: 10.1.37-MariaDB
-- Versi PHP: 5.6.39

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cat`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`id`, `email`, `pass`, `nama`) VALUES
(2, 'admin@admin.com', '21232f297a57a5a743894a0e4a801fc3', 'Admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal`
--

CREATE TABLE `jadwal` (
  `id` int(11) NOT NULL,
  `pin` varchar(10) NOT NULL,
  `ujian` varchar(255) NOT NULL,
  `tempat` varchar(225) NOT NULL,
  `tanggal_jam` datetime NOT NULL,
  `lama_ujian` int(11) NOT NULL,
  `jlh_peserta` int(11) NOT NULL,
  `kategori` varchar(225) NOT NULL,
  `bidang_soal` varchar(225) NOT NULL,
  `jlh_soal` varchar(255) NOT NULL,
  `grade` varchar(100) NOT NULL,
  `acak_soal` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `jadwal`
--

INSERT INTO `jadwal` (`id`, `pin`, `ujian`, `tempat`, `tanggal_jam`, `lama_ujian`, `jlh_peserta`, `kategori`, `bidang_soal`, `jlh_soal`, `grade`, `acak_soal`) VALUES
(1, '91960742', 'Simulasi', 'Online', '2022-04-28 16:00:00', 90, 100, 'BAGIAN I', 'TWK,TIU,TKP', '30,30,40', '80,65,126', 0),
(2, '91960741', 'Simulasi', 'Online', '2021-07-18 20:00:00', 90, 100, 'BAGIAN II', 'TWK,TIU,TKP', '30,30,40', '80,65,126', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `jawaban`
--

CREATE TABLE `jawaban` (
  `id` int(11) NOT NULL,
  `pin` varchar(100) NOT NULL,
  `waktu` datetime NOT NULL,
  `no_ujian` varchar(200) NOT NULL,
  `bidang_soal` varchar(100) NOT NULL,
  `id_soal` int(11) NOT NULL,
  `jawab` varchar(20) NOT NULL,
  `nilai` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `jawaban`
--

INSERT INTO `jawaban` (`id`, `pin`, `waktu`, `no_ujian`, `bidang_soal`, `id_soal`, `jawab`, `nilai`) VALUES
(1, '91960742', '2022-04-28 18:11:48', '63589', 'TWK', 27, 'd', 0),
(2, '91960742', '2022-04-28 18:11:53', '63589', 'TWK', 28, 'b', 0),
(3, '91960742', '2022-04-28 18:15:13', '63589', 'TKP', 86, 'c', 5),
(4, '91960742', '2022-04-28 18:15:15', '63589', 'TKP', 82, 'c', 2),
(5, '91960742', '2022-04-28 18:11:51', '63589', 'TWK', 10, 'd', 5),
(6, '91960742', '2022-04-28 18:11:55', '63589', 'TWK', 15, 'd', 0),
(7, '91960742', '2022-04-28 18:11:58', '63589', 'TWK', 4, 'e', 0),
(8, '91960742', '2022-04-28 18:12:00', '63589', 'TWK', 21, 'c', 0),
(9, '91960742', '2022-04-28 18:12:03', '63589', 'TWK', 14, 'e', 0),
(10, '91960742', '2022-04-28 18:08:35', '63589', 'TWK', 5, 'd', 0),
(11, '91960742', '2022-04-28 18:08:38', '63589', 'TWK', 24, 'd', 5),
(12, '91960742', '2022-04-28 18:08:41', '63589', 'TWK', 22, 'd', 0),
(13, '91960742', '2022-04-28 18:08:44', '63589', 'TWK', 30, 'a', 5),
(14, '91960742', '2022-04-28 18:08:46', '63589', 'TWK', 29, 'b', 0),
(15, '91960742', '2022-04-28 18:08:49', '63589', 'TWK', 12, 'd', 0),
(16, '91960742', '2022-04-28 18:08:52', '63589', 'TWK', 19, 'd', 5),
(17, '91960742', '2022-04-28 18:12:14', '63589', 'TWK', 3, 'b', 0),
(18, '91960742', '2022-04-28 18:12:17', '63589', 'TWK', 17, 'e', 0),
(19, '91960742', '2022-04-28 18:12:20', '63589', 'TWK', 13, 'e', 5),
(20, '91960742', '2022-04-28 18:12:23', '63589', 'TWK', 6, 'e', 0),
(21, '91960742', '2022-04-28 18:12:26', '63589', 'TWK', 11, 'e', 0),
(22, '91960742', '2022-04-28 18:12:36', '63589', 'TWK', 26, 'e', 0),
(23, '91960742', '2022-04-28 18:12:40', '63589', 'TWK', 7, 'd', 0),
(24, '91960742', '2022-04-28 18:12:43', '63589', 'TWK', 18, 'd', 0),
(25, '91960742', '2022-04-28 18:12:46', '63589', 'TWK', 23, 'd', 0),
(26, '91960742', '2022-04-28 18:12:49', '63589', 'TWK', 2, 'a', 0),
(27, '91960742', '2022-04-28 18:12:54', '63589', 'TWK', 8, 'c', 0),
(28, '91960742', '2022-04-28 18:12:59', '63589', 'TWK', 1, 'b', 0),
(29, '91960742', '2022-04-28 18:13:02', '63589', 'TWK', 25, 'e', 0),
(30, '91960742', '2022-04-28 18:13:12', '63589', 'TWK', 20, 'b', 0),
(31, '91960742', '2022-04-28 18:13:15', '63589', 'TWK', 9, 'd', 0),
(32, '91960742', '2022-04-28 18:13:18', '63589', 'TWK', 16, 'd', 0),
(33, '91960742', '2022-04-28 18:13:21', '63589', 'TIU', 53, 'd', 0),
(34, '91960742', '2022-04-28 18:13:24', '63589', 'TIU', 48, 'c', 0),
(35, '91960742', '2022-04-28 18:13:40', '63589', 'TIU', 50, 'c', 0),
(36, '91960742', '2022-04-28 18:13:43', '63589', 'TIU', 42, 'b', 0),
(37, '91960742', '2022-04-28 18:13:45', '63589', 'TIU', 43, 'd', 0),
(38, '91960742', '2022-04-28 18:13:48', '63589', 'TIU', 47, 'd', 5),
(39, '91960742', '2022-04-28 18:13:51', '63589', 'TIU', 54, 'c', 0),
(40, '91960742', '2022-04-28 18:13:59', '63589', 'TIU', 35, 'c', 0),
(41, '91960742', '2022-04-28 18:14:01', '63589', 'TIU', 44, 'b', 0),
(42, '91960742', '2022-04-28 18:14:05', '63589', 'TIU', 58, 'e', 0),
(43, '91960742', '2022-04-28 18:14:13', '63589', 'TIU', 34, 'a', 0),
(44, '91960742', '2022-04-28 18:14:27', '63589', 'TIU', 39, 'c', 0),
(45, '91960742', '2022-04-28 18:14:30', '63589', 'TIU', 41, 'd', 5),
(46, '91960742', '2022-04-28 18:14:33', '63589', 'TIU', 56, 'd', 0),
(47, '91960742', '2022-04-28 18:14:35', '63589', 'TIU', 57, 'c', 0),
(48, '91960742', '2022-04-28 18:14:37', '63589', 'TIU', 55, 'b', 0),
(49, '91960742', '2022-04-28 18:14:38', '63589', 'TIU', 31, 'c', 0),
(50, '91960742', '2022-04-28 18:14:39', '63589', 'TIU', 37, 'd', 5),
(51, '91960742', '2022-04-28 18:14:40', '63589', 'TIU', 38, 'b', 0),
(52, '91960742', '2022-04-28 18:14:41', '63589', 'TIU', 52, 'a', 0),
(53, '91960742', '2022-04-28 18:14:43', '63589', 'TIU', 40, 'c', 0),
(54, '91960742', '2022-04-28 18:14:44', '63589', 'TIU', 45, 'd', 0),
(55, '91960742', '2022-04-28 18:14:47', '63589', 'TIU', 59, 'a', 0),
(56, '91960742', '2022-04-28 18:14:48', '63589', 'TIU', 51, 'd', 0),
(57, '91960742', '2022-04-28 18:14:49', '63589', 'TIU', 33, 'd', 0),
(58, '91960742', '2022-04-28 18:14:50', '63589', 'TIU', 36, 'd', 0),
(59, '91960742', '2022-04-28 18:14:51', '63589', 'TIU', 46, 'c', 5),
(60, '91960742', '2022-04-28 18:14:52', '63589', 'TIU', 49, 'c', 0),
(61, '91960742', '2022-04-28 18:14:55', '63589', 'TIU', 60, 'd', 0),
(62, '91960742', '2022-04-28 18:14:56', '63589', 'TIU', 32, 'd', 5),
(63, '91960742', '2022-04-28 18:14:57', '63589', 'TKP', 63, 'c', 2),
(64, '91960742', '2022-04-28 18:14:58', '63589', 'TKP', 89, 'c', 2),
(65, '91960742', '2022-04-28 18:14:59', '63589', 'TKP', 73, 'c', 1),
(66, '91960742', '2022-04-28 18:15:00', '63589', 'TKP', 91, 'c', 4),
(67, '91960742', '2022-04-28 18:15:00', '63589', 'TKP', 97, 'c', 3),
(68, '91960742', '2022-04-28 18:15:01', '63589', 'TKP', 81, 'c', 5),
(69, '91960742', '2022-04-28 18:15:02', '63589', 'TKP', 66, 'c', 4),
(70, '91960742', '2022-04-28 18:15:03', '63589', 'TKP', 88, 'c', 3),
(71, '91960742', '2022-04-28 18:15:03', '63589', 'TKP', 76, 'c', 1),
(72, '91960742', '2022-04-28 18:15:04', '63589', 'TKP', 92, 'c', 5),
(73, '91960742', '2022-04-28 18:15:05', '63589', 'TKP', 62, 'c', 5),
(74, '91960742', '2022-04-28 18:15:06', '63589', 'TKP', 95, 'c', 5),
(75, '91960742', '2022-04-28 18:15:07', '63589', 'TKP', 96, 'c', 3),
(76, '91960742', '2022-04-28 18:15:07', '63589', 'TKP', 75, 'c', 3),
(77, '91960742', '2022-04-28 18:15:08', '63589', 'TKP', 99, 'c', 5),
(78, '91960742', '2022-04-28 18:15:09', '63589', 'TKP', 83, 'b', 3),
(79, '91960742', '2022-04-28 18:15:11', '63589', 'TKP', 72, 'c', 1),
(80, '91960742', '2022-04-28 18:15:11', '63589', 'TKP', 94, 'd', 2),
(81, '91960742', '2022-04-28 18:15:12', '63589', 'TKP', 68, 'd', 2),
(82, '91960742', '2022-04-28 18:15:13', '63589', 'TKP', 70, 'c', 5),
(83, '91960742', '2022-04-28 18:15:15', '63589', 'TKP', 65, 'c', 2),
(84, '91960742', '2022-04-28 18:15:17', '63589', 'TKP', 100, 'c', 4),
(85, '91960742', '2022-04-28 18:15:17', '63589', 'TKP', 69, 'c', 3),
(86, '91960742', '2022-04-28 18:15:18', '63589', 'TKP', 90, 'c', 5),
(87, '91960742', '2022-04-28 18:15:19', '63589', 'TKP', 84, 'd', 4),
(88, '91960742', '2022-04-28 18:15:20', '63589', 'TKP', 77, 'c', 5),
(89, '91960742', '2022-04-28 18:15:21', '63589', 'TKP', 80, 'd', 2),
(90, '91960742', '2022-04-28 18:15:22', '63589', 'TKP', 74, 'd', 4),
(91, '91960742', '2022-04-28 18:15:23', '63589', 'TKP', 93, 'd', 5),
(92, '91960742', '2022-04-28 18:15:24', '63589', 'TKP', 78, 'c', 1),
(93, '91960742', '2022-04-28 18:15:25', '63589', 'TKP', 79, 'c', 1),
(94, '91960742', '2022-04-28 18:15:27', '63589', 'TKP', 71, 'c', 3),
(95, '91960742', '2022-04-28 18:15:29', '63589', 'TKP', 85, 'c', 3),
(96, '91960742', '2022-04-28 18:15:30', '63589', 'TKP', 64, 'c', 4),
(97, '91960742', '2022-04-28 18:15:30', '63589', 'TKP', 98, 'c', 5),
(98, '91960742', '2022-04-28 18:15:31', '63589', 'TKP', 87, 'c', 4),
(99, '91960742', '2022-04-28 18:15:33', '63589', 'TKP', 61, 'b', 3),
(100, '91960742', '2022-04-28 18:18:31', '63589', 'TKP', 67, 'e', 2),
(101, '91960742', '2022-04-28 18:20:40', '40702', 'TWK', 17, 'a', 0),
(102, '91960742', '2022-04-28 18:21:01', '40702', 'TIU', 50, 'c', 0),
(103, '91960742', '2022-04-28 18:21:05', '40702', 'TKP', 92, 'd', 4),
(104, '91960742', '2023-02-26 18:29:57', '47890', 'TWK', 24, 'a', 0),
(105, '91960742', '2023-02-26 18:30:01', '47890', 'TWK', 28, 'c', 0),
(106, '91960742', '2023-02-26 18:30:06', '47890', 'TIU', 32, 'c', 0),
(107, '91960742', '2023-02-26 18:30:11', '47890', 'TIU', 38, 'd', 0),
(108, '91960742', '2023-02-26 18:30:16', '47890', 'TIU', 47, 'd', 5),
(109, '91960742', '2023-02-26 18:30:21', '47890', 'TKP', 83, 'c', 2),
(110, '91960742', '2023-02-26 18:30:24', '47890', 'TKP', 68, 'd', 2),
(111, '91960742', '2023-02-26 18:30:27', '47890', 'TKP', 96, 'd', 1),
(112, '91960741', '2023-02-26 18:35:07', '40702', 'TWK', 101, 'd', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `log`
--

CREATE TABLE `log` (
  `id` int(11) NOT NULL,
  `user` int(11) NOT NULL,
  `tgl` datetime NOT NULL,
  `action` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `log`
--

INSERT INTO `log` (`id`, `user`, `tgl`, `action`) VALUES
(1, 2, '2021-05-28 14:25:41', 'Edit soal 28'),
(2, 2, '2021-05-28 14:43:18', 'Tambah Jadwal Ujian Simulasi'),
(3, 2, '2021-05-28 14:44:06', 'Tambah peserta 1'),
(4, 2, '2021-05-28 14:51:08', 'Edit soal 1'),
(5, 2, '2021-05-28 14:52:34', 'Edit soal 28'),
(6, 2, '2021-05-28 14:54:36', 'Edit soal 29'),
(7, 2, '2021-05-28 15:24:31', 'Edit Jadwal Ujian Simulasi'),
(8, 2, '2021-05-28 15:27:09', 'Edit Jadwal Ujian Simulasi'),
(9, 2, '2021-05-28 15:34:22', 'Edit Jadwal Ujian Simulasi'),
(10, 2, '2021-05-28 15:37:44', 'Edit soal 2'),
(11, 2, '2021-05-28 15:44:52', 'Edit soal 2'),
(12, 2, '2021-05-28 20:34:06', 'Edit soal 41'),
(13, 2, '2021-05-28 20:35:22', 'Edit soal 41'),
(14, 2, '2021-05-28 20:36:35', 'Edit soal 42'),
(15, 2, '2021-05-28 20:38:24', 'Edit soal 43'),
(16, 2, '2021-05-28 20:39:58', 'Edit soal 44'),
(17, 2, '2021-05-28 21:32:21', 'Edit peserta 1'),
(18, 2, '2021-05-28 21:33:02', 'Edit peserta 1'),
(19, 2, '2021-05-29 12:37:43', 'Tambah peserta 2'),
(20, 2, '2021-05-29 12:38:12', 'Edit peserta 2'),
(21, 2, '2021-05-29 14:55:04', 'Edit peserta 2'),
(22, 2, '2021-05-29 15:19:27', 'Edit peserta 2'),
(23, 2, '2021-06-01 11:31:30', 'Edit peserta 4'),
(24, 2, '2021-06-01 11:32:20', 'Edit peserta 4'),
(25, 2, '2021-06-01 11:32:34', 'Edit peserta 4'),
(26, 2, '2021-07-18 13:59:32', 'Tambah soal 101'),
(27, 2, '2021-07-18 14:01:23', 'Edit Jadwal Ujian Simulasi'),
(28, 2, '2021-08-05 16:27:20', 'Edit Jadwal Ujian Simulasi'),
(29, 2, '2021-08-13 16:41:37', 'Tambah peserta 5'),
(30, 2, '2021-08-13 16:42:06', 'Edit peserta 5'),
(31, 2, '2021-08-20 17:31:28', 'Edit soal 1'),
(32, 2, '2022-02-22 18:54:02', 'Tambah peserta 6'),
(33, 2, '2022-02-22 18:57:35', 'Tambah Jadwal Ujian BAG'),
(34, 2, '2022-02-22 18:58:11', 'Edit Jadwal Ujian BAG'),
(35, 2, '2022-04-28 17:59:25', 'Tambah peserta 1'),
(36, 2, '2022-04-28 18:00:23', 'Edit Jadwal Ujian Simulasi'),
(37, 2, '2022-04-28 18:00:58', 'Edit Jadwal Ujian Simulasi'),
(38, 2, '2022-04-28 18:02:21', 'Edit Jadwal Ujian Simulasi'),
(39, 2, '2022-04-28 18:02:53', 'Edit Jadwal Ujian Simulasi'),
(40, 2, '2022-04-28 18:20:14', 'Tambah peserta 2'),
(41, 2, '2022-04-28 18:23:45', 'Edit admin '),
(42, 2, '2022-04-28 18:23:57', 'gantipass admin 2'),
(43, 2, '2023-02-26 18:29:28', 'Tambah peserta 3'),
(44, 2, '2023-05-06 08:27:28', 'Tambah peserta 4');

-- --------------------------------------------------------

--
-- Struktur dari tabel `parameter`
--

CREATE TABLE `parameter` (
  `id` int(11) NOT NULL,
  `param` varchar(255) NOT NULL,
  `ket` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `parameter`
--

INSERT INTO `parameter` (`id`, `param`, `ket`) VALUES
(9, 'PENDIDIKAN', 'STRATA 3'),
(10, 'PENDIDIKAN', 'STRATA 2'),
(11, 'PENDIDIKAN', 'STRATA 1'),
(12, 'PENDIDIKAN', 'AK IV'),
(13, 'PENDIDIKAN', 'DIPLOMA 4'),
(14, 'PENDIDIKAN', 'DIPLOMA 3'),
(15, 'PENDIDIKAN', 'DIPLOMA 2'),
(16, 'PENDIDIKAN', 'DIPLOMA 1'),
(17, 'PENDIDIKAN', 'SLTA'),
(18, 'PENDIDIKAN', 'SLTP'),
(19, 'PENDIDIKAN', 'SD'),
(20, 'PENDIDIKAN', 'PAKET C'),
(21, 'PENDIDIKAN', 'PAKET B'),
(22, 'PENDIDIKAN', 'HOME SCHOOLING'),
(32, 'kategori', 'BAGIAN I'),
(34, 'bidang_soal', 'TWK'),
(35, 'bidang_soal', 'TIU'),
(36, 'bidang_soal', 'TKP'),
(37, 'kategori', 'BAGIAN II');

-- --------------------------------------------------------

--
-- Struktur dari tabel `peserta`
--

CREATE TABLE `peserta` (
  `id` int(11) NOT NULL,
  `no_ujian` varchar(200) NOT NULL,
  `nama` text NOT NULL,
  `tempat` varchar(225) NOT NULL,
  `tgl_lahir` date NOT NULL,
  `asal_ujian` varchar(255) NOT NULL,
  `kategori` varchar(225) NOT NULL,
  `pendidikan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `peserta`
--

INSERT INTO `peserta` (`id`, `no_ujian`, `nama`, `tempat`, `tgl_lahir`, `asal_ujian`, `kategori`, `pendidikan`) VALUES
(1, '63589', 'NURMIAN MANIK', 'ONLINE', '2022-04-25', 'CPNS ', 'BAGIAN I', 'SLTA'),
(2, '40702', 'Moh. Mahfud MD', 'ONLINE', '2022-04-26', 'CPNS ', 'BAGIAN I', 'SLTA'),
(3, '47890', 'Parlindungan', 'On', '2023-02-12', 'Test Online', 'BAGIAN I', 'SLTA'),
(4, '82311', 'Riska Banurea', 'On', '2023-05-07', 'Test Online', 'BAGIAN I', 'SLTA');

-- --------------------------------------------------------

--
-- Struktur dari tabel `selesai`
--

CREATE TABLE `selesai` (
  `id` int(11) NOT NULL,
  `pin` varchar(100) NOT NULL,
  `no_ujian` varchar(200) NOT NULL,
  `soal` text NOT NULL,
  `waktu_mulai` datetime NOT NULL,
  `waktu_selesai` datetime NOT NULL,
  `ket` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `selesai`
--

INSERT INTO `selesai` (`id`, `pin`, `no_ujian`, `soal`, `waktu_mulai`, `waktu_selesai`, `ket`) VALUES
(31, '91960742', '63589', '27,10,28,15,4,21,14,5,24,22,30,29,12,19,3,17,13,6,11,26,7,18,23,2,8,1,25,20,9,16,53,48,50,42,43,47,54,35,44,58,34,39,41,56,57,55,31,37,38,52,40,45,59,51,33,36,46,49,60,32,63,89,73,91,97,81,66,88,76,92,62,95,96,75,99,83,72,94,68,70,86,82,65,100,69,90,84,77,80,74,93,78,79,71,85,64,98,87,61,67', '2022-04-28 18:03:45', '2022-04-28 18:18:35', 'Selesai'),
(32, '91960742', '40702', '17,5,22,4,3,12,24,29,26,1,18,11,23,9,25,30,10,13,7,8,27,14,19,2,15,20,16,28,21,6,40,51,55,31,56,44,42,34,53,43,57,60,54,37,35,52,47,36,58,45,38,41,48,46,39,49,59,32,50,33,100,76,90,78,94,82,72,88,85,93,91,81,62,89,96,68,80,67,98,77,97,64,61,69,75,66,74,71,99,70,86,95,84,73,65,83,87,63,79,92', '2022-04-28 18:20:34', '2022-04-28 18:21:09', 'Selesai'),
(33, '91960742', '47890', '24,28,2,15,9,18,4,22,19,27,25,29,12,11,21,26,5,7,10,6,16,17,13,20,8,30,1,3,23,14,51,39,60,32,34,38,47,45,37,49,50,54,52,59,58,36,53,40,55,48,31,43,44,56,33,57,35,46,42,41,76,95,65,69,74,98,72,62,84,100,85,71,79,77,73,82,81,97,90,93,87,92,64,78,86,63,80,88,83,68,96,70,99,91,66,67,61,89,75,94', '2023-02-26 18:29:49', '2023-02-26 18:30:32', 'Selesai'),
(34, '91960741', '40702', '101', '2023-02-26 18:35:01', '2023-02-26 18:35:14', 'Selesai'),
(35, '91960742', '82311', '16,13,26,7,19,17,22,1,29,25,30,15,8,6,27,20,10,9,4,5,11,2,21,3,18,24,12,23,28,14,48,58,55,34,52,42,59,60,35,44,37,53,40,47,36,41,51,33,49,38,45,39,54,57,50,56,43,32,46,31,62,70,100,97,90,89,65,96,81,80,94,93,83,68,82,72,92,87,99,85,66,84,63,75,95,79,71,74,98,77,86,64,69,61,88,76,91,67,78,73', '2023-05-06 08:27:46', '0000-00-00 00:00:00', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `soal`
--

CREATE TABLE `soal` (
  `id` int(11) NOT NULL,
  `kategori` varchar(255) NOT NULL,
  `pendidikan` varchar(100) NOT NULL,
  `bidang_soal` varchar(255) NOT NULL,
  `pertanyaan` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `gambar_soal` varchar(225) DEFAULT NULL,
  `opt_a` text NOT NULL,
  `gambar_a` varchar(225) DEFAULT NULL,
  `nilai_a` int(11) NOT NULL,
  `opt_b` text NOT NULL,
  `gambar_b` varchar(225) DEFAULT NULL,
  `nilai_b` int(11) NOT NULL,
  `opt_c` text NOT NULL,
  `gambar_c` varchar(255) DEFAULT NULL,
  `nilai_c` int(11) NOT NULL,
  `opt_d` text NOT NULL,
  `gambar_d` varchar(255) DEFAULT NULL,
  `nilai_d` int(11) NOT NULL,
  `opt_e` text NOT NULL,
  `gambar_e` varchar(225) DEFAULT NULL,
  `nilai_e` int(11) NOT NULL,
  `pembahasan` text NOT NULL,
  `gbr_pembahasan` varchar(225) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `soal`
--

INSERT INTO `soal` (`id`, `kategori`, `pendidikan`, `bidang_soal`, `pertanyaan`, `gambar_soal`, `opt_a`, `gambar_a`, `nilai_a`, `opt_b`, `gambar_b`, `nilai_b`, `opt_c`, `gambar_c`, `nilai_c`, `opt_d`, `gambar_d`, `nilai_d`, `opt_e`, `gambar_e`, `nilai_e`, `pembahasan`, `gbr_pembahasan`) VALUES
(1, 'BAGIAN I', 'SLTA', 'TWK', '<p>Pancasila disahkan oleh PPKI sebagai dasar filsafat negara Republik Indonesia pada tanggal <img xss=removed></p>\r\n', '', '<p>15 Agustus 1945</p>\r\n', '', 0, '<p>1 7 Agustus 1945</p>\r\n', '', 0, '<p>18 Agustus 1945</p>\r\n', '', 5, '<p>22 Juni 1945</p>\r\n', '', 0, '<p>26 Juni 1945</p>\r\n', '', 0, 'Sehari setelah kemerdekaan Indonesia pada tanggal 18 Agustus 1945 dalam sidang resmi PPKI, Pancasila dibahas, disempurnakan,danakhirnyadisahkan oleh PPKI sebagai dasar filsafat negara Republik Indonesia. Jawaban: C', ''),
(2, 'BAGIAN I', 'SLTA', 'TWK', '<p>Pancasila sebagai dasar negara pada hakikatnya telah menjadikan bangsa Indonesia ber-Pancasila dalam tiga prakarsa atau tiga asas, yaitu</p>\r\n', '', '<p>ketuhanan, kemanusiaan, persatuan</p>\r\n', '', 0, '<p>kemanusiaan, persatuan, kerakyatan</p>\r\n', '', 0, '<p>persatuan, kerakyatan, keadilan</p>\r\n', '', 0, '<p>kerakyatan, keadilan, kebudayaan</p>\r\n', '', 0, '<p>kebudayaan, religius, kenegaraan</p>\r\n', '', 5, 'Asas kebudayaan, secara yuridis Pancasila telah dimiliki oleh bangsa Indonesia dalam hal adat-istiadat dan kebudayaan.\r\nAsas religius, toleransi beragama yang didasarkan pada nilai-nilai religius telah mengakar kuat dalam kehidupan sehari-hari masyarakat Indonesia.\r\nAsas kenegaraan, karena Pancasila merupakan jati diri bangsa dan disahkan menjadi dasar negara, maka secara langsung bangsa Indonesia ber- Pancasila sebagai asas kenegaraan. \r\nJawaban: E', ''),
(3, 'BAGIAN I', 'SLTA', 'TWK', 'Ideologi secara umum adalah suatu kumpulan gagasan, ide, keyakinan, serta kepercayaan yang bersifat sistematis  yang  mengarahkan tingkah laku seseorang dalam berbagai bidang kehidupan. Sebagai ideologi, Pancasila termasuk ke dalam ideologi terbuka karena ...', '', 'nilai-nilai dan cita-cita dihasilkan dari pemikiran individu atau kelompok yang berkuasa dan masyarakatnya berkorban demi ideologinya', '', 0, 'menolak reformasi', '', 0, 'masyarakat harus taat kepada ideologi elite penguasa', '', 0, 'penguasa bertanggung jawab pada masyarakat sebagai pengemban amanat rakyat', '', 5, 'totaliter', '', 0, 'Ciri-ciri ideologi terbuka adalah:\n• nilai-nilai dan cita-cita digali dari kekayaan adat istiadat, budaya, dan religius masyarakatnya\n• menerima reformasi\n• penguasa bertanggung jawab pada masyarakat sebagai pengemban amanat rakyat\njawaban: D', ''),
(4, 'BAGIAN I', 'SLTA', 'TWK', 'Pancasila sebagai suatu ideologi tidak bersifat kaku dan tertutup, namun bersifat reformatif, dinamis, dan terbuka. Hal ini dimaksudkan bahwa ideologi Pancasila adalah bersifat ....', '', 'aktual, statis, dan antisipatif', '', 0, 'aktual, dinamis, dan antisipatif', '', 0, 'faktual, statis, dan pragmatis', '', 0, 'faktual, dinamis, dan preventif', '', 5, 'aktual, statis, dan responsif', '', 0, 'Ideologi Pancasila bersifat aktual, dinamis, antisipatif, dan senantiasa mampu menyesuaikan dengan perkembangan zaman, ilmu pengetahuan dan teknologi, serta dinamika perkembangan aspirasi masyarakat. Keterbukaan ideologi Pancasila bukan berarti mengubah nilai-nilai dasar yang terkandung di dalamnya, namun mengeksplisitkan wawasannya secara lebih konkret sehingga memiliki kemampuan yang reformatif untuk memecahkan masalah-masalah aktual yang selalu berkembang.\njawaban: B', ''),
(5, 'BAGIAN I', 'SLTA', 'TWK', 'Ideologi Pancasila berdasar pada hakikat sifat kodrat manusia sebagai makhluk individu dan makhluk sosial. Oleh karena itu, ideologi Pancasila mengakui kebebasan hak- hak masyarakat. Kebebasan manusia dalam rangka demokrasi tidak melampaui hakikat nilai-nilai ....', '', 'ketuhanan', '', 5, 'kemanusiaan', '', 0, 'persatuan', '', 0, 'kerakyatan', '', 0, 'keadilan', '', 0, 'Manusia menurut Pancasila memiliki kodrat sebagai makhluk pribadi dan sebagai makhluk Tuhan Yang Maha Esa sehingga nilai-nilai ketuhanan senantiasa menjiwai kehidupan manusia dalam hidup bernegara dan bermasyarakat. Kebebasan manusia dalam rangka demokrasi tidak melampaui hakikat nilai-nilai ketuhanan. Bahkan, nilai ketuhanan terjelma dalam bentuk moral dalam ekspresi kebebasan manusia.\njawaban: A', ''),
(6, 'BAGIAN I', 'SLTA', 'TWK', 'Teks-teksyang termuat dalam konstitusi yang kemudian dikenal sebagai UUD 1945 adalah hasil perumusan apa yang terjadi di dalam kehidupan bermasyarakat. Keberadaan konstitusi dalam negara pada prinsipnya untuk', '', 'membatasi kekuasaan pemerintah', '', 5, 'memberikan kekuasaan tak terbatas pada pemerintah', '', 0, 'jaminan atas kewajiban politik rakyat', '', 0, 'kekuasaan parlemen  di  atas lembaga hukum', '', 0, 'kekuasaan hukum di  atas parlemen', '', 0, 'Makna konstitusi tidak sekadar naskah yang memuat ketentuan hukum dasar. Di dalamnya terkandung kehidupan sosial politik suatu bangsa yang menjadi pedoman bernegara. Keberadaan konstitusi dalam negara pada prinsipnya untuk membatasi kekuasaan pemerintah dan jaminan atas hak politik rakyat. Kekuasaan pemerintah diimbangi dengan kekuasaan parlemen dan Iembaga- lembaga hukum.\njawaban: A', ''),
(7, 'BAGIAN I', 'SLTA', 'TWK', 'Konstitusi Indonesia yang dikenal sebagai UUD 1945 dalam konteks klasifikasi konstitusi adalah konstitusi yang ....', '', 'tertulis, fleksibel, solid', '', 0, 'tidak tertulis, fleksibel, rigid', '', 0, 'tertulis, fleksibel, rigid', '', 5, 'tidak tertulis, toleran, rigid', '', 0, 'tertulis, toleran, solid', '', 0, 'Konstitusi Indonesia yang dikenal sebagai UUD 1945 dalam konteks klasifikasi konstitusi adalah konstitusi yang tertulis, fleksibel, dan rigid. Tertulis karena terdokumen dalam naskah, fleksibel karena hanya memuat 3Z pasal yang bisa mengikuti perkembangan zaman, dan rigid karena sulit cara merubahnya.\nJawaban: C', ''),
(8, 'BAGIAN I', 'SLTA', 'TWK', 'UUD 1945 sebagai hukum dasar Negara Kesatuan Republik Indonesia dipenuhi perdebatan yang sengit pada proses pembentukannya, terutama antara para founding fathers sebagai berikut, kecuali', '', 'Soepomo', '', 0, 'Muhammad Hatta', '', 0, 'Muhammad Yamin', '', 0, 'Soekarno', '', 0, 'H.O.S. Tjokroaminoto', '', 5, 'Sebagai negara yang baru merdeka pada tahun 1945, para founding fathers Indonesia telah merancangkan UUD 1945 sebagai hukum dasar Negara Kesatuan Republik Indonesia, walaupun tidak dapat dipungkiri bahwa pembentukannya dipenuhi perdebatan sengit, terutama antara Soepomo, Muhammad Hatta, Muhammad Yamin, dan Soekarno.\njawaban: E', ''),
(9, 'BAGIAN I', 'SLTA', 'TWK', 'Pada masa awal kemerdekaan, negara Indonesia belum mempunyai infrapolitik lengkap, yaitu Iembaga- lembaga negara yang mestinya ada sesuai ketentuan UUD 1945. Berdasarkan aturan peralihan pasal IV kekuasaan lembaga negara dijalankan oleh ...', '', 'perdana menteri', '', 0, 'presiden', '', 5, 'wakil presiden', '', 0, 'BPUPKI', '', 0, 'PPKI', '', 0, 'Berdasarkan aturan peralihan pasal IV, “Sebelum Majelis Permusyawaratan Rakyat, Dewan Perwakilan Rakyat, dan Dewan Pertimbangan Agung dibentuk berdasarkan Undang-Undang Dasar ini, segala kekuasaannya dijalankan oleh presiden dengan bantuan sebuah komite nasional.\"\nJawaban: B', ''),
(10, 'BAGIAN I', 'SLTA', 'TWK', 'Problem awal dalam penyelenggaraan negarajustrumengingkari dibentuknya UUD 1945 yang berkeinginan adanya', '', 'stabilitas ekonomi', '', 0, 'swasembada pangan', '', 0, 'pemusatan kekuasaan', '', 0, 'pembatasan kekuasaan', '', 5, 'kontrol sosial', '', 0, 'Problem awal dalam penyelenggaraan negara justru mengingkari dibentuknya UUD 1945 yang berkeinginan adanya pembatasan kekuasaan, sebab UUD 1945 yang mestinya berpaham konstitusionalisme justru membuka peluang terjadi pemusatan kekuasaan kepada presiden dengan memberi kekuasaan segala fungsi negara, yaitu fungsi eksekutif, legislatif, dan pertimbangan kepada presiden.\njawaban: D', ''),
(11, 'BAGIAN I', 'SLTA', 'TWK', 'Berdasarkan wujud atau bentuknya, penggolongan tata hukum di Indonesia terdiri atas hukum tertulis dan hukum tidak tertulis. Berikut adalah contoh hukum tertulis, kecuali ....', '', 'hukum pidana', '', 0, 'hukum perdata', '', 0, 'hukum adat', '', 5, 'hukum dagang', '', 0, 'hukum tata usaha negara', '', 0, 'Hukum tertulis adalah hukum yang dicantumkan dalam bentuk peraturan perundang-undangan. Hukum tertulis ini  dapat  dibedakan  menjadi dua macam yaitu: hukum tertulis yang dikodifikasikan(hukumpidana, hukum perdata, hukum dagang, hukum tata usaha negara) dan hukum tertulis yang tidak dikodifikasikan (undang-undang, peraturan pemerintah, keputusan presiden kepres).\nJawaban: C', ''),
(12, 'BAGIAN I', 'SLTA', 'TWK', 'Hukum perdata adalah hukum yang mengatur hubungan antara orang yang satu dengan orang yang lain dengan menitikberatkan kepada kepentingan perseorangan. Ciri-ciri hukum perdata adalah sebagai berikut, kecuali', '', 'mengatur hubungan antara anggota masyarakat dengan negara yang mengatur tata tertib masyarakatnya', '', 5, 'mengatur hubungan antara orang yang satu dengan orang yang Iain', '', 0, 'mengatur hukum keluarga, hukum harta kekayaan, dan hukum waris', '', 0, 'korban berlaku sebagai penggugat', '', 0, 'tersangka berlaku sebagai tergugat', '', 0, 'Ciri- ciri hukum perdata:\n• mengatur hubungan antara orang yang satu dengan orang yang lain\n• mengatur hukum keluarga, hukum harta kekayaan, dan hukum waris\n• proses pengadilan didasarkan\npada pengaduan dari pihak yang\nmerasa dirugikan (korban).\n• korban berlaku sebagai penggugat\n• tersangka berlaku sebagai\ntergugat.\nJawaban: A', ''),
(13, 'BAGIAN I', 'SLTA', 'TWK', 'Sumber hukum Indonesia dibagi menjadi dua, yaitu sumber hukum material dan sumber hukum formal. Berikut yang termasuk sumber hukum formal, kecuali', '', 'undang-undang', '', 0, 'kebiasaan', '', 0, 'keputusan-keputusan hakim', '', 0, 'traktat', '', 0, 'Pancasila', '', 5, 'Sumber hukum formal adalah tempat di mana dapat ditemukan aturan- aturan dan ketentuan-ketentuan mengenai hukum tertentu. Berikut yang termasuk sumber hukum formal:\n• undang-undang (statute)\n• kebiasaan (cus(om)\n• keputusan-keputusan hakim\n(yurisprudentie)\n• traktat (treaty)\n• pendapat sarjana hukum (doktrin)\njawaban: E', ''),
(14, 'BAGIAN I', 'SLTA', 'TWK', 'Masalah-masalah yang menjadi jangkauan pengadilan tata usaha negara adalah sebagai berikut, kecuali', '', 'bidang ekonomi', '', 0, 'bidang politik', '', 0, 'bidang sosial', '', 0, 'bidang hak asasi manusia', '', 0, 'bidang umum', '', 0, 'Masalah-masalah yang menjadi jangkauan pengadilan tata usaha negara adalah sebagai berikut: • Bidangekonomi,yaitupermohonan yang berkaitan dengan perpajakan, hak merek, agraria.\n• Bidang sosial, yaitu permohonan terhadap keputusan administrasi tentang penolakan permohonan suatu izin.\n• Bidang hak asasi manusia, yaitu permohonan yang berkaitan dengan pencabutan hak milik seseorang serta penangkapan dan penahanan yang tidak sesuai dengan prosedur hukum.\n• Bidang umum, yaitu permohonan\nyang berhubungan dengan status atau kedudukan seseorang seperti bidang kepegawaian  dan lain-lain.\nJawaban: B', ''),
(15, 'BAGIAN I', 'SLTA', 'TWK', 'Kekuasaan tidak berasal dari kekuasan lain yang lebih tinggi adalah pengertian dari sifat kedaulatan ....', '', 'asli', '', 5, 'abadi', '', 0, 'tunggal', '', 0, 'tidak terbatas', '', 0, 'terbatas', '', 0, 'Sifat kedaulatan menurut Jean Bodin\nsebagai berikut.\n• Asli: kekuasaan tidak berasal dari kekuasaan lain yang lebih tinggi. • Abadi: kekuasaan itu tetap ada selama negara itu berdiri meskipun pemegangkedaulatannyaberganti- ganti.\n• Tunggal: kekuasaan merupakan satu-satunya kekuasaan tertinggi dalam negarayangtidak diserahkan atau dibagi-bagi kepada badan lain.\n• Tidak terbatas: kekuasaan itu tidak dapat dibatasi oleh kekuasaan lain. Jawaban: A', ''),
(16, 'BAGIAN I', 'SLTA', 'TWK', 'Sejalan dengan perubahan politik pemerintah kolonial, Wahidin Sudirohusodo, yang sejak tahun 1901 menjadi redaktur majalah Retnodhumilah, melalui majalahnya mempropagandakan pentingnya ....', '', 'kesehatan', '', 0, 'koperasi', '', 0, 'pendidikan', '', 5, 'politik', '', 0, 'militer', '', 0, 'Sejalan dengan perubahan  politik pemerintah kolonial yang hendak memajukan bidang pendidikan, dokter Wahidin Sudirohusodo yang sejak tahun 1901 menjadi redaktur majalah Retnodhumilah, melalui majalahnya ia mempropagandakan pentingnya pendidikan. Menurut pendapatnya bahwa pendidikan merupakan kunci kemajuan, diperlukan pendidikan secukupnya bagi kalangan luas orang pribumi. la mempropagandakan tentang pemberian beasiswa bagi pemuda-pemuda yang pandai tetapi tidak mampu.\njawaban: C', ''),
(17, 'BAGIAN I', 'SLTA', 'TWK', 'Pada tanggal 20 Mei 1908 di STOVIA (School not Opleiding voor Inlandsche ArtSen) oleh pelajar-pelajar di sana, didirikan organisasi bernama Budi Utomo dengan ketuanya adalah', '', 'Wahidin Sudirohusodo', '', 0, 'Sutomo', '', 5, 'Suraji', '', 0, 'Gunawan Mangunkusumo', '', 0, 'Pangeran Ario Noto Dirojo', '', 0, 'Sejak tahun 1906, Wahidin Sudirohusodo melakukan perjalanan berkeliling pulau Jawa untuk mempropagandakan cita-citanya. la yang didampingi Pangeran Ario Noto Dirojo, putra Paku Alam V, mula-mula mendekati para priyayi yang lebih tua dan lebih tinggi, khususnya bupati yang kaya dan berpengaruh. Pada akhir tahun 1907 dalam perjalanannya yang jauh, ia berhenti dan beristirahat di Jakarta. Ketika berada di Jakarta, ia diundang Sutomo dan  Suraji ke STOVIA (School too Opleiding voor InlandSche ArtSen) untuk mendengarkan gagasan-gagasannya. Demikianlah pada tanggal 20 Mei 1908 di STOVIA oleh pelajar-pelajar di sana didirikan organisasi bernama Budi Utomo dan Sutomo ditunjuk sebagai ketua. ]awaban: B', ''),
(18, 'BAGIAN I', 'SLTA', 'TWK', 'Ketua Indische Vereeniging, Nazir Datuk Pamuncak, menegaskan politik .... sebagai sendi perjuangan rakyat Indonesia.', '', 'etis', '', 0, 'divide et impera', '', 0, 'solidaritas', '', 0, 'swadaya', '', 0, 'nonkoperasi', '', 5, ' Ketua Indische ’Vereeniging Nazir Pamoncak menegaskan politik nonkoperasi sebagai sendi perjuangan rakyat Indonesia. Kerjasama dengan si penjajah untuk mencapai cita-cita kemerdekaan Indonesia, tidak Iain dari menipu diri sendiri. Kerjasama hanya mungkin antara dua golongan yang sama hak, kewajibannya, dan kepentingannya. Apabila syarat ini tidak dipenuhi, maka kerja sama berarti mempermainkan yang lemah oleh yang kuat, memperlakukan yang lemah sebagai alat untuk kepentingannya  sendiri.  Sebab itu IndiSche Vereeniging menolak kerjasama dan tetap menuju tujuan sendiri.\njawaban: E', ''),
(19, 'BAGIAN I', 'SLTA', 'TWK', 'Perkembangan Perhimpunan Indonesia menjadi organisasi politik terutama merupakan hasil usaha ....', '', 'Sutomo', '', 0, 'Iwa Kusumasumantri', '', 0, 'Nazir Datuk Pamuncak', '', 0, 'Muhammad Hatta', '', 5, 'Sukiman Wiryosanjoyo', '', 0, 'Perkembangan Perhimpunan Indonesia menjadi organisasi politik terutama merupakan hasil usaha Muhammad Hatta. Kegiatan Perhimpunan Indonesia diarahkan untuk mencapai tiga tujuan, pertama, menyadarkan mahasiswa agar semakin percaya merasa diri sebagai orang Indonesia. Kedua, Perhimpunan Indonesia harus berusaha menghapuskan gambaran tentang Indonesia yang diciptakan oleh pemerintah Belanda. Ketiga, yang terpenting adalah mereka harus mengembangkan ideologi yang kuat dan bebas dari pembatasan- pembatasan Islam dan komunisme.\njawaban: D', ''),
(20, 'BAGIAN I', 'SLTA', 'TWK', 'Pemberontakan PKI di Madiun, dipimpin oleh ....', '', 'Amir Syarifudin', '', 5, 'Kartosuwiryo', '', 0, 'Amir Fatah', '', 0, 'Teuku Daud Beureuh', '', 0, 'Kahar Muzakar', '', 0, 'Pemberontakan PKI di Madiun, dipimpin oleh Amir Syarifudin dan Muso. Pemberontakan ini merupakan pengkhianatan terhadap bangsa Indonesia.\nJawaban: A', ''),
(21, 'BAGIAN I', 'SLTA', 'TWK', 'Republik Demokrasi Timor Leste (RDTL), saat ini belum dikategorikan sebagai anggota ASEAN sepenuhnya RDTL masih diberikan status', '', 'spectator', '', 0, 'observer', '', 5, 'bystander', '', 0, 'watcher', '', 0, 'witness', '', 0, 'Republik Demokrasi Timor Leste (RDTL), saat ini belum dikategorikan sebagai anggota ASEAN sepenuhnya. RDTL masih diberikan status observer. RDTL harus mengajukan aplikasi resmi untuk menjadi anggota ASEAN, untuk kemudian aplikasi tersebut dibahas oleh negara-negara anggota ASEAN. Perkembangan terakhir, negara-negara ASEAN memberikan dukungannya agar RDTL bergabung sebagai anggota ASEAN.\n]awaban:  B', ''),
(22, 'BAGIAN I', 'SLTA', 'TWK', 'Sekretariat ASEAN berada di', '', 'Jakarta', '', 5, 'Singapura', '', 0, 'Kuala Lumpur', '', 0, 'Bangkok', '', 0, 'Manila', '', 0, 'Pada KTT ASEAN di Bali 1976, telah ditandatangani oleh para menteri luar negeri dengan disaksikan oleh para kepala pemerintahan yang kemudian dokumen perjanjian tersebut dikenal dengan nama Agreement  on the\n/St6bIiShment of the ASEAN Secretariat yang antara Iain menyatakan bahwa tempat kedudukan Sekretariat ASEAN di Jakarta, ibu kota negara RI.\nJawaban: A', ''),
(23, 'BAGIAN I', 'SLTA', 'TWK', 'Tokoh-tokoh yang memegang peran kunci proses pendirian Gerakan  Non Blok sejak awal adalah sebagai berikut, kecuali', '', 'Presiden Mesir, Gamal Abdel Nasser', '', 0, 'Presiden Ghana, Kwame Nkrumah', '', 0, 'Perdana Menteri India, Jawaharlal Nehru', '', 0, 'Presiden Indonesia, Sukarno', '', 0, 'Presiden Yugoslavia, Slobodan Milosevic', '', 5, 'KAA menyepakati Dasa Sila Bandung yang dirumuskan sebagai prinsip- prinsip dasar bagi penyelenggaraan hubungan dan kerja sama antara bangsa-bangsa. Sejak saat itu proses\npendirian GNB semakin mendekati kenyataan. Dalam proses ini tokoh- tokoh yang memegang peran kunci sejak awal adalah Presiden Mesir Gamal Abdel Nasser, Presiden Ghana Kwame Nkrumah, Perdana Menteri India Jawaharlal Nehru, Presiden Indonesia Soekarno, dan Presiden Yugoslavia Josip Broz Tito. Kelima tokoh dunia ini kemudian dikenal sebagai para pendiri GNB.\njawaban: E', ''),
(24, 'BAGIAN I', 'SLTA', 'TWK', 'Dalam beberapa tahun terakhir kegiatan yang menonjol antara Indonesia dan Colombo Plan adalah program pelatihan penanganan ....', '', 'banjir', '', 0, 'baby boom', '', 0, 'kemiskinan', '', 0, 'drug abuse', '', 5, 'tsunami', '', 0, 'Dalam beberapa tahun terakhir kegiatan yang menonjol antara Indonesia dan Colombo Plan adalah program pelatihan penanganan drug abuse yang dikordinasikan oleh Badan Narkotika Nasional bekerjasama dengan beberapa pesantren di Indonesia di bawah organisasi masyarakat Nahdlatul Ulama (NU).\njawaban: D', ''),
(25, 'BAGIAN I', 'SLTA', 'TWK', 'Indonesia telah terpilih sebagai anggota Dewan HAM PBB periode 2011-2014 dengan perolehan suara terbanyak yaitu 184 pada resumed session Sidang Majelis Umum PBB ke-65 di ....', '', 'Jakarta', '', 0, 'London', '', 0, 'New York', '', 5, 'Den Haag', '', 0, 'Kyoto', '', 0, 'Indonesia telah terpilih sebagai anggota Dewan HAM PBB periode 2011-2014 dengan perolehan suara terbanyak yaitu 184 pada resumed session Sidang Majelis Umum PBB ke-65 di New York, tanggal 20 Mei 2011. Sidang pemilihan dipimpin oleh Presiden Majelis Umum PBB dan 188 negara anggota memberikan suaranya. Selain Indonesia, terdapat 14 negara Iain yang terpilih sebagai anggota DHAM untuk periode 2011- 2014, yaitu: F ilipina, India, Kuwait, Republik Ceko, Rumania, Chili, Kosta Rika, Peru, Italia, Austria, Burkina Faso, Botswana, Kongo, dan Benin. Jawaban : C', ''),
(26, 'BAGIAN I', 'SLTA', 'TWK', 'Pembelajaran berbasis teknologi komputer perlu segera disosialisasikan sampai ke sekolah-sekolah di pelosok tanah air. Pernyataan tersebut terdapat dalam buku Pembelajaran Berbasis TIK halaman 32 karya Rahma Arif yang diterbitkan oleh Penerbit Fantasi pada tahun 2009. Teknik pengutipan teks tersebut yang benar adalah ....', '', 'Menurut Arif (2009:32) adalah ”Pembelajaran berbasis teknologi komputer perlu segera disosialisasikan sampai dengan sekolah-sekolah pelosok tanah air.”', '', 0, '”Pembelajaran berbasis teknologi komputer perlu segera disosialisasikan sampai dengan sekolah-sekolah pelosok tanah air” (Arif, 2009:32).', '', 5, 'Arif (2009:32) ”Pembelajaran berbasis teknologi komputer perlu segera disosialisasikan ke sekolah-sekolah di pelosok tanah air.”', '', 0, 'Menurut Arif (2009:32) bahwa pembelajaran berbasis teknologi komputer perlu segera disosialisasikan ke sekolah- sekolah di pelosok tanah air.', '', 0, '”Pembelajaran berbasis teknologi komputer perlu segera disosialisasikan ke sekolah- sekolah di pelosok tanah air” (dalam Arif, 2009:32).', '', 0, 'Teknik mengutip teks yang terdapat dalam buku harus memerhatikan urutan yang sesuai EBI. Nama pengarang yang lebih dari satu kata hanya ditulis nama belakangnya saja lalu diikuti tanda baca koma kemudian diikuti tahun terbit buku tersebut, tanda titik dua, serta halaman tempat pernyataan yang dikutip. Jadi, penulisan kutipan yang tepat adalah (Arif, 2009:32).\njawaban: B', ''),
(27, 'BAGIAN I', 'SLTA', 'TWK', 'Keanekaragaman hayati dan pemandangan .... bawah lautdi perairan Pulau   Lemukutan   yang  menjadi bagian dari Kawasan Konservasi Laut Daerah (KKLD) Bengkayang dalam setengah tahun terakhir makin ... wisatawan. KKLD Bengkayang berada di sekitar 35 kilometer sebelah barat Pulau Kalimantan di pesisir pantai Bengkayang. Di, situ terdapat ... pulau seperti Pulau Lemukutan, Randayan, Penata Besar, Penata Kecil, Baru, dan Kabung. Untuk mengisi titik-titik pada teks di atas, kata-kata yang tepat adalah ....', '', 'pesona, disenangi, kelompok', '', 0, 'indah, dikenal, bentangan', '', 0, 'elok, diketahui, banyak', '', 0, 'cantik, dikunjungi, deretan', '', 0, 'alam, diminati, gugusan', '', 5, 'Pilihan jawaban E, yakni kata alam, diminati, dam gugusan menjadikan kalimat wacana pada soal kohesif dan koherensif. Kata tersebut sesuai dan efektif untuk mengisi kata yang masih rumpang dalam paragraf.\njawaban: E', ''),
(28, 'BAGIAN I', 'SLTA', 'TWK', '<p>NASA selesai menguji coba sebuah sistem yang baru pertama kali diluncurkan, yaitu sebuah sistem “internetantarplanet”. jaringan ini akan dapat dipergunakan secara otomatis untuk menyebarluaskan informasi ke bumi, wahana antariksa, dan para astronaut. Wahana antariksa, biasanya, melakukan komunikasi langsung dengan bumi untuk memberikan instruksi kepada rover-rover Mars dalam mini eksplorasinya. Spirit dan Opportunity mentransmisikan data ke orbiter lalu diteruskan kembali ke bumi. Gagasan utama paragraf tersebut adalah ...</p>\r\n', '', '<p>NASA selesai menguji coba sistem komunikasi baru internet antarplanet.</p>\r\n', '', 5, '<p>jaringan internet antarplanet secara otomatis menyebarkan informasi.</p>\r\n', '', 0, '<p>Jaringan internet antarplanet tidak memerlukan bantuan tenaga manusia.</p>\r\n', '', 0, '<p>Wahana antariksa selalu melakukan komunikasi langsung dengan bumi.</p>\r\n', '', 0, '<p>Sistem baru internet antarplanet NASA bernama Spirit dan Opportunity.</p>\r\n', '', 0, 'Gagasan utama paragraf terdapat pada kalimat pertama (NASA selesai menguji coba sistem komunikasi baru internet antarplanet). Gagasan utama merupakan ide yang menjadi pokok pembahasan dalam paragraf.\r\njawaban: A', ''),
(29, 'BAGIAN I', 'SLTA', 'TWK', '<p>Pasar uang dan pasar modal Indonesia belum pulih. Rupiah masih terus mengalami tekanan mengikuti penurunan sebagian besar mata uang Asia. Masalah minimnya pasokan dolar AS di pasar valas semakin mempersulit mata uang lokal ini. Pada penutupan perdagangan valas tanggal 24 November 2008, rupiah melemah hingga 320 poin ke posisi 12.320 per dolar AS. Rupiah bahkan sempat menembus 12.325 per dolar AS. Pelaku pasar cemas karena belum ada sentimen positif dari dalam negeri. Oleh karena itu, pasar lebih memilih memegang dolar AS dalam kondisi pasar global yang sedang rentan ini. Paragraf di atas dikembangkan dengan menggunakan pola sebab-akibat karena ....</p>\r\n', '', '<p>kalimat utamanya menyatakan hubungan sebab dan akibat</p>\r\n', '', 0, '<p>kalimat pertama menyatakan sebab dan kalimat lainnya menyatakan akibat</p>\r\n', '', 0, '<p>kalimat ketiga menyatakan sebab, sedangkan kalimat lainnya menyatakan akibat</p>\r\n', '', 0, '<p>kalimat pertama dan ketujuh menyatakan akibat, sedangkan lainnya menyatakan sebab</p>\r\n', '', 0, '<p>kalimat ketujuh menyatakan akibat, sedangkan kalimat lainnya menyatakan sebab</p>\r\n', '', 5, 'Pada soal, paragraf dikembangkan berdasarkan pola sebab-akibat, yaitu keadaan pasar uang dan pasar modal Indonesia yang belum pulih mengakibatkan pelaku pasar cemas (kalimat 6) sehingga pasar lebih memilih dolar AS dalam kondisi pasar global yang sedang rentan ini (kalimat 7). jadi, kalimat ketujuh menyatakan akibat, sedangkan kalimat lainnya menyatakan sebab. Jawaban : E', ''),
(30, 'BAGIAN I', 'SLTA', 'TWK', 'Seseorang akan mengembangkan karangan yang bertema upaya mengatasi pergaulan bebas pada kaum remaja di perkotaan. Berdasarkan tema tersebut, topik-topik untuk kerangka karangan yang runtut adalah ..', '', 'Masalah yang timbul akibat pergaulan bebas pada kaum remaja di perkotaan, pentingnya mengatasi pergaulan bebas, langkah mengatasi pergaulan bebas, saran yang dapat dilakukan untuk mengatasi pergaulan bebas.', '', 5, 'Pentingnya mengatasi pergaulan bebas pada kaum remaja di perkotaan, masalah yang timbul akibat pergaulan bebas, langkah mengatasi pergaulan bebas, saran yang dapat dilakukan untuk mengatasi pergaulan bebas.', '', 0, 'Langkah mengatasi pergaulan bebas pada kaum remaja di perkotaan, pentingnya mengatasi pergaulan bebas, masalah yang timbul akibat pergaulan bebas, saran yang dapat dilakukan untuk mengatasi pergaulan bebas.', '', 0, 'Pentingnya mengatasi pergaulan bebas pada kaum remaja di perkotaan, langkah mengatasi pergaulan bebas, masalah yang timbul akibat pergaulan bebas, saran yang dapat dilakukan untuk mengatasi pergaulan bebas.', '', 0, 'Pentingnya saran yang dapat dilakukan untuk mengatasi pergaulan bebas di perkotaan, masalah yang timbul akibat pergaulan bebas, langkah mengatasi pergaulan bebas, saran yang dapat dilakukan untuk mengatasi pergaulan bebas.', '', 0, 'Topik-topik untuk kerangka karangan yang runtut adalah pilihan A. Pilihan ini sudah sistematis/runtut berdasarkan tema, yakni upaya mengatasi pergaulan bebas pada kaum remaja di perkotaan.\nJawaban: A', ''),
(31, 'BAGIAN I', 'SLTA', 'TIU', 'ABSEN = …', '', 'Bolos', '', 5, 'Hadir', '', 0, 'Tidak menentukan sikap', '', 0, 'Ragu-ragu', '', 0, 'Ada', '', 0, 'Absen - tidak masuk (sekolah, kerja,\ndsb); tidak hadir\nHadir - ada, datang\nTidak menentukan sikap abstain\nRagu-ragu - abstain Ada hadir; telah sedia\nJawaban: A', ''),
(32, 'BAGIAN I', 'SLTA', 'TIU', 'PENGUAPAN = …', '', 'Dehidrasi', '', 0, 'Rehidrasi', '', 0, 'Reboisasi', '', 0, 'Evaporasi', '', 5, 'Evakuasi', '', 0, 'Penguapan - proses, cara, perbuatan menguapi (menguapkan); kejadian menguap\nDehidrasi  kehilangan cairan tubuh Rehidrasi - proses senyawaan kembali Reboisasi - penghutanan kembali Evakuasi- pengungsian atau pemindahan penduduk dari daerah-daerah yang berbahaya\njawaban: D', ''),
(33, 'BAGIAN I', 'SLTA', 'TIU', 'ACUH > < ....', '', 'Peduli', '', 0, 'Tidak mau tahu', '', 5, 'Perhatian', '', 0, 'Istimewa', '', 0, 'Hirau', '', 0, 'Acuh - peduli; mengindahkan Peduli - acuh\nPerhatian - hal memperhatikan; apa yang diperhatikan; minat\nIstimewa - khas; khusus\nHirau - memedulikan; mengacuhkan; mengindahkan; memperhatikan\njawaban: B', ''),
(34, 'BAGIAN I', 'SLTA', 'TIU', 'ATROFI > < ....', '', 'Kalah', '', 0, 'Juara', '', 0, 'Pembesaran', '', 5, 'Piala', '', 0, 'Piagam', '', 0, 'Atrofi - penyusutan atau pengecilan ukuran suatu sel, jaringan, organ, atau bagian tubuh\nKalah - tidak menang atau dalam keadaan tidak menang\nsuara - orang (regu) yang mendapat kemenangan dalam pertandingan yang terakhir\nPiala - cawan berkaki dibuat dari emas, perak, dsb\nPiagam - surat resmi yang berisi pernyataan pemberian hak, tanah, dsb atau berisi pernyataan dan peneguhan mengenai suatu hal\njawaban: C', ''),
(35, 'BAGIAN I', 'SLTA', 'TIU', 'TANGAN : TUBUH = DAHAN : ....', '', 'Pohon', '', 5, 'Rindang', '', 0, 'Tangkai', '', 0, 'Daun', '', 0, 'Batang', '', 0, 'Tangan adalah bagian dari tubuh, sama halnya dahan adalah bagian dari pohon. jawaban: A', ''),
(36, 'BAGIAN I', 'SLTA', 'TIU', 'GENTENG : RUMAH = BENANG : ….', '', 'Sutra', '', 0, 'Ulat', '', 0, 'Kapas', '', 0, 'Jahit', '', 0, 'Pakaian', '', 0, 'Genteng adalah salah satu bahan penyusun rumah, benang adalah salah satu bahan penyusun pakaian.\njawaban: E', ''),
(37, 'BAGIAN I', 'SLTA', 'TIU', 'KUMAN : STERIL = ISTRI : …', '', 'Orang tua', '', 0, 'Ibu', '', 0, 'Kakak', '', 0, 'Duda', '', 5, 'Suami', '', 0, 'Keadaan tanpa kuman disebut steril, keadaan tanpa istri disebut duda.\njawaban: D', ''),
(38, 'BAGIAN I', 'SLTA', 'TIU', 'Pilih jawaban yang tepat', '', 'Mobil Pribadi', '', 5, 'Bis', '', 0, 'Kereta Api', '', 0, 'Pesawat', '', 0, 'Angkot', '', 0, 'Merupakan kelompok alat transportasi masal. Mobil pribadi tidak termasuk alat transportasi masal.\njawaban: A', ''),
(39, 'BAGIAN I', 'SLTA', 'TIU', 'Pilih jawaban yang tepat', '', 'AC', '', 0, 'Kulkas', '', 0, 'Televisi', '', 0, 'Mesin Cuci', '', 0, 'Kompor Gas', '', 5, 'Merupakan kelompok peralatan listrik rumah tangga. Kompor gas tidak termasuk peralatan listrik.\njawaban: E', ''),
(40, 'BAGIAN I', 'SLTA', 'TIU', 'Pilih jawaban yang tepat', '', 'Pisang', '', 5, 'Mangga', '', 0, 'Jambu', '', 0, 'Apel', '', 0, 'Manggis', '', 0, 'Merupakan kelompok tumbuhan dikotil. Salah satu ciri tumbuhan dikotil adalah berbatang keras dan bercabang. Pohon pisang bukan termasuk tumbuhan dikotil.\njawaban: A', ''),
(41, 'BAGIAN I', 'SLTA', 'TIU', '<p>Bila seseorang berangkat bekerja pukul 06.10 menggunakan motornya dengan kecepatan tetap menempuh jarak 6 km dalam waktu 16 menit. Pada pukul berapa Dia sampai di kantornya bila jarak ke kantornya adalah 21 km?</p>\r\n', '', '<p>07,00</p>\r\n', '', 0, '<p>07,02</p>\r\n', '', 0, '<p>07,03</p>\r\n', '', 0, '<p>07,06</p>\r\n', '', 5, '<p>07,09</p>\r\n', '', 0, '', '3077b84af2950bc1d6e9808fb7fbb35a.png'),
(42, 'BAGIAN I', 'SLTA', 'TIU', '<p>jika dalam suatu kantor perbandingan antara pegawai wanita dan pegawai pria adalah 5 : 3, berapa persentase jumlah pegawai wanita pada kantor tersebut?</p>\r\n', '', '<p>25,5 %</p>\r\n', '', 0, '<p>32,5 %</p>\r\n', '', 0, '<p>48,5 %</p>\r\n', '', 0, '<p>56,5 %</p>\r\n', '', 0, '<p>62,5 %</p>\r\n', '', 5, '', '046a5044b8afed4025b72b9df72a04eb.png'),
(43, 'BAGIAN I', 'SLTA', 'TIU', '<p>Delapan pekerja bangunan membutuhkan waktu 12 hari untuk membangun pondasi gedung. Berapa tambahan pekerja yang dibutuhkan untuk membangun pondasi gedung dalam 2 hari?</p>\r\n', '', '<p>36</p>\r\n', '', 0, '<p>38</p>\r\n', '', 0, '<p>40</p>\r\n', '', 5, '<p>42</p>\r\n', '', 0, '<p>44</p>\r\n', '', 0, '', '316523bbbd335063ea842c1e45bb6125.png'),
(44, 'BAGIAN I', 'SLTA', 'TIU', '<p>Ahmad dan Beno mendaftar asuransi kesehatan dengan besaran premi yang sama. Apabila Ahmad yang menerima gaji sebesar Rp3.500.000 harus dipotong 5°â untuk premi, berapa gaji Beno jika potongan preminya sebesar 4%?</p>\r\n', '', '<p>Rp3.750.000</p>\r\n', '', 0, '<p>Rp3.850.000</p>\r\n', '', 0, '<p>Rp4.150.000</p>\r\n', '', 0, '<p>Rp4.375.000</p>\r\n', '', 5, '<p>Rp4.750.000</p>\r\n', '', 0, '', '33519bde8080f0ab40e2a70de5175fb7.png'),
(45, 'BAGIAN I', 'SLTA', 'TIU', 'Jika 20 % dari s adalah 4m dan 30 % dari s adalah 2n, berapa persen kah m + n dari s?', '', '10%', '', 5, '20%', '', 0, '30%', '', 0, '40%', '', 0, '50%', '', 0, '', '45.png'),
(46, 'BAGIAN I', 'SLTA', 'TIU', 'Manakah dari bilangan berikut yang nilainya melebihi 4/3 ?', '', '125%', '', 0, '14/16', '', 0, 'û36/û16', '', 5, '0,99', '', 0, '1,4 X 0,8', '', 0, '', '46.png'),
(47, 'BAGIAN I', 'SLTA', 'TIU', '13  19  23  11  17  21  9  …  …', '', '12  16', '', 0, '13  17', '', 0, '14  18', '', 0, '15  19', '', 5, '16  20', '', 0, '', '47.png'),
(48, 'BAGIAN I', 'SLTA', 'TIU', '2  3  5  8  13  21  34  …', '', '36', '', 0, '42', '', 0, '49', '', 0, '55', '', 5, '58', '', 0, '', '48.png'),
(49, 'BAGIAN I', 'SLTA', 'TIU', 'D, E, F, I, H, G, J, K, ..., ...,', '', 'L O', '', 0, 'L N', '', 0, 'N M', '', 0, 'M N', '', 0, 'N O', '', 0, '', '49.png'),
(50, 'BAGIAN I', 'SLTA', 'TIU', 'A, E, D, A, F, E, A, G, F, A, H, G,  …,   ...,   ...,', '', 'A  H  I', '', 0, 'A  I H', '', 5, 'H  I  A', '', 0, 'H  A  I', '', 0, 'I  H  A', '', 0, '', '50.png'),
(51, 'BAGIAN I', 'SLTA', 'TIU', 'Semua karyawan mendapat gaji. Sebagian karyawan mendapat bonus. Maka,', '', 'semua karyawan mendapat gaji dan bonus', '', 0, 'karyawan yang mendapat gaji selalu mendapat bonus', '', 0, 'sebagian karyawan mendapat gaji dan bonus', '', 5, 'karyawan yang mendapat gaji, tidak mendapat bonus', '', 0, 'karyawan tidak mendapat gaji dan bonus', '', 0, '', '51.png'),
(52, 'BAGIAN I', 'SLTA', 'TIU', 'Tidak semua orang pergi ke Rumah Sakit karena sakit. Arif pergi ke Rumah Sakit. Jadi …', '', 'hari ini Arif sakit', '', 0, 'hari ini Arif tidak sakit', '', 0, 'Rumah Sakit adalah tempat orang sakit', '', 0, 'hari ini Arif belum tentu sakit', '', 5, 'Arif adalah seorang dokter', '', 0, '', '52.png'),
(53, 'BAGIAN I', 'SLTA', 'TIU', 'Pengurus bagian HRD seharusnya berjiwa sosial Sebagian  karyawan  pernah menjadi pengurus bagian HRD, maka ...', '', 'pengurus bagian HRD itu berjiwa sosial', '', 0, 'semua orang yang pernah menjadi pengurus bagian HRD adalah karyawan', '', 0, 'sebagian karyawan ingin menjadi pengurus bagian HRD', '', 0, 'semua pengurus bagian HRD berjiwa sosial', '', 0, 'sebagian karyawan harusnya berjiwa sosial', '', 5, '', '53.png'),
(54, 'BAGIAN I', 'SLTA', 'TIU', 'Setiap karyawan teladan pasti terkenal di Jakarta. Setiap karyawan yang aktif pasti jadi Teladan. Sebagian karyawan PT X terkenal di Jakarta.', '', 'Sebagian karyawan teladan namun tidak terkenal di Jakarta.', '', 0, 'Ada karyawan aktif tapi tidak terkenal di Jakarta.', '', 0, 'Seluruh karyawan PT X jadi teladan dan terkenal di Jakarta.', '', 0, 'Karyawan PT X yang aktif pasti terkenal di Jakarta.', '', 5, 'Sebagian karyawan PT X yang aktif tidak terkenal di Jakarta.', '', 0, '', '54.png'),
(55, 'BAGIAN I', 'SLTA', 'TIU', 'Kota yang indah akan banyak dikunjungi wisatawan. Kota A adalah kota yang indah, sedangkan Kota B tidak.', '', 'A. Kota A dan Kota B akan banyak dikunjungi wisatawan.', '', 0, 'B. Kota A dan Kota B tidak banyak dikunjungi wisatawan.', '', 0, 'Kota A akan tidak banyak dikunjungi  wisatawan  dan Kota B akan banyak dikunjungi wisatawan.', '', 0, 'Kota A akan banyak dikunjungi wisatawan dan Kota B tidak banyak dikunjungi wisatawan.', '', 5, 'Kota A dan Kota B sama banyak dikunjungi wisatawan.', '', 0, '', '55.png'),
(56, 'BAGIAN I', 'SLTA', 'TIU', 'Pemerintah sebuah negara kepulauan sedang dalam proses memutuskan bagaimana membelanjakan pendapatannya yang terbatas. Pemerintah memiliki $7 juta tersisa dalam anggaran dan delapan program untuk dipilih. Tidak ada ketentuan dalam konstitusi untuk memiliki surplus, dan setiap program telah meminta jumlah minimum yang mereka butuhkan. Dengan kata Iain, tidak ada program yang bisa didanai sebagian. Program dan permintaan pendanaan mereka adalah:\n• Persiapan badai: $2,5 juta\n• Perbaikan pelabuhan: $1 juta\n• Program musik sekolah: $0,5 juta\n• Renovasi gedung senat: $1,5 juta\n• Program subsidi pertanian: $2 juta\n \n• Radio nasional: $0,5 juta\n• Program pinjaman usaha kecil: $3 juta\n• Bandara internasional: $4 juta\n\nSenator dari daerah perkotaan meyakinkan bahwa akan ada dana untuk bandara internasional baru. Senator dari daerah pedesaan menolak mendanai apapun sampai uang untuk subsidi pertanian disesuaikan. jika badan legislatif mendanai kedua program ini, ke manakah sisa uang bisa mereka habiskan?', '', 'program musik sekolah dan radio nasional', '', 5, 'persiapan badai', '', 0, 'perbaikan pelabuhan dan program musik sekolah', '', 0, 'program pinjaman usaha kecil', '', 0, 'renovasi gedung senat dan radio nasional', '', 0, '', '56.png'),
(57, 'BAGIAN I', 'SLTA', 'TIU', 'Pemerintah sebuah negara kepulauan sedang dalam proses memutuskan bagaimana membelanjakan pendapatannya yang terbatas. Pemerintah memiliki $7 juta tersisa dalam anggaran dan delapan program untuk dipilih. Tidak ada ketentuan dalam konstitusi untuk memiliki surplus, dan setiap program telah meminta jumlah minimum yang mereka butuhkan. Dengan kata Iain, tidak ada program yang bisa didanai sebagian. Program dan permintaan pendanaan mereka adalah:\n• Persiapan badai: $2,5 juta\n• Perbaikan pelabuhan: $1 juta\n• Program musik sekolah: $0,5 juta\n• Renovasi gedung senat: $1,5 juta\n• Program subsidi pertanian: $2 juta\n \n• Radio nasional: $0,5 juta\n• Program pinjaman usaha kecil: $3 juta\n• Bandara internasional: $4 juta\n\njika legislatif memutuskan untuk mendanai program subsidi pertanian, radio nasional, dan program pinjaman usaha kecil, manakah dua program lain yang bisa mereka danai?', '', 'perbaikan pelabuhan dan bandara internasional', '', 0, 'perbaikan pelabuhandan program musik sekolah', '', 5, 'persiapan badai dan program musik sekolah', '', 0, 'persiapan badai dan bandara internasional', '', 0, 'perbaikan pelabuhan dan persiapan badai', '', 0, '', '57.png'),
(58, 'BAGIAN I', 'SLTA', 'TIU', 'Pemerintah sebuah negara kepulauan sedang dalam proses memutuskan bagaimana membelanjakan pendapatannya yang terbatas. Pemerintah memiliki $7 juta tersisa dalam anggaran dan delapan program untuk dipilih. Tidak ada ketentuan dalam konstitusi untuk memiliki surplus, dan setiap program telah meminta jumlah minimum yang mereka butuhkan. Dengan kata Iain, tidak ada program yang bisa didanai sebagian. Program dan permintaan pendanaan mereka adalah:\n• Persiapan badai: $2,5 juta\n• Perbaikan pelabuhan: $1 juta\n• Program musik sekolah: $0,5 juta\n• Renovasi gedung senat: $1,5 juta\n• Program subsidi pertanian: $2 juta\n \n• Radio nasional: $0,5 juta\n• Program pinjaman usaha kecil: $3 juta\n• Bandara internasional: $4 juta\n\njika legislatif memutuskan untuk mendanai program subsidi pertanian, radio nasional, dan program pinjaman usaha kecil, satu-satunya program tunggal lainnya yang dapat didanai adalah', '', 'persiapan badai', '', 0, 'perbaikan pelabuhan', '', 0, 'program musik sekolah', '', 0, 'renovasi gedung senat', '', 5, 'bandara internasional', '', 0, '', '58.png'),
(59, 'BAGIAN I', 'SLTA', 'TIU', 'Keenam sisi sebuah kubus diwarnai dengan enam warna berbeda: hitam, cokelat, hijau, merah, putih, dan biru.\n• Sisi merah berlawanan dengan sisi hitam.\n• Sisi hijau ada di antara sisi merah dan hitam.\n• Sisi biru bersebelahan dengan sisi putih.\n• Sisi coklat bersebelahan dengan sisi biru.\n• Sisi merah ada di bagian bawah.\n\nSisi yang berlawanan dengan cokelat adalah ....', '', 'biru', '', 0, 'putih', '', 0, 'hijau', '', 0, 'merah', '', 0, 'hitam', '', 0, '', '59.png'),
(60, 'BAGIAN I', 'SLTA', 'TIU', 'Keenam sisi sebuah kubus diwarnai dengan enam warna berbeda: hitam, cokelat, hijau, merah, putih, dan biru.\n• Sisi merah berlawanan dengan sisi hitam.\n• Sisi hijau ada di antara sisi merah dan hitam.\n• Sisi biru bersebelahan dengan sisi putih.\n• Sisi coklat bersebelahan dengan sisi biru.\n• Sisi merah ada di bagian bawah.\n\nSisi yang berlawanan dengan hijau adalah ....', '', 'merah', '', 0, 'putih', '', 0, 'biru', '', 0, 'cokelat', '', 0, 'hitam', '', 0, '', '60.png'),
(61, 'BAGIAN I', 'SLTA', 'TKP', 'Anda adalah seorang pegawai bidang kesehatan. Seseorang ingin membeli obat-obatan tertentu yang harus menggunakan resep dokter karena bisa membahayakan kesehatan. Dia tidak mempunyai resep itu. Namun, orang tersebut memaksa ingin membelinya dan dia memberikan sejumlah uang kepada Anda agar mau memberikan obat tersebut. Apa yang Anda lakukan?', '', 'Anda memberikan obat tersebut kepadanya karena tak ada yang tahu.', '', 2, 'Anda ragu-ragu keputusan apa yang Anda ambil.', '', 3, 'Anda berkonsultasi kepada rekan sejawat dulu.', '', 4, 'Anda menolaknya dengan mantap.', '', 5, 'Anda menerima uang tersebut dan memberikan obatnya.', '', 1, '', '61.png'),
(62, 'BAGIAN I', 'SLTA', 'TKP', 'Salah seorang teman karib Anda, melakukan kecurangan absensi. Sikap Anda ....', '', 'Menoleransi sebab baru kali ini melakukannya.', '', 2, 'Rekan kerja yang Iain juga melakukannya sehingga tidaklah mengapa.', '', 1, 'Mengingatkan dan menegur.', '', 5, 'Menegur dan melaporkan apa adanya kepada atasan.', '', 3, 'Menanyakan kepadanya mengapa dia melakukan hal tersebut.', '', 4, '', '62.png'),
(63, 'BAGIAN I', 'SLTA', 'TKP', 'Seorang oknum staf personalia menawarkan bantuan kepada Anda untuk bisa diterima menjadi pegawai di tempat tersebut dengan cara memberikan dana dengan jumlah tertentu. Sikap Anda adalah ....', '', 'Menerima tawaran tersebut sebab persaingan memang sangat ketat.', '', 1, 'Mempertimbangkan terlebih dahulu segala sesuatunya.', '', 3, 'Mencoba terlebih dahulu dengan cara resmi sebelum melalui cara seperti itu.', '', 2, 'Menolaknya karena Anda ingin diterima dengan cara yang sah, bukan dengan suap, agar rezeki Anda sebagai pegawai nanti tetap halal.', '', 5, 'Meminta pertimbangan orang tua dan pihak-pihak yang lebih berpengalaman.', '', 4, '', '63.png'),
(64, 'BAGIAN I', 'SLTA', 'TKP', 'Ketika di kantor, Anda tiba-tiba ingin mencetak 3 lembar data-data pribadi, yang tidak ada hubungannya dengan pekerjaan, maka ....', '', 'Anda langsung saja mencetak di kantor.', '', 1, 'Anda mencetak di kantor, namun dengan memakai kertas Anda sendiri.', '', 2, 'Anda mencetak di kantor, namun menunggu setelah jam kerja selesai.', '', 4, 'Anda mencetak di rumah saja memakai printer sendiri.', '', 5, 'Anda mencetak di kantor pada saat printer tidak dipakai.', '', 3, '', '64.png'),
(65, 'BAGIAN I', 'SLTA', 'TKP', 'Seberapa pentingkah kekompakan tim bagi Anda?', '', 'Tidak terlalu penting karena yang penting adalah target tercapai.', '', 3, 'Penting tapi bukan yang utama.', '', 1, 'Biasa saja karena kita di dunia profesional tidak begitu perlu kedekatan.', '', 2, 'Cukup penting karena itu merupakan dorongan mencapai tujuan tim.', '', 5, 'Sangat penting, walaupun tujuan tercapai lebih lama tetapi kedekatan individu harus terbangun kuat.', '', 4, '', '65.png'),
(66, 'BAGIAN I', 'SLTA', 'TKP', 'Sebagai seorang pemimpin, apakah mengomunikasikan perasaan itu penting?', '', 'Tidak perlu, pemimpin dilihat dari kinerja.', '', 2, 'Tidak perlu, pemimpin bertanggung jawab akan progres kinerja bukan tentang permasalahan pribadi.', '', 1, 'Terkadangperlujikadalamkondisi yang memang dibutuhkan.', '', 4, 'Perlu karena bisa jadi hal tersebut menghambat.', '', 3, 'Sangat perlu karena perasaan akan mempengaruhi hasil kinerja dan kedekatan antar personil sangat dibutuhkan.', '', 5, '', '66.png'),
(67, 'BAGIAN I', 'SLTA', 'TKP', 'Mana hal yang lebih penting menurut Anda sebagai pemimpin?', '', 'Lead by example.', '', 5, 'Merasakan bersama kinerja tim.', '', 4, 'Peka terhadap kebutuhan orang lain.', '', 3, 'Menarik minat orang lain untuk bergabung dalam tim.', '', 1, 'Kinerja dan progres.', '', 2, '', '67.png'),
(68, 'BAGIAN I', 'SLTA', 'TKP', 'jika terdapat masalah di dalam tim, bagaimana cara pemimpin yang seharusnya menyelesaikannya?', '', 'Mendiskusikan dengan anggota lainnya.', '', 5, 'Keputusan pimpinan adalah mutlak.', '', 1, 'Pemimpin membiarkan keputusan dengan pilihan terbanyak.', '', 4, 'Pemimpin membiarkan anggota- nya memilih keputusan.', '', 2, 'Pemimpin melihat keputusan yang paling logis.', '', 3, '', '68.png'),
(69, 'BAGIAN I', 'SLTA', 'TKP', 'Anda sering mengingatkan bawahan Anda untuk tidak melakukan kekeliruan pekerjaan kantor ....', '', 'Anda pun tidak boleh melakukan kekeliruan tersebut.', '', 5, 'Karena Anda atasannya, peraturan tersebut tidak berlaku bagi Anda sendiri.', '', 1, ' Anda sesekali melakukan kekeliruan tersebut.', '', 3, 'Peraturan tersebut khusus untuk pegawai setingkat dia.', '', 2, 'Lebih baik Anda tidak melakukan kekeliruan tersebut.', '', 4, '', '69.png'),
(70, 'BAGIAN I', 'SLTA', 'TKP', 'jika suatu rencana terlihat rumit maka', '', 'Anda tak mau repot-repot mencobanya.', '', 2, 'Anda khawatir jika mencobanya dan gagal.', '', 1, 'Anda berani mencobanya setelah mempertimbangkannya.', '', 5, 'Anda minta pendapat orang lain dan yang penting Anda coba dulu.', '', 4, 'Yang penting Anda coba dulu.', '', 3, '', '70.png'),
(71, 'BAGIAN I', 'SLTA', 'TKP', 'Seberapa sering gagasan Andaditerima dan dijalankan dengan baik oleh tim atau rekan kerja Anda?', '', 'Selalu, gagasan Anda cemerlang dan selalu diterima.', '', 5, 'Sering, kebanyakan gagasan Anda unik sehingga dapat diterima.', '', 4, 'Kadang-kadang, jika memang ide baik itu muncul.', '', 3, 'Anda jarang mengungkapkan ide.', '', 2, 'Anda bukan tipe orang penghasil ide.', '', 1, '', '71.png'),
(72, 'BAGIAN I', 'SLTA', 'TKP', 'jika Anda punya rencana bertemu dengan seseorang sepulang jam kantor tetapi atasan Anda meminta tolong kepada Anda untuk mengerjakan sesuatu dan membuat Anda harus lembur, apa yang akan Anda lakukan?', '', 'Lembur dan membatalkan janji segera.', '', 3, 'Menolak lembur.', '', 2, 'Lembur tetapi curi kesempatan untuk keluar.', '', 1, 'Lembur dan menyelesaikan masalah sebisa mungkin dengan telepon.', '', 5, 'Mengganti jadwal bertemu di kantor.', '', 4, '', '72.png'),
(73, 'BAGIAN I', 'SLTA', 'TKP', 'Di saat sedang presentasi, tiba-tiba ponsel Anda bergetar menerima panggilan/pesan singkat, maka reaksi Anda ....', '', 'Mohon ijin kepada audiens untuk mengangkat telepon sementara waktu.', '', 5, 'Langsung berani membuka apa yang barusan Anda terima.', '', 2, 'Seketika keluar meninggalkan ruang untuk mengangkat telepon.', '', 1, 'Segera men-Silent agar tak mengganggu presentasi.', '', 3, 'Memerintahkan rekan sebelah untuk membuka isi ponsel anda.', '', 4, '', '73.png'),
(74, 'BAGIAN I', 'SLTA', 'TKP', 'Di masa pensiun Anda, Anda senang jika ...', '', 'Bisa mendirikan rumah ibadah bagi mereka yang kurang beruntung.', '', 5, 'Tidak bergantung pada anak dan cucu Anda.', '', 2, 'Hidup tenang tanpa bergantung pada siapa pun dipanti wreda.', '', 3, 'Berbuat kebaikan demi kepentingan bersama.', '', 4, 'Berkumpul dengan anak dan cucu Anda.', '', 1, '', '74.png'),
(75, 'BAGIAN I', 'SLTA', 'TKP', 'Ketika anak Anda sedang sakit parah, maka Anda akan ....', '', 'Membawanya ke dokter agar tidak bertambah parah.', '', 5, 'Menuruhnya pergi ke dokter dengan saudara Anda.', '', 4, 'Izin tidak masuk kerja karena ingin merawat anak Anda.', '', 3, 'Tetap mengerjakan tugas seperti biasa.', '', 2, 'Meminta anak Anda mengerti bahwa Anda bekerja untuk memberikan pengobatan yang berkualitas juga kepadanya.', '', 1, '', '75.png'),
(76, 'BAGIAN I', 'SLTA', 'TKP', 'Ketika Anda melihat pelanggan yang kesulitan mengisi formulir, maka yang Anda lakukan adalah', '', 'Mengijinkan untuk membaca formulir tersebut pulang dan diisi di rumah.', '', 4, 'Bersabar menunggu sampai ia selesai.', '', 2, 'Memintannya bertanya kepada pelanggan lain.', '', 1, 'Meminta satpam membatu.', '', 3, 'Memandu cara pengisian formulir tersebut.', '', 5, '', '76.png'),
(77, 'BAGIAN I', 'SLTA', 'TKP', 'Rekan dari kantor cabang menemui Anda karena membutuhkan bantuan. Pada saat itu Anda harus pulang karena ada acara keluarga di rumah. Maka tindakan yang Anda lakukan adalah', '', 'Mengajak tamu anda makan bersama di kantor', '', 2, 'Menunda acara bersama keluarga', '', 3, 'Menyelesaikan urusan dengan tamu, kemudian menepati janji bersama keluarga', '', 5, 'Meminta maaf karena tidak bisa membantu', '', 1, 'Menyuruh rekan Anda yang lain untuk membantunya', '', 4, '', '77.png'),
(78, 'BAGIAN I', 'SLTA', 'TKP', 'Pada saat rapat dengan klien, teman Anda lupa membawa proposal tim Anda. Maka sikap Anda adalah', '', 'Memarahinya karena ceroboh.', '', 2, 'Memintanya mengambil proposal yang tertinggal.', '', 4, 'Membatalkan rapat.', '', 1, 'Menjadwal ulang rapat.', '', 3, 'Mengirimkannya lewat kurir.', '', 5, '', '78.png'),
(79, 'BAGIAN I', 'SLTA', 'TKP', 'Bagaimana Anda bersikap kepada rekan kerja yang lebih tua usianya dari Anda?', '', 'Bercanda tetapi dalam batas kewajaran.', '', 5, 'Merasa kaku.', '', 2, 'Sering bercanda bahkan kelewatan.', '', 1, 'Sudah sangat akrab seperti teman sebaya.', '', 4, 'Biasa saja.', '', 3, '', '79.png'),
(80, 'BAGIAN I', 'SLTA', 'TKP', 'Di lingkungan kerja yang baru ....', '', 'Saya perlu waktu untuk mengenai rekan-rekan kerja yang baru.', '', 3, 'Saya menunggu rekan kerja yang ingin berkenalan.', '', 1, 'Saya langsung mampu akrab dengan rekan kerja baru saya.', '', 5, 'jika saya membutuhkan bantuan baru saya akan berkenalan.', '', 2, 'jika ada yang ingin berkenalan tentunya saya senang sekali.', '', 4, '', '80.png'),
(81, 'BAGIAN I', 'SLTA', 'TKP', 'jika hal-hal kecil merusak rencana besar saya, maka ....', '', 'Saya sangat sedih dan marah kenapa hal kecil mampu merusak rencana besar tersebut.', '', 3, 'Tentu saja saya marah.', '', 2, 'Saya melakukan evaluasi menyeluruh.', '', 5, 'Saya butuh waktu menenangkan diri.', '', 4, 'Saya marah kepada pihak lain yang juga ikut bertanggungjawab akan hal ini.', '', 1, '', '81.png'),
(82, 'BAGIAN I', 'SLTA', 'TKP', 'Ketika gagal mencapai sesuatu yang saya inginkan, saya ....', '', 'Mencari dengan seksama siapa yang turut bertanggungjawab terhadap kegagalan saya tersebut.', '', 1, 'Mengambil waktu untuk menenangkan diri.', '', 4, 'Bersedih hati.', '', 2, 'Melakukan introspeksi dan memperbaiki upaya.', '', 5, 'Meminta bantuan kepada lebih banyak orang.', '', 3, '', '82.png'),
(83, 'BAGIAN I', 'SLTA', 'TKP', 'Apa yang Anda rasakan dan lakukan saat menerima pujian dari atasan Anda?', '', 'Saya merasa sulit menerima pujian tersebut karena menurut saya itu berlebihan.', '', 1, 'Saya merasa sedikit tersipu karena hal tersebut.', '', 3, 'Saya merasa biasa saja.', '', 2, 'Saya merasa bersyukur dan puas atas hasil kerja saya.', '', 5, 'Saya merasa senang dan bangga atas pencapaian saya.', '', 4, '', '83.png');
INSERT INTO `soal` (`id`, `kategori`, `pendidikan`, `bidang_soal`, `pertanyaan`, `gambar_soal`, `opt_a`, `gambar_a`, `nilai_a`, `opt_b`, `gambar_b`, `nilai_b`, `opt_c`, `gambar_c`, `nilai_c`, `opt_d`, `gambar_d`, `nilai_d`, `opt_e`, `gambar_e`, `nilai_e`, `pembahasan`, `gbr_pembahasan`) VALUES
(84, 'BAGIAN I', 'SLTA', 'TKP', 'Apakah Anda secara sukarela memberikan informasi ataupun opini dalam diskusi dengan orang-orang yang tidak Anda kenal baik?', '', 'Ya, karena mereka adalah orang terdekat saya dan saya percaya.', '', 1, 'Tergantung seberapa dekat, mungkin untuk keluarga dan sahabat saja.', '', 2, 'Melihat kondisi terlebih dahulu, seberapa dekat dan seberapa penting informasi tersebut.', '', 5, 'Saya jarang memberikan informasi kepada orang lain karena takut disalahgunakan.', '', 4, 'Saya selalu menyimpan opini dan informasi tersebut karena untuk profesionalisme.', '', 3, '', '84.png'),
(85, 'BAGIAN I', 'SLTA', 'TKP', 'Sebagai seorang pemimpin apakah Anda selalu memberitahu setiap informasi kepada anggota?', '', 'Selalu, karena transparansi itu penting dalam tim.', '', 2, 'Tidak semua informasi, hanya hal bersifat umum dan yang Iain berhak untuk mengetahui.', '', 5, 'Hanya menginformasikan secara umum dan tersirat.', '', 3, 'Hanya memberitahukan jika ditanya.', '', 1, 'Saya tidak pernah menginfor- masikannya karena itu adalah kewajiban saya sebagai pemimpin.', '', 4, '', '85.png'),
(86, 'BAGIAN I', 'SLTA', 'TKP', 'Sistem bekerja yang paling nyaman bagi Anda adalah?', '', 'Saya selalu senang bekerja sendiri.', '', 1, 'Saya dapat bekerja berkelompok tetapi lebih senang bekerja sendiri.', '', 3, 'Saya orang yang dapat bekerja berkelompok maupun individu.', '', 5, 'Saya lebih senang bekerja berkelompok namun saya dapat bekerja sendiri.', '', 4, 'Saya selalu senang bekerjadengan kelompok.', '', 2, '', '86.png'),
(87, 'BAGIAN I', 'SLTA', 'TKP', 'Bagaimana Anda membagi tugas kepada rekan dan bawahan Anda?', '', 'Saya membaginya sesuai kepribadian dan sifat.', '', 3, 'Saya membaginya sesuai minat dan keinginan.', '', 2, 'Saya membaginya sesuai keahlian dan keterampilan.', '', 4, 'Saya membaginya dengan pertimbangan minat dan kemampuan.', '', 5, 'Saya membaginya sesuai posisi masing-masing.', '', 1, '', '87.png'),
(88, 'BAGIAN I', 'SLTA', 'TKP', 'Apa pendapat Anda tentang waktu?', '', 'Tepat waktu adalah segalanya.', '', 2, 'Tepat waktu adalah cara menghargai orang lain maka membuat perencanaan.', '', 4, 'Harus dapat memanfaatkan waktu semaksimal mungkin secara otomatis.', '', 3, 'Berusaha sebaik mungkin memanfaatkan waktu.', '', 5, 'Santai dan berusaha sebaik mungkin.', '', 1, '', '88.png'),
(89, 'BAGIAN I', 'SLTA', 'TKP', 'Menurut Anda, sekolah adalah ....', '', 'Satu-satunya lembaga pendidikan.', '', 4, 'Lembaga pendidikan formal.', '', 5, 'Tempat mengkotak-kotakkan anak.', '', 2, 'Tempat melabelkan anak.', '', 1, 'Tempat anak Anda bergaul.', '', 3, '', '89.png'),
(90, 'BAGIAN I', 'SLTA', 'TKP', 'jika Anda memiliki seorang anak, maka Anda akan ....', '', 'Menitipkannya di sekolah yang terkenal', '', 3, 'Menitipkannya di sekolah yang dekat dengan rumah', '', 4, 'Mendidiknya sendiri di rumah Anda', '', 5, 'Mendidiknya seperti Anda dididik', '', 2, 'Menitipkannya di sekolah sepanjang hari', '', 1, '', '90.png'),
(91, 'BAGIAN I', 'SLTA', 'TKP', 'jika Anda dalam situasi terburu- buru, sedangkan keadaan tidak memungkinkan untuk selesai secara cepat, apa yang akan Anda lakukan?', '', 'Saya akan memaksa dan berusaha keras agar tetap dapat mendapatkan apa yang saya butuhkan.', '', 2, 'Saya akan berusaha keras tetapi jika tidak bisa maka saya akan menerima.', '', 5, 'Saya berusaha sebisa mungkin untuk mendapatkannya.', '', 4, 'Saya akan berusaha sewajarnya, jika memang tidak mungkin yasudah.', '', 1, 'jika secara logis tidak mungkin, saya tidak akan mengusahakan lagi.', '', 3, '', '91.png'),
(92, 'BAGIAN I', 'SLTA', 'TKP', 'Bagaimana pribadi Anda menyelesaikan sebuah masalah?', '', 'Menyelesaikannya sendiri.', '', 2, 'Berusaha mungkin diselesaikan sendiri, jarang meminta tolong orang lain.', '', 3, 'Saya berusaha menyelesaikan sendiri sambil meminta tolong orang lain.', '', 5, 'Meminta pertolongan dan bersama-sama menyelesaikan namun terkadang menyelesaikan sendiri.', '', 4, 'Selalu meminta bantuan orang lain.', '', 1, '', '92.png'),
(93, 'BAGIAN I', 'SLTA', 'TKP', 'Seberapa sering Anda menyisihkan waktu untuk merencanakan dan berpikir tentang pekerjaan Anda?', '', 'Saya hampir tidak pernah menyisihkan waktu untuk merencanakan dan berpikir tentang pekerjaan.', '', 1, 'Terkadang saya memikirkannya saat waktu senggang.', '', 3, 'Saya selalu menjadwalkan rutin untuk evaluasi dan merencanakan ulang walaupun tidak rutin.', '', 4, 'Saya selalu rutin mengevaluasi diri dan memikirkan kembali seminggu sekali.', '', 5, 'Saat saya membutuhkan berpikir ulang maka daya akan mengatur kembali pekerjaan saya.', '', 2, '', '93.png'),
(94, 'BAGIAN I', 'SLTA', 'TKP', 'Apakah Anda sebagai seorang pemimpin mendelegasikan tugas pada staff Anda?', '', 'Saya mendelegasikan semua tugas kepada semua staff dan saya sebagai pengontrol dan pengawas.', '', 3, 'Saya mendelegasikan sebagian besar tugas kepada staff dan sebagian kepada saya.', '', 4, 'Saya mendelegasikan tugas biasa kepada staff dan tugas penting untuk saya.', '', 5, 'Saya mendelegasikan sebagian kecil tugas kepada staff.', '', 2, 'Saya jarang mendelegasikan tugas kepada staff.', '', 1, '', '94.png'),
(95, 'BAGIAN I', 'SLTA', 'TKP', 'Bagaimana menurut Anda tentang pencapaian target tim dan individu?', '', 'Target individu tercapai maka target tim tercapai.', '', 1, 'Target tim adalah utama walau target individu tidak tercapai.', '', 3, 'Sebisa mungkin kedua target tercapai walaupun keduanya tidak bisa 100%', '', 5, 'Mencapai target individu terlebih dahulu lalu kemudian target tim.', '', 2, 'Mencapai target tim lebih dulu lalu kemudian target individu.', '', 4, '', '95.png'),
(96, 'BAGIAN I', 'SLTA', 'TKP', 'Bagaimana pendapat Anda tentang masalah yang dihadapi dalam tim?', '', 'Saya menganggap masalah yang dihadapi tim adalah masalah saya juga sehingga saya akan berusaha menyelesaikannya.', '', 4, 'Ketua tim adalah penanggung- jawab terbesar atas masalah itu.', '', 2, 'Orang yang menimbulkan masalah itu adalah yang harus bertanggung jawab.', '', 3, 'jika masalah itu tidak berkaitan dengan saya maka saya tidak memikirkannya.', '', 1, 'Masalah tim harus diselesaikan secara tim.', '', 5, '', '96.png'),
(97, 'BAGIAN I', 'SLTA', 'TKP', 'Ketika seseorang memotong dalam antrean, apa yang akan Anda lakukan?', '', 'Selalu mengabaikannya begitu saja.', '', 1, 'Lebih sering saya abaikan saja karena tidak terlalu penting.', '', 2, 'Tergantung situasi, terkadang saya abaikan terkadang saya tegur.', '', 3, 'Lebih sering saya tegur karena hal tersebut bukanlah hal yang semestinya.', '', 4, 'Selalu saya tegur karena semua harus sesuai dan adil.', '', 5, '', '97.png'),
(98, 'BAGIAN I', 'SLTA', 'TKP', 'jika atasan Anda meminta suatu permintaan yang tidak masuk akal, apakah Anda sulit untuk mengatakan tidak?', '', 'jika tugas tersebut memang tidak dapat dikerjakan, mengapa harus memaksa dikerjakan.', '', 4, 'jika tugas tersebut dalam proses hanya dapat diselesaikan sedikit maka kemungkinan saya tolak.', '', 3, 'Terkadang saya tolak, terkadang saya terima, tergantung bagaimana tugas tersebut dan apakah saya dapat menyelesaikannya.', '', 5, 'Saya jarang menolak perintah atasan kecuali jika hal tersebut benar-benar tidak mungkin.', '', 2, 'Saya akan menerima karena walau bagaimanapun juga hal tersebut adalah perintah atasan.', '', 1, '', '98.png'),
(99, 'BAGIAN I', 'SLTA', 'TKP', 'Apakah Anda merasa sulit untuk menolak permintaan orang Iain?', '', 'Saya sulit menolak karena saya takut orang tersebut tersinggung.', '', 1, 'Sebisa mungkin saya menerima permintaan orang Iain jika memang bisa.', '', 4, 'jika bisa maka saya terima, jika tidak maka tidak saya terima.', '', 5, 'Saya jarang menerima permintaan orang lain yang menurut saya tidak terlalu penting.', '', 2, 'Saya selalu menolak permintaan orang lain jika tidak penting.', '', 1, '', '99.png'),
(100, 'BAGIAN I', 'SLTA', 'TKP', 'Bagaimana cara Anda menyatakan pemikiran Anda?', '', 'Lugas dan Detail', '', 3, 'Secara umum dan nyata', '', 2, 'Nyata dan tegas', '', 4, 'Nyata, detail dan tegas', '', 5, 'Lugas dan tegas', '', 1, '', '100.png'),
(101, 'BAGIAN II', 'SLTA', 'TWK', '<p><strong>Anda tergabung dalam grup whatsapp yang saat ini sedang ramai oleh isu yang mengarah ke ujaran kebencian pada etnis tertentu ( Benih-Benih Radikalisme ). Pada awalnya ada salah satu anggota grup yang merbagikan pesan<em> broadcast</em> ke grup kemudian ditanggapi oleh sebagian besar anggota di grup whatsapp. Diawali dengan diskusi, kemudian berakhir dengan keluarnya hujatan pada etnis tertentu. Dalam situasi ini, apa sikap Anda?</strong></p>\r\n', '', '<p>Tidak ikut-ikutan karena belum mengetahui kebenaran informasi dan hanya menjadi \"silent reader\" di grup whatsapp tersebut</p>\r\n', '', 0, '<p>Langsung keluar dari grup whatsapp karena konten yang dibahas tidak sesuai dengan marwah Pancasila</p>\r\n', '', 0, '<p>Tidak langsung percaya pada informasi yang di share oleh anggota grup dan mencari tahu kebenaran info yang di share di grup whatsapp di kanal berita terpercaya</p>\r\n', '', 0, '<p>Tidak langsung percaya pada informasi yang di share oleh anggota grup dan mencari tahu kebenaran info yang di share di grup whatsapp di kanal berita terpercaya</p>\r\n', '', 0, '<p>Tidak langsung percaya pada informasi yang di share oleh anggota grup dan mencari tahu kebenaran info yang di share di grup whatsapp di kanal berita terpercaya</p>\r\n', '', 0, 'Tidak langsung percaya pada informasi yang di share oleh anggota grup dan mencari tahu kebenaran info yang di share di grup whatsapp di kanal berita terpercaya', '');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `jadwal`
--
ALTER TABLE `jadwal`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pin` (`pin`);

--
-- Indeks untuk tabel `jawaban`
--
ALTER TABLE `jawaban`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pin` (`pin`),
  ADD KEY `no_ujian` (`no_ujian`);

--
-- Indeks untuk tabel `log`
--
ALTER TABLE `log`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `parameter`
--
ALTER TABLE `parameter`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `peserta`
--
ALTER TABLE `peserta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `no_ujian` (`no_ujian`);

--
-- Indeks untuk tabel `selesai`
--
ALTER TABLE `selesai`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pin` (`pin`),
  ADD KEY `no_ujian` (`no_ujian`);

--
-- Indeks untuk tabel `soal`
--
ALTER TABLE `soal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategori` (`kategori`),
  ADD KEY `bidang_soal` (`bidang_soal`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `jadwal`
--
ALTER TABLE `jadwal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `jawaban`
--
ALTER TABLE `jawaban`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT untuk tabel `log`
--
ALTER TABLE `log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT untuk tabel `parameter`
--
ALTER TABLE `parameter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT untuk tabel `peserta`
--
ALTER TABLE `peserta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `selesai`
--
ALTER TABLE `selesai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT untuk tabel `soal`
--
ALTER TABLE `soal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
