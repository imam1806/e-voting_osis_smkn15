-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 21 Jan 2026 pada 07.45
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_voting_osis`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-admin@smk15.sch.id|200.100.10.7', 'i:1;', 1768977352),
('laravel-cache-admin@smk15.sch.id|200.100.10.7:timer', 'i:1768977352;', 1768977352);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `candidates`
--

CREATE TABLE `candidates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `no_urut` varchar(255) NOT NULL,
  `visi_misi` text NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `candidates`
--

INSERT INTO `candidates` (`id`, `nama`, `no_urut`, `visi_misi`, `foto`, `created_at`, `updated_at`) VALUES
(1, 'Latifah Nurul Azizah & Sri Oktavia Haryani', '01', 'Visi: Menjadikan OSIS sebagai organisasi yang responsif terhadap kebutuhan siswa, serta menjadi wadah bagi siswa/i SMK Negeri 15 Kota Bekasi agar mampu menciptakan lingkungan sekolah yang aktif, nyaman, dan berkreativitas.\r\n\r\nMisi:\r\n- Menjalin komunikasi yang baik dan terbuka antara pengurus OSIS dan seluruh siswa agar aspirasi dapat tersampaikan secara efektif.\r\n- Mengembangkan program OSIS yang relevan dan kreatif sesuai dengan minat serta kebutuhan siswa.\r\n- Membantu meningkatkan kemampuan percaya diri para siswa/i SMK Negeri 15 Kota Bekasi.', 'candidates/x9HmgVmJgX91JmE1AbbkeoKVylF1SfaNLg8nCviY.jpg', '2026-01-20 23:09:03', '2026-01-20 23:18:52'),
(2, 'M. Raihan Subekti & Keisya Bunga R.', '02', 'Visi: Menciptakan OSIS SMKN 15 Kota Bekasi sebagai wadah aspirasi yang berilmu, berkarakter, dan siap berkontribusi bagi agama, bangsa, serta negara.\r\n\r\nMisi:\r\n\r\n- Meningkatkan keimanan, ketaqwaan, serta meneladani sikap dan perilaku berakhlak mulia.\r\n\r\n- Mengadakan suatu kegiatan yang bermanfaat untuk mengembangkan bakat, kreatifitas, dan potensi para siswa.\r\n\r\n- Membangun hubungan harmonis, seperti menjadikan wadah suara para siswa dan siswi SMKN 15 Kota Bekasi, dan merangkul seluruh kegiatan ekstrakurikuler yang ada di SMKN 15 Kota Bekasi.\r\n\r\n- Meningkatkan kesadaran akan pentingnya kebersihan dan kedisiplinan serta menciptakan lingkungan yang sehat.', 'candidates/jkRRmYl4c2BtWmHiR3YxAhbBTxSU4naiwyJRKFHW.jpg', '2026-01-20 23:09:03', '2026-01-20 23:24:33'),
(3, 'Fadly Fadhillah & Nafisha Rindang P.', '03', 'Visi: Menjadikan OSIS sebagai tempat siswa bertumbuh sebagai calon profesional. \r\nMenciptakan lingkungan sekolah yang inklusif dan inovatif, di mana setiap siswa dan guru merasa dihargai, didengar, dan diberdayakan untuk mencapai potensi maksimal.\r\n\r\nMisi:\r\n\r\n- Kampanye etika digital dan media sosial bagi siswa.\r\n\r\n- Menjadi OSIS yang jujur dan terbuka.\r\n\r\nProgram Kerja Tambahan:\r\n\r\n- Kotak Aspirasi Siswa (untuk menindaklanjuti suara siswa).\r\n\r\n- Mading Inspiratif (pemberian informasi dan motivasi).\r\n\r\n- Mewujudkan dan mengembangkan program OSIS yang sudah ada.', 'candidates/KJufT1xIyt0aGok2iqaoa1RM7jnfepJAyE1Kxssw.jpg', '2026-01-20 23:09:03', '2026-01-20 23:26:58');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_21_015940_create_candidates_table', 1),
(5, '2026_01_21_015955_create_votes_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('1QEO7yrZC3kOsHZipwH7ewcHaHmeBhrJOrSspPFb', NULL, '204.76.203.212', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.85 Safari/537.36 Edg/90.0.818.46', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZDNRVHdGdmNZZDQxUHpzUjl4QmVxbnEwempoMWdQWEpsbnBXeVc3TSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768975985),
('CZDXLOFC9KcmIUrOcJM8dj9wFUQcJYWTg5DPOQtG', NULL, '200.100.10.7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlVvSFlKb3ZqVEJiUUxnZVY1anJienp1dnBtMTF0b2pIWml0bnhiSSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8yMDAuMTAwLjEwLjc6ODA4MC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=', 1768976996),
('dVmwdN53wHINTJoafvF9aT5Geau9dseoBu7KLCmi', NULL, '60.191.125.35', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11_6) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/53.0.2785.143 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGZnNHVnR3RYaFdkcXpQVXkyb2FhcXROWWs1TFJ1eTJjZXdHREQ0RCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMTIuMTI0LjQyLjgwOjYzNDM1L2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9fQ==', 1768977673),
('OoV4EfczsuaarAageNyj7iFReXXeWmStX6kwlMsi', NULL, '182.2.165.41', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZ1dTbTRhelNqaTkyTE43VTVpdUxLWFV4WFFuNlFFR3VQZDJuWWZ0SCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNjoiaHR0cDovLzQ1LjExMi4xMjQuMTE1OjgwODAvZGFzaGJvYXJkIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly80NS4xMTIuMTI0LjExNTo4MDgwL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768976724),
('p4i2aGso8xNk51cHhVu0NCKfQmty0keqkWJekdMQ', NULL, '149.50.103.48', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.85 Safari/537.36 Edg/90.0.818.46', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZzNGOHVBVHl6QnVxdDhuZW9NdFkzVGRZT1lld0NMc3RZbHZ3QmNVSCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768977808),
('UJvAUsKH9RnfMvL0SzAFMBgTj6UD5eDC4MOEQngv', NULL, '114.4.83.16', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXFaRDBtNlI3R0dhOFpwZUJhdnJFTExjWmRQZDZaaFZOQWJpN2JBUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly80NS4xMTIuMTI0LjExNTo4MDgwL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768977841),
('uShaUD9nCSauukXm96lEdfEFbRPb0tWhKhzP7jRa', NULL, '204.76.203.212', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.85 Safari/537.36 Edg/90.0.818.46', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVzIzeldaUjhLbHd3VUhJZ3EwZjNzSWZvVmtTREFlS2k1cWxDQk4yUyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768977459),
('XMyNEduaowvAXsktePr96eYmlSJF2XUAWibFJdQb', NULL, '200.100.10.7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWlNzYTU0ZUpDTlJtUXRJWm1OM0NXUVdnc05Zd0NVRE12bFlsM01PYSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8yMDAuMTAwLjEwLjc6ODA4MC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6MzoidXJsIjthOjE6e3M6ODoiaW50ZW5kZWQiO3M6MzA6Imh0dHA6Ly8yMDAuMTAwLjEwLjc6ODA4MC9hZG1pbiI7fX0=', 1768977308);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `nis` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'siswa',
  `has_voted` tinyint(1) NOT NULL DEFAULT 0,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `nis`, `email`, `email_verified_at`, `password`, `role`, `has_voted`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin', 'admin@smk15.sch.id', NULL, '$2y$12$XeM10FgYu71J17n3qLdt5.BiOWlUNgH0SBOyqRJWaROPvHz3RBRqa', 'admin', 0, NULL, '2026-01-20 23:09:03', '2026-01-20 23:09:03'),
(2, 'AHMAD NUR BASRI ROMADHON', '0084208566', NULL, NULL, '$2y$12$IysQVs8rki3ZCvPLptg7ouCqYv5DG.5zokNlu5nbN8uaFqDTHLI7C', 'siswa', 0, NULL, '2026-01-20 23:09:03', '2026-01-20 23:09:03'),
(3, 'AJENG SULISTIAWATI', '0086202920', NULL, NULL, '$2y$12$9Fa7oQnaULRo5hcNoKP/1eEvtXEKHWHslf2miWdJqSks.w2cqJol.', 'siswa', 0, NULL, '2026-01-20 23:09:03', '2026-01-20 23:09:03'),
(4, 'ALDI', '0074855480', NULL, NULL, '$2y$12$mWOBjwZS4/GT4kS4uI1OPek82KXktdFEtkDm1vLF1ZcSzKLQc3o.W', 'siswa', 0, NULL, '2026-01-20 23:09:03', '2026-01-20 23:09:03'),
(5, 'ALFIRA CITRA OKTAVIA', '0082669955', NULL, NULL, '$2y$12$bTN1ZZIThd3VcBhmVU6WpOTTGU4qB0SdG4ujSTMGjCDaSTolM/taG', 'siswa', 0, NULL, '2026-01-20 23:09:03', '2026-01-20 23:09:03'),
(6, 'ANIS MELANI PUTRI', '0083526585', NULL, NULL, '$2y$12$c6TneiBfcP6EEFn3ED9l3uWi6XBV/fIwyZu/e8tzcy8AivEtA/la.', 'siswa', 0, NULL, '2026-01-20 23:09:04', '2026-01-20 23:09:04'),
(7, 'AULIA JUNIA WATI', '0088281201', NULL, NULL, '$2y$12$opimcErrE9/cYr5qJz89wuinXyg8D09rRo/pxGXfPPeIbMdTkowta', 'siswa', 0, NULL, '2026-01-20 23:09:04', '2026-01-20 23:09:04'),
(8, 'AZRIEL ARYA WIRA TANU', '0072937476', NULL, NULL, '$2y$12$aGd3PHdOMI1HNiIGbSABjO4uyPHQdV0TElYRy51dtmX7zcTeOkPyW', 'siswa', 0, NULL, '2026-01-20 23:09:04', '2026-01-20 23:09:04'),
(9, 'DAMAR APRIADI', '0074161082', NULL, NULL, '$2y$12$TXM5yn/ucReNN0iZWbfvD./xH23rM/qm37Gh2QWs42uPdl/jP6E7e', 'siswa', 0, NULL, '2026-01-20 23:09:04', '2026-01-20 23:09:04'),
(10, 'DEFARA MIFTAHURROCHMAN', '0089988748', NULL, NULL, '$2y$12$yUE4X7FH1dHBlZqz/IMIcO/uwA/30oXTsEHSwB1rLyo6Pzji2YF5C', 'siswa', 0, NULL, '2026-01-20 23:09:04', '2026-01-20 23:09:04'),
(11, 'FADIL ABDILLA', '0082168342', NULL, NULL, '$2y$12$kZwlVzHsVRDqlx5MsrlJ0.IeV3SxPPYkT6hmGrKxY.VYj0Dlu6qjq', 'siswa', 0, NULL, '2026-01-20 23:09:05', '2026-01-20 23:09:05'),
(12, 'FAHRI ABYAN ALSAKA', '0082337110', NULL, NULL, '$2y$12$DeejUOpJnUwhabRUw9IFjuCAz3N1d5HPxWXvEsnBJQtO2Bn3RwO9e', 'siswa', 0, NULL, '2026-01-20 23:09:05', '2026-01-20 23:09:05'),
(13, 'FAKHRI NAJWAN SHODIQ', '0089506991', NULL, NULL, '$2y$12$lFSUsHRnH2J7ynQFybwf4eprw6zJ.4MyEjBOPS2rp1pX0pg0yVd3a', 'siswa', 0, NULL, '2026-01-20 23:09:05', '2026-01-20 23:09:05'),
(14, 'FARIZ ALFARIZQI HIDAYAT', '0086483429', NULL, NULL, '$2y$12$KA.jEtpXI0jHNGaRvMemjuQK34S1u3yEV1bM/qhnzcTI2O0NkGNfW', 'siswa', 0, NULL, '2026-01-20 23:09:05', '2026-01-20 23:09:05'),
(15, 'FITRI', '0076806589', NULL, NULL, '$2y$12$3VWdEh7Uzza4QJEb0wIOhuCkB2Hsw7O4xXMAwVc0E2T7so.190d/.', 'siswa', 0, NULL, '2026-01-20 23:09:06', '2026-01-20 23:09:06'),
(16, 'IMAM ADI PRASETYO', '0073273887', NULL, NULL, '$2y$12$THkBGCwe7lqy4wLMHKskhODp/JMDX9kEzXITsg2EYwgDgkoW2538K', 'siswa', 0, NULL, '2026-01-20 23:09:06', '2026-01-20 23:09:06'),
(17, 'MUHAMMAD APRI YAHYA', '0087767984', NULL, NULL, '$2y$12$/H7Lo8qXTtM656cRgFKmZe8jJJA31nKyYlqZx7J87sbvyA441U4Ze', 'siswa', 0, NULL, '2026-01-20 23:09:06', '2026-01-20 23:09:06'),
(18, 'MUHAMMAD NAJIB IZDIHAR', '0077354050', NULL, NULL, '$2y$12$VCpISDX8PBiPvlEkv.fjBuJx1cTkqwqGTh47KOueMAZLmITyEwNo6', 'siswa', 0, NULL, '2026-01-20 23:09:06', '2026-01-20 23:09:06'),
(19, 'NAFIS RAIHAN RAMADHAN', '0089447970', NULL, NULL, '$2y$12$WxpqDeqWczczdUipVqanBukx5X96f/UZSUGPm1h.WAcTbAQBopc.W', 'siswa', 0, NULL, '2026-01-20 23:09:06', '2026-01-20 23:09:06'),
(20, 'NAGITA RAMADANI AL RAMLI', '0081907554', NULL, NULL, '$2y$12$8QBOVoEr9.KmvwhcvSVIUeGabWKg2GZ8plAFHZuqOfWNImHxllnmq', 'siswa', 0, NULL, '2026-01-20 23:09:07', '2026-01-20 23:09:07'),
(21, 'NAILA YASIROH', '0073091948', NULL, NULL, '$2y$12$jEV5EImvRBPdFLvWy76n.Osv5tEPB1mKjvo9m3CWDbboG9.HMRpPu', 'siswa', 0, NULL, '2026-01-20 23:09:07', '2026-01-20 23:09:07'),
(22, 'NANDITA SILVYYARA', '0087810255', NULL, NULL, '$2y$12$uL6S8FFnzcrBSiymalJY/.UBoRnvQsdTSQLFOJQ.q/nfXuxF.30t6', 'siswa', 0, NULL, '2026-01-20 23:09:07', '2026-01-20 23:09:07'),
(23, 'NUR HABIBAH', '0086872899', NULL, NULL, '$2y$12$0QsuyAEL6wiLhat1Ulu6De/qSlMjnSBM30hYdLk.yUoz8WHzgXCqy', 'siswa', 0, NULL, '2026-01-20 23:09:07', '2026-01-20 23:09:07'),
(24, 'NURUL HIDAYAH RASYID', '0081586002', NULL, NULL, '$2y$12$ACHEQQppID9ZhoRZJ3Tt0.Ju8GK920MQpK.r46nXlRYPP9w6qvt/y', 'siswa', 0, NULL, '2026-01-20 23:09:07', '2026-01-20 23:09:07'),
(25, 'OKTAVIA PUTRI MAHARANI', '0078217830', NULL, NULL, '$2y$12$8c69qqzTskReti/N0atYJ.29Ohcwkgvhv4fnNMEO7giZgAst4glGi', 'siswa', 0, NULL, '2026-01-20 23:09:08', '2026-01-20 23:09:08'),
(26, 'RADITYA ANGKASA', '0088185840', NULL, NULL, '$2y$12$MWsClms1.1Db4SZ0ROBTEeF/Tqtrun1EWF5FCcNubPkuyqlJW38IC', 'siswa', 0, NULL, '2026-01-20 23:09:08', '2026-01-20 23:09:08'),
(27, 'RAKHA NABIL RASYIDIN', '0084159415', NULL, NULL, '$2y$12$fANt8JhIVu.SSZm1cTiP.ecnEDia0ok7zIMV0EQYY7C5AczmcwdTy', 'siswa', 0, NULL, '2026-01-20 23:09:08', '2026-01-20 23:09:08'),
(28, 'RASYA LATIFAH AZZAHRA', '0089235157', NULL, NULL, '$2y$12$vMfyJF5Vv1Y.rkW1GaKYzeXLmiyrFeuiBd2j04ggICADkMhHyc28i', 'siswa', 0, NULL, '2026-01-20 23:09:08', '2026-01-20 23:09:08'),
(29, 'RIVALDO CAHYA SAPUTRA', '0076474408', NULL, NULL, '$2y$12$e/d19EgNZfbLDv8bau5Wc.q3BfiydMfCKCW4M6mH9MnNbY32G2sAW', 'siswa', 0, NULL, '2026-01-20 23:09:08', '2026-01-20 23:09:08'),
(30, 'SALSABILLA', '0075028013', NULL, NULL, '$2y$12$vsm/.do8GseeGsZ.E22R2O/xFGhnQCJJSQ..ekTZ1/oaYWpw1TiKu', 'siswa', 0, NULL, '2026-01-20 23:09:08', '2026-01-20 23:09:08'),
(31, 'SHEREN OLIVIA HARDIAN', '3085489614', NULL, NULL, '$2y$12$3HeS5N0cvWXXz1Vqwxsb7uSnKSnyieJ3Svmpt8LuOiSLMpbe6ErOa', 'siswa', 0, NULL, '2026-01-20 23:09:09', '2026-01-20 23:09:09'),
(32, 'SHINTYA KOMALA SARI', '0085316882', NULL, NULL, '$2y$12$zdSCP.oaPvNW5zlRJdhEfO4.MqiEL48O4VeMn8ltBFLTk3sm3.KfS', 'siswa', 0, NULL, '2026-01-20 23:09:09', '2026-01-20 23:09:09'),
(33, 'SITI DZAKHRA', '0086104480', NULL, NULL, '$2y$12$j.PHEHJuQCbWNN.FQs9hW.9DxAKu3U359W7hRhhU6A1MqVvGp631q', 'siswa', 0, NULL, '2026-01-20 23:09:09', '2026-01-20 23:09:09'),
(34, 'SYABRINA NUR RAHMADANI', '0071745575', NULL, NULL, '$2y$12$FC/9UasWLwBFXz/X50ZoO.0xjZEVLHilK/ju5ntu1DWCcFcVIg3bK', 'siswa', 0, NULL, '2026-01-20 23:09:09', '2026-01-20 23:09:09'),
(35, 'TIARA KINANTI', '0087720341', NULL, NULL, '$2y$12$F9uH6w6vn1mc2CLTJEFCGeNrOj/1HjDgle0pguKzYuHAWHtG6Pg3i', 'siswa', 0, NULL, '2026-01-20 23:09:09', '2026-01-20 23:09:09'),
(36, 'ZAINAL ABIDIN', '0077163162', NULL, NULL, '$2y$12$cJkFkh3D0/LyHRhtBG5xdus1d1lMYkp2heyyyEJ8u36VBKuThQNjC', 'siswa', 0, NULL, '2026-01-20 23:09:10', '2026-01-20 23:09:10'),
(37, 'ADINDA NABILA SHAHWA', '0089163131', NULL, NULL, '$2y$12$zIS5ulFcFrin5nGOX6YiceM5cVc0eV4YdiYmOP8OspCcH./VcuZ7u', 'siswa', 0, NULL, '2026-01-20 23:09:10', '2026-01-20 23:09:10'),
(38, 'ALLIFVIA PUTRI AZ-ZAHRA', '0084552024', NULL, NULL, '$2y$12$ziLhur03v/ldNo0j3ZJG3O/pZgVHmb8gkb8iazQiCqF2jJLbGv/N.', 'siswa', 0, NULL, '2026-01-20 23:09:10', '2026-01-20 23:09:10'),
(39, 'ALVIN AHMAD KUSAIRI', '0073273083', NULL, NULL, '$2y$12$mZcKPU/IZ3b68AfMRJucrOKWpshluI2GoeYwTcAHvr9RGcjlR1/WC', 'siswa', 0, NULL, '2026-01-20 23:09:10', '2026-01-20 23:09:10'),
(40, 'ANGGUN DWI CAHYA', '0088902971', NULL, NULL, '$2y$12$g/IGU9rFgjKj05ZrQlo.muQPuHBaftzNB8sFJp0jMLMRLR11IaSAm', 'siswa', 0, NULL, '2026-01-20 23:09:10', '2026-01-20 23:09:10'),
(41, 'ANGKASA BAGUS AFRIYANTO', '0087010187', NULL, NULL, '$2y$12$pRVThXh3huViJZCZ.g4IzuwOjAta1I5jVfAQSx.RqAKF9ITCJ38Xy', 'siswa', 0, NULL, '2026-01-20 23:09:11', '2026-01-20 23:09:11'),
(42, 'ARDHIANSYAH', '0089618771', NULL, NULL, '$2y$12$q1pAUXsar0PzJoDTgYEjo.PNDNMfiM0tQZHG/geC9vUAuAAdLEwWi', 'siswa', 0, NULL, '2026-01-20 23:09:11', '2026-01-20 23:09:11'),
(43, 'AUDRINA SHEILLA MAYZAHIRA', '0081567803', NULL, NULL, '$2y$12$budO.y7O8WkahJDQ40FTNuSJ5DhdnCmarGHUgXS4EEBukdQyhPBli', 'siswa', 0, NULL, '2026-01-20 23:09:11', '2026-01-20 23:09:11'),
(44, 'BAGAS ADITYA RAMADHAN', '0072464188', NULL, NULL, '$2y$12$1TGrMEUZhEVmNJMLOTnlruGNxpybo5ntLID9ppTabeph9Bk2aASTa', 'siswa', 0, NULL, '2026-01-20 23:09:11', '2026-01-20 23:09:11'),
(45, 'DEA AMELIA', '0079339869', NULL, NULL, '$2y$12$1QPHbIZC8d3QbE4B1WsHMec2fG056Cxqn9e/OhbRkEbEbqotgl3Pq', 'siswa', 0, NULL, '2026-01-20 23:09:11', '2026-01-20 23:09:11'),
(46, 'DEVA ARDELIA', '0072201439', NULL, NULL, '$2y$12$UxQHfN4y.S4tLtQyeVoW8eELMGNRYcgn95DmzkHA5rXpOFw9hdEfG', 'siswa', 0, NULL, '2026-01-20 23:09:12', '2026-01-20 23:09:12'),
(47, 'DIMAS ADI SAPUTRA', '0088145615', NULL, NULL, '$2y$12$yFTwljlXBiVo2.MkixNhQe05O2T4N.SoohPinefH.j3ymWt5YSKB6', 'siswa', 0, NULL, '2026-01-20 23:09:12', '2026-01-20 23:09:12'),
(48, 'FAREL SAHAT MULIA', '0085880748', NULL, NULL, '$2y$12$nqAEa4l1qGiHKYBdVnjD3.E5p8Ksv0TvKPR6r25bmlpQ9FbpiixLG', 'siswa', 0, NULL, '2026-01-20 23:09:12', '2026-01-20 23:09:12'),
(49, 'FATIMA NAYLA ADRIANA', '0085409222', NULL, NULL, '$2y$12$6MZh./.CFPA2cnW05kkFM.JbyDO7RhYyMZM70vQSTnqWGDFvV4tQu', 'siswa', 0, NULL, '2026-01-20 23:09:12', '2026-01-20 23:09:12'),
(50, 'GERRARD FARIH ZEKIRY', '0078273274', NULL, NULL, '$2y$12$aH.tDN2TzXgBby6w91YVguvT0qrXEGzR8O5WZkkVrqUKZPY8jgKJm', 'siswa', 0, NULL, '2026-01-20 23:09:12', '2026-01-20 23:09:12'),
(51, 'IRMA NUR FAIZAH WIRANTO', '0075375553', NULL, NULL, '$2y$12$ga02wk4DftrdNMtUx0LV7OGr/K25i7hVTKHg9XodaNF13Yt9kfmxa', 'siswa', 0, NULL, '2026-01-20 23:09:13', '2026-01-20 23:09:13'),
(52, 'KEYLA NISSA EVRIANTO', '0076238042', NULL, NULL, '$2y$12$jdn52j23yT7MTqnF3WA4o.KNpn63VXVhMiGygwWsaIKrATIsWonUq', 'siswa', 0, NULL, '2026-01-20 23:09:13', '2026-01-20 23:09:13'),
(53, 'LISINTIA AULIANA PUTRI', '0082413433', NULL, NULL, '$2y$12$kDG0CiONUINu9Vp89i6o0.m7zkyR516gdkYmhs2kpm5pIVUdCOSrm', 'siswa', 0, NULL, '2026-01-20 23:09:13', '2026-01-20 23:09:13'),
(54, 'MOHAMMAD ALFADHIL KASYAH', '0081294023', NULL, NULL, '$2y$12$XACn/kqJ5iLmDwfwaf1ZRuW1CrC9g2jKa9w8Y1yz1d8B21/fx4mEi', 'siswa', 0, NULL, '2026-01-20 23:09:13', '2026-01-20 23:09:13'),
(55, 'MUHAMAD IBNU MIFTZAL', '0085737569', NULL, NULL, '$2y$12$9a0lj1IvMseqcHCu/6dCEeYStuzJ9OvtoEIbgpos9Qx4a0FzzoTGS', 'siswa', 0, NULL, '2026-01-20 23:09:13', '2026-01-20 23:09:13'),
(56, 'MUHAMMAD ALVIKRI', '0072271073', NULL, NULL, '$2y$12$21snq8Bj7y.79SZJ.xzWr.Kp.tUU8VSPJBo64CwmDLTcuCpPSF1Oe', 'siswa', 0, NULL, '2026-01-20 23:09:14', '2026-01-20 23:09:14'),
(57, 'MUHAMMAD KEVIN VALENTINO', '0085910351', NULL, NULL, '$2y$12$iOzibfkUT68eWJeJo9wZ3ekF1vVIwXPVosYUT9nzp.ckOuAZ1JGHm', 'siswa', 0, NULL, '2026-01-20 23:09:14', '2026-01-20 23:09:14'),
(58, 'NADIFA SYAFA', '0084382731', NULL, NULL, '$2y$12$OblkNzc.x9PwF5D1TkgE.eZ5d97cBR7I.W/tD5jlVGi5ixvkWKfCi', 'siswa', 0, NULL, '2026-01-20 23:09:14', '2026-01-20 23:09:14'),
(59, 'NAILA FITRIANISSA', '0087471364', NULL, NULL, '$2y$12$LByy/lkDs2QUMtVWaZHM9uoIi.rR37eOq8/AFUSisInou0IlgSZ.m', 'siswa', 0, NULL, '2026-01-20 23:09:14', '2026-01-20 23:09:14'),
(60, 'OCTA RAFIE', '0071715062', NULL, NULL, '$2y$12$bP80zHRF7oS4z9w0uSTM8.LO2a04Mw59dyn55j2/X7Xz0N6DuKTRu', 'siswa', 0, NULL, '2026-01-20 23:09:14', '2026-01-20 23:09:14'),
(61, 'PUTRI YUHANA', '0088544639', NULL, NULL, '$2y$12$YCMUgZGb7QTDmuy7ffrMpeDydMeoPXrM5trtVtpt8/EdKWyrjdMfC', 'siswa', 0, NULL, '2026-01-20 23:09:15', '2026-01-20 23:09:15'),
(62, 'RAFI HAFIZ LUTFI', '0075029119', NULL, NULL, '$2y$12$dGah/b.vPkzkcDiG4NHhreTPHF9JH4LZkoCjgaBcgyvKOqIfbEbb6', 'siswa', 0, NULL, '2026-01-20 23:09:15', '2026-01-20 23:09:15'),
(63, 'RAISSYA AMELIA PUTRI', '0075367425', NULL, NULL, '$2y$12$LNDd2iXBhHnNdop8kHJf3Oi4OCazc9ao/yAoRMcH2kc2be8OqhDD6', 'siswa', 0, NULL, '2026-01-20 23:09:15', '2026-01-20 23:09:15'),
(64, 'REIHAN FIRJATULLAH', '0083565440', NULL, NULL, '$2y$12$2d3rcJCT6EtINwclb/xeNO8JoZiP5zWiYtULLedFNXuBXeI0YMQ76', 'siswa', 0, NULL, '2026-01-20 23:09:15', '2026-01-20 23:09:15'),
(65, 'SAIRENDRA', '0072802233', NULL, NULL, '$2y$12$beg8Jw/b5fIlmlmQtWUrK.gbcTZwPawo7fDratVy96xy7A5F0zASu', 'siswa', 0, NULL, '2026-01-20 23:09:15', '2026-01-20 23:09:15'),
(66, 'SHEREN RIZKY RAMADHANY', '0079983848', NULL, NULL, '$2y$12$tBmEjnmpGdbTJDgDGCB3h./w5cMim/r6NGSI9B3Q.uIIJH5T4G60e', 'siswa', 0, NULL, '2026-01-20 23:09:15', '2026-01-20 23:09:15'),
(67, 'WIDIA WATI', '0086912877', NULL, NULL, '$2y$12$Ey5zCei2r2prvsORhK1rOOP0OXy/ZuMbpCB8LKCl5JQzuxkFtBlNC', 'siswa', 0, NULL, '2026-01-20 23:09:16', '2026-01-20 23:09:16'),
(68, 'ZACK MOHAMMAD ALREDO', '0074450606', NULL, NULL, '$2y$12$EJ0aOGzfHApHc7aRgnSofueTNq5bFeN.6YmjgNG6zetjVdUWdz5vu', 'siswa', 0, NULL, '2026-01-20 23:09:16', '2026-01-20 23:09:16'),
(69, 'ZHIDAN GHIFARI RAMADHAN', '0079724341', NULL, NULL, '$2y$12$KjFF7To/9ltCnE4WagZO5uOyAVzoAyIY3noMzJcJsuevmMh1gyRDi', 'siswa', 0, NULL, '2026-01-20 23:09:16', '2026-01-20 23:09:16'),
(70, 'ADINDA KHAERANI', '0079005912', NULL, NULL, '$2y$12$/jz0H5Me6UtuJ93bXVQ2kunFg0kp5CZaSTwlivvNo.zjpvdluKETa', 'siswa', 0, NULL, '2026-01-20 23:09:16', '2026-01-20 23:09:16'),
(71, 'ALYA SILVIA PUTRI', '0084010116', NULL, NULL, '$2y$12$ls9QT3fySz3RZVf300oSLeKlDcCdi2O59HMSq8M/RW7qgcx0v5wFq', 'siswa', 0, NULL, '2026-01-20 23:09:16', '2026-01-20 23:09:16'),
(72, 'AMELIA', '0079553794', NULL, NULL, '$2y$12$TbmgtwqNutYT1f3N6mFKaeln3W7A77Bev5sDRoURQOT2804AVE06.', 'siswa', 0, NULL, '2026-01-20 23:09:17', '2026-01-20 23:09:17'),
(73, 'ANNISA FITRASHANTI', '3081912163', NULL, NULL, '$2y$12$AqXGudSS4/1uHeDo.OF3/O9.Vu.t1uXoN98StoNs7XmObmz0dnVgG', 'siswa', 0, NULL, '2026-01-20 23:09:17', '2026-01-20 23:09:17'),
(74, 'AURA ARUM TIRANA', '0081187656', NULL, NULL, '$2y$12$sSflKnEXGraJQ9DQAeu5s.5/VWJcwgv4ZrB.y2lsB7jyd89Vl1s5O', 'siswa', 0, NULL, '2026-01-20 23:09:17', '2026-01-20 23:09:17'),
(75, 'BRITANIA LARASATI', '0083465370', NULL, NULL, '$2y$12$5CalXqbBTLCcsGDV87Qf1u.6hk4dPJsJKE5lhdc2e/VcAGT0Z/YdG', 'siswa', 0, NULL, '2026-01-20 23:09:17', '2026-01-20 23:09:17'),
(76, 'CANDRIKA PUTRI INDRIANI', '0086319517', NULL, NULL, '$2y$12$VqA9jgVgg.SLzTnstZqHEO.5Sl6z0Jqtvi//jRJ9tQ5WLBUxt9HOm', 'siswa', 0, NULL, '2026-01-20 23:09:17', '2026-01-20 23:09:17'),
(77, 'CHRISAN ISVI MEYLANI SAPUTRA', '0087461324', NULL, NULL, '$2y$12$J4e7ts1HuvB9uxwzRhVOEOF6dVBMZxGMnowxXj8GnlOFbYafe2Om6', 'siswa', 0, NULL, '2026-01-20 23:09:18', '2026-01-20 23:09:18'),
(78, 'DWI CAHYANI', '0085971998', NULL, NULL, '$2y$12$67Z5KyBX0UwTq06lAkdFsuMeJewPlrXvFmmr63MStSF7mUkfWzDN.', 'siswa', 0, NULL, '2026-01-20 23:09:18', '2026-01-20 23:09:18'),
(79, 'DWI SESHA REKSA INDRIANA', '0082205572', NULL, NULL, '$2y$12$bW1FyvgZHGIJd3tbYbCFm.kzSF0EHg.Zd1EUizV6DiRpTA4W7aggu', 'siswa', 0, NULL, '2026-01-20 23:09:18', '2026-01-20 23:09:18'),
(80, 'ESA CAHAYA NURAINI', '0084136350', NULL, NULL, '$2y$12$IFTyWHYDXsg.bvuT0m2Xe.RJna3J66dhn/osZkn3N1uxHv4WR6o.6', 'siswa', 0, NULL, '2026-01-20 23:09:18', '2026-01-20 23:09:18'),
(81, 'FANNY MEILANY', '0086809520', NULL, NULL, '$2y$12$8bifydRRAQalAAyWiq29r.sY7KBnVxUXWYNrmGjMSzbe6XApxRaie', 'siswa', 0, NULL, '2026-01-20 23:09:18', '2026-01-20 23:09:18'),
(82, 'FITRIA ALMA FIRA', '0084969439', NULL, NULL, '$2y$12$vfKLDkO.nhYqummAJieaZe3wSofiZul0rp.Hfkhmx7fxQsLlv9EOG', 'siswa', 0, NULL, '2026-01-20 23:09:19', '2026-01-20 23:09:19'),
(83, 'IMANIAR FEBIOLA', '0085127252', NULL, NULL, '$2y$12$KVxTT0DiHtWB9JKeJx.pB.U5nnvAILE2PBU.q7T5gpziBd/93T0he', 'siswa', 0, NULL, '2026-01-20 23:09:19', '2026-01-20 23:09:19'),
(84, 'INDAH ROITO ELSA SIMANJUNTAK', '0075147728', NULL, NULL, '$2y$12$oni.DSPZ5AMiJ8HNX/nnI.3U8lAxb5OE5OCU8cmyurc4Qy2dbiBk.', 'siswa', 0, NULL, '2026-01-20 23:09:19', '2026-01-20 23:09:19'),
(85, 'KEYLA SYAHBINA HAFSAH', '0083964382', NULL, NULL, '$2y$12$rxQ.2/sKFXL2vZZWeelxy.g0LaWY.ustJo9DKhbc6MiymSU5WNTMi', 'siswa', 0, NULL, '2026-01-20 23:09:19', '2026-01-20 23:09:19'),
(86, 'LUNNA MARSYA PUTRI', '0089165520', NULL, NULL, '$2y$12$6J7uLipn.KW74K/0DRQX.OmR9OTYGL5pAx3.seXXCFzOelkyRf4XC', 'siswa', 0, NULL, '2026-01-20 23:09:19', '2026-01-20 23:09:19'),
(87, 'MAZAYA NAFISAH', '0084559720', NULL, NULL, '$2y$12$95ujuWL2vnIJ17r0way5WuGwwKd0qpXrRsfDa8z5zuF5HOuey0Gl6', 'siswa', 0, NULL, '2026-01-20 23:09:20', '2026-01-20 23:09:20'),
(88, 'NADHIRA NURUL FADILAH', '0083707424', NULL, NULL, '$2y$12$mYVJ0Lwe0TTosY1uRfHTzukxCUukHiu6uHwxPVnlrdv/PA1kMr5Pm', 'siswa', 0, NULL, '2026-01-20 23:09:20', '2026-01-20 23:09:20'),
(89, 'NADIF', '0083191302', NULL, NULL, '$2y$12$3xtsCUe2qu/ADmn5n2Pww.gbHXAGgDH9tkuFBDjs8fPbI0XQweylG', 'siswa', 0, NULL, '2026-01-20 23:09:20', '2026-01-20 23:09:20'),
(90, 'NAFISA FATHI RAMADHANI', '0078354895', NULL, NULL, '$2y$12$49aazdIVrHwSNf7BldR9zOh2RwIne7FXxDO9mpwFkZU.RZWEKOZie', 'siswa', 0, NULL, '2026-01-20 23:09:20', '2026-01-20 23:09:20'),
(91, 'NAFISAH ANRAINI', '0082865820', NULL, NULL, '$2y$12$wBDF/B.mRMPnL/vA7OwbjuIGxTtrCbBh2DoaVj2333cm49SmD/KXK', 'siswa', 0, NULL, '2026-01-20 23:09:20', '2026-01-20 23:09:20'),
(92, 'NAINA JASMINE NUGROHO', '0077085889', NULL, NULL, '$2y$12$4ibFoED7rOwgIBeuCKnYkuGS59laQnsxTvSaESi6A8C5SdfLl2WpS', 'siswa', 0, NULL, '2026-01-20 23:09:20', '2026-01-20 23:09:20'),
(93, 'NICO BONA PUTRA MANIK', '0085676836', NULL, NULL, '$2y$12$yJyPzhjkv7RJxNuenxkf5eXgA1MSAxpMVbOeyz3.bsEgh8AxAHAF2', 'siswa', 0, NULL, '2026-01-20 23:09:21', '2026-01-20 23:09:21'),
(94, 'NURMALA LESTARI', '0078001131', NULL, NULL, '$2y$12$GxZyt4iWNUNlCCFVdywGXueIdPtTF/x88bjNAdSTShLihaJTUbytq', 'siswa', 0, NULL, '2026-01-20 23:09:21', '2026-01-20 23:09:21'),
(95, 'RAHMAT MUALIM', '0075636276', NULL, NULL, '$2y$12$i4GSqaSjfKnahfO/GxU4zeTjNKBknUfUCyUfnK1USy7Hehfoco.Qq', 'siswa', 0, NULL, '2026-01-20 23:09:21', '2026-01-20 23:09:21'),
(96, 'RAIHANA NATASYA SALSABILA', '0089716995', NULL, NULL, '$2y$12$UYJDW2RLJdZ6/odmzsGwl.bvFghLMs9C0VJEWZ3agnFBGnAI6CBUa', 'siswa', 0, NULL, '2026-01-20 23:09:21', '2026-01-20 23:09:21'),
(97, 'SALSABILA RAMADHANI', '0074670405', NULL, NULL, '$2y$12$G4S96eXaeh6ZNaq/arCHgej4/VytkPEYL2LdLmaSxERNUfX4Xxos.', 'siswa', 0, NULL, '2026-01-20 23:09:21', '2026-01-20 23:09:21'),
(98, 'SYAFIRA AYU DHARMAWAN', '0082801275', NULL, NULL, '$2y$12$blbAcb4SvIDUE0RW8.XK8.i8S4S9dqSf.6IUVVQ3kZkOktfw42UBm', 'siswa', 0, NULL, '2026-01-20 23:09:22', '2026-01-20 23:09:22'),
(99, 'SYAHKILLA PUTRI ARVIA', '0073793347', NULL, NULL, '$2y$12$WLEnDgu1N.Yu4rkMpgSkU.B6fEZPoed97acgYcIT8jdvEYNNHO/K2', 'siswa', 0, NULL, '2026-01-20 23:09:22', '2026-01-20 23:09:22'),
(100, 'YUDA NOVALDI', '0076187042', NULL, NULL, '$2y$12$fCarHl7gjTcIujf8K1Uel.jfkAdfMZU/oWU5eZrfGIQ5F3PtVxskC', 'siswa', 0, NULL, '2026-01-20 23:09:22', '2026-01-20 23:09:22'),
(101, 'ZULSA KIRANA AYUNDIRA', '0086972401', NULL, NULL, '$2y$12$W19LkWm0MIolBH.GUwImse5UBR.Fp7ORaWuh9U4WG2phIBvq7axFm', 'siswa', 0, NULL, '2026-01-20 23:09:22', '2026-01-20 23:09:22'),
(102, 'ABSHAR NIQA LUBIS', '0082180528', NULL, NULL, '$2y$12$y.bxN7Tn2i6sS6rVHqqi1eRddhJXby1s5bo7EE/HAwTC7Q6h7EeAm', 'siswa', 0, NULL, '2026-01-20 23:09:22', '2026-01-20 23:09:22'),
(103, 'ALYA SYIFA HARAHAP', '0077196866', NULL, NULL, '$2y$12$389F6mDnpen2PqvWutBfm.OKhoSFAy1bGXFr4UOW8LgG1LuQWbAPe', 'siswa', 0, NULL, '2026-01-20 23:09:23', '2026-01-20 23:09:23'),
(104, 'AMANDA OKTAVIANTI', '0078562318', NULL, NULL, '$2y$12$drr0VwfEdi3fsfBsQtIAIeg5V3fU9UKHm2qSnRvWnHjoHo4J9JTaG', 'siswa', 0, NULL, '2026-01-20 23:09:23', '2026-01-20 23:09:23'),
(105, 'ANISA NUR AINI', '0086253331', NULL, NULL, '$2y$12$bfbYYUov2Ae3ptXtMgmIROix/X1m1beFt1FQad/tUFTNQH8IjLz8e', 'siswa', 0, NULL, '2026-01-20 23:09:23', '2026-01-20 23:09:23'),
(106, 'ANNA ZULAICHA SYAIFULLOH', '0084864366', NULL, NULL, '$2y$12$O4fPc9IvVY1lZCF56YRrruf1CopA0/FquaKHCuqy.MagYbYxYZsYa', 'siswa', 0, NULL, '2026-01-20 23:09:23', '2026-01-20 23:09:23'),
(107, 'AULIA MAHARANI', '0089893210', NULL, NULL, '$2y$12$SB1YsigwTFZDg9YzaTrNbOtasXwW0kv4R0XePAyPtQBdB5UF7Fcnq', 'siswa', 0, NULL, '2026-01-20 23:09:23', '2026-01-20 23:09:23'),
(108, 'CYNTHIA ABELIA', '0062777970', NULL, NULL, '$2y$12$unYYU0BKy/XgEdN7J5P9a.XuHU0YVz8xzi1wQEhIkVHXeQFXQ7XFq', 'siswa', 0, NULL, '2026-01-20 23:09:24', '2026-01-20 23:09:24'),
(109, 'DANU HADIANA', '0084044968', NULL, NULL, '$2y$12$yC6XPWOEkltq02OPZKenkOqTrnk7gC8GP5RsLfut2eGVfndI1WRQC', 'siswa', 0, NULL, '2026-01-20 23:09:24', '2026-01-20 23:09:24'),
(110, 'ELOK AYU MUMPUNI', '0079936962', NULL, NULL, '$2y$12$/c6rcYplz9moWY5e7x4yler2Go2xFHbEkJUqOgqv12O7/rjiCU2N2', 'siswa', 0, NULL, '2026-01-20 23:09:24', '2026-01-20 23:09:24'),
(111, 'EVA SASKIYANI', '0073397352', NULL, NULL, '$2y$12$9nSNKPRCESEaKJJb6bF7S.v6l76LG.c3kInVtilsDQR4KNuvJY3NC', 'siswa', 0, NULL, '2026-01-20 23:09:24', '2026-01-20 23:09:24'),
(112, 'FIKA NURUL AZKIAH', '0079456033', NULL, NULL, '$2y$12$JBXhoc2E/skiuRRkVlwGduYscHHJGRBubOUlVi3CrZaGU9wsnBEaW', 'siswa', 0, NULL, '2026-01-20 23:09:24', '2026-01-20 23:09:24'),
(113, 'GHAISAN WAFI RAMADHAN', '0074523025', NULL, NULL, '$2y$12$D0vT8ReK3uk3hjV9DWuBBOtk3BBoFQxMPC1htt9k6J0waSNBjYvQG', 'siswa', 0, NULL, '2026-01-20 23:09:25', '2026-01-20 23:09:25'),
(114, 'HUSNUL HOTIMAH', '0079372787', NULL, NULL, '$2y$12$EycA0cr9L6yzt6UxK6kQo.fC4Q.1z6SX7Zb8HZ3P1NtpqbXwI9cC6', 'siswa', 0, NULL, '2026-01-20 23:09:25', '2026-01-20 23:09:25'),
(115, 'ISTI NURAZIZAH', '0083533734', NULL, NULL, '$2y$12$UHwMgqt/KRLnWxfcPSKd1ejRi2WDBjEM4PC9pDUIhW9JXXvmcK1NC', 'siswa', 0, NULL, '2026-01-20 23:09:25', '2026-01-20 23:09:25'),
(116, 'JIHAN NUR AISYAH WULANDARI', '0083290942', NULL, NULL, '$2y$12$cVN0XXOYTGq9bdq6T4TRCubybvm8o8xmymBqVcF8qkAd2SbCA3jtS', 'siswa', 0, NULL, '2026-01-20 23:09:25', '2026-01-20 23:09:25'),
(117, 'MEIKA INDAH MUNFAZA', '0082092583', NULL, NULL, '$2y$12$YJ0xMk19PTHFsaEPwwnNuuqCD9/YCd4d4/BG4lQvtyUxkw5t5xX7.', 'siswa', 0, NULL, '2026-01-20 23:09:25', '2026-01-20 23:09:25'),
(118, 'MERLIA JUWITA RAHMADHANI', '\'0089742610', NULL, NULL, '$2y$12$.pP81SpF.eKTpyK6le.mlOnW1BC6Z4d0RkVuucWjDUBB0KhGF3Hgu', 'siswa', 0, NULL, '2026-01-20 23:09:25', '2026-01-20 23:09:25'),
(119, 'MIRNAWATI', '0084072027', NULL, NULL, '$2y$12$UDKL4HI9R7WNTAvsPVCTn.B34s1toWjd1lPcs8UMXEJvGQJzHyy4e', 'siswa', 0, NULL, '2026-01-20 23:09:26', '2026-01-20 23:09:26'),
(120, 'MUHAMMAD FADLY PRASETYAMAHDI', '0081371461', NULL, NULL, '$2y$12$jErmEeu6yZmwttRgjmA0l.gxg.BSHvNBiAgxLVg8MdvZs33aWMp46', 'siswa', 0, NULL, '2026-01-20 23:09:26', '2026-01-20 23:09:26'),
(121, 'MUTI\'AH ADHLINA', '0088524928', NULL, NULL, '$2y$12$uN5MrUeQ53O6Q6VMqb41..FhteFCL6.Y0hsLjahTPjcawUEmJJXYG', 'siswa', 0, NULL, '2026-01-20 23:09:26', '2026-01-20 23:09:26'),
(122, 'NAZWA AZHARA', '0073098524', NULL, NULL, '$2y$12$darr71ym5ZyeZGfDk5XAqOcFIVzF2LGP.4d9JucDH4Rn0R7TKGQ0G', 'siswa', 0, NULL, '2026-01-20 23:09:26', '2026-01-20 23:09:26'),
(123, 'PUTRI AQILA', '0075919861', NULL, NULL, '$2y$12$CTHiBln6as2juGuTH406zeVuKzEB76n0XWa9Y20EdBhCalH4Y0syG', 'siswa', 0, NULL, '2026-01-20 23:09:26', '2026-01-20 23:09:26'),
(124, 'QUEENEETA ZAFIRA IRFANSYAH', '0089372788', NULL, NULL, '$2y$12$LC8eUdariZapU9PEmWh9EuvPjhXBEPsCYeySCxoX4XGeG8LUdvc/6', 'siswa', 0, NULL, '2026-01-20 23:09:27', '2026-01-20 23:09:27'),
(125, 'RADINA AULIA', '0073128482', NULL, NULL, '$2y$12$h3ApoqXGlRfZowg3wDahiuPdvVIcfixlAbKvWlgu18.NaYyYf/ocO', 'siswa', 0, NULL, '2026-01-20 23:09:27', '2026-01-20 23:09:27'),
(126, 'SALSABILLA', '0073750673', NULL, NULL, '$2y$12$qFkYFjQGBFDTz9H2I7AoguDG3uPIG8USpVlufdRWhs7nBvgC/bc5K', 'siswa', 0, NULL, '2026-01-20 23:09:27', '2026-01-20 23:09:27'),
(127, 'SELLA NOFRIANTI', '0079356319', NULL, NULL, '$2y$12$e8Cb1JxAa9wB26JomQse8.IOXFkvUB2SpbfvYszxw1QidODcgR7tO', 'siswa', 0, NULL, '2026-01-20 23:09:27', '2026-01-20 23:09:27'),
(128, 'SHEZA SANDIA TRI AMANDA', '0085609250', NULL, NULL, '$2y$12$MKpm9CEhCrajHZtH83wBN.oY53O/n2XQmsvlaQ2oLr7g.O2oS8r3S', 'siswa', 0, NULL, '2026-01-20 23:09:27', '2026-01-20 23:09:27'),
(129, 'SIFA RAHMA AULIA', '0085757245', NULL, NULL, '$2y$12$T4WZOCNhoxJp3U9vyZUbW.78E/9PfNKxQM8/XfucRbQQc7i/zmPUC', 'siswa', 0, NULL, '2026-01-20 23:09:28', '2026-01-20 23:09:28'),
(130, 'SITI AISYAH', '0076180084', NULL, NULL, '$2y$12$7tFgEGvK7fl7O8aGSXJYne/4buB.hzJhjvuvOWCeW3jn7m85PqL4K', 'siswa', 0, NULL, '2026-01-20 23:09:28', '2026-01-20 23:09:28'),
(131, 'SRI INDAH WULANDARI', '0083210500', NULL, NULL, '$2y$12$ACkqudA.Tulzzmdy/Vk4Q.056ZwDgMpPfpwpoh5hpFVmq6r0cA73i', 'siswa', 0, NULL, '2026-01-20 23:09:28', '2026-01-20 23:09:28'),
(132, 'SYALSABILA FIRZA WIDI ASKIA', '0085611829', NULL, NULL, '$2y$12$bqZUEsDnrgj5HAwl1Ino.ecZRujXfJDUW7MzIGM3oS.wjTupcbYa2', 'siswa', 0, NULL, '2026-01-20 23:09:28', '2026-01-20 23:09:28'),
(133, 'TIARA SAKYA DELIA', '0088950769', NULL, NULL, '$2y$12$C8XnpGM.RPWgWCi5.L4JuOCA5Rqokpn.cIYOdFcbyELamvB.wmN6G', 'siswa', 0, NULL, '2026-01-20 23:09:28', '2026-01-20 23:09:28'),
(134, 'WNING SITI SUCIATI', '0075505170', NULL, NULL, '$2y$12$HwxnyW5YK5RKRdDzE8P71evCYA.aYMVg74uRCLjuOucsWhydFD886', 'siswa', 0, NULL, '2026-01-20 23:09:29', '2026-01-20 23:09:29'),
(135, 'ZAHRA NUR\'HASANAH', '0073502833', NULL, NULL, '$2y$12$WoC/TQNl7hN7CTqvlJYYWugXMOLPHe0CKxw5atx.N2SjVKPxdV4eG', 'siswa', 0, NULL, '2026-01-20 23:09:29', '2026-01-20 23:09:29'),
(136, 'ZASKIA AGUSTIANI RAMADHANI', '0085356122', NULL, NULL, '$2y$12$mP6zFLVLhmVo0uWW8K3LpetJS6ZdsjO9MTpR1WC.mAKfLW.erJi1C', 'siswa', 0, NULL, '2026-01-20 23:09:29', '2026-01-20 23:09:29'),
(137, 'AINAHUL MARDIAH', '0085673830', NULL, NULL, '$2y$12$goLMz3fb3.kmFXuZNhPxue5HRLBglzMrerHJXdMjel67CPRSzCJI.', 'siswa', 0, NULL, '2026-01-20 23:09:29', '2026-01-20 23:09:29'),
(138, 'ALIENDA JULY AFIANTI', '0079887760', NULL, NULL, '$2y$12$D/ocS34wXEutjhBqEg0WrecsisE.ajpXYO8XjXA2VsnYmbNnm3sQu', 'siswa', 0, NULL, '2026-01-20 23:09:29', '2026-01-20 23:09:29'),
(139, 'ANITA FIRANIA KAMILA', '0086680849', NULL, NULL, '$2y$12$O.lLtPbYZsSLuHVYTxh6PeuyzdeihcsnVI4WWf85veCHdDx4YtQZa', 'siswa', 0, NULL, '2026-01-20 23:09:30', '2026-01-20 23:09:30'),
(140, 'APRILIA PRATIWI', '0083241020', NULL, NULL, '$2y$12$oAh2ExElHyY4ekXq1fFtzuyPNqqY0ieUjqfVhHv5VzR9KkZ8ZU8re', 'siswa', 0, NULL, '2026-01-20 23:09:30', '2026-01-20 23:09:30'),
(141, 'ARINI PUTRI HANDAYANI', '0088106349', NULL, NULL, '$2y$12$Hti6v9DjCdOIwV1MPKQRau/sIB0WXFRB.nqAMQtEazscTDqZiBXE6', 'siswa', 0, NULL, '2026-01-20 23:09:30', '2026-01-20 23:09:30'),
(142, 'ARVITA DEWI', '0078498746', NULL, NULL, '$2y$12$80Q4trZm9h27FjEIDENLC.7YbM.SmpUqPmLSU7jI80nE.kxbD4noG', 'siswa', 0, NULL, '2026-01-20 23:09:30', '2026-01-20 23:09:30'),
(143, 'ASY-SYIFA AULIA RAHMAH', '0088196451', NULL, NULL, '$2y$12$WblWUgyeKxG8nKa9nNhR3.t9TRq9h/xD4wzK2VtkBjTV0kxgHfui6', 'siswa', 0, NULL, '2026-01-20 23:09:30', '2026-01-20 23:09:30'),
(144, 'AZALEA SALAFATHIYYAH', '0082845164', NULL, NULL, '$2y$12$nXRgbQdbE1fqvrbCvmfQB.Yhl5920Wf/znmH6Un9OLm53kPRPQ/9C', 'siswa', 0, NULL, '2026-01-20 23:09:30', '2026-01-20 23:09:30'),
(145, 'FAISAL MIKA RAHIL', '0079379982', NULL, NULL, '$2y$12$imNW9jbQj3HbPrXL5B0oaeMc8Sf0w1K.Rfev3m/cNqxuCv7glbuN2', 'siswa', 0, NULL, '2026-01-20 23:09:31', '2026-01-20 23:09:31'),
(146, 'FASSYAH RADITYA WARMAN', '0067812137', NULL, NULL, '$2y$12$qnlA0/nOnE0JU0ATZHJYb.A2St2.5uuXtoevKB.GcZx2mSTUMBT7C', 'siswa', 0, NULL, '2026-01-20 23:09:31', '2026-01-20 23:09:31'),
(147, 'FATIMAH NAVA LIBNA', '0083690544', NULL, NULL, '$2y$12$/.GSk4LjFJ4HnjwN0HK4kOneDL3Fuo7aX918.G1mK1udrPma7oVeW', 'siswa', 0, NULL, '2026-01-20 23:09:31', '2026-01-20 23:09:31'),
(148, 'FATMA NURCHOLISA', '0089796228', NULL, NULL, '$2y$12$uxk.vG6zTzN/gYkppIQjROfGME.VeAGV4SV7606hw05BljNQjgAE6', 'siswa', 0, NULL, '2026-01-20 23:09:31', '2026-01-20 23:09:31'),
(149, 'FITRIYAH AISSYAH', '0081023018', NULL, NULL, '$2y$12$wzVI0denY8gwlIuGFNZsH.QA07qGejFBemI1oxzKn9uLLvpQUaQT6', 'siswa', 0, NULL, '2026-01-20 23:09:31', '2026-01-20 23:09:31'),
(150, 'FREIYA RATU ALYSA NASUTION', '0088047835', NULL, NULL, '$2y$12$MEno42pr1UcIxMjgG37Yee1rdDqYs75mOQoMZkNkt2iKjI0V6LKfm', 'siswa', 0, NULL, '2026-01-20 23:09:32', '2026-01-20 23:09:32'),
(151, 'HANIFA APRILIA', '0086383624', NULL, NULL, '$2y$12$I11agUJ.dfo9TBJ88Iy2DODiRgYfUzTDxB4NhKDy7jmmTJbDxDZde', 'siswa', 0, NULL, '2026-01-20 23:09:32', '2026-01-20 23:09:32'),
(152, 'IKHWAN NUR HIDAYAH', '0082750480', NULL, NULL, '$2y$12$vu2v4ZB17jkBAGQ3mFgAhOXn7mnjY4lqbxiZ8mz5XqRcvGDiwdYLy', 'siswa', 0, NULL, '2026-01-20 23:09:32', '2026-01-20 23:09:32'),
(153, 'INDIRA NABILA TASYA', '0086415882', NULL, NULL, '$2y$12$UHfZla/hQ2.lybeANHDOMOJd20o686B.pBs3qGBiFllSHzXte/rNS', 'siswa', 0, NULL, '2026-01-20 23:09:32', '2026-01-20 23:09:32'),
(154, 'KESYA HUMAIRRA SAFINA', '0082430553', NULL, NULL, '$2y$12$1X0I4gxgxNeThvZtluZJFuH6V1dmMPQCtpCVTF6oApYyY/kp7a37m', 'siswa', 0, NULL, '2026-01-20 23:09:32', '2026-01-20 23:09:32'),
(155, 'KEYZA AURA LIA', '0085593179', NULL, NULL, '$2y$12$bIC1ESlZE0phKymw5qnnuu0EZpexdBNILRUidonBLpMkrttRBCHge', 'siswa', 0, NULL, '2026-01-20 23:09:33', '2026-01-20 23:09:33'),
(156, 'KIRANA AUREL SALSABILA', '0083718201', NULL, NULL, '$2y$12$mCK3WGAYpytXmy4sPQC3peE6wvEpo/O0zayWVCIrWGuzG.WA6VAV2', 'siswa', 0, NULL, '2026-01-20 23:09:33', '2026-01-20 23:09:33'),
(157, 'LADY DIHAN SAFITRI', '0076372389', NULL, NULL, '$2y$12$Lte6h9qtTiFnJpQma0.CTuAJjzjPvx7NNimuolN9jo2X5ODzJbn/.', 'siswa', 0, NULL, '2026-01-20 23:09:33', '2026-01-20 23:09:33'),
(158, 'MOHAMAD HABIB N.A', '0074230045', NULL, NULL, '$2y$12$2Oagi/RsELxysBblYuUvXeFImfwAkzvD1PoOWihFJgWtpyissZZjC', 'siswa', 0, NULL, '2026-01-20 23:09:33', '2026-01-20 23:09:33'),
(159, 'MUHAMMAD FADHLAN', '0086898522', NULL, NULL, '$2y$12$wXeFcJu4oDKwadLxUVQov.PLtmu/Q3VQJCa2r0A9sSfjZwb6LUkVW', 'siswa', 0, NULL, '2026-01-20 23:09:33', '2026-01-20 23:09:33'),
(160, 'MUHIBATUN NAFIAH', '0072136166', NULL, NULL, '$2y$12$0Zr/1V3c4gEIig8Ujx37WuutBpCX8.KPqQS.NdlQzsTQBk6Zi1sD.', 'siswa', 0, NULL, '2026-01-20 23:09:34', '2026-01-20 23:09:34'),
(161, 'NASCA  ADILLIA', '0088225195', NULL, NULL, '$2y$12$XCSDNf19pvDOGIfzF2Z5KOHs8.lENL97pgkYBKVRiT5RpaFxJT7PC', 'siswa', 0, NULL, '2026-01-20 23:09:34', '2026-01-20 23:09:34'),
(162, 'NATASYA ANDYA PUTRI', '0089356446', NULL, NULL, '$2y$12$Eo75Zh5RMunk2FT8MMVyNO2aT.XdU32pIya75E68HGht1VRqCUVQy', 'siswa', 0, NULL, '2026-01-20 23:09:34', '2026-01-20 23:09:34'),
(163, 'NAYDIRA LUTFIA NISA', '0077188115', NULL, NULL, '$2y$12$86d9.yN9cJ6wNFGvUtiVN.AkQ2q0GuVwbbtM/UIxRnw1fbTgSMP/u', 'siswa', 0, NULL, '2026-01-20 23:09:34', '2026-01-20 23:09:34'),
(164, 'RAESA FEBRIANI', '0086556799', NULL, NULL, '$2y$12$gkf3/CHL01PGCOFqBlOHxuUdhQKq4jLWrTB9jLeELx8822wsQqFH.', 'siswa', 0, NULL, '2026-01-20 23:09:34', '2026-01-20 23:09:34'),
(165, 'RAISYAH DA OCTAFIA', '0074557541', NULL, NULL, '$2y$12$0ZgqDrtVv1lyijsEFzZlu.Cp8pWbHL2uah2s80prL.2i4riiVXTPa', 'siswa', 0, NULL, '2026-01-20 23:09:35', '2026-01-20 23:09:35'),
(166, 'RESTI WIDYANATA BORU SIHOTANG', '0075650813', NULL, NULL, '$2y$12$rZog3KBzWBQox5OQuk9jH.BuMaz5zRMEI3t1qHyPGrVakkiMuHcTK', 'siswa', 0, NULL, '2026-01-20 23:09:35', '2026-01-20 23:09:35'),
(167, 'SEHRIL PUTRIANA', '0082214834', NULL, NULL, '$2y$12$rtjp/o059JV/B.3V5brLkeGF5x/6LfxQ94koAkfpq6uBf.fulCBHS', 'siswa', 0, NULL, '2026-01-20 23:09:35', '2026-01-20 23:09:35'),
(168, 'SITI KAILA PUTRI', '0073249738', NULL, NULL, '$2y$12$DPSc/052o1S.zIAe2/z57uM3NC.KymwPvToMOh2/C.2Ox1yU6qEk.', 'siswa', 0, NULL, '2026-01-20 23:09:35', '2026-01-20 23:09:35'),
(169, 'SYAKILLA WULANDARI', '0082572701', NULL, NULL, '$2y$12$GzOJB8ZjvNnn1jztJplJWu/qFHfA8kjG9JUxURc22elIt6KcQJ2Aa', 'siswa', 0, NULL, '2026-01-20 23:09:35', '2026-01-20 23:09:35'),
(170, 'WULAN AJENGSARI', '0079598941', NULL, NULL, '$2y$12$Ol7qoE6I/1ET2KWGZSbYS.tOu4lU8jIPM0R3uysSwFnULDd5eK7ZK', 'siswa', 0, NULL, '2026-01-20 23:09:36', '2026-01-20 23:09:36'),
(171, 'ZAMZAMI HERIADI', '0089876209', NULL, NULL, '$2y$12$IYxvJU/4eDmVmixv8zhHburWSJIN8BCKKe6WBvlEWdmPNr4LsR7H6', 'siswa', 0, NULL, '2026-01-20 23:09:36', '2026-01-20 23:09:36'),
(172, 'AHMAD ERLANGGA', '0082614974', NULL, NULL, '$2y$12$eC1aCC5TSNQjoHJbwicD3e.FpnXpzoO1B4QT.ccFfM2QtrGNmuo6q', 'siswa', 0, NULL, '2026-01-20 23:09:36', '2026-01-20 23:09:36'),
(173, 'AHMAD FAUZI', '0085750754', NULL, NULL, '$2y$12$7wzoHLFxS1ee0EhPaTc./uOrB58F2txIw9JpyIvT2VxEcRGevMAJ6', 'siswa', 0, NULL, '2026-01-20 23:09:36', '2026-01-20 23:09:36'),
(174, 'ALTAF ABDEL ALCHALIKA', '0079533219', NULL, NULL, '$2y$12$yW.MIRiJLVh2xWX4yApEauCqSyl0ko7qMYy/yxSO7T71Sy1UDx2Pi', 'siswa', 0, NULL, '2026-01-20 23:09:36', '2026-01-20 23:09:36'),
(175, 'ANDREYANSAH', '0075140949', NULL, NULL, '$2y$12$AjEREOtMBIZO5opRe4aHtuRwH8rkEgJ9yrL1/Nqfc/BMAUmrExv6e', 'siswa', 0, NULL, '2026-01-20 23:09:36', '2026-01-20 23:09:36'),
(176, 'ANGGA RAMADAN', '0068593665', NULL, NULL, '$2y$12$n98.IH0iGRiAc7vahfgjtuJlT67KgDprVz.U1eX1tREFUX0gFrkou', 'siswa', 0, NULL, '2026-01-20 23:09:37', '2026-01-20 23:09:37'),
(177, 'BASTIAN TSEZKA KIARA RAMLI', '0079893520', NULL, NULL, '$2y$12$ZzGtWwiUG6D//TQ7b.lCbuXT/./59Se4ZD74LBQwKvSmaXzGGG5ju', 'siswa', 0, NULL, '2026-01-20 23:09:37', '2026-01-20 23:09:37'),
(178, 'BRIAN NAUFAL ZAKWAN', '0079394742', NULL, NULL, '$2y$12$ltVULXTKRRFhGAIW65aDBOnXhzQSq51P0J6QvPrigB4Blt0fOGMBK', 'siswa', 0, NULL, '2026-01-20 23:09:37', '2026-01-20 23:09:37'),
(179, 'DEDE HARUNSYAH AULIA', '0073435066', NULL, NULL, '$2y$12$v5.EhvYoqc7q4V7SHD7P.ebWXzY1WZVVdVtGwhZSxbau6IxAE7szy', 'siswa', 0, NULL, '2026-01-20 23:09:37', '2026-01-20 23:09:37'),
(180, 'DEDY RIZKY', '0064534455', NULL, NULL, '$2y$12$BnU/t6.QORi93Ye5emPPduejbIOdRdULpIlHU5LrDVwFIK1Zi28I6', 'siswa', 0, NULL, '2026-01-20 23:09:37', '2026-01-20 23:09:37'),
(181, 'DIMAS ANDRIAN', '0087766084', NULL, NULL, '$2y$12$cky/DhcPI94sN2kJjBonLOTJHg9qkNtbYv0OEIgb1e2UY1ulvRAqm', 'siswa', 0, NULL, '2026-01-20 23:09:38', '2026-01-20 23:09:38'),
(182, 'FERI ANDRI TUMBU', '0087311570', NULL, NULL, '$2y$12$Yaou3mxAB98Gg30Qoj7eruYCx05bhKpytOT6FZnGM6/sOd/DAml5W', 'siswa', 0, NULL, '2026-01-20 23:09:38', '2026-01-20 23:09:38'),
(183, 'IQBAL DWI PRAYITNO', '0084900188', NULL, NULL, '$2y$12$2oAYe4HkBg3aMsMpy/OPZOAuiUJbjeaZFVVwSUkJGScdAgoBmQirO', 'siswa', 0, NULL, '2026-01-20 23:09:38', '2026-01-20 23:09:38'),
(184, 'JUSTIN IMANUEL SIJABAT', '0087936934', NULL, NULL, '$2y$12$1Y6rV2pfRj1VzQbELtgOIeRrUv5juT4gC4SaiUnM.YLEdBfrkZOXO', 'siswa', 0, NULL, '2026-01-20 23:09:38', '2026-01-20 23:09:38'),
(185, 'M. RAFI ADITYA', '0069802906', NULL, NULL, '$2y$12$L.E7N4.0U9Srx/oZRbcwc.OXJ8OAanjIyVPiHxMnmuzAuIZB/XwL6', 'siswa', 0, NULL, '2026-01-20 23:09:38', '2026-01-20 23:09:38'),
(186, 'MAFTUH AZIZ', '0085362976', NULL, NULL, '$2y$12$UQNhgnDszYiWZdC1gbl2c.1QmLPSI.QzZRGaT0S8M3UYpFA2A.kW6', 'siswa', 0, NULL, '2026-01-20 23:09:39', '2026-01-20 23:09:39'),
(187, 'MUHAMAD FAJAR FADILAH', '3082152679', NULL, NULL, '$2y$12$6NYINWL9uxoeLMKy/sIOzOUcHLHagVutG9jSfebRkXBO9i6EjBkUi', 'siswa', 0, NULL, '2026-01-20 23:09:39', '2026-01-20 23:09:39'),
(188, 'MUHAMMAD AKBAR HERMAWAN', '0081596413', NULL, NULL, '$2y$12$FbBS.oCf.kPHy38yeoeq3.NphpUHJFHShANCqVghJgdJl/sSSWxoO', 'siswa', 0, NULL, '2026-01-20 23:09:39', '2026-01-20 23:09:39'),
(189, 'RADITYA RIZKI SAPUTRA', '0086849616', NULL, NULL, '$2y$12$HD9UfDgom0adMTZh65DgD.uGylxwXAOjGumReuNpsa4MwKjr0ehAW', 'siswa', 0, NULL, '2026-01-20 23:09:39', '2026-01-20 23:09:39'),
(190, 'RAFFA ARSYA ALBANI', '0084889839', NULL, NULL, '$2y$12$rTf/1Nm.eUDEb272NRRlfujOTsGCzu4uzf5WcHbWu6yZJAX85ZCF.', 'siswa', 0, NULL, '2026-01-20 23:09:39', '2026-01-20 23:09:39'),
(191, 'RAFI SAIFULLOH', '0085659944', NULL, NULL, '$2y$12$jgxpQDkoDwvSWqVQww9V/urwPmQorgBHfnPKmtsmQEwE8v4ASzD5S', 'siswa', 0, NULL, '2026-01-20 23:09:40', '2026-01-20 23:09:40'),
(192, 'RAFIF LINGGAPRADA WINDANTO', '0088121080', NULL, NULL, '$2y$12$cQIn.3.T0m1cn.aEIpuJ2uTCqhNoUcMIDDxeYAw.CpsfsOYecT6Bq', 'siswa', 0, NULL, '2026-01-20 23:09:40', '2026-01-20 23:09:40'),
(193, 'RAFLI RIZKY RAMADHAN', '0075463487', NULL, NULL, '$2y$12$GcdN1.s43ZXG72KZkN3i.u0YWFJGZi7/9tCCZqLY0KjpDvQO7VQRK', 'siswa', 0, NULL, '2026-01-20 23:09:40', '2026-01-20 23:09:40'),
(194, 'RAIHAN', '0082974912', NULL, NULL, '$2y$12$HxVM826VJ/YYxa8BHKIqx.iEdUhaGDkmPJywj8pvZPUML90vPCElW', 'siswa', 0, NULL, '2026-01-20 23:09:40', '2026-01-20 23:09:40'),
(195, 'RAKA ALVAZRI', '0087015851', NULL, NULL, '$2y$12$QbuD7xBQIq3y41IL5IVgVOl86pgDeTzfC2HBiM1aQt78FInV6xvS.', 'siswa', 0, NULL, '2026-01-20 23:09:40', '2026-01-20 23:09:40'),
(196, 'RAMA APRI DIANSYAH', '0084818970', NULL, NULL, '$2y$12$jmcs7mXSxrKolEOAVKCcmeAFAd4yQhDD/GCM1rQKhFBTILcZ2iQ/W', 'siswa', 0, NULL, '2026-01-20 23:09:41', '2026-01-20 23:09:41'),
(197, 'RASENDRIO DANU WIDODO', '0082011615', NULL, NULL, '$2y$12$gTCCEeg8O/ZsUg//XfnYheGjkRUIfLCnwlF7vhVX7Ovt8awCN.HSa', 'siswa', 0, NULL, '2026-01-20 23:09:41', '2026-01-20 23:09:41'),
(198, 'REPAN SAPUTRA', '0084491054', NULL, NULL, '$2y$12$OFP3OXIcnchnBEJ7yuPovuuQXzSCETw6YXjmeboyn3Z7Xwb37M58S', 'siswa', 0, NULL, '2026-01-20 23:09:41', '2026-01-20 23:09:41'),
(199, 'REZA SAPUTRA', '0076275540', NULL, NULL, '$2y$12$UjPPtWEOoKIrJ39gOQDUB.MaGk.OmToNhmH16tAtamRMPPesao3Du', 'siswa', 0, NULL, '2026-01-20 23:09:41', '2026-01-20 23:09:41'),
(200, 'REZKY ABI SAPUTRA', '0084973149', NULL, NULL, '$2y$12$36zoub.Tp6yRAtlDeOheye/SrHjmqgnRliiLdGSOJ.0eOIACsuTbS', 'siswa', 0, NULL, '2026-01-20 23:09:41', '2026-01-20 23:09:41'),
(201, 'RIANTO', '0063507513', NULL, NULL, '$2y$12$LrM8.ELW5l7FitEOzfz4RONx8V6ZrUVG/JrFoRyud6.lDyNDRZNZ2', 'siswa', 0, NULL, '2026-01-20 23:09:42', '2026-01-20 23:09:42'),
(202, 'WILDAN FIRDAUS', '0077674682', NULL, NULL, '$2y$12$fgajx2HIbN.4X2jkQB3Km.0gNQuMlhY4niJoTuhcnHNHGNtTR1K1m', 'siswa', 0, NULL, '2026-01-20 23:09:42', '2026-01-20 23:09:42'),
(203, 'YUSUF RIZKI RAMADHAN', '3088063997', NULL, NULL, '$2y$12$e1X4ZLR/Toqnqd7pmH52SuhrQsUh8R89tzbiV94DVZ8GzpnifjnAK', 'siswa', 0, NULL, '2026-01-20 23:09:42', '2026-01-20 23:09:42'),
(204, 'ABY RAHMAN AFFANDY', '0074715117', NULL, NULL, '$2y$12$2nj/nx4lGY3dsnH5T/ro/eheU7Tx897I3VyNDPaFh0niZ5K3xm5Z.', 'siswa', 0, NULL, '2026-01-20 23:09:42', '2026-01-20 23:09:42'),
(205, 'ADE FAUZI PADILAH', '0082750443', NULL, NULL, '$2y$12$.oDDOI8rX0GgHJytlRt7f.8Viv.TEj3oJXx5szW5/ymSH2uBgmtGO', 'siswa', 0, NULL, '2026-01-20 23:09:42', '2026-01-20 23:09:42'),
(206, 'ADNANDHIA MIFTAH FAUZAN', '0089403322', NULL, NULL, '$2y$12$ZRkVM8AUy8p4oKt0kXSeq.LvSpMpRMkPhyxjAxWOxP3FeBobbuS86', 'siswa', 0, NULL, '2026-01-20 23:09:42', '2026-01-20 23:09:42'),
(207, 'ARSAL QADRI MAHDYKA RIFQI TANJUNG', '0075837169', NULL, NULL, '$2y$12$5PRSYBUSbnx1QoP7o4zOtOhb8oZMDgyb4zU5LuHI2pElOUw3rebSO', 'siswa', 0, NULL, '2026-01-20 23:09:43', '2026-01-20 23:09:43'),
(208, 'BANAR WICAKSONO', '0078723230', NULL, NULL, '$2y$12$Li8UBTkx.P3O5hlWnI4HLu5U9BZIWycW7sCVw2Ggngjj2ZT6L/DNi', 'siswa', 0, NULL, '2026-01-20 23:09:43', '2026-01-20 23:09:43'),
(209, 'CARLOS ALEXIO SOFFANDI', '0083105434', NULL, NULL, '$2y$12$4yHPlWExPyqRmXldPbiC4..jiJOZkn0rR0JZhfnzV9XyA40XCzpPO', 'siswa', 0, NULL, '2026-01-20 23:09:43', '2026-01-20 23:09:43'),
(210, 'DAFFA ALIFIAN', '0088657943', NULL, NULL, '$2y$12$36MP/GXRnoGTipf/17gX3.VR9LGDCxwT.C1L5WR6d33pxI.PmK42O', 'siswa', 0, NULL, '2026-01-20 23:09:43', '2026-01-20 23:09:43'),
(211, 'DELA SYAIRAH ZAHRA', '0079944276', NULL, NULL, '$2y$12$hgACyBTpd03QgFvCTHDa0uTLkQ/LMv27Aj6PL9TR28rcBHSnjgpSi', 'siswa', 0, NULL, '2026-01-20 23:09:43', '2026-01-20 23:09:43'),
(212, 'DWI AKMAL MUDZAKIR', '0078306254', NULL, NULL, '$2y$12$8sjyd7ntfreYZJ2b2RI1CupaF5TUk2Hnqdw977yUDM3xvYNA.JjsO', 'siswa', 0, NULL, '2026-01-20 23:09:44', '2026-01-20 23:09:44'),
(213, 'EDZAR GHIFARI OKTOVA', '0075467351', NULL, NULL, '$2y$12$A5XtwbkodVOPnitlLEx2GuX9rmAJ000hmW0NxahCYpaA6iyuylJsq', 'siswa', 0, NULL, '2026-01-20 23:09:44', '2026-01-20 23:09:44'),
(214, 'ENO RIZKY BASTIAN', '0086078936', NULL, NULL, '$2y$12$26PPUhfkcx2dVgc5S.Ak/OIABTwVFiurCwuc2mL7gkxFZd.MYhGDu', 'siswa', 0, NULL, '2026-01-20 23:09:44', '2026-01-20 23:09:44'),
(215, 'FAJAR RAMADHAN', '0086668064', NULL, NULL, '$2y$12$AFAhK6WH4/C8ipzWNSx/h.OnYjcksDDyQpzyHm/etEC/TZhuIvTtK', 'siswa', 0, NULL, '2026-01-20 23:09:44', '2026-01-20 23:09:44'),
(216, 'FAREL DAVA', '0083289157', NULL, NULL, '$2y$12$B2pJFHguQt2A9xOgHMXr3OZ0/quW67HvTJmvSbCt.OIo8bWK/Ub3i', 'siswa', 0, NULL, '2026-01-20 23:09:44', '2026-01-20 23:09:44'),
(217, 'FARIH ZIDANE IBRAHIM', '0077015406', NULL, NULL, '$2y$12$/FzrZlV.CYK/nbCEJBY6zOq6qwqUBctU90UodBznYgGdHJOXYhAKa', 'siswa', 0, NULL, '2026-01-20 23:09:45', '2026-01-20 23:09:45'),
(218, 'HABIB ALIF PRATAMA', '0083364134', NULL, NULL, '$2y$12$eLM8TKhN17tu7EbCLfVng.lVYkqBRnsuTLkYcv71LbP1F.E6WuTDO', 'siswa', 0, NULL, '2026-01-20 23:09:45', '2026-01-20 23:09:45'),
(219, 'MADYA UTOMO', '3089212443', NULL, NULL, '$2y$12$8K.wofHIcZPkZhtu8jTckOgaZsaPorTzO/kKWOeS5BhrurUn6jEx6', 'siswa', 0, NULL, '2026-01-20 23:09:45', '2026-01-20 23:09:45'),
(220, 'MUHAMAD ZAKY', '0077474509', NULL, NULL, '$2y$12$JQvThQ8wqycyfXhM1FN5t.ahpsG0c7DjxvOl7YrMf1Ogi0kbdkGZC', 'siswa', 0, NULL, '2026-01-20 23:09:45', '2026-01-20 23:09:45'),
(221, 'MUHAMMAD ARDITIANTO', '0089607658', NULL, NULL, '$2y$12$8nuWsKa/r1gILE0XL5B0l.Us8uqr2yxXTn/Qw9T/pKRjm.uV/HX6S', 'siswa', 0, NULL, '2026-01-20 23:09:45', '2026-01-20 23:09:45'),
(222, 'MUHAMMAD FAZLI AL FAJAR', '0087366174', NULL, NULL, '$2y$12$oJzo5mxoVMSsYYySX2yaLeCJb8ee9TpwozUw2wDDHDtTbRTQTrp4e', 'siswa', 0, NULL, '2026-01-20 23:09:46', '2026-01-20 23:09:46'),
(223, 'M. NUR FASYA AL RIZKI', '0078787805', NULL, NULL, '$2y$12$IHEZDBkUHEyMOCDPf3kff.b6jJM.HPFZod8i.t8fR45fwLxA7d9xa', 'siswa', 0, NULL, '2026-01-20 23:09:46', '2026-01-20 23:09:46'),
(224, 'MUHAMMAD RIZQY FAUDZAN', '0074261641', NULL, NULL, '$2y$12$Z/66LrDiDt8ZMr/AY7VRtuyNn5XT6lh8rSlo/TSC1q6i45Ie9CDri', 'siswa', 0, NULL, '2026-01-20 23:09:46', '2026-01-20 23:09:46'),
(225, 'MUHAMMAD ZAENI FIKRI', '0071664053', NULL, NULL, '$2y$12$2sWC15LU0GQ9gf6KCp20YOmm1J6FF./TqwoKOul7/7FS5SaRHf81q', 'siswa', 0, NULL, '2026-01-20 23:09:46', '2026-01-20 23:09:46'),
(226, 'MUHAMMAD ZAHID DZAKWAN', '0071926657', NULL, NULL, '$2y$12$B08nXLrkk2qX1KrLz.6rte4I2/s3DJNmVelDc8mnN2ApSNhMua2iy', 'siswa', 0, NULL, '2026-01-20 23:09:46', '2026-01-20 23:09:46'),
(227, 'NASYWA SALMA RAHIMA ATMOJO', '0086323722', NULL, NULL, '$2y$12$w0RY16Y3NvcDyupDe.JpU.jt.DqUlqBlsiEB6yd/v/EE1/Ah.HbXS', 'siswa', 0, NULL, '2026-01-20 23:09:47', '2026-01-20 23:09:47'),
(228, 'PAHRI', '0083667035', NULL, NULL, '$2y$12$azDNv8LhXHykJyj5nT/cHOlLXMS12CzxI1j/Y/e4M30WBep88E8kO', 'siswa', 0, NULL, '2026-01-20 23:09:47', '2026-01-20 23:09:47'),
(229, 'RAHMAT DWI ALFIAN', '0082065184', NULL, NULL, '$2y$12$jQ0mKi5VJGUaZdK.cyDsfuU84uiEaTOZxFgCh.9W3dTxYj1DcAmFO', 'siswa', 0, NULL, '2026-01-20 23:09:47', '2026-01-20 23:09:47'),
(230, 'RAJA IBRAHIM ALI', '0084600299', NULL, NULL, '$2y$12$i0C.DthIBcWJ9aZc1ULjl.0sHoDXgl0QDTKvjPQp5TtrNlv4dLSTi', 'siswa', 0, NULL, '2026-01-20 23:09:47', '2026-01-20 23:09:47'),
(231, 'RAMDHANI DWI SEPTIAN', '0075310084', NULL, NULL, '$2y$12$JkEPVuKgohqpkDAm10g6COWEsNiw7JaBlrM2By/cpZWygqadLV/ri', 'siswa', 0, NULL, '2026-01-20 23:09:47', '2026-01-20 23:09:47'),
(232, 'RANDY RENO HIDAYAT', '0077560437', NULL, NULL, '$2y$12$.xgLDN0/XnMXrNqyJQrQ.uJhVJrbkb9dhq3tOXiIyeP2DZuMm.cMi', 'siswa', 0, NULL, '2026-01-20 23:09:48', '2026-01-20 23:09:48'),
(233, 'TORKIS JUNIOR HSB', '0089966624', NULL, NULL, '$2y$12$77xk.onc8Ako.I3MwH8Vaemslt6VoBSw27VmUD7H2t1lQAHmug8ha', 'siswa', 0, NULL, '2026-01-20 23:09:48', '2026-01-20 23:09:48'),
(234, 'VIKY ADITYA FIRMANSYAH', '0084324546', NULL, NULL, '$2y$12$sTziJjjKsGWENQr9AO7QROvBm8akVVKi35ZOM6617NPB36oT9sHW.', 'siswa', 0, NULL, '2026-01-20 23:09:48', '2026-01-20 23:09:48'),
(235, 'AFIFAH KHOIRUNNISA', '0081368291', NULL, NULL, '$2y$12$.eD5hK6vNBZeEc3MR7t0fOFsjsTvT5Ss2K3Db4yhipCS08vWYwy0W', 'siswa', 0, NULL, '2026-01-20 23:09:48', '2026-01-20 23:09:48'),
(236, 'AFFAN ALIFIAN ULUL AZMI', '0087684763', NULL, NULL, '$2y$12$bPN8JBxRDLxwx/ljLaK4SOwyqG67bBFW3aKp2UPhyALMTyhIUyFFG', 'siswa', 0, NULL, '2026-01-20 23:09:48', '2026-01-20 23:09:48'),
(237, 'AKMAL NAZIMI FHADIL', '0083555375', NULL, NULL, '$2y$12$qdVgVTMCPNbzMBK.sGK1wO7YP1lbjQLR0TTrWslp9TcCg4G8Jb6oq', 'siswa', 0, NULL, '2026-01-20 23:09:49', '2026-01-20 23:09:49'),
(238, 'ALIKA JULIANA MARVELL', '0089360426', NULL, NULL, '$2y$12$D5sc7H95VhA03xAqX2Q4zunS87hQgAD4fjRgmqYbwh1y2NiOSjkBm', 'siswa', 0, NULL, '2026-01-20 23:09:49', '2026-01-20 23:09:49'),
(239, 'ALPIN SAPUTRA', '0081062131', NULL, NULL, '$2y$12$AhYkR3t48/mYbwqiEqEvkeCXUv2IMauvbxKw1LoYv4i1sl7NqIuL6', 'siswa', 0, NULL, '2026-01-20 23:09:49', '2026-01-20 23:09:49'),
(240, 'ASWANDI', '0085267283', NULL, NULL, '$2y$12$TowwOdFePTnL9H.0yyt3kuFth4WYWo6oAYUvDXWhrou15e3grqUeS', 'siswa', 0, NULL, '2026-01-20 23:09:49', '2026-01-20 23:09:49'),
(241, 'AYU PUSPITA SARI', '0088571399', NULL, NULL, '$2y$12$LMXTD/y4AJPeBT5LyCpVouSDvr3s4mLUq9KZFKVutXtipoEB4H5GW', 'siswa', 0, NULL, '2026-01-20 23:09:49', '2026-01-20 23:09:49'),
(242, 'AZRIEL ALFAREL', '0062195054', NULL, NULL, '$2y$12$8rly5AGqJrFW0L1xBwkVPOOudF7q3JE7iWxlzdSTJFhCPcxjEdnJS', 'siswa', 0, NULL, '2026-01-20 23:09:49', '2026-01-20 23:09:49'),
(243, 'BUNGA MEIVA RIANTI', '0077168062', NULL, NULL, '$2y$12$FhwfuODXnd3fLCYkAAwf9uJjGXHLYI335x8Kg6ebdIMfBiXMwPQka', 'siswa', 0, NULL, '2026-01-20 23:09:50', '2026-01-20 23:09:50'),
(244, 'CHANTIKA NABILLA PUTRI', '0083816975', NULL, NULL, '$2y$12$QJ8qJ4TK5Axq/GVeu3SxSuetu0rpLanDzDGky.7ob5uK1ExEEDw.u', 'siswa', 0, NULL, '2026-01-20 23:09:50', '2026-01-20 23:09:50'),
(245, 'DAMAR PUTRA ANUGRAH', '0083736662', NULL, NULL, '$2y$12$Fxk3pqzC8PsL0EWwLrtAme.68GtfKBxBjfg3.cGo26XMgnkRjB40u', 'siswa', 0, NULL, '2026-01-20 23:09:50', '2026-01-20 23:09:50'),
(246, 'DZAKY FAIZ RAMADHAN', '0089261989', NULL, NULL, '$2y$12$2I6/ijkdSo.rlE/ZDiCF8Oy31z.cv6DGlmxvBh2/Utd2.i2ogW7XK', 'siswa', 0, NULL, '2026-01-20 23:09:50', '2026-01-20 23:09:50'),
(247, 'FAHRI MUHAMAD', '0082910247', NULL, NULL, '$2y$12$yYGF24IdHBPbVkz2jQXk6eMM1dTduqEYfrkPhJ.cqdQirUCb7meCe', 'siswa', 0, NULL, '2026-01-20 23:09:50', '2026-01-20 23:09:50'),
(248, 'FAJAR LUTHFIANSYAH', '0088930457', NULL, NULL, '$2y$12$1.DhWlqIPm8LDQkjn2E3vuEPDDQU7p0YpV52FD2rw67yz6yNLBtyO', 'siswa', 0, NULL, '2026-01-20 23:09:51', '2026-01-20 23:09:51'),
(249, 'GHATFAN TASTAFTIYAN NOUVAL', '0089172827', NULL, NULL, '$2y$12$1sNZx00WS.4xYVbzOeDVYeAKvX8KZWSHDn1shmGVB1HU2WyvsAgPS', 'siswa', 0, NULL, '2026-01-20 23:09:51', '2026-01-20 23:09:51'),
(250, 'GIAN RAMADHAN', '0076184432', NULL, NULL, '$2y$12$uE8qla0rEnqtKlK/5O2iT.11huEIlhvf.PBgWdBW2VAkpKfWnFYJ2', 'siswa', 0, NULL, '2026-01-20 23:09:51', '2026-01-20 23:09:51'),
(251, 'HAFA IBNU BANIYAN', '0071550166', NULL, NULL, '$2y$12$LIl9mjCkdalCVzENW1geOu/NcKxIYvfo7ukild8UMfzgNvvUChdd.', 'siswa', 0, NULL, '2026-01-20 23:09:51', '2026-01-20 23:09:51'),
(252, 'HANA NURSYAHLA', '0085724653', NULL, NULL, '$2y$12$UNEgIgAurv59XvaWuCjxSeGkIxHehUtJnaYbv5QuSd8i.IcY0Ow3C', 'siswa', 0, NULL, '2026-01-20 23:09:51', '2026-01-20 23:09:51'),
(253, 'HERMANSYAH RANGKUTI', '0078202953', NULL, NULL, '$2y$12$hABoOFOQ78x3J0k0ZvW3Be007pAXT8F9FtTTAu/CgsnbpXiM3Dl5S', 'siswa', 0, NULL, '2026-01-20 23:09:52', '2026-01-20 23:09:52'),
(254, 'MUHAMAD FAKHRI SYABIB', '0083570757', NULL, NULL, '$2y$12$HS/hWkCAvCA93fjC1oXV8ebcU9VAVoJ7YfUmy.o5d3frUUZ3cuAaW', 'siswa', 0, NULL, '2026-01-20 23:09:52', '2026-01-20 23:09:52'),
(255, 'MUHAMMAD ABIZAR', '0073591709', NULL, NULL, '$2y$12$cmwHzFtn2ffNtYldzViQ8.Y4.2aQSBAET6x0mgRO0DGSULhccjI.a', 'siswa', 0, NULL, '2026-01-20 23:09:52', '2026-01-20 23:09:52'),
(256, 'MUHAMMAD FAISAL', '3060319539', NULL, NULL, '$2y$12$YYc10TOasJVG9/bXP7okFu9AA5e/QTku5reoE//TbJqUcLTHCKVDu', 'siswa', 0, NULL, '2026-01-20 23:09:52', '2026-01-20 23:09:52'),
(257, 'MUHAMMAD RAFI FIRJA TULLAH', '0077487411', NULL, NULL, '$2y$12$p9v9CJBfH7pLlNiWZLUWy.55XHZLSX6AH7LzLm6zReGVfbSl6WGFe', 'siswa', 0, NULL, '2026-01-20 23:09:52', '2026-01-20 23:09:52'),
(258, 'NADIA SAFWAH', '0087556927', NULL, NULL, '$2y$12$fq4TWkwRhcbtjbi38izzGujquj03rZcQ88B/De2Yu2LbDd0pldDkC', 'siswa', 0, NULL, '2026-01-20 23:09:53', '2026-01-20 23:09:53'),
(259, 'OPICK SYAHPUTRA', '0079543782', NULL, NULL, '$2y$12$IosPf703.9mC3o3LM2ANWewtapVhbVKWcgV/SRTueIxhWanrFdZIa', 'siswa', 0, NULL, '2026-01-20 23:09:53', '2026-01-20 23:09:53'),
(260, 'PANDJI SHAUKANI', '0074597587', NULL, NULL, '$2y$12$oP7WUAsXqM9dWlmt98RI.OQgHoytw7yX59iEljeMXSXe.adglhFKe', 'siswa', 0, NULL, '2026-01-20 23:09:53', '2026-01-20 23:09:53'),
(261, 'RAIHAN RAMADHAN ABDUL MALIK', '0077864778', NULL, NULL, '$2y$12$fNSc.k8pvqJGsX2gdz6vKedTqAOGmP3AX.EeLZrB2GZpFeWs.qBwu', 'siswa', 0, NULL, '2026-01-20 23:09:53', '2026-01-20 23:09:53'),
(262, 'SAHRUL NARUDIN', '0077703480', NULL, NULL, '$2y$12$RwA3vegXS6r2KjpMr8PWw.f8LStrfp19qmqc9mZNKWuCtfLFr3XUC', 'siswa', 0, NULL, '2026-01-20 23:09:53', '2026-01-20 23:09:53'),
(263, 'SUGIH RAHAYU', '0077402874', NULL, NULL, '$2y$12$AEnecF/FPszApcTIBSNiCe4pTCsAFTnfhl9.cx6XM7kcAnFndZTB2', 'siswa', 0, NULL, '2026-01-20 23:09:54', '2026-01-20 23:09:54'),
(264, 'TEGAR TRI WICAKSONO', '0083826485', NULL, NULL, '$2y$12$Ack0fko5eh5dMxTytne6quk6hyFzvIaZpTLnjNPztitVzr83H6bxK', 'siswa', 0, NULL, '2026-01-20 23:09:54', '2026-01-20 23:09:54'),
(265, 'MUHAMMAD FADHILAH SANJAYA', '0081945694', NULL, NULL, '$2y$12$Bq/YfSa9Z0uQ54KPy/E.JOCxW2a8T705p26RItbrScWi62pjv3uA2', 'siswa', 0, NULL, '2026-01-20 23:09:54', '2026-01-20 23:09:54'),
(266, 'ALFIN RIZQI RAMDHANI', '0079174825', NULL, NULL, '$2y$12$G1YchW6KV08jOFK4QOEKGu5Cazf4cbFgKiw5YV5za/Ev8bYvIQZM6', 'siswa', 0, NULL, '2026-01-20 23:09:54', '2026-01-20 23:09:54'),
(267, 'ADITYA WAHYU NURCAHYO', '0088643862', NULL, NULL, '$2y$12$o4wKHk3T127xhBsjex3cI.WDvG3l76TkR4aaYYj19w8RXDfS5uneG', 'siswa', 0, NULL, '2026-01-20 23:09:54', '2026-01-20 23:09:54'),
(268, 'ALQIAN RIZKI SAPUTRA', '3074013846', NULL, NULL, '$2y$12$yYZeBje7cPAsQ/L2GK26NemblvfFsD48BIwdGK1uNzSToEv2rNc9m', 'siswa', 0, NULL, '2026-01-20 23:09:55', '2026-01-20 23:09:55'),
(269, 'ALVIN', '0082298311', NULL, NULL, '$2y$12$6TlryvA22FNFEYdoVjL5J.tTSkVyPqDbFoxWwj4iBxmTTo5iWlRj2', 'siswa', 0, NULL, '2026-01-20 23:09:55', '2026-01-20 23:09:55'),
(270, 'ANISA FITRIANI AHMAD', '0088346386', NULL, NULL, '$2y$12$lkkBLVHWb40GGVhOi.Sl0.X3U13DsER.4iGI6Dn9kypEB43g48n4i', 'siswa', 0, NULL, '2026-01-20 23:09:55', '2026-01-20 23:09:55'),
(271, 'BAGAS AJIMURTI', '0077341221', NULL, NULL, '$2y$12$kbiNSiQNLKG.ExNFnMdc0eTH383EEYKgwAfFZzdKyCBHQ237QIaTe', 'siswa', 0, NULL, '2026-01-20 23:09:55', '2026-01-20 23:09:55'),
(272, 'CINTA LAURA', '0071923895', NULL, NULL, '$2y$12$uuRHSWITHhSvu/C.z3WeEeQ2yq3zrUFVu15/MF4cQ/KEiO/.2grXC', 'siswa', 0, NULL, '2026-01-20 23:09:55', '2026-01-20 23:09:55'),
(273, 'DANESH FAWWAZ SAFAAT', '0086210057', NULL, NULL, '$2y$12$sjaI0TyyGRUUwevLlo9vWuZx9gnVD2vjT0Jftxxh0udUEsfu9XF1q', 'siswa', 0, NULL, '2026-01-20 23:09:55', '2026-01-20 23:09:55'),
(274, 'DEWI CAHAYANINGRAT', '0084009174', NULL, NULL, '$2y$12$83FchF8hDb3CN2KprkpDAezUWoXKVRL0aoMQM0GJh5JxmNqMe3j6W', 'siswa', 0, NULL, '2026-01-20 23:09:56', '2026-01-20 23:09:56'),
(275, 'DHIMAS ALVARIZY', '0089543333', NULL, NULL, '$2y$12$ma4yuNrAfEhLPYurX/0SHeIDg7SN1X9FgEkKyVq7/y.1eDEx601pG', 'siswa', 0, NULL, '2026-01-20 23:09:56', '2026-01-20 23:09:56'),
(276, 'DIKI DERMAWAN', '0071588912', NULL, NULL, '$2y$12$c1tgyCvygV6xN7j/3jVRpumxgro86/jHZ8M4oeW0UXr0.riQD7Ldi', 'siswa', 0, NULL, '2026-01-20 23:09:56', '2026-01-20 23:09:56');
INSERT INTO `users` (`id`, `name`, `nis`, `email`, `email_verified_at`, `password`, `role`, `has_voted`, `remember_token`, `created_at`, `updated_at`) VALUES
(277, 'DINI AYU LESTARI', '0078259977', NULL, NULL, '$2y$12$RDXbOAS.zjy7ol5B8GKthe.kdZ72BB/MDHkTmzRIV3nmq.f.lhtrO', 'siswa', 0, NULL, '2026-01-20 23:09:56', '2026-01-20 23:09:56'),
(278, 'EGA JUMAE', '0081830149', NULL, NULL, '$2y$12$VrYkeCWDam4dApk0jb5PD.OsbmVP6FPBV7xt4vg4Sw9ulSFuubHJC', 'siswa', 0, NULL, '2026-01-20 23:09:56', '2026-01-20 23:09:56'),
(279, 'FAHRI PUTRA ARRAZZAQ', '0088961503', NULL, NULL, '$2y$12$Fp49KgTjiKXdss81kr3CduIj8xERSRGsD9QHSdc9igeRI5vwiB1Da', 'siswa', 0, NULL, '2026-01-20 23:09:57', '2026-01-20 23:09:57'),
(280, 'FEBRIAN MOHAWALUDIN PASARIBU', '0084871357', NULL, NULL, '$2y$12$l4JWmG3UUzAhdsNz4ry0JOJGdqbQGcA9wMo6wjVHmDF2HmTSF9W16', 'siswa', 0, NULL, '2026-01-20 23:09:57', '2026-01-20 23:09:57'),
(281, 'IBRAHIM HIDAYATTULLAH', '0072496768', NULL, NULL, '$2y$12$0NpeikKrjvsnTDF9.OcPUe9Dy.uuglZjTIIDgtXseBZepfGa.BigS', 'siswa', 0, NULL, '2026-01-20 23:09:57', '2026-01-20 23:09:57'),
(282, 'JIHAN LATHIFAH', '0083476471', NULL, NULL, '$2y$12$dywQ8nwmPrEmNffnmbyDOulwYds65ZscfwkXUvMQqbT/JxKJskp0e', 'siswa', 0, NULL, '2026-01-20 23:09:57', '2026-01-20 23:09:57'),
(283, 'LEO RIZKY FATIH SAPUTRA', '0085614392', NULL, NULL, '$2y$12$mscfHR0suOha6kHBlBczROZDJgQTt/zXpmiQB5HZdm0bCycoIRXOS', 'siswa', 0, NULL, '2026-01-20 23:09:57', '2026-01-20 23:09:57'),
(284, 'LOURENT RICARD ALLESKY', '0084329721', NULL, NULL, '$2y$12$MZ51E26AaQrn/.RDjLz3MepoK7s9Ao7bR3FLvSicdK7iTkC49EA8q', 'siswa', 0, NULL, '2026-01-20 23:09:58', '2026-01-20 23:09:58'),
(285, 'M. FARID AL BUKHORI', '0073978849', NULL, NULL, '$2y$12$NoXDjUsQn6i/CIxqsXkHR.PN2qUKIwdWhdzQaLb5Ka/kerCX80Kb2', 'siswa', 0, NULL, '2026-01-20 23:09:58', '2026-01-20 23:09:58'),
(286, 'M. RIFALDO ARSYAD', '0073158928', NULL, NULL, '$2y$12$BU26qMJO1bSZhEIO3EyycO/gojhf17b.iAEmdzVJuQ4QSpqkZ7YGu', 'siswa', 0, NULL, '2026-01-20 23:09:58', '2026-01-20 23:09:58'),
(287, 'MAULANA BIL BAIKI', '0086109488', NULL, NULL, '$2y$12$aZE.HWO7iD.IykOaP4cxguuLTB61eof6euLEtWO49.uVicvfFAQga', 'siswa', 0, NULL, '2026-01-20 23:09:58', '2026-01-20 23:09:58'),
(288, 'MUHAMAD ANDIKA PRATAMA', '0083556500', NULL, NULL, '$2y$12$lM8JwQp1wsvYV2ysB4XWh.jyJGfHzM50a4pQx2BMZ8qiKPNGP3Tey', 'siswa', 0, NULL, '2026-01-20 23:09:58', '2026-01-20 23:09:58'),
(289, 'MUHAMMAD ADRIAN PRATAMA', '0086448759', NULL, NULL, '$2y$12$zWk9rRwTrWwkt0UrG2oZWedSdOelfpCH/qoeveJLeuzx6lxjq9DPm', 'siswa', 0, NULL, '2026-01-20 23:09:59', '2026-01-20 23:09:59'),
(290, 'MUHAMMAD RASYIID RAMADHAN', '0085675433', NULL, NULL, '$2y$12$qKKsF02JEeMLcta/Q02n.emxn5lyhEnVjs6Mv5S93yQBvar223kVG', 'siswa', 0, NULL, '2026-01-20 23:09:59', '2026-01-20 23:09:59'),
(291, 'MUHAMMAD RIZKY FIRMANSYAH', '0075033192', NULL, NULL, '$2y$12$iMX0dJ6qEUq4ZaCYovGxN.o457UTPyXz5ArpYXO48xsbdd/eiwCOC', 'siswa', 0, NULL, '2026-01-20 23:09:59', '2026-01-20 23:09:59'),
(292, 'NABILA FAUZIYYAH', '0072105014', NULL, NULL, '$2y$12$WytxArGuS8/GEGJM60sGVOto4QRG5UfOGCKP4LJNksJ6dxrDG2XH2', 'siswa', 0, NULL, '2026-01-20 23:09:59', '2026-01-20 23:09:59'),
(293, 'NANDA SYATRIYA', '3084729877', NULL, NULL, '$2y$12$Kjt3u6aSui1/RgM2RiIOS.QC3Sd4ZssV7b.aED4xYvkT8jFawfvJm', 'siswa', 0, NULL, '2026-01-20 23:09:59', '2026-01-20 23:09:59'),
(294, 'NAZWA ADE FIKRI', '0071714942', NULL, NULL, '$2y$12$fYNMdbWoERjyOyBAoubLv.7NZUEJx1IM9RU7GRjSmywWAsXlfIni2', 'siswa', 0, NULL, '2026-01-20 23:10:00', '2026-01-20 23:10:00'),
(295, 'RAIHAN SETYO NUGROHO', '0075184060', NULL, NULL, '$2y$12$amlLiZmqRtgAmJ3YHILPru5BamMxyYohYZinTGUWtfiZDDBkahYDm', 'siswa', 0, NULL, '2026-01-20 23:10:00', '2026-01-20 23:10:00'),
(296, 'SALSABILLA FEBRYANA', '0077118566', NULL, NULL, '$2y$12$mPtDoGo4sedOV3GmelAQNuGRe8NA60.kwbbWqOqtIzujm160.1VnG', 'siswa', 0, NULL, '2026-01-20 23:10:00', '2026-01-20 23:10:00'),
(297, 'SHANDIKA PRATAMA', '0081120255', NULL, NULL, '$2y$12$5nZj6nch9w5up5ua2SE1t.8EkUMsSACsmWkmpNCu/LydbmtRPWl3S', 'siswa', 0, NULL, '2026-01-20 23:10:00', '2026-01-20 23:10:00'),
(298, 'SINUNG KURNIAWAN', '0089073298', NULL, NULL, '$2y$12$0UMDzAN3WZHHVh3cVeKlnuX1H3Pas1nNMcNeXgk7qoveQVQpS/7VO', 'siswa', 0, NULL, '2026-01-20 23:10:00', '2026-01-20 23:10:00'),
(299, 'TEGAR SEPTIAN', '0088044189', NULL, NULL, '$2y$12$Gg4ApPim6wbrAwDctAxN9Ofi/v4r9lUwZD/lJdrHZKcuo7XlEUCau', 'siswa', 0, NULL, '2026-01-20 23:10:00', '2026-01-20 23:10:00'),
(300, 'ZAKY DAVA WIBOWO', '0081682209', NULL, NULL, '$2y$12$3Zit1ySGi.Hpc8AD2H/WNeof9pckiMLSA7lGYgstspUP2zskiaAFi', 'siswa', 0, NULL, '2026-01-20 23:10:01', '2026-01-20 23:10:01');

-- --------------------------------------------------------

--
-- Struktur dari tabel `votes`
--

CREATE TABLE `votes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `candidate_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `candidates`
--
ALTER TABLE `candidates`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_nis_unique` (`nis`);

--
-- Indeks untuk tabel `votes`
--
ALTER TABLE `votes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `votes_user_id_foreign` (`user_id`),
  ADD KEY `votes_candidate_id_foreign` (`candidate_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `candidates`
--
ALTER TABLE `candidates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=301;

--
-- AUTO_INCREMENT untuk tabel `votes`
--
ALTER TABLE `votes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `votes`
--
ALTER TABLE `votes`
  ADD CONSTRAINT `votes_candidate_id_foreign` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `votes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
