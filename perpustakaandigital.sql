-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 19, 2026 at 09:53 AM
-- Server version: 5.7.39
-- PHP Version: 8.4.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `perpustakaandigital`
--

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `nama_lengkap` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telepon` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`id`, `user_id`, `nama_lengkap`, `email`, `telepon`, `alamat`, `photo`, `role`, `created_at`, `updated_at`) VALUES
(4, 2025031336548467, 'Mzwawannn', 'kurniawanfirdaus@gmail.com', '0895390631152', 'Grogol 8, Parangtritis, Kretek, Bantul', NULL, NULL, '2025-03-16 11:19:00', '2025-03-16 11:19:00'),
(5, 2025031576430351, 'kiaaaa', 'zazkia@gmail.com', '0895415532140', 'Semampir, Panjangrejo, Pundong, Bantul', NULL, NULL, '2025-03-16 11:19:00', '2025-03-16 11:19:00'),
(6, 2025031625997410, 'Arongg', 'arongg@gmail.com', '0896785387764', 'Giwangan UH7', NULL, NULL, '2025-03-16 11:19:00', '2025-03-16 11:19:00'),
(9, 2025031641547436, 'frdswwn', 'f@gmail.com', '0895678434452', 'Paris, Kretek', NULL, NULL, '2025-03-16 11:19:00', '2025-03-16 11:19:00'),
(19, 2025031336548467, 'Mzwawannn', 'kurniawanfirdaus@gmail.com', '0895390631152', 'Grogol 8, Parangtritis, Kretek, Bantul', NULL, NULL, '2025-03-16 11:48:46', '2025-03-16 11:48:46'),
(20, 2025031576430351, 'kiaaaa', 'zazkia@gmail.com', '0895415532140', 'Semampir, Panjangrejo, Pundong, Bantul', NULL, NULL, '2025-03-16 11:48:46', '2025-03-16 11:48:46'),
(21, 2025031625997410, 'Arongg', 'arongg@gmail.com', '0896785387764', 'Giwangan UH7', NULL, NULL, '2025-03-16 11:48:46', '2025-03-16 11:48:46'),
(22, 2025031641547436, 'frdswwn', 'f@gmail.com', '0895678434452', 'Paris, Kretek', NULL, NULL, '2025-03-16 11:48:46', '2025-03-16 11:48:46'),
(23, 2025031657229647, 'kreshna', 'kreshna@gmail.com', '09876574321', 'Manding, Jogja', NULL, NULL, '2025-03-16 11:48:46', '2025-03-16 11:48:46'),
(25, 2025032020162281, 'tes', 'tes@gmail.com', '098765432', 'tes', NULL, NULL, '2025-03-20 01:44:25', '2025-03-20 01:44:25'),
(26, 2026111422368908, 'Geraldd', 'kurniawanfirdaus2806@gmail.com', '0895390631153', 'Bantul', NULL, NULL, '2026-11-14 08:19:56', '2026-11-14 08:19:56');

-- --------------------------------------------------------

--
-- Table structure for table `bukus`
--

CREATE TABLE `bukus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul_buku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `penulis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `penerbit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `cover` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code_buku` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rack_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tahun_terbit` year(4) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bukus`
--

INSERT INTO `bukus` (`id`, `judul_buku`, `penulis`, `penerbit`, `description`, `cover`, `code_buku`, `category_id`, `rack_id`, `tahun_terbit`, `stock`, `created_at`, `updated_at`) VALUES
(2025031255373196, 'Bocah Andromeda', 'Marselina Andriani', 'Novel Dewasa Muda', '<p><strong>The standard Lorem Ipsum passage</strong></p><p>used since the 1500s \"Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. <em>Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.\"</em></p><p><br></p><p><strong>Section 1.10.32 of \"de Finibus Bonorum et Malorum\"</strong></p><p>written by Cicero in 45 BC \"Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat voluptatem. Ut enim ad minima veniam, quis nostrum exercitationem ullam corporis suscipit laboriosam, nisi ut aliquid ex ea commodi consequatur? Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, vel illum qui dolorem eum fugiat quo voluptas nulla pariatur?\"</p>', 'uploads/covers/01JP40BHFJKA9TBDNF3F7A60KP.webp', NULL, 13, 5, '2025', 200, '2025-03-12 01:43:54', '2025-03-12 01:50:26'),
(2025031260636435, 'Lukisan Awan', 'Shawn Garcia', 'example', '<p><strong>The standard Lorem Ipsum passage </strong></p><p>used since the 1500s \"Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. <em>Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.\"</em></p><p><br></p><p><strong>Section 1.10.32 of \"de Finibus Bonorum et Malorum\"</strong></p><p> written by Cicero in 45 BC \"Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat voluptatem. Ut enim ad minima veniam, quis nostrum exercitationem ullam corporis suscipit laboriosam, nisi ut aliquid ex ea commodi consequatur? Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, vel illum qui dolorem eum fugiat quo voluptas nulla pariatur?\"</p>', 'uploads/covers/01JP40F7022NJVZZATXCZM02NV.webp', NULL, 10, 2, '2025', 240, '2025-03-12 01:45:54', '2025-03-12 01:50:52'),
(2025031394918087, '2024 Laporan tahunan', 'Cahaya dewi', 'example', '<p><strong>Lorem ipsum</strong></p><p><em>Lorem ipsum</em></p><p><span style=\"text-decoration: underline;\">Lorem ipsum</span></p><p>Lorem ipsum</p>', 'uploads/covers/01JP6RSXRNVWF991MMKY1V5B2Y.webp', NULL, 11, 3, '2025', 239, '2025-03-13 03:29:40', '2025-03-13 03:31:16'),
(2025031511624462, 'Lukisan senja', 'Cahaya dewi', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAYJFWZP063PX6KEMCA6PFM.jpg', NULL, 12, 5, '2025', 250, '2025-03-14 18:27:26', '2025-03-14 18:27:26'),
(2025031512547817, 'Sebuah simfoni sinar matahari', 'Eleanor fitzgerald', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAYSGRXVB4SYKHVV8J7EYAD.jpg', NULL, 13, 4, '2025', 250, '2025-03-14 18:31:16', '2025-03-14 18:31:16'),
(2025031528843895, 'Kala senja menyapa', 'Rosa maria aguado', 'Rosa maria aguado', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAYGRM5SEGZ76CKYXR57X76.jpg', NULL, 11, 3, '2025', 250, '2025-03-14 18:26:29', '2025-03-14 18:26:29'),
(2025031530206696, 'Tema 1: Hidup Rukun', 'kemendikbud', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAZA2E50V3VDVYSYECJP41S.jpg', NULL, 11, 4, '2025', 1, '2025-03-14 18:40:18', '2026-11-18 16:50:10'),
(2025031549758051, 'Senja yang menyakitkan', 'Chidi eze', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAYMRD39DNQ35RXESZRJH6T.jpg', NULL, 12, 3, '2025', 250, '2025-03-14 18:28:40', '2025-03-14 18:28:40'),
(2025031565401889, 'Perspektif pendidikan dalam bingkai ilmu dan tokoh', 'Kurniawan', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAZ0QD7W4GD46669Z670EWW.jpg', NULL, 14, 4, '2025', 200, '2025-03-14 18:35:12', '2025-03-14 18:35:12'),
(2025031568563857, 'Sejarah Indonesia kelas XI', 'kemendikbud', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAZ4EFCRA901P2HE85GWMHM.jpg', NULL, 14, 4, '2025', 200, '2025-03-14 18:37:14', '2025-03-14 18:37:14'),
(2025031568762259, 'Tema 6: Cita-citaku', 'kemendikbud', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAYXJEDSKK1K81WA31082MT.png', NULL, 11, 3, '2025', 200, '2025-03-14 18:33:29', '2025-03-14 18:33:29'),
(2025031572275969, 'Cerita dari negeri dongeng', 'Sacha', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAYQM1XWDPKJCJ0J1J7KG0Z.jpg', NULL, 11, 4, '2025', 250, '2025-03-14 18:30:14', '2025-03-14 18:30:14'),
(2025031573109503, 'Digital Marketing', 'Drs. Usman Chamdani', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAYWB0FVF87WABNYD3DZFMA.jpg', NULL, 13, 4, '2025', 200, '2025-03-14 18:32:48', '2025-03-14 18:32:48'),
(2025031577368193, 'Kedamaian', 'Riki santo', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAYP2M5FW533QPF7ENWNKYG.jpg', NULL, 13, 4, '2025', 250, '2025-02-27 18:29:23', '2025-03-14 18:29:23'),
(2025031582939461, 'Zaman perang', 'Hendi jo', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAZ1S2WZGJ1PWXQK8CA8ZF6.jpg', NULL, 14, 1, '2025', 200, '2025-02-26 18:35:47', '2025-03-14 18:35:47'),
(2025031588131204, 'Keamanan komputer', 'Gede surya mahendra', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAZ39GYEMA71ARD2BPD4N70.webp', NULL, 15, 5, '2025', 200, '2025-01-29 18:36:36', '2025-03-14 18:36:36'),
(2025031591448220, 'Implementasi jaringan komputer', 'Januar al amien || Harun mukhtar', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAZ6K5K0G0CGDHPXWTR7EEY.jpg', NULL, 15, 4, '2025', 200, '2025-01-21 18:38:24', '2025-03-14 18:38:24'),
(2025031595695907, 'Kisah kasih senja', 'Rona alvarado', 'example', '<p><strong>Lorem ipsum odor amet</strong></p><p>&nbsp;consectetuer adipiscing elit. Auctor fringilla facilisi bibendum tristique, pulvinar bibendum leo duis. Bibendum vivamus dictum diam odio quam vestibulum aenean ullamcorper commodo. Egestas fusce neque platea felis libero. Mollis augue libero orci placerat platea curabitur volutpat. Volutpat per ipsum sem potenti efficitur fringilla placerat ullamcorper. Urna justo metus ligula auctor adipiscing dignissim habitasse commodo. <em>Ante egestas consectetur ante vivamus cubilia congue.</em></p><p><span style=\"text-decoration: underline;\">Erat adipiscing sem non fusce malesuada donec</span>, a consequat fames. Ultrices morbi vestibulum suscipit duis; viverra habitasse. Eget ac vulputate risus nec vitae per. Dapibus pretium varius maximus; per maecenas et. Leo pharetra non, ornare laoreet enim laoreet. Morbi vel bibendum mi curabitur at cursus. Odio justo tortor velit porttitor rhoncus sapien luctus. Quis in ex velit proin; porta volutpat.</p>', 'uploads/covers/01JPAYETD9QFV3A48AH9CAYGW1.jpg', NULL, 11, 3, '2025', 200, '2025-01-07 18:25:25', '2025-03-14 18:25:25'),
(2026120400000001, 'Algoritma dan Pemrograman Dasar', 'Rinaldi Munir', 'Informatika Bandung', '<p>Panduan komprehensif memahami logika pemrograman, struktur kontrol, array, dan dasar-dasar algoritma komputasi untuk mahasiswa teknik informatika dan pemula.</p>', NULL, NULL, 15, 4, '2023', 150, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000002, 'Struktur Data Modern dengan Python', 'Budi Raharjo', 'Modula', '<p>Membahas implementasi struktur data seperti linked list, stack, queue, tree, dan graph menggunakan bahasa pemrograman Python beserta analisis kompleksitas waktunya.</p>', NULL, NULL, 15, 4, '2024', 120, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000003, 'Kecerdasan Buatan dan Machine Learning', 'Suyanto', 'Informatika Bandung', '<p>Pengantar konsep kecerdasan buatan, pembelajaran mesin supervised dan unsupervised, jaringan saraf tiruan, serta penerapannya pada pengolahan data modern.</p>', NULL, NULL, 15, 5, '2024', 180, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000004, 'Pemrograman Web Fullstack Laravel', 'Eko Kurniawan Khannedy', 'Pustaka Teknologi', '<p>Langkah demi langkah membangun aplikasi web modern menggunakan framework Laravel, mulai dari manajemen database, autentikasi, hingga pembuatan REST API.</p>', NULL, NULL, 15, 4, '2025', 200, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000005, 'Basis Data Relasional dan SQL', 'Abdul Kadir', 'Andi Offset', '<p>Konsep perancangan database relasional, normalisasi tabel, entity relationship diagram, serta optimasi query SQL pada sistem manajemen basis data MySQL.</p>', NULL, NULL, 15, 4, '2022', 140, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000006, 'Arsitektur Komputer dan Sistem Operasi', 'Onno W. Purbo', 'Andi Offset', '<p>Menjelaskan cara kerja prosesor, manajemen memori, sistem berkas, penjadwalan proses, serta interaksi antara perangkat keras dan sistem operasi Linux.</p>', NULL, NULL, 15, 5, '2023', 110, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000007, 'Pengantar Deep Learning dan NLP', 'Andi Wijaya', 'Gramedia Pustaka Utama', '<p>Eksplorasi pemrosesan bahasa alami, word embeddings, arsitektur transformer, dan pembangunan model pencarian semantik berbasis vektor teks.</p>', NULL, NULL, 15, 5, '2025', 95, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000008, 'Keamanan Siber dan Kriptografi Terapan', 'Yudho Giri Sucahyo', 'UI Press', '<p>Membahas ancaman keamanan informasi, enkripsi simetris dan asimetris, keamanan jaringan nirkabel, serta teknik pengujian penetrasi sistem.</p>', NULL, NULL, 15, 5, '2024', 130, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000009, 'Rekayasa Perangkat Lunak Agile', 'Rosa A.S.', 'Modula', '<p>Metodologi pengembangan perangkat lunak modern menggunakan Scrum dan Kanban, manajemen kebutuhan pengguna, pengujian otomatis, dan pemeliharaan sistem.</p>', NULL, NULL, 15, 4, '2023', 160, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000010, 'Cloud Computing dan Infrastruktur DevOps', 'Dimas Pratama', 'Elex Media Komputindo', '<p>Panduan praktis kontainerisasi aplikasi dengan Docker, orkestrasi Kubernetes, serta otomatisasi deployment menggunakan pipeline CI/CD di lingkungan cloud.</p>', NULL, NULL, 15, 5, '2025', 145, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000011, 'Sejarah Pergerakan Nasional Indonesia', 'Sartono Kartodirdjo', 'Gramedia Pustaka Utama', '<p>Kajian mendalam mengenai lahirnya kesadaran kebangsaan, organisasi pergerakan awal abad ke-20, hingga perjuangan diplomasi menuju kemerdekaan Indonesia.</p>', NULL, NULL, 14, 1, '2020', 175, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000012, 'Jejak Peradaban Nusantara Kuno', 'Slamet Muljana', 'LKiS', '<p>Mengungkap kejayaan kerajaan-kerajaan maritim dan agraris di Nusantara, mulai dari Sriwijaya, Mataram Kuno, Singhasari, hingga puncak kejayaan Majapahit.</p>', NULL, NULL, 14, 1, '2021', 150, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000013, 'Revolusi Kemerdekaan dan Diplomasi 1945', 'Taufik Abdullah', 'Kompas', '<p>Kisah perjuangan mempertahankan kemerdekaan Indonesia baik melalui pertempuran fisik di berbagai daerah maupun perundingan diplomatik internasional.</p>', NULL, NULL, 14, 1, '2022', 190, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000014, 'Biografi Pemikiran Bung Hatta', 'Deliar Noer', 'LP3ES', '<p>Mengulas perjalanan hidup, gagasan koperasi ekonomi kerakyatan, serta keteguhan prinsip Mohammad Hatta sebagai salah satu proklamator kemerdekaan.</p>', NULL, NULL, 14, 4, '2021', 120, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000015, 'Sejarah Jalur Rempah Nusantara', 'Anhar Gonggong', 'Kepustakaan Populer Gramedia', '<p>Menelusuri peran kepulauan Nusantara sebagai pusat perdagangan rempah dunia yang menghubungkan pelaut Asia, Timur Tengah, dan Eropa sejak berabad-abad silam.</p>', NULL, NULL, 14, 1, '2023', 165, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000016, 'Filsafat Pendidikan Ki Hadjar Dewantara', 'H.A.R. Tilaar', 'Rineka Cipta', '<p>Analisis pemikiran pendidikan nasional, konsep taman siswa, sistem among, dan relevansi filosofi ing ngarsa sung tuladha di era pendidikan modern.</p>', NULL, NULL, 14, 4, '2022', 140, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000017, 'Sejarah Perang Dunia Kedua di Asia Pasifik', 'M.C. Ricklefs', 'Serambi Ilmu Semesta', '<p>Kronologi konflik militer di kawasan Asia Pasifik, ekspansi kekaisaran Jepang, pendudukan di Asia Tenggara, hingga dampaknya terhadap dekolonisasi bangsa-bangsa Asia.</p>', NULL, NULL, 14, 1, '2021', 130, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000018, 'Sosiologi Masyarakat Pedesaan dan Perkotaan', 'Soerjono Soekanto', 'Rajawali Pers', '<p>Mempelajari dinamika perubahan sosial, struktur masyarakat, interaksi antar kelompok, serta pergeseran nilai budaya akibat urbanisasi dan modernisasi.</p>', NULL, NULL, 14, 4, '2023', 180, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000019, 'Antropologi Budaya Indonesia', 'Koentjaraningrat', 'Dian Rakyat', '<p>Pengantar komprehensif mengenai keragaman suku bangsa, sistem kekerabatan, bahasa daerah, adat istiadat, dan kearifan lokal masyarakat di seluruh Indonesia.</p>', NULL, NULL, 14, 4, '2020', 210, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000020, 'Sejarah Kolonialisme dan Perlawanan Rakyat', 'Ong Hok Ham', 'Kompas', '<p>Catatan kritis tentang sistem tanam paksa, kebijakan pemerintah kolonial Hindia Belanda, serta perlawanan rakyat di berbagai wilayah Nusantara.</p>', NULL, NULL, 14, 1, '2022', 155, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000021, 'Jejak Langkah di Ujung Senja', 'Tere Liye', 'Sabak Grip Nusantara', '<p>Novel fiksi tentang perjalanan seorang pemuda mencari arti pulang, memaafkan masa lalu, dan menemukan makna ketulusan di sebuah kota kecil pesisir.</p>', NULL, NULL, 11, 3, '2024', 250, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000022, 'Langit Biru di Atas Makassar', 'Andrea Hirata', 'Bentang Pustaka', '<p>Kisah persahabatan sekelompok anak muda yang bermimpi besar menembus batas keterbatasan ekonomi melalui pendidikan dan semangat pantang menyerah.</p>', NULL, NULL, 11, 3, '2023', 230, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000023, 'Nyanyian Sunyi dari Timur', 'Dee Lestari', 'Bentang Pustaka', '<p>Roman kontemporer yang memadukan kisah cinta, musik, dan pencarian jati diri di tengah keindahan alam kepulauan Indonesia bagian timur.</p>', NULL, NULL, 11, 3, '2024', 210, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000024, 'Laut Bercerita di Malam Gelap', 'Leila S. Chudori', 'Kepustakaan Populer Gramedia', '<p>Novel drama keluarga dan persahabatan yang menyentuh hati tentang kehilangan, harapan, dan keteguhan hati orang-orang yang menanti kepulangan.</p>', NULL, NULL, 11, 3, '2022', 240, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000025, 'Gadis Kretek dan Kisah Kota Lama', 'Ratih Kumala', 'Gramedia Pustaka Utama', '<p>Menelusuri rahasia keluarga dan sejarah industri kretek tradisional melalui perjalanan tiga bersaudara melintasi kota-kota tua di Pulau Jawa.</p>', NULL, NULL, 11, 3, '2023', 220, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000026, 'Hujan Bulan Juni di Sudut Kota', 'Sapardi Djoko Damono', 'Gramedia Pustaka Utama', '<p>Kumpulan prosa puitis dan kisah romantis yang menggambarkan kehangatan perasaan, kerinduan, dan kesederhanaan cinta dalam kehidupan sehari-hari.</p>', NULL, NULL, 11, 3, '2021', 195, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000027, 'Petualangan di Negeri Awan', 'Clara Ng', 'Gramedia Pustaka Utama', '<p>Cerita dongeng fantasi penuh imajinasi untuk anak-anak dan remaja tentang keberanian, menjaga kelestarian alam, dan menghargai perbedaan.</p>', NULL, NULL, 11, 4, '2024', 180, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000028, 'Misteri Perpustakaan Tua', 'Ziggy Zezsyazeoviennazabrizkie', 'Grasindo', '<p>Novel misteri remaja yang mengisahkan petualangan memecahkan teka-teki buku kuno yang hilang di ruang bawah tanah perpustakaan kota.</p>', NULL, NULL, 11, 3, '2025', 170, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000029, 'Surat Kecil untuk Masa Depan', 'Boy Candra', 'Mediakita', '<p>Kumpulan cerita reflektif tentang proses pendewasaan diri, menghadapi patah hati, serta berdamai dengan kenyataan hidup di usia dua puluhan.</p>', NULL, NULL, 11, 3, '2023', 205, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000030, 'Legenda Danau dan Gunung Nusantara', 'Murti Bunanta', 'Balai Pustaka', '<p>Antologi cerita rakyat pilihan dari berbagai provinsi di Indonesia yang sarat dengan pesan moral, kebijaksanaan lokal, dan nilai budi pekerti.</p>', NULL, NULL, 11, 4, '2022', 260, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000031, 'Strategi Pemasaran Digital Era AI', 'Hermawan Kartajaya', 'Gramedia Pustaka Utama', '<p>Panduan menyusun strategi pemasaran modern memanfaatkan media sosial, optimasi mesin pencari, analitik data pelanggan, dan otomatisasi konten digital.</p>', NULL, NULL, 13, 4, '2025', 185, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000032, 'Manajemen Keuangan Bisnis dan UMKM', 'Rhenald Kasali', 'Mizan', '<p>Langkah praktis mengelola arus kas, menyusun laporan laba rugi, menghitung harga pokok penjualan, serta strategi pendanaan bagi usaha kecil dan menengah.</p>', NULL, NULL, 13, 4, '2024', 170, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000033, 'Ekonomi Mikro dan Makro Modern', 'Sadono Sukirno', 'Rajawali Pers', '<p>Buku teks pengantar ilmu ekonomi yang membahas mekanisme pasar, elastisitas permintaan, kebijakan moneter, inflasi, dan pertumbuhan ekonomi nasional.</p>', NULL, NULL, 13, 4, '2023', 210, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000034, 'Kewirausahaan dan Inovasi Startup', 'Ciputra', 'Elex Media Komputindo', '<p>Membahas cara menemukan peluang bisnis, validasi ide produk, membangun model bisnis berkelanjutan, serta mentalitas seorang wirausahawan tangguh.</p>', NULL, NULL, 13, 5, '2022', 160, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000035, 'Dasar-Dasar Investasi Pasar Modal', 'Ellen May', 'Gramedia Pustaka Utama', '<p>Panduan pemula memahami instrumen saham, reksa dana, obligasi, analisis fundamental perusahaan, serta manajemen risiko dalam berinvestasi jangka panjang.</p>', NULL, NULL, 13, 4, '2024', 190, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000036, 'Manajemen Sumber Daya Manusia', 'Veithzal Rivai', 'Rajawali Pers', '<p>Teori dan praktik pengelolaan SDM dalam organisasi meliputi rekrutmen, pelatihan kompetensi, penilaian kinerja, sistem kompensasi, dan budaya kerja.</p>', NULL, NULL, 13, 4, '2023', 150, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000037, 'Akuntansi Biaya dan Penganggaran', 'Mulyadi', 'UPP STIM YKPN', '<p>Konsep perhitungan biaya produksi, metode job order costing, process costing, serta penyusunan anggaran operasional perusahaan manufaktur dan jasa.</p>', NULL, NULL, 13, 4, '2022', 145, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000038, 'Kepemimpinan dan Manajemen Perubahan', 'komaruddin Hidayat', 'Kompas', '<p>Mengulas gaya kepemimpinan efektif dalam menghadapi transformasi organisasi, pengambilan keputusan strategis, serta membangun kolaborasi tim yang solid.</p>', NULL, NULL, 13, 5, '2024', 165, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000039, 'Perilaku Konsumen dan Riset Pasar', 'Ujang Sumarwan', 'Ghalia Indonesia', '<p>Analisis faktor psikologis, sosial, dan budaya yang memengaruhi keputusan pembelian konsumen serta metode survei riset pemasaran yang akurat.</p>', NULL, NULL, 13, 4, '2023', 135, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000040, 'Ekonomi Syariah dan Perbankan Islam', 'Adiwarman A. Karim', 'Rajawali Pers', '<p>Prinsip dasar ekonomi syariah, akad-akad transaksi keuangan bebas riba, operasional perbankan syariah, serta pengelolaan zakat dan wakaf produktif.</p>', NULL, NULL, 13, 4, '2023', 175, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000041, 'Seni Mengelola Waktu dan Produktivitas', 'Henry Manampiring', 'Kompas', '<p>Panduan praktis mengatasi kebiasaan menunda pekerjaan, menentukan skala prioritas harian, menjaga fokus kerja, dan mencapai keseimbangan hidup.</p>', NULL, NULL, 12, 5, '2024', 220, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000042, 'Psikologi Komunikasi Interpersonal', 'Jalaluddin Rakhmat', 'Remaja Rosdakarya', '<p>Memahami proses persepsi, komunikasi verbal dan nonverbal, empati dalam mendengar, serta cara membangun hubungan komunikasi yang efektif dan harmonis.</p>', NULL, NULL, 12, 3, '2022', 185, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000043, 'Kesehatan Mental dan Manajemen Stres', 'Adjie Santosoputro', 'TransMedia Pustaka', '<p>Mengenal pemicu stres dalam kehidupan modern, teknik mindfulness, latihan pernapasan, serta langkah menjaga kesehatan emosional dan ketenangan batin.</p>', NULL, NULL, 12, 5, '2024', 210, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000044, 'Kebiasaan Kecil Perubahan Besar', 'James Clear', 'Gramedia Pustaka Utama', '<p>Strategi membangun kebiasaan positif secara bertahap setiap hari, menghilangkan kebiasaan buruk, serta merancang lingkungan yang mendukung kesuksesan.</p>', NULL, NULL, 12, 5, '2023', 240, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000045, 'Berpikir Kritis dan Logika Penalaran', 'Rocky Gerung', 'Pustaka Pelajar', '<p>Latihan mengasah kemampuan analisis argumen, mengenali sesat pikir atau logical fallacy, serta menyusun pemikiran rasional dan objektif.</p>', NULL, NULL, 12, 3, '2023', 160, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000046, 'Seni Berbicara di Depan Umum', 'Dale Carnegie', 'Binarupa Aksara', '<p>Teknik mengatasi rasa gugup saat presentasi, menyusun struktur pidato yang memikat audiens, dan meningkatkan kepercayaan diri saat berbicara.</p>', NULL, NULL, 12, 5, '2021', 195, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000047, 'Filosofi Teras untuk Kehidupan Sehari-hari', 'Henry Manampiring', 'Kompas', '<p>Penerapan ajaran filsafat Stoisisme kuno untuk menghadapi emosi negatif, kecemasan berlebihan, dan hal-hal di luar kendali diri secara bijaksana.</p>', NULL, NULL, 12, 3, '2023', 250, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000048, 'Kecerdasan Emosional dalam Karier', 'Daniel Goleman', 'Gramedia Pustaka Utama', '<p>Mengapa kesadaran diri, pengendalian emosi, motivasi internal, dan keterampilan sosial berperan lebih besar dalam kesuksesan profesional dibandingkan IQ semata.</p>', NULL, NULL, 12, 5, '2022', 175, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000049, 'Gizi Seimbang dan Pola Hidup Sehat', 'Dr. Tan Shot Yen', 'Kompas', '<p>Edukasi kesehatan mengenai nutrisi makanan alami, bahaya gula berlebih, menjaga metabolisme tubuh, serta pola makan sehat untuk mencegah penyakit kronis.</p>', NULL, NULL, 12, 5, '2024', 180, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000050, 'Psikologi Perkembangan Anak dan Remaja', 'Sarlito Wirawan Sarwono', 'Rajawali Pers', '<p>Memahami tahapan pertumbuhan kognitif, emosional, dan sosial anak hingga masa pubertas serta pola pengasuhan yang suportif bagi orang tua dan pendidik.</p>', NULL, NULL, 12, 3, '2022', 165, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000051, 'Dasar-Dasar Desain Grafis dan Tipografi', 'Danton Sihombing', 'Gramedia Pustaka Utama', '<p>Prinsip tata letak visual, teori warna, pemilihan jenis huruf, hierarki informasi, dan komposisi estetika dalam pembuatan media komunikasi visual.</p>', NULL, NULL, 10, 2, '2023', 150, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000052, 'Desain Antarmuka Pengguna UI dan UX', 'Budi Sutedjo', 'Andi Offset', '<p>Panduan merancang pengalaman pengguna aplikasi digital, riset kebutuhan pengguna, pembuatan wireframe, prototipe interaktif, dan uji kegunaan.</p>', NULL, NULL, 10, 2, '2025', 170, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000053, 'Teknik Fotografi Dasar dan Pencahayaan', 'Darwis Triadi', 'Gramedia Pustaka Utama', '<p>Memahami segitiga eksposur, komposisi bingkai foto, pemanfaatan cahaya alami maupun studio, serta teknik memotret potret dan pemandangan.</p>', NULL, NULL, 10, 2, '2022', 140, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000054, 'Seni Lukis Cat Air dan Sketsa Alam', 'S. Sudjojono', 'Pustaka Seni', '<p>Panduan teknik melukis menggunakan media cat air, pencampuran pigmen warna, perspektif gambar, serta menangkap suasana alam ke atas kanvas.</p>', NULL, NULL, 10, 2, '2021', 120, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000055, 'Arsitektur Rumah Tropis Minimalis', 'Yori Antar', 'Imaji', '<p>Konsep perancangan hunian modern yang adaptif terhadap iklim tropis Indonesia, mengutamakan pencahayaan alami, sirkulasi udara, dan material lokal.</p>', NULL, NULL, 10, 2, '2024', 135, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000056, 'Sejarah Seni Rupa Modern Indonesia', 'Sanento Yuliman', 'Dewan Kesenian Jakarta', '<p>Tinjauan perkembangan aliran seni lukis, patung, dan seni kontemporer di Indonesia sejak masa pergerakan hingga era seni rupa modern.</p>', NULL, NULL, 10, 2, '2020', 110, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000057, 'Kuliner Nusantara dan Resep Warisan', 'William Wongso', 'Gramedia Pustaka Utama', '<p>Kumpulan resep masakan tradisional autentik dari Sabang sampai Merauke lengkap dengan pengenalan bumbu rempah khas dan teknik memasak klasik.</p>', NULL, NULL, 10, 2, '2023', 190, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000058, 'Panduan Budidaya Tanaman Hidroponik', 'Trubus Swadaya', 'Penebar Swadaya', '<p>Cara praktis bercocok tanam sayuran sehat tanpa tanah di lahan sempit perkotaan menggunakan sistem instalasi hidroponik sederhana dan nutrisi AB mix.</p>', NULL, NULL, 10, 2, '2024', 165, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000059, 'Teori Musik Dasar dan Harmoni', 'Karl-Edmund Prier', 'Pusat Musik Liturgi', '<p>Mempelajari notasi balok, tangga nada, interval, pembentukan akor, ritme, serta dasar-dasar aransemen musik vokal maupun instrumen.</p>', NULL, NULL, 10, 2, '2021', 130, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000060, 'Sinematografi dan Penulisan Skenario Film', 'Garin Nugroho', 'Kompas', '<p>Panduan menyusun struktur cerita film, pengembangan karakter, teknik pengambilan gambar kamera, hingga penyutradaraan produksi film pendek.</p>', NULL, NULL, 10, 2, '2023', 145, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000061, 'Matematika Diskrit dan Logika Informatika', 'Rinaldi Munir', 'Informatika Bandung', '<p>Membahas teori himpunan, relasi, fungsi, kombinatorika, teori graf, pohon, serta aljabar Boolean sebagai fondasi ilmu komputer.</p>', NULL, NULL, 15, 4, '2023', 175, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000062, 'Fisika Dasar Mekanika dan Termodinamika', 'Mikrajuddin Abdullah', 'ITB Press', '<p>Konsep hukum gerak Newton, usaha dan energi, momentum, fluida, suhu, kalor, serta hukum-hukum termodinamika disertai contoh soal terapan.</p>', NULL, NULL, 14, 4, '2022', 160, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000063, 'Kimia Organik dan Biokimia Dasar', 'Fessenden', 'Erlangga', '<p>Struktur molekul senyawa karbon, gugus fungsi, mekanisme reaksi organik, serta peran karbohidrat, protein, dan lipid dalam sistem biologis.</p>', NULL, NULL, 14, 4, '2021', 140, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000064, 'Biologi Sel dan Genetika Molekuler', 'Campbell', 'Erlangga', '<p>Mempelajari struktur organel sel, pembelahan mitosis dan meiosis, sintesis protein, pewarisan sifat genetik, serta bioteknologi modern.</p>', NULL, NULL, 14, 4, '2023', 180, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000065, 'Astronomi dan Eksplorasi Tata Surya', 'Karlina Supelli', 'Kepustakaan Populer Gramedia', '<p>Pengenalan benda-benda langit, evolusi bintang, galaksi, fenomena gerhana, serta sejarah eksplorasi ruang angkasa oleh manusia.</p>', NULL, NULL, 14, 4, '2024', 150, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000066, 'Statistika Terapan untuk Penelitian', 'Sugiyono', 'Alfabeta', '<p>Metode pengumpulan data kuantitatif, teknik sampling, uji hipotesis, analisis regresi, dan korelasi untuk penelitian skripsi maupun tesis.</p>', NULL, NULL, 14, 4, '2023', 220, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000067, 'Metodologi Penelitian Kualitatif dan Kuantitatif', 'Lexy J. Moleong', 'Remaja Rosdakarya', '<p>Panduan lengkap menyusun proposal penelitian ilmiah, perumusan masalah, kajian pustaka, teknik wawancara mendalam, hingga penarikan kesimpulan.</p>', NULL, NULL, 14, 4, '2022', 200, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000068, 'Ekologi dan Pelestarian Lingkungan Hidup', 'Emil Salim', 'UI Press', '<p>Membahas keseimbangan ekosistem, keanekaragaman hayati Indonesia, dampak perubahan iklim global, serta pembangunan berkelanjutan yang ramah lingkungan.</p>', NULL, NULL, 14, 4, '2023', 155, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000069, 'Pengantar Ilmu Hukum dan Tata Negara', 'Jimly Asshiddiqie', 'Rajawali Pers', '<p>Konsep dasar norma hukum, sumber-sumber hukum di Indonesia, sistem konstitusi, pembagian kekuasaan lembaga negara, dan perlindungan hak asasi manusia.</p>', NULL, NULL, 14, 4, '2023', 170, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000070, 'Ilmu Komunikasi dan Media Massa', 'Deddy Mulyana', 'Remaja Rosdakarya', '<p>Teori-teori komunikasi massa, perkembangan jurnalisme digital, literasi media, serta pengaruh media sosial terhadap opini publik masyarakat.</p>', NULL, NULL, 14, 4, '2024', 165, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000071, 'Pemrograman Mobile Android dengan Kotlin', 'Dicoding Academy', 'Pustaka Digital', '<p>Membangun aplikasi Android modern menggunakan bahasa Kotlin, desain layout responsif, integrasi API, dan penyimpanan lokal SQLite.</p>', NULL, NULL, 15, 4, '2025', 140, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000072, 'Data Science dan Visualisasi Data', 'Hendra Wijaya', 'Informatika Bandung', '<p>Teknik pembersihan data, analisis eksploratif menggunakan Pandas, serta pembuatan grafik visualisasi informatif untuk pengambilan keputusan bisnis.</p>', NULL, NULL, 15, 5, '2024', 155, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000073, 'Internet of Things dan Mikrokontroler', 'Agus Kurniawan', 'Andi Offset', '<p>Proyek praktis menghubungkan sensor suhu, gerak, dan aktuator menggunakan ESP32 dan Arduino yang terintegrasi dengan platform cloud IoT.</p>', NULL, NULL, 15, 5, '2024', 130, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000074, 'Pengolahan Citra Digital dan Computer Vision', 'Darman Putra', 'Andi Offset', '<p>Konsep deteksi tepi, segmentasi gambar, ekstraksi fitur visual, dan pengenalan objek menggunakan OpenCV dan jaringan saraf konvolusional.</p>', NULL, NULL, 15, 5, '2023', 115, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000075, 'Administrasi Jaringan Komputer dan Mikrotik', 'Rendra Towidjojo', 'Jasakom', '<p>Konfigurasi routing, manajemen bandwidth, firewall, VPN, dan keamanan jaringan lokal menggunakan perangkat router Mikrotik untuk administrator jaringan.</p>', NULL, NULL, 15, 4, '2024', 160, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000076, 'Aroma Karsa dan Rahasia Puspa', 'Dee Lestari', 'Bentang Pustaka', '<p>Novel petualangan penuh misteri tentang pencarian tanaman legendaris di pedalaman hutan yang menghubungkan masa lalu dan kemampuan indra penciuman luar biasa.</p>', NULL, NULL, 11, 3, '2022', 215, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000077, 'Bumi Manusia dan Jejak Langkah', 'Pramoedya Ananta Toer', 'Lentera Dipantara', '<p>Karya sastra klasik berlatar masa kebangkitan nasional Hindia Belanda yang menggambarkan perjuangan kemanusiaan, keadilan, dan kesadaran berbangsa.</p>', NULL, NULL, 11, 3, '2020', 230, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000078, 'Negeri 5 Menara Impian', 'Ahmad Fuadi', 'Gramedia Pustaka Utama', '<p>Kisah inspiratif enam santri dari berbagai daerah di Indonesia yang menuntut ilmu di pesantren dan berani bermimpi menaklukkan dunia.</p>', NULL, NULL, 11, 3, '2021', 245, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000079, 'Perahu Kertas dan Mimpi Sang Pelukis', 'Dee Lestari', 'Bentang Pustaka', '<p>Kisah pertemuan dua jiwa kreatif yang berjuang mempertahankan impian masa muda di tengah tuntutan realitas dan pilihan hidup.</p>', NULL, NULL, 11, 3, '2022', 200, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000080, 'Ronggeng Dukuh Paruk', 'Ahmad Tohari', 'Gramedia Pustaka Utama', '<p>Novel berlatar kehidupan masyarakat desa terpencil di Jawa Tengah yang mengangkat tradisi budaya, kemiskinan, dan gejolak sosial tahun 1960-an.</p>', NULL, NULL, 11, 3, '2021', 185, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000081, 'Pulang ke Tanah Leluhur', 'Tere Liye', 'Republika Penerbit', '<p>Kisah perjalanan pulang seorang anak muda menembus bayang-bayang masa lalu keluarganya untuk menemukan makna kejujuran dan pengampunan.</p>', NULL, NULL, 11, 3, '2023', 225, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000082, 'Cantik Itu Luka', 'Eka Kurniawan', 'Gramedia Pustaka Utama', '<p>Epik sastra realisme magis yang memadukan sejarah kolonialisme, mitos lokal, dan tragedi keluarga di sebuah kota pesisir Jawa.</p>', NULL, NULL, 11, 3, '2022', 190, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000083, 'Garis Waktu Perjalanan Hati', 'Fiersa Besari', 'Mediakita', '<p>Catatan perjalanan dan kumpulan tulisan pendek mengenai pertemuan, perpisahan, dan pelajaran berharga dari setiap langkah pendakian.</p>', NULL, NULL, 11, 3, '2023', 210, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000084, 'Sabtu Bersama Bapak', 'Adhitya Mulya', 'GagasMedia', '<p>Cerita keluarga penuh kehangatan tentang pesan-pesan kehidupan yang ditinggalkan seorang ayah melalui rekaman video untuk kedua anaknya.</p>', NULL, NULL, 11, 3, '2022', 235, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000085, 'Filosofi Kopi Kumpulan Cerita', 'Dee Lestari', 'Bentang Pustaka', '<p>Antologi cerita pendek yang memotret beragam sisi kehidupan manusia, pencarian kesempurnaan, dan renungan filosofis di balik secangkir kopi.</p>', NULL, NULL, 11, 3, '2021', 195, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000086, 'Manajemen Proyek Teknologi Informasi', 'Imam Heryanto', 'Informatika Bandung', '<p>Perencanaan jadwal proyek, estimasi biaya, manajemen risiko, dan pengendalian kualitas dalam pengembangan sistem informasi perusahaan.</p>', NULL, NULL, 13, 5, '2024', 150, '2026-12-04 03:00:00', '2026-12-04 03:00:00');
INSERT INTO `bukus` (`id`, `judul_buku`, `penulis`, `penerbit`, `description`, `cover`, `code_buku`, `category_id`, `rack_id`, `tahun_terbit`, `stock`, `created_at`, `updated_at`) VALUES
(2026120400000087, 'Sistem Informasi Manajemen Modern', 'Jogiyanto HM', 'Andi Offset', '<p>Peran sistem informasi dalam mendukung operasional bisnis, pengambilan keputusan manajerial, dan keunggulan kompetitif perusahaan di era digital.</p>', NULL, NULL, 13, 4, '2023', 165, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000088, 'Negosiasi Bisnis dan Komunikasi Profesional', 'Budi Santoso', 'Elex Media Komputindo', '<p>Teknik persuasi, menyusun kesepakatan yang saling menguntungkan, serta etika korespondensi bisnis di lingkungan kerja profesional.</p>', NULL, NULL, 13, 5, '2024', 140, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000089, 'Manajemen Rantai Pasok dan Logistik', 'I Nyoman Pujawan', 'Andi Offset', '<p>Pengelolaan aliran barang dari pemasok hingga konsumen akhir, manajemen persediaan gudang, distribusi transportasi, dan efisiensi rantai pasok.</p>', NULL, NULL, 13, 4, '2023', 135, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000090, 'E-Commerce dan Bisnis Digital', 'Onno W. Purbo', 'Andi Offset', '<p>Model bisnis perdagangan elektronik, sistem pembayaran digital, keamanan transaksi daring, dan strategi meningkatkan konversi toko online.</p>', NULL, NULL, 13, 5, '2024', 175, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000091, 'Panduan Praktis Pertolongan Pertama Medis', 'Palang Merah Indonesia', 'PMI Press', '<p>Langkah cepat dan tepat menangani kondisi darurat medis sehari-hari seperti luka bakar, patah tulang, tersedak, dan resusitasi jantung paru.</p>', NULL, NULL, 12, 5, '2023', 200, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000092, 'Olahraga Kebugaran dan Kesehatan Jantung', 'Dr. Tirta Mandira', 'Kompas', '<p>Panduan latihan fisik kardio dan kekuatan otot secara aman untuk pemula guna meningkatkan stamina dan menjaga kesehatan sistem kardiovaskular.</p>', NULL, NULL, 12, 5, '2024', 185, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000093, 'Seni Membaca Cepat dan Pemahaman Bacaan', 'Soedarso', 'Gramedia Pustaka Utama', '<p>Teknik melatih gerakan mata, memperluas jangkauan pandang, dan meningkatkan daya ingat saat membaca buku teks maupun dokumen panjang.</p>', NULL, NULL, 12, 5, '2021', 160, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000094, 'Etika Profesi dan Tanggung Jawab Sosial', 'K. Bertens', 'Kanisius', '<p>Kajian filsafat moral mengenai prinsip kejujuran, integritas profesional, tanggung jawab lingkungan, dan etika kerja di berbagai bidang profesi.</p>', NULL, NULL, 12, 3, '2022', 150, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000095, 'Kamus Lengkap Istilah Komputer dan Teknologi', 'Wahana Komputer', 'Andi Offset', '<p>Referensi istilah-istilah populer di bidang perangkat keras, jaringan komputer, pemrograman, keamanan siber, dan kecerdasan buatan beserta penjelasannya.</p>', NULL, NULL, 15, 4, '2024', 170, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000096, 'Ensiklopedia Flora dan Fauna Indonesia', 'LIPI Press', 'LIPI Press', '<p>Dokumentasi kekayaan hayati endemik kepulauan Indonesia mulai dari hutan hujan tropis Kalimantan hingga ekosistem laut Raja Ampat.</p>', NULL, NULL, 14, 1, '2022', 140, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000097, 'Kamus Besar Bahasa Indonesia Edisi Pelajar', 'Badan Pengembangan Bahasa', 'Balai Pustaka', '<p>Panduan ejaan bahasa Indonesia yang disempurnakan, kosakata baku, makna kata, serta contoh penggunaan kalimat yang tepat untuk pelajar dan mahasiswa.</p>', NULL, NULL, 14, 4, '2023', 250, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000098, 'Tata Bahasa Inggris Praktis dan Percakapan', 'Betty Schrampfer Azar', 'Binarupa Aksara', '<p>Panduan lengkap struktur tenses, penggunaan preposisi, kosakata akademik, dan latihan percakapan bahasa Inggris untuk komunikasi sehari-hari.</p>', NULL, NULL, 14, 4, '2023', 210, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000099, 'Panduan Perawatan Motor dan Otomotif Dasar', 'Daryanto', 'Bumi Aksara', '<p>Penjelasan cara kerja mesin kendaraan bermotor, sistem kelistrikan, perawatan berkala, dan diagnosa kerusakan ringan pada kendaraan roda dua.</p>', NULL, NULL, 10, 2, '2022', 130, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000100, 'Desain Interior dan Penataan Ruang Kerja', 'Francis D.K. Ching', 'Erlangga', '<p>Prinsip ergonomis dalam menata ruang belajar dan ruang kerja yang nyaman, pemilihan furnitur, pencahayaan meja, serta estetika tata ruang.</p>', NULL, NULL, 10, 2, '2024', 145, '2026-12-04 03:00:00', '2026-12-04 03:00:00'),
(2026120400000101, 'Misteri Pulau Karang Hitam', 'Fajar Nugroho', 'Bentang Pustaka', '<p>Petualangan menegangkan sekelompok peneliti kelautan yang terdampar di pulau terpencil dengan fenomena alam yang belum pernah terpecahkan.</p>', NULL, NULL, 11, 3, '2020', 85, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000102, 'Pengantar Robotika dan Otomasi Industri', 'Hendra Setiawan', 'Andi Offset', '<p>Membahas kinematika robot, sensor aktuator, pemrograman PLC, dan sistem kendali otomatis pada lini manufaktur modern.</p>', NULL, NULL, 15, 5, '2023', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000103, 'Sejarah Maritim Kerajaan Sriwijaya', 'Nugroho Notosusanto', 'Balai Pustaka', '<p>Kajian sejarah kejayaan armada laut Sriwijaya sebagai pusat perdagangan dan pembelajaran di kawasan Asia Tenggara.</p>', NULL, NULL, 14, 1, '2022', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000104, 'Manajemen Risiko Perbankan dan Keuangan', 'Agus Sartono', 'BPFE Yogyakarta', '<p>Panduan identifikasi risiko kredit, risiko pasar, likuiditas, serta penerapan tata kelola perusahaan yang baik pada lembaga keuangan.</p>', NULL, NULL, 13, 4, '2020', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000105, 'Seni Fotografi Jalanan dan Dokumenter', 'Arbain Rambey', 'Kompas', '<p>Teknik menangkap momen candid di ruang publik, bercerita melalui rangkaian foto dokumenter, serta etika fotografi jurnalistik.</p>', NULL, NULL, 10, 2, '2020', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000106, 'Psikologi Kepribadian dan Perilaku Manusia', 'Alwisol', 'UMM Press', '<p>Mengulas berbagai aliran teori kepribadian mulai dari psikoanalisis, behaviorisme, hingga psikologi humanistik dalam memahami perilaku individu.</p>', NULL, NULL, 12, 3, '2025', 85, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000107, 'Pemrograman Backend dengan Go dan gRPC', 'Budi Santoso', 'Informatika Bandung', '<p>Membangun layanan mikro berkinerja tinggi menggunakan bahasa pemrograman Go, protokol gRPC, dan pengelolaan konkurensi goroutine.</p>', NULL, NULL, 15, 4, '2019', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000108, 'Senja di Pelabuhan Sunda Kelapa', 'Seno Gumira Ajidarma', 'Kepustakaan Populer Gramedia', '<p>Kumpulan cerita pendek yang memotret denyut kehidupan kota pelabuhan, kisah para perantau, dan kenangan masa silam.</p>', NULL, NULL, 11, 3, '2022', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000109, 'Ekonomi Pembangunan dan Kesejahteraan Sosial', 'Mudrajad Kuncoro', 'Erlangga', '<p>Analisis ketimpangan wilayah, pengentasan kemiskinan, pembangunan infrastruktur pedesaan, dan kebijakan ekonomi berkelanjutan.</p>', NULL, NULL, 13, 4, '2019', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000110, 'Teknik Ilustrasi Digital untuk Pemula', 'Yudha Pratama', 'Elex Media Komputindo', '<p>Langkah praktis menggambar karakter, pewarnaan digital, pencahayaan dramatis, dan komposisi ilustrasi menggunakan tablet grafis.</p>', NULL, NULL, 10, 2, '2022', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000111, 'Filosofi Hidup Tenang di Era Digital', 'Fahruddin Faiz', 'Mizan', '<p>Refleksi filosofis tentang cara menjaga kewarasan pikiran, membatasi distraksi informasi, dan menemukan kedamaian batin di tengah hiruk pikuk teknologi.</p>', NULL, NULL, 12, 5, '2025', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000112, 'Geologi Indonesia dan Mitigasi Bencana', 'Surono', 'ITB Press', '<p>Memahami struktur tektonik kepulauan Indonesia, aktivitas gunung berapi, patahan gempa, serta strategi mitigasi risiko bencana alam.</p>', NULL, NULL, 14, 4, '2026', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000113, 'Pengembangan Aplikasi Web dengan React dan TypeScript', 'Rizky Ramadhan', 'Pustaka Teknologi', '<p>Panduan membangun antarmuka web interaktif berbasis komponen, manajemen state modern, dan penerapan static typing dengan TypeScript.</p>', NULL, NULL, 15, 4, '2023', 85, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000114, 'Jejak Kuliner Rempah Jalur Sutra', 'Sisca Soewitomo', 'Gramedia Pustaka Utama', '<p>Menelusuri perpaduan budaya kuliner lintas bangsa melalui penggunaan rempah-rempah aromatik dalam hidangan tradisional Nusantara.</p>', NULL, NULL, 10, 2, '2021', 180, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000115, 'Strategi Negosiasi dan Resolusi Konflik', 'Rhenald Kasali', 'Gramedia Pustaka Utama', '<p>Pendekatan komunikasi konstruktif untuk menyelesaikan perselisihan di tempat kerja dan mencapai kesepakatan bisnis yang adil.</p>', NULL, NULL, 13, 5, '2024', 150, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000116, 'Rahasia Hutan Hujan Kalimantan', 'Endang Sukara', 'LIPI Press', '<p>Eksplorasi keanekaragaman hayati flora dan fauna langka di jantung hutan tropis Kalimantan serta upaya konservasinya.</p>', NULL, NULL, 14, 1, '2021', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000117, 'Kumpulan Puisi Hujan dan Kenangan', 'Joko Pinurbo', 'Gramedia Pustaka Utama', '<p>Antologi puisi kontemporer yang merangkai kata-kata sederhana menjadi perenungan mendalam tentang waktu, keluarga, dan kehidupan.</p>', NULL, NULL, 11, 3, '2024', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000118, 'Manajemen Operasional dan Kualitas Produksi', 'T. Hani Handoko', 'BPFE Yogyakarta', '<p>Konsep pengendalian mutu total, tata letak fasilitas produksi, penjadwalan kapasitas, dan efisiensi rantai nilai operasional.</p>', NULL, NULL, 13, 4, '2020', 180, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000119, 'Kecerdasan Buatan untuk Pengolahan Teks', 'Suyanto', 'Informatika Bandung', '<p>Membahas teknik tokenisasi, vektorisasi dokumen, klasifikasi teks, analisis sentimen, dan pencarian informasi berbasis kemiripan makna.</p>', NULL, NULL, 15, 5, '2020', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000120, 'Catatan Harian Seorang Dokter Desa', 'Dr. Gamal Albinsaid', 'Republika Penerbit', '<p>Kisah nyata pengabdian medis di daerah terpencil yang penuh tantangan, empati kemanusiaan, dan pelajaran berharga tentang kehidupan.</p>', NULL, NULL, 12, 3, '2024', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000121, 'Arsitektur Tradisional Rumah Adat Nusantara', 'Josef Prijotomo', 'Wastulangit', '<p>Kajian struktur kayu, filosofi ruang, dan kearifan ekologis pada berbagai arsitektur vernakular di seluruh penjuru Indonesia.</p>', NULL, NULL, 10, 2, '2023', 85, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000122, 'Sejarah Revolusi Industri dan Teknologi', 'Bambang Purwanto', 'Kompas', '<p>Perkembangan penemuan mesin uap, listrik, komputerisasi, hingga otomasi digital yang mengubah wajah peradaban manusia.</p>', NULL, NULL, 14, 1, '2026', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000123, 'Perencanaan Keuangan Pribadi dan Keluarga', 'Ligwina Hananto', 'Gramedia Pustaka Utama', '<p>Langkah praktis menyusun anggaran bulanan, dana darurat, proteksi asuransi, dan tujuan investasi jangka panjang bagi keluarga.</p>', NULL, NULL, 13, 5, '2020', 180, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000124, 'Misteri Kereta Malam Menuju Yogyakarta', 'Intan Paramaditha', 'Gramedia Pustaka Utama', '<p>Novel thriller psikologis berlatar perjalanan kereta api malam yang mempertemukan lima penumpang dengan rahasia masa lalu masing-masing.</p>', NULL, NULL, 11, 3, '2020', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000125, 'Sistem Tertanam dan Pemrograman Mikrokontroler ARM', 'Widodo Budiharto', 'Andi Offset', '<p>Panduan teknis perancangan perangkat keras berbasis ARM Cortex, antarmuka komunikasi serial, dan pemrograman sistem waktu nyata.</p>', NULL, NULL, 15, 5, '2023', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000126, 'Seni Kerajinan Batik dan Tenun Tradisional', 'Iwan Tirta', 'Gaya Favorit Press', '<p>Mengenal makna simbolis motif batik klasik, proses pewarnaan alam, serta pelestarian wastra tenun ikat Nusantara.</p>', NULL, NULL, 10, 2, '2024', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000127, 'Etika Penelitian dan Penulisan Karya Ilmiah', 'Didi Suryadi', 'Alfabeta', '<p>Pedoman menyusun artikel jurnal terakreditasi, menghindari plagiarisme, sitasi pustaka yang benar, dan integritas akademik.</p>', NULL, NULL, 14, 4, '2022', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000128, 'Psikologi Belajar dan Motivasi Siswa', 'Slameto', 'Rineka Cipta', '<p>Membahas gaya belajar individu, faktor internal dan eksternal keberhasilan akademik, serta strategi meningkatkan minat baca.</p>', NULL, NULL, 12, 3, '2019', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000129, 'Analisis Big Data dengan Apache Spark', 'Dedi Suryadi', 'Modula', '<p>Pengolahan dataset berskala besar secara terdistribusi menggunakan Apache Spark, pemrosesan aliran data, dan analitik prediktif.</p>', NULL, NULL, 15, 5, '2023', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000130, 'Pemasaran Konten dan Branding Media Sosial', 'Subiakto Priosoedarsono', 'Elex Media Komputindo', '<p>Membangun identitas merek yang kuat di platform digital melalui narasi konten yang relevan dan interaksi komunitas.</p>', NULL, NULL, 13, 5, '2022', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000131, 'Dongeng Nusantara: Kisah Kancil dan Penjaga Hutan', 'Murti Bunanta', 'Balai Pustaka', '<p>Kumpulan fabel binatang klasik untuk anak-anak yang mengajarkan kecerdikan, kejujuran, dan kepedulian terhadap sesama.</p>', NULL, NULL, 11, 4, '2025', 150, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000132, 'Astronomi Praktis: Mengamati Bintang dan Planet', 'Moedji Raharto', 'ITB Press', '<p>Panduan menggunakan teleskop pemula, membaca peta langit malam, serta mengenali rasi bintang yang tampak dari belahan bumi selatan.</p>', NULL, NULL, 14, 4, '2026', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000133, 'Desain Kemasan Produk Kreatif UMKM', 'Sri Julianti', 'Gramedia Pustaka Utama', '<p>Strategi merancang kemasan produk yang fungsional, ramah lingkungan, informatif, dan menarik minat pembeli di rak ritel.</p>', NULL, NULL, 10, 2, '2021', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000134, 'Kebijakan Publik dan Tata Kelola Pemerintahan', 'Miftah Thoha', 'Rajawali Pers', '<p>Analisis perumusan kebijakan publik, reformasi birokrasi, pelayanan masyarakat, dan akuntabilitas administrasi negara.</p>', NULL, NULL, 13, 4, '2024', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000135, 'Pemrograman Game 2D dan 3D dengan Unity', 'Rian Hidayat', 'Informatika Bandung', '<p>Dasar pembuatan mekanik permainan, fisika objek, animasi karakter, dan desain level interaktif menggunakan engine Unity dan C#.</p>', NULL, NULL, 15, 4, '2023', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000136, 'Sejarah Kesultanan Mataram Islam', 'H.J. de Graaf', 'Grafiti Press', '<p>Catatan historis perkembangan politik, kebudayaan, dan dinamika kekuasaan kerajaan-kerajaan di tanah Jawa abad ke-16 hingga ke-18.</p>', NULL, NULL, 14, 1, '2021', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000137, 'Mindfulness dan Ketenangan di Tengah Kesibukan', 'Reza Gunawan', 'KPG', '<p>Latihan kesadaran penuh dalam aktivitas sehari-hari untuk meredakan kecemasan, memperbaiki kualitas tidur, dan meningkatkan fokus.</p>', NULL, NULL, 12, 5, '2022', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000138, 'Jaringan Saraf Tiruan dan Pembelajaran Mendalam', 'Anto Satriyo Nugroho', 'Andi Offset', '<p>Penjelasan matematis dan implementasi perceptron, backpropagation, CNN, serta arsitektur jaringan saraf modern.</p>', NULL, NULL, 15, 5, '2026', 180, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000139, 'Langit Senja di Atas Danau Toba', 'Saut Situmorang', 'Bentang Pustaka', '<p>Roman keluarga yang berlatar keindahan alam Sumatera Utara, mengangkat nilai adat, persaudaraan, dan perjuangan meraih cita-cita.</p>', NULL, NULL, 11, 3, '2023', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000140, 'Manajemen Pajak dan Kepatuhan Fiskal Perusahaan', 'Mardiasmo', 'Andi Offset', '<p>Panduan perhitungan pajak penghasilan, pajak pertambahan nilai, perencanaan pajak yang legal, dan pelaporan perpajakan bisnis.</p>', NULL, NULL, 13, 4, '2022', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000141, 'Teknik Sablon dan Cetak Saring Modern', 'Wahyu Pratama', 'Bumi Aksara', '<p>Panduan praktis pembuatan desain cetak saring, pemilihan tinta tekstil, teknik afdruk screen, dan produksi merchandise kreatif.</p>', NULL, NULL, 10, 2, '2019', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000142, 'Filsafat Ilmu Pengetahuan dan Metode Ilmiah', 'Jujun S. Suriasumantri', 'Pustaka Sinar Harapan', '<p>Kajian ontologi, epistemologi, dan aksiologi ilmu pengetahuan sebagai landasan berpikir kritis dalam pengembangan riset.</p>', NULL, NULL, 14, 4, '2019', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000143, 'Administrasi Server Linux dan Keamanan Jaringan', 'Iwan Sofana', 'Informatika Bandung', '<p>Konfigurasi web server, DNS, mail server, firewall iptables, serta pemantauan performa sistem berbasis Ubuntu Server.</p>', NULL, NULL, 15, 4, '2025', 150, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000144, 'Seni Mengelola Emosi dan Empati Sosial', 'Nana Sutisna', 'Mizan', '<p>Panduan mengenali sinyal emosi diri, berkomunikasi tanpa kekerasan, serta membangun lingkungan kerja dan keluarga yang suportif.</p>', NULL, NULL, 12, 5, '2020', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000145, 'Koperasi dan Ekonomi Kerakyatan Indonesia', 'Sri-Edi Swasono', 'UI Press', '<p>Pemikiran dan implementasi badan usaha koperasi sebagai soko guru perekonomian nasional yang berkeadilan sosial.</p>', NULL, NULL, 13, 4, '2024', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000146, 'Petualangan Kapal Pinisi Melintasi Samudra', 'M. Ridwan Alimuddin', 'Kompas', '<p>Kisah pelayaran tradisional pelaut Bugis-Makassar mengarungi lautan Nusantara dengan kearifan navigasi bintang dan angin.</p>', NULL, NULL, 11, 3, '2026', 180, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000147, 'Kaligrafi dan Seni Ornamen Tradisional', 'Didin Sirojuddin', 'Pustaka Seni', '<p>Teknik penulisan huruf indah, proporsi garis, serta eksplorasi motif geometris dan flora dalam seni dekoratif.</p>', NULL, NULL, 10, 2, '2026', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000148, 'Biokimia Pangan dan Teknologi Pengolahan Hasil Pertanian', 'F.G. Winarno', 'Gramedia Pustaka Utama', '<p>Membahas komponen nutrisi bahan pangan, proses fermentasi, pengawetan alami, dan keamanan pangan industri.</p>', NULL, NULL, 14, 4, '2023', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000149, 'Pengujian Perangkat Lunak dan Quality Assurance', 'Eko Prasetyo', 'Andi Offset', '<p>Metodologi black-box dan white-box testing, penulisan test case, otomatisasi pengujian API, dan pelacakan bug aplikasi.</p>', NULL, NULL, 15, 4, '2022', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000150, 'Rahasia Sukses Bisnis Waralaba dan Kemitraan', 'Anang Sukandar', 'Elex Media Komputindo', '<p>Panduan menyusun standar operasional prosedur bisnis, sistem royalti, dan strategi ekspansi jaringan kemitraan usaha.</p>', NULL, NULL, 13, 5, '2023', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000151, 'Catatan Perjalanan Mendaki Atap Nusantara', 'Fiersa Besari', 'Mediakita', '<p>Kisah pendakian gunung-gunung tertinggi di Indonesia yang memadukan catatan alam, persahabatan, dan refleksi diri.</p>', NULL, NULL, 11, 3, '2025', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000152, 'Psikologi Industri dan Organisasi Modern', 'Ashar Sunyoto Munandar', 'UI Press', '<p>Analisis kepuasan kerja, motivasi karyawan, kepemimpinan organisasi, serta pencegahan kejenuhan kerja atau burnout.</p>', NULL, NULL, 12, 3, '2025', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000153, 'Desain Produk Industri dan Ergonomi', 'Imam Buchori Zainuddin', 'ITB Press', '<p>Prinsip perancangan produk fungsional yang mengutamakan kenyamanan anatomi manusia, estetika bentuk, dan efisiensi material.</p>', NULL, NULL, 10, 2, '2022', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000154, 'Sejarah Pers dan Jurnalisme Indonesia', 'Atmakusumah Astraatmadja', 'Kompas', '<p>Perjalanan surat kabar dan media massa di Indonesia sejak masa pergerakan kemerdekaan hingga era jurnalisme digital.</p>', NULL, NULL, 14, 1, '2026', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000155, 'Algoritma Optimasi dan Komputasi Evolusioner', 'Suyanto', 'Informatika Bandung', '<p>Membahas algoritma genetika, particle swarm optimization, ant colony, dan penerapannya dalam menyelesaikan masalah optimasi kompleks.</p>', NULL, NULL, 15, 5, '2019', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000156, 'Cerita Rakyat dari Tanah Papua dan Maluku', 'Murti Bunanta', 'Balai Pustaka', '<p>Kumpulan dongeng dan legenda tradisional dari wilayah timur Indonesia yang kaya akan nilai persaudaraan dan penghormatan terhadap alam.</p>', NULL, NULL, 11, 4, '2021', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000157, 'Manajemen Pemasaran Jasa dan Kepuasan Pelanggan', 'Fandy Tjiptono', 'Andi Offset', '<p>Strategi meningkatkan kualitas layanan, menangani keluhan pelanggan, dan membangun loyalitas konsumen pada sektor jasa.</p>', NULL, NULL, 13, 4, '2025', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000158, 'Budidaya Ikan Air Tawar Sistem Bioflok', 'Khairuman', 'AgroMedia Pustaka', '<p>Panduan teknis budidaya ikan lele dan nila hemat lahan dan air menggunakan teknologi mikroorganisme bioflok.</p>', NULL, NULL, 10, 2, '2020', 180, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000159, 'Kewarganegaraan dan Pendidikan Pancasila', 'Kaelan', 'Paradigma', '<p>Kajian nilai-nilai dasar Pancasila, hak dan kewajiban warga negara, demokrasi konstitusional, dan wawasan kebangsaan.</p>', NULL, NULL, 14, 4, '2025', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000160, 'Pengembangan Aplikasi Cross-Platform dengan Flutter', 'Eko Kurniawan Khannedy', 'Pustaka Teknologi', '<p>Membangun aplikasi mobile Android dan iOS dari satu basis kode menggunakan bahasa Dart dan widget interaktif Flutter.</p>', NULL, NULL, 15, 4, '2026', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000161, 'Seni Bertahan Hidup di Alam Bebas', 'Wanadri', 'Kompas', '<p>Panduan navigasi darat, membaca peta kontur, mendirikan bivak darurat, dan manajemen logistik saat beraktivitas di alam liar.</p>', NULL, NULL, 12, 5, '2023', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000162, 'Sastra Lisan dan Pantun Melayu Klasik', 'Tenas Effendy', 'Balai Pustaka', '<p>Dokumentasi kekayaan pantun nasihat, gurindam, dan ungkapan tradisional Melayu yang sarat nilai moral dan keindahan bahasa.</p>', NULL, NULL, 11, 3, '2019', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000163, 'Analisis Laporan Keuangan untuk Pengambilan Keputusan', 'Mamduh M. Hanafi', 'UPP STIM YKPN', '<p>Cara membaca neraca, laporan laba rugi, arus kas, serta menghitung rasio profitabilitas dan solvabilitas perusahaan.</p>', NULL, NULL, 13, 4, '2023', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000164, 'Teknik Animasi 2D dan Prinsip Gerak Karakter', 'Aryanto Yuniawan', 'Andi Offset', '<p>Mempelajari dua belas prinsip dasar animasi, pembuatan storyboard, keyframe, dan sinkronisasi gerak bibir karakter.</p>', NULL, NULL, 10, 2, '2020', 150, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000165, 'Mikrobiologi Lingkungan dan Pengolahan Limbah', 'Bibiana W. Lay', 'Rajawali Pers', '<p>Peran mikroorganisme dalam siklus biogeokimia, bioremediasi pencemaran tanah, dan pengolahan limbah cair ramah lingkungan.</p>', NULL, NULL, 14, 4, '2025', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000166, 'Keamanan Aplikasi Web dan Pencegahan Serangan OWASP', 'Onno W. Purbo', 'Andi Offset', '<p>Identifikasi dan mitigasi celah keamanan SQL Injection, Cross-Site Scripting, CSRF, dan pengamanan autentikasi pengguna.</p>', NULL, NULL, 15, 5, '2026', 85, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000167, 'Rumah Kaca dan Bayang-Bayang Kekuasaan', 'Pramoedya Ananta Toer', 'Lentera Dipantara', '<p>Novel sejarah yang menggambarkan dinamika pengawasan pemerintah kolonial terhadap aktivitas intelektual dan pergerakan rakyat.</p>', NULL, NULL, 11, 3, '2023', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000168, 'Strategi Membangun Tim Kerja yang Kolaboratif', 'Paulus Winarto', 'Elex Media Komputindo', '<p>Panduan membangun kepercayaan antar anggota tim, pembagian peran yang jelas, dan komunikasi efektif dalam proyek bersama.</p>', NULL, NULL, 13, 5, '2021', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000169, 'Pendidikan Karakter dan Budi Pekerti Anak', 'Doni Koesoema', 'Kanisius', '<p>Strategi menanamkan nilai kejujuran, empati, tanggung jawab, dan kemandirian pada anak di lingkungan keluarga maupun sekolah.</p>', NULL, NULL, 12, 3, '2020', 150, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000170, 'Kerajinan Kayu dan Furnitur Minimalis', 'Eddy S. Marizar', 'Media Pressindo', '<p>Pengenalan jenis kayu pertukangan, teknik sambungan kayu, penggunaan perkakas bengkel, dan finishing furnitur modern.</p>', NULL, NULL, 10, 2, '2022', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000171, 'Sejarah Diplomasi Indonesia di PBB', 'Ali Alatas', 'Kompas', '<p>Catatan perjuangan diplomasi luar negeri Indonesia dalam memperjuangkan kedaulatan negara dan perdamaian dunia di forum internasional.</p>', NULL, NULL, 14, 1, '2024', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000172, 'Sistem Basis Data NoSQL dan MongoDB', 'Abdul Kadir', 'Andi Offset', '<p>Konsep penyimpanan data berbasis dokumen JSON, perancangan skema fleksibel, indexing, dan agregasi data pada MongoDB.</p>', NULL, NULL, 15, 4, '2019', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000173, 'Jejak Langkah Sang Guru di Pelosok Negeri', 'Andrea Hirata', 'Bentang Pustaka', '<p>Kisah dedikasi seorang pengajar muda yang menghidupkan kembali semangat belajar anak-anak di sebuah desa terpencil.</p>', NULL, NULL, 11, 3, '2024', 200, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000174, 'Manajemen Ritel dan Merchandising Modern', 'Christina Whidya Utami', 'Salemba Empat', '<p>Pengelolaan toko ritel modern, tata letak display produk, manajemen persediaan barang, dan pengalaman belanja konsumen.</p>', NULL, NULL, 13, 4, '2019', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000175, 'Seni Meditasi dan Pernapasan Sehat', 'Dr. Handrawan Nadesul', 'Kompas', '<p>Panduan latihan relaksasi tubuh dan pikiran untuk menurunkan tekanan darah, meningkatkan imunitas, dan menjaga kebugaran.</p>', NULL, NULL, 12, 5, '2024', 150, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000176, 'Teknik Vokal dan Paduan Suara Harmonis', 'Joseph Kristanto', 'Pusat Musik Liturgi', '<p>Latihan pernapasan diafragma, artikulasi vokal, jangkauan nada, dan pembagian suara sopran, alto, tenor, serta bas.</p>', NULL, NULL, 10, 2, '2022', 85, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000177, 'Geografi Regional dan Sumber Daya Alam Indonesia', 'Bintarto', 'LP3ES', '<p>Kajian potensi sumber daya kelautan, kehutanan, pertambangan, dan persebaran penduduk di wilayah kepulauan Indonesia.</p>', NULL, NULL, 14, 4, '2022', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000178, 'Pemrograman Bahasa C dan C++ Tingkat Lanjut', 'Budi Raharjo', 'Informatika Bandung', '<p>Mendalami manajemen memori pointer, pemrograman berorientasi objek, template, dan standar pustaka STL dalam C++.</p>', NULL, NULL, 15, 4, '2020', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000179, 'Surat-Surat dari Kaki Gunung Merapi', 'Kuntowijoyo', 'Bentang Pustaka', '<p>Kumpulan cerita berlatar kehidupan masyarakat pedesaan Jawa yang memotret kearifan lokal dan perubahan zaman.</p>', NULL, NULL, 11, 3, '2026', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000180, 'Ekonomi Kreatif dan Industri Digital Masa Depan', 'Mari Elka Pangestu', 'Gramedia Pustaka Utama', '<p>Peluang pengembangan sektor desain, aplikasi, film, musik, dan kriya sebagai motor pertumbuhan ekonomi berbasis inovasi.</p>', NULL, NULL, 13, 5, '2021', 120, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000181, 'Komunikasi Efektif dalam Keluarga Modern', 'Elly Risman', 'Pustaka Keluarga', '<p>Panduan membangun dialog terbuka antara orang tua dan anak untuk menghadapi tantangan pergaulan di era media digital.</p>', NULL, NULL, 12, 3, '2026', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000182, 'Seni Membuat Keramik dan Gerabah Tradisional', 'Hilda Soemantri', 'Pustaka Seni', '<p>Proses pengolahan tanah liat, teknik pembentukan putar dan pilin, pelapisan glasir, hingga pembakaran tungku keramik.</p>', NULL, NULL, 10, 2, '2021', 150, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000183, 'Hukum Bisnis dan Perlindungan Konsumen', 'Ahmadi Miru', 'Rajawali Pers', '<p>Aspek hukum perjanjian kontrak dagang, hak kekayaan intelektual, penyelesaian sengketa bisnis, dan hak-hak konsumen.</p>', NULL, NULL, 14, 4, '2025', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000184, 'Pembelajaran Mesin untuk Prediksi Deret Waktu', 'Andi Wijaya', 'Informatika Bandung', '<p>Metode peramalan data penjualan, cuaca, dan harga pasar menggunakan model ARIMA, Prophet, dan jaringan LSTM.</p>', NULL, NULL, 15, 5, '2022', 150, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000185, 'Layar Terkembang di Lautan Biru', 'Sutan Takdir Alisjahbana', 'Balai Pustaka', '<p>Karya sastra klasik tentang semangat pembaruan, emansipasi perempuan, dan peran generasi muda dalam memajukan bangsa.</p>', NULL, NULL, 11, 3, '2025', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000186, 'Manajemen Kualitas Layanan Publik', 'Tjiptono', 'Andi Offset', '<p>Standar pelayanan prima, pengukuran indeks kepuasan masyarakat, dan inovasi sistem layanan publik berbasis digital.</p>', NULL, NULL, 13, 4, '2026', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000187, 'Pertolongan Pertama Psikologis saat Krisis', 'Ratna Djuwita', 'UI Press', '<p>Langkah pendampingan awal bagi individu yang mengalami tekanan emosional berat akibat peristiwa traumatis atau bencana.</p>', NULL, NULL, 12, 5, '2026', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000188, 'Desain Taman Rumah dan Lanskap Tropis', 'Siti Nurisjah', 'Penebar Swadaya', '<p>Penataan tanaman hias, elemen air, pencahayaan taman, dan pemilihan vegetasi peneduh untuk halaman rumah perkotaan.</p>', NULL, NULL, 10, 2, '2022', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000189, 'Sejarah Kebudayaan Islam di Nusantara', 'Azyumardi Azra', 'Kencana', '<p>Jaringan ulama, peran pesantren, akulturasi budaya lokal, dan perkembangan literasi keilmuan di kepulauan Nusantara.</p>', NULL, NULL, 14, 1, '2020', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000190, 'Arsitektur Sistem Terdistribusi dan Microservices', 'Dimas Pratama', 'Pustaka Teknologi', '<p>Pola komunikasi antar layanan, message broker, konsistensi data terdistribusi, dan ketahanan sistem skala besar.</p>', NULL, NULL, 15, 5, '2019', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000191, 'Prahara di Ujung Timur Nusantara', 'Remy Sylado', 'Gramedia Pustaka Utama', '<p>Novel berlatar sejarah yang mengisahkan persahabatan lintas budaya di tengah pergolakan sosial pada masa lampau.</p>', NULL, NULL, 11, 3, '2022', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000192, 'Audit Internal dan Pengendalian Manajemen', 'Sukrisno Agoes', 'Salemba Empat', '<p>Prosedur pemeriksaan laporan keuangan, evaluasi pengendalian internal perusahaan, dan pencegahan kecurangan akuntansi.</p>', NULL, NULL, 13, 4, '2022', 85, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000193, 'Kebiasaan Membaca dan Literasi Kritis', 'Najwa Shihab', 'Gramedia Pustaka Utama', '<p>Mengulas pentingnya budaya membaca buku untuk memperluas cakrawala berpikir, menyaring hoaks, dan menumbuhkan empati.</p>', NULL, NULL, 12, 5, '2020', 85, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000194, 'Teknik Menggambar Perspektif dan Sketsa Arsitektur', 'Francis D.K. Ching', 'Erlangga', '<p>Panduan menggambar perspektif satu titik, dua titik, dan tiga titik hilang untuk sketsa bangunan dan ruang interior.</p>', NULL, NULL, 10, 2, '2022', 100, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000195, 'Statistika Nonparametrik untuk Ilmu Sosial', 'Sidney Siegel', 'Gramedia Pustaka Utama', '<p>Metode analisis data ordinal dan nominal menggunakan uji Chi-Square, Mann-Whitney, dan korelasi peringkat Spearman.</p>', NULL, NULL, 14, 4, '2019', 165, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000196, 'Komputasi Awan dan Keamanan Data Perusahaan', 'Yudho Giri Sucahyo', 'UI Press', '<p>Strategi migrasi infrastruktur ke cloud, manajemen identitas dan akses, serta kepatuhan perlindungan data pribadi.</p>', NULL, NULL, 15, 5, '2020', 220, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000197, 'Cahaya di Balik Kabut Pagi', 'Habiburrahman El Shirazy', 'Republika Penerbit', '<p>Kisah inspiratif perjuangan seorang mahasiswa perantau dalam menjaga integritas, ketekunan belajar, dan nilai persahabatan.</p>', NULL, NULL, 11, 3, '2022', 150, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000198, 'Manajemen Strategis dan Keunggulan Bersaing', 'Fred R. David', 'Salemba Empat', '<p>Perumusan visi misi perusahaan, analisis lingkungan eksternal dan internal, serta evaluasi implementasi strategi bisnis.</p>', NULL, NULL, 13, 4, '2026', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000199, 'Gaya Hidup Minimalis dan Pengelolaan Barang', 'Fumio Sasaki', 'Gramedia Pustaka Utama', '<p>Panduan menyederhanakan kepemilikan barang, mengurangi konsumsi berlebihan, dan menciptakan ruang hidup yang lebih lapang.</p>', NULL, NULL, 12, 5, '2021', 250, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000200, 'Panduan Praktis Barista dan Seni Menyeduh Kopi', 'Adi Taroepratjeka', 'AgroMedia Pustaka', '<p>Mengenal karakteristik biji kopi Nusantara, tingkat sangrai, metode seduh manual V60, espresso, dan teknik latte art.</p>', NULL, NULL, 10, 2, '2026', 135, '2026-12-04 11:24:00', '2026-12-04 11:24:00'),
(2026120400000201, 'Jejak Angin di Lembah Baliem', 'Ayu Utami', 'Kepustakaan Populer Gramedia', '<p>Kisah petualangan seorang antropolog muda yang menemukan catatan rahasia di pedalaman pegunungan Papua.</p>', NULL, NULL, 10, 4, '2022', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000202, 'Rumah di Ujung Dermaga Tua', 'Tere Liye', 'Sabak Grip Nusantara', '<p>Drama keluarga yang berlatar kota pelabuhan kecil tentang pengorbanan seorang nelayan demi pendidikan anak-anaknya.</p>', NULL, NULL, 10, 17, '2025', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000203, 'Bayang-Bayang di Balik Tirai Hujan', 'Eka Kurniawan', 'Gramedia Pustaka Utama', '<p>Novel misteri berbalut sejarah lokal yang mengikuti jejak hilangnya seorang wartawan pada akhir tahun 1980-an.</p>', NULL, NULL, 10, 29, '2021', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000204, 'Senandung Ombak Laut Banda', 'Dee Lestari', 'Bentang Pustaka', '<p>Perjalanan dua sahabat melintasi kepulauan rempah untuk menelusuri warisan musik tradisional yang hampir punah.</p>', NULL, NULL, 10, 20, '2024', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000205, 'Kabut Pagi di Kaki Merbabu', 'Ahmad Tohari', 'Gramedia Pustaka Utama', '<p>Potret kehidupan petani lereng gunung yang berjuang mempertahankan lahan pertanian dan kearifan adat desa.</p>', NULL, NULL, 10, 26, '2024', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000206, 'Lentera di Tengah Badai', 'Habiburrahman El Shirazy', 'Republika Penerbit', '<p>Perjuangan mahasiswa Indonesia di perantauan yang menghadapi ujian hidup, persahabatan, dan pencarian makna pengabdian.</p>', NULL, NULL, 10, 27, '2025', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000207, 'Rahasia Jam Pasir Kuno', 'Ziggy Zezsyazeoviennazabrizkie', 'Grasindo', '<p>Novel fantasi remaja tentang sekelompok sahabat yang menemukan lorong waktu di balik lemari perpustakaan sekolah.</p>', NULL, NULL, 10, 25, '2026', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000208, 'Purnama di Atas Bukit Menoreh', 'S.H. Mintardja', 'Kedaulatan Rakyat', '<p>Kisah silat berlatar sejarah kerajaan Mataram yang menjunjung tinggi nilai kesatriaan, keadilan, dan persaudaraan.</p>', NULL, NULL, 10, 15, '2021', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000209, 'Kumpulan Cerita dari Kota Hujan', 'Seno Gumira Ajidarma', 'Kepustakaan Populer Gramedia', '<p>Dua puluh cerita pendek yang memotret kesunyian, pertemuan tak terduga, dan dinamika warga kota di malam hari.</p>', NULL, NULL, 11, 20, '2020', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000210, 'Secangkir Teh di Beranda Sore', 'Sapardi Djoko Damono', 'Gramedia Pustaka Utama', '<p>Antologi kisah singkat penuh kehangatan mengenai kenangan masa kecil, keluarga, dan percakapan sederhana.</p>', NULL, NULL, 11, 10, '2026', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000211, 'Dongeng Sebelum Tidur dari Nusantara', 'Murti Bunanta', 'Balai Pustaka', '<p>Kumpulan cerita pendek rakyat pilihan dari berbagai pulau yang mengajarkan kejujuran dan kepedulian alam.</p>', NULL, NULL, 11, 15, '2020', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000212, 'Catatan dari Gerbong Kereta Ekspres', 'Agus Noor', 'Bentang Pustaka', '<p>Cerita-cerita pendek satir dan menyentuh tentang para penumpang kereta api dengan beragam tujuan hidup.</p>', NULL, NULL, 11, 22, '2022', 120, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000213, 'Pelangi di Balik Jendela Kelas', 'Clara Ng', 'Gramedia Pustaka Utama', '<p>Kumpulan cerita inspiratif anak-anak sekolah dasar yang penuh imajinasi, persahabatan, dan rasa ingin tahu.</p>', NULL, NULL, 11, 13, '2022', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000214, 'Suara-Suara dari Pasar Tradisional', 'Putu Wijaya', 'Balai Pustaka', '<p>Potret humanis kehidupan para pedagang kecil dan pembeli yang dirangkai dalam kisah pendek penuh makna.</p>', NULL, NULL, 11, 30, '2022', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000215, 'Jejak Kaki di Pasir Pantai Selatan', 'Kuntowijoyo', 'Bentang Pustaka', '<p>Antologi cerpen bernuansa religius dan budaya Jawa yang menggugah perenungan tentang kehidupan manusia.</p>', NULL, NULL, 11, 24, '2024', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000216, 'Surat Cinta yang Tak Pernah Terkirim', 'Boy Candra', 'Mediakita', '<p>Kisah romansa tentang dua insan yang terpisah jarak dan waktu namun tetap menyimpan harapan untuk kembali bertemu.</p>', NULL, NULL, 12, 24, '2022', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000217, 'Pertemuan di Stasiun Tugu', 'Ika Natassa', 'Gramedia Pustaka Utama', '<p>Roman perkotaan modern mengenai dua profesional muda yang dipertemukan oleh ketidaksengajaan di tengah kesibukan.</p>', NULL, NULL, 12, 18, '2024', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000218, 'Musim Semi di Kyoto', 'Ilana Tan', 'Gramedia Pustaka Utama', '<p>Kisah cinta lembut berlatar gugurnya bunga sakura tentang keberanian membuka hati setelah kehilangan.</p>', NULL, NULL, 12, 10, '2023', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000219, 'Janji di Bawah Langit Senja', 'Fiersa Besari', 'Mediakita', '<p>Novel romantis tentang perjalanan mendaki gunung bersama yang mengubah persahabatan menjadi ikatan hati.</p>', NULL, NULL, 12, 29, '2025', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000220, 'Rindu yang Tertinggal di Pelabuhan', 'Asma Nadia', 'Republika Penerbit', '<p>Drama percintaan dan kesetiaan keluarga yang diuji oleh penugasan jarak jauh di seberang samudra.</p>', NULL, NULL, 12, 10, '2020', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000221, 'Nada Cinta dalam Diam', 'Wulanfadi', 'GagasMedia', '<p>Kisah remaja SMA tentang kekaguman dalam diam, persahabatan, dan keberanian mengungkapkan perasaan.</p>', NULL, NULL, 12, 12, '2023', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000222, 'Dua Hati Satu Tujuan', 'Tere Liye', 'Sabak Grip Nusantara', '<p>Roman dewasa tentang proses saling memahami, memaafkan perbedaan, dan membangun komitmen rumah tangga.</p>', NULL, NULL, 12, 3, '2023', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000223, 'Bangkit dari Titik Terendah', 'Merry Riana', 'Gramedia Pustaka Utama', '<p>Kisah nyata dan panduan praktis mengubah kegagalan menjadi batu loncatan menuju kesuksesan hidup.</p>', NULL, NULL, 13, 18, '2023', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000224, 'Mimpi Sejuta Dolar dari Nol', 'Bong Chandra', 'Elex Media Komputindo', '<p>Strategi membangun mentalitas pantang menyerah, keberanian mengambil peluang, dan disiplin mencapai target.</p>', NULL, NULL, 13, 14, '2024', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000225, 'Berani Bermimpi Besar', 'Ahmad Fuadi', 'Gramedia Pustaka Utama', '<p>Kumpulan refleksi dan prinsip hidup man jadda wajada untuk generasi muda yang sedang merintis masa depan.</p>', NULL, NULL, 13, 29, '2023', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000226, 'Energi Positif Setiap Hari', 'Andrie Wongso', 'AW Publishing', '<p>Kumpulan kutipan penyemangat dan kisah inspiratif singkat untuk menjaga optimisme dalam menghadapi tantangan kerja.</p>', NULL, NULL, 13, 30, '2024', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000227, 'Menembus Batas Kemampuan Diri', 'Tung Desem Waringin', 'Gramedia Pustaka Utama', '<p>Panduan meningkatkan kepercayaan diri, fokus pada solusi, dan konsistensi tindakan dalam meraih prestasi.</p>', NULL, NULL, 13, 28, '2023', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000228, 'Langkah Kecil Menuju Puncak', 'Ippho Santosa', 'Elex Media Komputindo', '<p>Motivasi praktis mengenai kekuatan kebiasaan baik, percepatan rezeki, dan menjaga semangat belajar.</p>', NULL, NULL, 13, 30, '2023', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000229, 'Jangan Takut Gagal Sebelum Mencoba', 'Rhenald Kasali', 'Mizan', '<p>Dorongan bagi anak muda untuk keluar dari zona nyaman, beradaptasi dengan perubahan, dan berani berinovasi.</p>', NULL, NULL, 13, 17, '2026', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000230, 'Kejayaan Majapahit dan Sumpah Palapa', 'Slamet Muljana', 'LKiS', '<p>Kajian sejarah politik, diplomasi wilayah Nusantara, serta tata pemerintahan pada era Mahapatih Gajah Mada.</p>', NULL, NULL, 14, 19, '2021', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000231, 'Sejarah Maritim Bugis Makassar', 'Christian Pelras', 'Kepustakaan Populer Gramedia', '<p>Menelusuri tradisi pelayaran, pembuatan kapal pinisi, dan jaringan perdagangan pelaut Sulawesi di Asia Tenggara.</p>', NULL, NULL, 14, 27, '2020', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000232, 'Perang Diponegoro dan Perlawanan Tanah Jawa', 'Peter Carey', 'Kepustakaan Populer Gramedia', '<p>Catatan historis mendalam mengenai latar belakang, strategi gerilya, dan dampak Perang Jawa 1825-1830.</p>', NULL, NULL, 14, 29, '2025', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000233, 'Sejarah Kota Tua Batavia', 'Adolf Heuken', 'Cipta Loka Caraka', '<p>Dokumentasi arsitektur, tata kota, dan dinamika sosial masyarakat pelabuhan Sunda Kelapa hingga Batavia.</p>', NULL, NULL, 14, 23, '2024', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000234, 'Sumpah Pemuda 1928: Tonggak Persatuan Bangsa', 'Anhar Gonggong', 'Balai Pustaka', '<p>Kronologi kongres pemuda pertama dan kedua yang melahirkan ikrar satu tanah air, satu bangsa, dan satu bahasa.</p>', NULL, NULL, 14, 16, '2021', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000235, 'Jejak Kerajaan Kutai dan Tarumanegara', 'Nugroho Notosusanto', 'Balai Pustaka', '<p>Pembahasan prasasti-prasasti tertua di Indonesia sebagai bukti awal peradaban aksara dan pemerintahan kerajaan.</p>', NULL, NULL, 14, 29, '2021', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000236, 'Sejarah Perkeretaapian di Indonesia', 'Tim Telaga Bakti Nusantara', 'Asosiasi Perkeretaapian', '<p>Perkembangan pembangunan jalur rel kereta api sejak era kolonial hingga modernisasi transportasi massal nasional.</p>', NULL, NULL, 14, 21, '2025', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000237, 'Pemrograman Backend Modern dengan Node.js', 'Eko Kurniawan Khannedy', 'Pustaka Teknologi', '<p>Panduan membangun RESTful API, autentikasi JWT, integrasi database PostgreSQL, dan pengujian unit dengan Node.js.</p>', NULL, NULL, 15, 22, '2023', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000238, 'Mastering Python untuk Otomasi dan Scripting', 'Budi Raharjo', 'Informatika Bandung', '<p>Teknik otomatisasi tugas harian, pengolahan file CSV/Excel, web scraping, dan pemrograman berorientasi objek dengan Python.</p>', NULL, NULL, 15, 9, '2024', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000239, 'Pengembangan Aplikasi Web dengan Next.js', 'Rizky Ramadhan', 'Pustaka Teknologi', '<p>Membangun aplikasi web fullstack modern dengan Server-Side Rendering, App Router, dan optimasi performa.</p>', NULL, NULL, 15, 22, '2022', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000240, 'Panduan Lengkap Git dan Kolaborasi Tim', 'Sandhika Galih', 'Informatika Bandung', '<p>Memahami alur kerja branching, merging, pull request, penyelesaian konflik kode, dan manajemen repositori GitHub.</p>', NULL, NULL, 15, 26, '2025', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000241, 'Pemrograman Berorientasi Objek dengan Java', 'Abdul Kadir', 'Andi Offset', '<p>Konsep kelas, objek, pewarisan, polimorfisme, enkapsulasi, serta penanganan eksepsi pada bahasa pemrograman Java.</p>', NULL, NULL, 15, 23, '2023', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000242, 'Membangun Microservices dengan Go', 'Budi Santoso', 'Modula', '<p>Arsitektur layanan terdistribusi menggunakan bahasa Go, komunikasi gRPC, message broker RabbitMQ, dan Docker.</p>', NULL, NULL, 15, 14, '2021', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000243, 'Dasar-Dasar Pemrograman Rust untuk Sistem Aman', 'Dimas Pratama', 'Andi Offset', '<p>Mempelajari konsep ownership, borrowing, lifetime, dan konkurensi aman tanpa garbage collector menggunakan Rust.</p>', NULL, NULL, 15, 27, '2022', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000244, 'Optimasi Query SQL dan Perancangan Database', 'Rinaldi Munir', 'Informatika Bandung', '<p>Teknik indexing, normalisasi, query execution plan, transaksi ACID, dan optimasi performa pada MySQL dan PostgreSQL.</p>', NULL, NULL, 15, 2, '2021', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000245, 'Strategi Pembelajaran Aktif di Abad 21', 'Wina Sanjaya', 'Kencana', '<p>Metode pengajaran interaktif berbasis proyek, diskusi kolaboratif, dan pemanfaatan media digital di ruang kelas.</p>', NULL, NULL, 16, 15, '2026', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000246, 'Kurikulum Merdeka dan Asesmen Diagnostik', 'Mulyasa', 'Remaja Rosdakarya', '<p>Panduan bagi pendidik dalam merancang modul ajar berdiferensiasi sesuai minat dan kemampuan peserta didik.</p>', NULL, NULL, 16, 30, '2023', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000247, 'Psikologi Pendidikan untuk Guru Profesional', 'Muhibbin Syah', 'Remaja Rosdakarya', '<p>Pemahaman proses kognitif siswa, teori belajar konstruktivisme, serta cara mengatasi kesulitan belajar di sekolah.</p>', NULL, NULL, 16, 30, '2021', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000248, 'Evaluasi Hasil Belajar dan Penyusunan Instrumen Tes', 'Suharsimi Arikunto', 'Bumi Aksara', '<p>Teknik menyusun soal evaluasi yang valid dan reliabel, analisis butir soal, serta penilaian berbasis kompetensi.</p>', NULL, NULL, 16, 23, '2023', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000249, 'Manajemen Sekolah dan Kepemimpinan Kepala Sekolah', 'E. Mulyasa', 'Remaja Rosdakarya', '<p>Tata kelola administrasi pendidikan, pengembangan profesionalisme guru, dan kemitraan sekolah dengan orang tua.</p>', NULL, NULL, 16, 17, '2026', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00');
INSERT INTO `bukus` (`id`, `judul_buku`, `penulis`, `penerbit`, `description`, `cover`, `code_buku`, `category_id`, `rack_id`, `tahun_terbit`, `stock`, `created_at`, `updated_at`) VALUES
(2026120400000250, 'Media Pembelajaran Digital dan Gamifikasi', 'Azhar Arsyad', 'Rajawali Pers', '<p>Pemanfaatan kuis interaktif, video edukasi, dan elemen permainan untuk meningkatkan keterlibatan siswa dalam belajar.</p>', NULL, NULL, 16, 26, '2023', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000251, 'Pendidikan Inklusif dan Ramah Anak', 'Tarmansyah', 'Depdiknas Press', '<p>Pendekatan pedagogis yang menghargai keberagaman latar belakang dan kebutuhan khusus setiap peserta didik.</p>', NULL, NULL, 16, 22, '2020', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000252, 'Analisis Laporan Keuangan Perusahaan Publik', 'Mamduh M. Hanafi', 'UPP STIM YKPN', '<p>Panduan membaca rasio likuiditas, solvabilitas, profitabilitas, dan valuasi saham untuk investor maupun manajer.</p>', NULL, NULL, 17, 11, '2023', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000253, 'Manajemen Rantai Pasok dan Logistik Modern', 'I Nyoman Pujawan', 'Andi Offset', '<p>Strategi pengelolaan persediaan gudang, distribusi transportasi, pengadaan barang, dan efisiensi rantai nilai.</p>', NULL, NULL, 17, 15, '2025', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000254, 'Ekonomi Makro Indonesia dan Kebijakan Moneter', 'Boediono', 'BPFE Yogyakarta', '<p>Pembahasan inflasi, suku bunga, nilai tukar rupiah, kebijakan fiskal, dan pertumbuhan ekonomi nasional.</p>', NULL, NULL, 17, 9, '2023', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000255, 'Model Bisnis Kanvas untuk UMKM Digital', 'Rhenald Kasali', 'Gramedia Pustaka Utama', '<p>Langkah praktis memetakan proposisi nilai, segmen pelanggan, saluran distribusi, dan arus pendapatan usaha.</p>', NULL, NULL, 17, 14, '2026', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000256, 'Manajemen Pemasaran Strategis', 'Fandy Tjiptono', 'Andi Offset', '<p>Analisis segmentasi pasar, penentuan posisi merek, strategi penetapan harga, dan kepuasan pelanggan.</p>', NULL, NULL, 17, 3, '2025', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000257, 'Akuntansi Keuangan Menengah', 'Zaki Baridwan', 'BPFE Yogyakarta', '<p>Standar pencatatan aset, liabilitas, ekuitas, pengakuan pendapatan, serta penyusunan laporan arus kas.</p>', NULL, NULL, 17, 29, '2023', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000258, 'Kewirausahaan Sosial dan Ekonomi Berkelanjutan', 'Bambang Ismawan', 'LP3ES', '<p>Membangun unit usaha yang tidak hanya mengejar keuntungan finansial tetapi juga memberdayakan masyarakat lokal.</p>', NULL, NULL, 17, 4, '2021', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000259, 'Psikologi Sosial dan Dinamika Kelompok', 'Sarlito Wirawan Sarwono', 'Rajawali Pers', '<p>Mengulas konformitas sosial, prasangka, kepemimpinan kelompok, perilaku prososial, dan pengaruh media massa.</p>', NULL, NULL, 18, 5, '2023', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000260, 'Memahami Luka Batin dan Pemulihan Diri', 'Adjie Santosoputro', 'TransMedia Pustaka', '<p>Panduan psikologis mengenali trauma masa lalu, menerima emosi negatif, dan membangun ketangguhan mental.</p>', NULL, NULL, 18, 3, '2020', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000261, 'Psikologi Kognitif: Memori, Bahasa, dan Penalaran', 'Robert L. Solso', 'Erlangga', '<p>Bagaimana otak manusia memproses informasi, menyimpan ingatan jangka panjang, dan mengambil keputusan.</p>', NULL, NULL, 18, 19, '2024', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000262, 'Psikologi Kepribadian Timur dan Barat', 'Alwisol', 'UMM Press', '<p>Perbandingan teori kepribadian modern dengan pandangan psikologi humanistik dan transpersonal.</p>', NULL, NULL, 18, 20, '2026', 120, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000263, 'Mengatasi Kecemasan Sosial di Era Modern', 'Ratna Djuwita', 'UI Press', '<p>Teknik terapi perilaku kognitif sederhana untuk meredakan rasa cemas berlebihan saat berinteraksi sosial.</p>', NULL, NULL, 18, 8, '2020', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000264, 'Psikologi Industri dan Kepuasan Kerja', 'Ashar Sunyoto Munandar', 'UI Press', '<p>Faktor motivasi karyawan, pencegahan kejenuhan kerja, dan penciptaan iklim organisasi yang sehat.</p>', NULL, NULL, 18, 2, '2026', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000265, 'Kecerdasan Emosional dalam Hubungan Keluarga', 'Elly Risman', 'Pustaka Keluarga', '<p>Cara mengelola amarah, membangun empati antar pasangan, dan komunikasi sehat dengan anak remaja.</p>', NULL, NULL, 18, 9, '2025', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000266, 'Pengantar Kecerdasan Buatan dan Visi Komputer', 'Suyanto', 'Informatika Bandung', '<p>Konsep pembelajaran mendalam, pengenalan pola citra, deteksi objek waktu nyata, dan aplikasinya di industri.</p>', NULL, NULL, 19, 5, '2020', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000267, 'Energi Terbarukan dan Teknologi Panel Surya', 'Agus Kurniawan', 'Andi Offset', '<p>Prinsip kerja sel fotovoltaik, perancangan sistem pembangkit listrik tenaga surya skala rumah tangga, dan penyimpanan baterai.</p>', NULL, NULL, 19, 22, '2024', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000268, 'Astronomi Modern dan Kosmologi', 'Moedji Raharto', 'ITB Press', '<p>Membahas kelahiran bintang, lubang hitam, galaksi Bima Sakti, dan perkembangan teleskop antariksa.</p>', NULL, NULL, 19, 25, '2026', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000269, 'Bioteknologi Pangan dan Pertanian Modern', 'F.G. Winarno', 'Gramedia Pustaka Utama', '<p>Pemanfaatan rekayasa genetika tanaman tahan hama, kultur jaringan, dan fermentasi mikroba pangan.</p>', NULL, NULL, 19, 23, '2025', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000270, 'Internet of Things untuk Smart Home', 'Widodo Budiharto', 'Andi Offset', '<p>Proyek praktis merancang sistem otomasi rumah berbasis mikrokontroler ESP32, sensor suhu, dan kendali jarak jauh.</p>', NULL, NULL, 19, 18, '2021', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000271, 'Fisika Kuantum untuk Pemula', 'Mikrajuddin Abdullah', 'ITB Press', '<p>Penjelasan konseptual mengenai dualitas gelombang-partikel, prinsip ketidakpastian, dan komputasi kuantum.</p>', NULL, NULL, 19, 19, '2021', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000272, 'Teknologi Blockchain dan Keamanan Data', 'Onno W. Purbo', 'Andi Offset', '<p>Cara kerja buku besar terdistribusi, fungsi hash kriptografis, smart contract, dan validasi transaksi digital.</p>', NULL, NULL, 19, 29, '2025', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000273, 'Prinsip Dasar Desain Grafis dan Tata Letak', 'Danton Sihombing', 'Gramedia Pustaka Utama', '<p>Panduan menyusun komposisi visual, keseimbangan ruang kosong, hierarki tipografi, dan harmoni warna.</p>', NULL, NULL, 20, 10, '2020', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000274, 'Desain UI/UX Aplikasi Mobile Modern', 'Budi Sutedjo', 'Andi Offset', '<p>Proses riset pengguna, pembuatan wireframe, design system, prototipe interaktif, dan pengujian kegunaan.</p>', NULL, NULL, 20, 22, '2021', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000275, 'Sejarah Seni Lukis dan Patung Nusantara', 'Sanento Yuliman', 'Dewan Kesenian Jakarta', '<p>Perjalanan estetika seni rupa Indonesia dari relief candi klasik hingga gerakan seni lukis modern.</p>', NULL, NULL, 20, 26, '2026', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000276, 'Teknik Fotografi Lanskap dan Arsitektur', 'Darwis Triadi', 'Gramedia Pustaka Utama', '<p>Pengaturan komposisi garis perspektif, pemanfaatan cahaya golden hour, dan teknik long exposure.</p>', NULL, NULL, 20, 10, '2024', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000277, 'Arsitektur Berkelanjutan dan Bangunan Hijau', 'Josef Prijotomo', 'Wastulangit', '<p>Konsep desain bangunan hemat energi yang memaksimalkan ventilasi silang, pencahayaan alami, dan material lokal.</p>', NULL, NULL, 20, 13, '2026', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000278, 'Seni Kerajinan Batik Tulis dan Pewarna Alam', 'Iwan Tirta', 'Gaya Favorit Press', '<p>Dokumentasi filosofi motif batik klasik pedalaman dan pesisir serta teknik pewarnaan dari ekstrak tumbuhan.</p>', NULL, NULL, 20, 17, '2026', 120, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000279, 'Sinematografi: Bahasa Visual dalam Film', 'Garin Nugroho', 'Kompas', '<p>Memahami sudut pengambilan kamera, pergerakan lensa, pencahayaan dramatis, dan penyuntingan adegan film.</p>', NULL, NULL, 20, 13, '2020', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000280, 'Filsafat Stoisisme untuk Ketenangan Batin', 'Henry Manampiring', 'Kompas', '<p>Penerapan prinsip dikotomi kendali dalam menghadapi tekanan pekerjaan, kritik sosial, dan ketidakpastian hidup.</p>', NULL, NULL, 21, 13, '2020', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000281, 'Pengantar Filsafat Ilmu dan Logika', 'Jujun S. Suriasumantri', 'Pustaka Sinar Harapan', '<p>Kajian dasar mengenai hakikat pengetahuan, penalaran deduktif dan induktif, serta etika keilmuan.</p>', NULL, NULL, 21, 27, '2022', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000282, 'Filsafat Etika dan Moralitas Publik', 'K. Bertens', 'Kanisius', '<p>Pembahasan aliran-aliran etika klasik dan kontemporer dalam menjawab dilema moral kehidupan modern.</p>', NULL, NULL, 21, 30, '2026', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000283, 'Sejarah Filsafat Barat dari Yunani Kuno', 'Franz Magnis-Suseno', 'Gramedia Pustaka Utama', '<p>Tinjauan pemikiran Socrates, Plato, Aristoteles, hingga filsuf era pencerahan yang membentuk peradaban modern.</p>', NULL, NULL, 21, 1, '2024', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000284, 'Filsafat Nusantara dan Kearifan Lokal', 'Fahruddin Faiz', 'Mizan', '<p>Menggali nilai-nilai kebijaksanaan hidup dari tradisi pemikiran dan ungkapan filosofis masyarakat Indonesia.</p>', NULL, NULL, 21, 11, '2025', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000285, 'Logika Berpikir Kritis dan Sesat Pikir', 'Rocky Gerung', 'Pustaka Pelajar', '<p>Panduan mengenali kelemahan argumen, membangun struktur logika yang sehat, dan berdiskusi secara rasional.</p>', NULL, NULL, 21, 15, '2022', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000286, 'Eksistensialisme dan Kebebasan Manusia', 'Sartono Kartodirdjo', 'UI Press', '<p>Refleksi filosofis mengenai makna keberadaan individu, kebebasan memilih, dan tanggung jawab sosial.</p>', NULL, NULL, 21, 16, '2023', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000287, 'Sejarah Peradaban Islam di Nusantara', 'Azyumardi Azra', 'Kencana', '<p>Kajian masuknya Islam melalui jalur perdagangan damai, peran Wali Songo, dan perkembangan tradisi pesantren.</p>', NULL, NULL, 22, 20, '2026', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000288, 'Spiritualitas dan Kedamaian Hati di Era Modern', 'Komaruddin Hidayat', 'Mizan', '<p>Refleksi keagamaan tentang pentingnya menjaga kejernihan hati, toleransi, dan kepedulian antar sesama.</p>', NULL, NULL, 22, 5, '2024', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000289, 'Tafsir Nilai-Nilai Kemanusiaan Universal', 'Quraish Shihab', 'Lentera Hati', '<p>Pesan-pesan moral tentang keadilan, kasih sayang, kejujuran, dan keharmonisan hidup bermasyarakat.</p>', NULL, NULL, 22, 7, '2023', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000290, 'Akhlak Mulia dalam Kehidupan Sehari-hari', 'Buya Hamka', 'Gema Insani', '<p>Pembahasan klasik mengenai pembentukan budi pekerti luhur, kerendahan hati, dan keteguhan prinsip.</p>', NULL, NULL, 22, 11, '2023', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000291, 'Dialog Lintas Iman dan Kerukunan Bangsa', 'Franz Magnis-Suseno', 'Kanisius', '<p>Pemikiran tentang pentingnya saling menghormati perbedaan keyakinan demi merawat persatuan Indonesia.</p>', NULL, NULL, 22, 8, '2025', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000292, 'Tasawuf Modern dan Kebahagiaan Sejati', 'Buya Hamka', 'Republika Penerbit', '<p>Panduan menyucikan jiwa dari sifat serakah dan menemukan ketenteraman batin di tengah aktivitas duniawi.</p>', NULL, NULL, 22, 18, '2023', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000293, 'Etika Lingkungan dalam Perspektif Spiritualitas', 'Emil Salim', 'UI Press', '<p>Tanggung jawab moral manusia sebagai penjaga kelestarian alam dan keseimbangan ekosistem bumi.</p>', NULL, NULL, 22, 7, '2025', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000294, 'Panduan Gizi Seimbang dan Nutrisi Harian', 'Dr. Tan Shot Yen', 'Kompas', '<p>Edukasi memilih bahan makanan alami bergizi tinggi, mengatur porsi makan, dan mengurangi konsumsi gula berlebih.</p>', NULL, NULL, 23, 2, '2025', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000295, 'Olahraga Lari dan Kesehatan Jantung', 'Dr. Tirta Mandira', 'Gramedia Pustaka Utama', '<p>Panduan memulai latihan lari bagi pemula, teknik pernapasan, pemanasan, dan pencegahan cedera otot.</p>', NULL, NULL, 23, 30, '2026', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000296, 'Tidur Berkualitas dan Ritme Sirkadian Tubuh', 'Dr. Handrawan Nadesul', 'Kompas', '<p>Memahami siklus tidur alami manusia, dampak kurang tidur terhadap imunitas, dan kebiasaan sebelum tidur.</p>', NULL, NULL, 23, 15, '2026', 120, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000297, 'Pertolongan Pertama pada Kecelakaan Sehari-hari', 'Palang Merah Indonesia', 'PMI Press', '<p>Langkah penanganan darurat luka ringan, luka bakar, keseleo, pingsan, dan teknik resusitasi dasar.</p>', NULL, NULL, 23, 16, '2025', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000298, 'Yoga dan Latihan Pernapasan untuk Pemula', 'Reza Gunawan', 'KPG', '<p>Gerakan peregangan tubuh sederhana dan teknik pernapasan diafragma untuk meredakan ketegangan otot.</p>', NULL, NULL, 23, 5, '2025', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000299, 'Kesehatan Mata dan Ergonomi Kerja di Depan Layar', 'Dr. Gamal Albinsaid', 'Republika Penerbit', '<p>Cara mencegah kelelahan mata digital, mengatur postur duduk kerja, dan latihan peregangan setiap jam.</p>', NULL, NULL, 23, 7, '2026', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000300, 'Pencegahan Penyakit Metabolik sejak Usia Muda', 'Dr. Tan Shot Yen', 'Kompas', '<p>Strategi menjaga kadar gula darah, kolesterol, dan tekanan darah melalui pola makan sehat dan aktivitas fisik.</p>', NULL, NULL, 23, 29, '2021', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000301, 'Biografi Mohammad Hatta: Pejuang dan Pemikir', 'Deliar Noer', 'LP3ES', '<p>Kisah perjalanan hidup proklamator kemerdekaan Indonesia, keteladanan integritas, dan kecintaannya pada buku.</p>', NULL, NULL, 24, 22, '2026', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000302, 'Memoar Perjalanan Diplomasi Indonesia', 'Ali Alatas', 'Kompas', '<p>Catatan pengalaman diplomasi luar negeri dalam memperjuangkan kedaulatan dan perdamaian kawasan.</p>', NULL, NULL, 24, 13, '2022', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000303, 'Jejak Langkah Kartini: Surat-Surat Perjuangan', 'Sartono Kartodirdjo', 'Balai Pustaka', '<p>Kisah pemikiran R.A. Kartini dalam memperjuangkan akses pendidikan dan kemajuan perempuan Indonesia.</p>', NULL, NULL, 24, 18, '2023', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000304, 'Kisah Hidup Ki Hadjar Dewantara: Bapak Pendidikan', 'H.A.R. Tilaar', 'Rineka Cipta', '<p>Perjuangan mendirikan perguruan Taman Siswa dan gagasan pendidikan yang memerdekakan manusia.</p>', NULL, NULL, 24, 13, '2022', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000305, 'Catatan Harian Seorang Dokter di Pelosok', 'Dr. Gamal Albinsaid', 'Republika Penerbit', '<p>Memoar pengabdian tenaga medis di daerah terpencil yang penuh tantangan, empati, dan harapan.</p>', NULL, NULL, 24, 12, '2021', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000306, 'Biografi B.J. Habibie: Teknokrat dan Negarawan', 'A. Makmur Makka', 'Republika Penerbit', '<p>Perjalanan intelektual dari masa studi teknik dirgantara hingga memimpin transformasi teknologi nasional.</p>', NULL, NULL, 24, 15, '2023', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000307, 'Memoar Mendaki Tujuh Puncak Nusantara', 'Wanadri', 'Kompas', '<p>Kisah nyata ekspedisi pendakian gunung-gunung tertinggi di Indonesia beserta pelajaran tentang kepemimpinan.</p>', NULL, NULL, 24, 10, '2023', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000308, 'Pengantar Ilmu Hukum Indonesia', 'Jimly Asshiddiqie', 'Rajawali Pers', '<p>Pembahasan sistem hukum nasional, hierarki peraturan perundang-undangan, dan lembaga peradilan di Indonesia.</p>', NULL, NULL, 25, 11, '2024', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000309, 'Hukum Perlindungan Konsumen dan Transaksi Digital', 'Ahmadi Miru', 'Rajawali Pers', '<p>Hak dan kewajiban konsumen serta pelaku usaha dalam perdagangan elektronik dan penyelesaian sengketa.</p>', NULL, NULL, 25, 15, '2020', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000310, 'Sistem Politik dan Demokrasi Konstitusional', 'Miriam Budiardjo', 'Gramedia Pustaka Utama', '<p>Konsep dasar ilmu politik, pemisahan kekuasaan, sistem pemilihan umum, dan partisipasi warga negara.</p>', NULL, NULL, 25, 26, '2024', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000311, 'Hukum Hak Kekayaan Intelektual di Era Digital', 'Ok Saidin', 'Rajawali Pers', '<p>Perlindungan hukum atas hak cipta perangkat lunak, karya tulis, paten teknologi, dan merek dagang.</p>', NULL, NULL, 25, 27, '2020', 120, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000312, 'Tata Kelola Pemerintahan Daerah dan Otonomi', 'Miftah Thoha', 'Rajawali Pers', '<p>Analisis pembagian kewenangan pemerintah pusat dan daerah serta peningkatan kualitas pelayanan publik.</p>', NULL, NULL, 25, 8, '2020', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000313, 'Hukum Perjanjian dan Kontrak Bisnis', 'Subekti', 'Intermasa', '<p>Syarat sahnya perjanjian, wanprestasi, penyusunan klausul kontrak komersial, dan mitigasi risiko hukum.</p>', NULL, NULL, 25, 29, '2023', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000314, 'Kebijakan Publik: Formulasi dan Implementasi', 'Budi Winarno', 'CAPS', '<p>Proses perumusan kebijakan pemerintah yang berbasis data, evaluasi dampak, dan akuntabilitas publik.</p>', NULL, NULL, 25, 14, '2024', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000315, 'Antologi Puisi Hujan dan Cahaya Pagi', 'Joko Pinurbo', 'Gramedia Pustaka Utama', '<p>Kumpulan sajak kontemporer yang memotret keseharian manusia dengan bahasa yang hangat dan penuh renungan.</p>', NULL, NULL, 26, 1, '2022', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000316, 'Sajak-Sajak Rindu di Ujung Senja', 'Sapardi Djoko Damono', 'Gramedia Pustaka Utama', '<p>Puisi-puisi liris klasik tentang alam, waktu, cinta, dan kesederhanaan hidup yang menyentuh hati.</p>', NULL, NULL, 26, 12, '2024', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000317, 'Syair dan Pantun Nasihat Melayu Klasik', 'Tenas Effendy', 'Balai Pustaka', '<p>Dokumentasi kekayaan sastra lisan Melayu yang sarat dengan petuah moral, sopan santun, dan kebijaksanaan.</p>', NULL, NULL, 26, 26, '2024', 120, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000318, 'Sastra Bandingan dan Kritik Sastra Modern', 'Sapardi Djoko Damono', 'UI Press', '<p>Pengantar metode analisis karya sastra, unsur intrinsik puisi dan prosa, serta perkembangan sastra Indonesia.</p>', NULL, NULL, 26, 4, '2024', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000319, 'Kumpulan Prosa Liris dari Lereng Gunung', 'Goenawan Mohamad', 'Kepustakaan Populer Gramedia', '<p>Catatan-catatan puitis mengenai seni, sejarah, kemanusiaan, dan refleksi kebudayaan.</p>', NULL, NULL, 26, 18, '2026', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000320, 'Puisi-Puisi Perlawanan dan Kemerdekaan', 'Chairil Anwar', 'Dian Rakyat', '<p>Kumpulan sajak pelopor angkatan 45 yang menggelorakan semangat kebebasan dan vitalitas hidup.</p>', NULL, NULL, 26, 24, '2021', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000321, 'Gurindam dan Ungkapan Tradisional Nusantara', 'Ajip Rosidi', 'Pustaka Jaya', '<p>Himpunan karya sastra klasik daerah yang melestarikan kekayaan bahasa dan nilai luhur budaya bangsa.</p>', NULL, NULL, 26, 10, '2024', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000322, 'Kamus Lengkap Istilah Teknologi Informasi', 'Wahana Komputer', 'Andi Offset', '<p>Kumpulan definisi istilah pemrograman, jaringan komputer, basis data, cloud computing, dan keamanan siber.</p>', NULL, NULL, 27, 22, '2024', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000323, 'Pedoman Umum Ejaan Bahasa Indonesia yang Disempurnakan', 'Badan Pengembangan Bahasa', 'Balai Pustaka', '<p>Panduan resmi penggunaan huruf kapital, tanda baca, penulisan kata serapan, dan tata kalimat baku.</p>', NULL, NULL, 27, 4, '2026', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000324, 'Tata Bahasa Inggris Komprehensif untuk Akademik', 'Betty Schrampfer Azar', 'Binarupa Aksara', '<p>Penjelasan struktur kalimat bahasa Inggris, penggunaan tenses, klausa, dan latihan penulisan esai ilmiah.</p>', NULL, NULL, 27, 4, '2023', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000325, 'Kamus Sinonim dan Antonim Bahasa Indonesia', 'Badan Pengembangan Bahasa', 'Balai Pustaka', '<p>Referensi padanan kata dan lawan kata untuk memperkaya kosakata dalam penulisan karya tulis maupun sastra.</p>', NULL, NULL, 27, 4, '2025', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000326, 'Bahasa Jepang Dasar untuk Pemula', 'Tim Pengajar Bahasa', 'Kesaint Blanc', '<p>Pengenalan huruf Hiragana, Katakana, kosakata percakapan sehari-hari, dan pola kalimat dasar.</p>', NULL, NULL, 27, 25, '2022', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000327, 'Kamus Istilah Ekonomi dan Keuangan', 'Mardiasmo', 'Andi Offset', '<p>Penjelasan istilah-istilah perbankan, akuntansi, perpajakan, pasar modal, dan perdagangan internasional.</p>', NULL, NULL, 27, 21, '2025', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000328, 'Keterampilan Menulis Ilmiah dan Penyuntingan', 'Gorys Keraf', 'Gramedia Pustaka Utama', '<p>Panduan menyusun paragraf yang koheren, pilihan diksi yang tepat, dan teknik menyunting naskah.</p>', NULL, NULL, 27, 17, '2022', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000329, 'Ensiklopedia Kuliner Tradisional Nusantara', 'William Wongso', 'Gramedia Pustaka Utama', '<p>Dokumentasi resep otentik hidangan khas dari berbagai provinsi lengkap dengan sejarah dan teknik memasaknya.</p>', NULL, NULL, 28, 19, '2026', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000330, 'Rahasia Bumbu Rempah Dapur Indonesia', 'Sisca Soewitomo', 'Gramedia Pustaka Utama', '<p>Pengenalan berbagai jenis rempah Nusantara, cara meracik bumbu dasar, dan penyimpanan bahan segar.</p>', NULL, NULL, 28, 10, '2022', 100, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000331, 'Seni Membuat Roti dan Kue Pastri', 'Budi Sutomo', 'Kawan Pustaka', '<p>Panduan teknik fermentasi adonan roti, pengaturan suhu oven, dan resep kue kering serta pastri klasik.</p>', NULL, NULL, 28, 9, '2022', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000332, 'Panduan Lengkap Menyeduh Kopi Nusantara', 'Adi Taroepratjeka', 'AgroMedia Pustaka', '<p>Mengenal profil rasa biji kopi dari Aceh hingga Papua serta teknik seduh manual V60, French press, dan espresso.</p>', NULL, NULL, 28, 1, '2023', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000333, 'Masakan Sehat Rumahan Praktis 30 Menit', 'Sisca Soewitomo', 'Gramedia Pustaka Utama', '<p>Kumpulan resep menu harian bergizi seimbang yang mudah disiapkan untuk keluarga sibuk.</p>', NULL, NULL, 28, 14, '2020', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000334, 'Teknik Dasar Tata Boga dan Keamanan Pangan', 'F.G. Winarno', 'Gramedia Pustaka Utama', '<p>Prinsip pengolahan bahan makanan higienis, teknik memotong bahan, dan standar penyimpanan di dapur.</p>', NULL, NULL, 28, 4, '2021', 75, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000335, 'Minuman Tradisional Jamu dan Wedang Rempah', 'Trubus Swadaya', 'Penebar Swadaya', '<p>Resep racikan minuman herbal Nusantara dari jahe, kunyit, temulawak, dan serai untuk menjaga kebugaran.</p>', NULL, NULL, 28, 10, '2020', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000336, 'Kebiasaan Atomik untuk Perubahan Nyata', 'James Clear', 'Gramedia Pustaka Utama', '<p>Panduan membangun rutinitas positif kecil setiap hari yang memberikan dampak besar dalam jangka panjang.</p>', NULL, NULL, 29, 22, '2024', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000337, 'Seni Mengelola Waktu dan Fokus Kerja', 'Henry Manampiring', 'Kompas', '<p>Teknik mengatur skala prioritas, menghindari distraksi digital, dan menyelesaikan pekerjaan tepat waktu.</p>', NULL, NULL, 29, 30, '2026', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000338, 'Komunikasi Efektif dan Seni Mendengarkan', 'Jalaluddin Rakhmat', 'Remaja Rosdakarya', '<p>Keterampilan membangun hubungan interpersonal yang harmonis melalui empati dan penyampaian pesan yang jelas.</p>', NULL, NULL, 29, 11, '2026', 200, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000339, 'Berbicara di Depan Umum dengan Percaya Diri', 'Dale Carnegie', 'Binarupa Aksara', '<p>Langkah praktis menyusun materi presentasi yang menarik dan mengatasi rasa gugup di hadapan audiens.</p>', NULL, NULL, 29, 20, '2025', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000340, 'Manajemen Keuangan Pribadi Generasi Muda', 'Ligwina Hananto', 'Gramedia Pustaka Utama', '<p>Cara mengatur gaji bulanan, menyiapkan dana darurat, bebas utang konsumtif, dan memulai investasi.</p>', NULL, NULL, 29, 2, '2023', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000341, 'Berpikir Sistematis dan Pengambilan Keputusan', 'Rhenald Kasali', 'Mizan', '<p>Kerangka berpikir analitis untuk memecahkan masalah kompleks di tempat kerja secara objektif.</p>', NULL, NULL, 29, 20, '2021', 250, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000342, 'Membangun Jejaring Profesional dan Karier', 'Paulus Winarto', 'Elex Media Komputindo', '<p>Strategi mengembangkan kompetensi diri, berkolaborasi dalam tim, dan merencanakan jenjang karier.</p>', NULL, NULL, 29, 15, '2023', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000343, 'Dasar-Dasar Menggambar Komik dan Storyboard', 'Yudha Pratama', 'Elex Media Komputindo', '<p>Panduan merancang panel cerita, ekspresi wajah karakter, sudut pandang adegan, dan alur dialog komik.</p>', NULL, NULL, 30, 22, '2022', 225, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000344, 'Teknik Ilustrasi Digital dengan Procreate dan Clip Studio', 'Rian Hidayat', 'Informatika Bandung', '<p>Langkah praktis membuat sketsa, line art, pemilihan palet warna, dan efek pencahayaan ilustrasi digital.</p>', NULL, NULL, 30, 22, '2022', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000345, 'Komik Edukasi Sejarah Nusantara: Seri Majapahit', 'Tim Ilustrator Nusantara', 'Elex Media Komputindo', '<p>Kisah sejarah kerajaan Majapahit yang disajikan dalam format komik penuh warna untuk pelajar.</p>', NULL, NULL, 30, 10, '2026', 150, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000346, 'Anatomi Tubuh dan Gestur untuk Ilustrator', 'Aryanto Yuniawan', 'Andi Offset', '<p>Mempelajari proporsi tubuh manusia, perspektif pose dinamis, dan bahasa tubuh karakter dalam ilustrasi.</p>', NULL, NULL, 30, 2, '2025', 175, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000347, 'Komik Sains: Petualangan di Tata Surya', 'Tim Komik Sains', 'Kepustakaan Populer Gramedia', '<p>Pengenalan planet-planet, bintang, dan fenomena luar angkasa melalui cerita komik petualangan yang seru.</p>', NULL, NULL, 30, 29, '2020', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000348, 'Seni Desain Karakter untuk Animasi dan Game', 'Yudha Pratama', 'Elex Media Komputindo', '<p>Proses penciptaan konsep karakter orisinal mulai dari siluet, kostum, hingga lembar ekspresi.</p>', NULL, NULL, 30, 23, '2022', 135, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000349, 'Komik Literasi Digital dan Keamanan Internet', 'Tim Literasi Digital', 'Kompas', '<p>Panduan mengenali hoaks, menjaga privasi data pribadi, dan etika bermedia sosial dalam bentuk komik ringan.</p>', NULL, NULL, 30, 24, '2026', 90, '2026-12-04 15:43:00', '2026-12-04 15:43:00'),
(2026120400000350, 'Komik Edukasi Lingkungan: Menjaga Hutan Tropis', 'Tim Ilustrator Nusantara', 'Gramedia Pustaka Utama', '<p>Cerita bergambar edukatif tentang pentingnya pelestarian hutan hujan tropis dan satwa langka Indonesia bagi generasi muda.</p>', NULL, NULL, 30, 14, '2025', 180, '2026-12-04 15:43:00', '2026-12-04 15:43:00');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('d779b4c4d0dc854a3808a2c07a1e7e69b23d0095', 'i:1;', 1794645034),
('d779b4c4d0dc854a3808a2c07a1e7e69b23d0095:timer', 'i:1794645034;', 1794645034),
('spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:4:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:18:\"access_admin_panel\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:12:\"manage_books\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:12:\"manage_users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:13:\"approve_loans\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}}s:5:\"roles\";a:1:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:5:\"admin\";s:1:\"c\";s:3:\"web\";}}}', 1796876641);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(10, 'Novel', '2025-02-19 16:00:21', '2025-02-19 16:00:21'),
(11, 'Cerpen', '2025-02-19 16:12:49', '2025-02-19 16:12:49'),
(12, 'Asmara', '2025-02-19 16:13:28', '2025-02-19 16:13:28'),
(13, 'Motivasi', '2025-02-19 16:23:26', '2025-02-19 16:23:26'),
(14, 'Sejarah', '2025-03-14 18:33:45', '2025-03-14 18:33:45'),
(15, 'Pemrograman', '2025-03-14 18:33:51', '2025-03-14 18:33:51'),
(16, 'Pendidikan', '2025-03-19 01:30:53', '2025-03-19 01:30:53'),
(17, 'Bisnis & Ekonomi', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(18, 'Psikologi', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(19, 'Sains & Teknologi', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(20, 'Seni & Desain', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(21, 'Filsafat', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(22, 'Agama & Spiritualitas', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(23, 'Kesehatan & Kebugaran', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(24, 'Biografi & Memoar', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(25, 'Hukum & Politik', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(26, 'Sastra & Puisi', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(27, 'Bahasa & Kamus', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(28, 'Kuliner & Tata Boga', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(29, 'Pengembangan Diri', '2026-12-04 15:40:00', '2026-12-04 15:40:00'),
(30, 'Komik & Ilustrasi', '2026-12-04 15:40:00', '2026-12-04 15:40:00');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `buku_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `favorites`
--

INSERT INTO `favorites` (`id`, `user_id`, `buku_id`, `created_at`, `updated_at`) VALUES
(75, 2025031336548467, 2025031260636435, '2025-03-13 10:25:22', '2025-03-13 10:25:22'),
(77, 2025031336548467, 2025031588131204, '2025-03-14 18:42:10', '2025-03-14 18:42:10'),
(78, 2025031336548467, 2025031582939461, '2025-03-14 18:42:14', '2025-03-14 18:42:14'),
(79, 2025031336548467, 2025031573109503, '2025-03-14 18:42:15', '2025-03-14 18:42:15'),
(80, 2025031336548467, 2025031577368193, '2025-03-14 18:42:17', '2025-03-14 18:42:17'),
(82, 2025031336548467, 2025031595695907, '2025-03-14 18:42:24', '2025-03-14 18:42:24'),
(84, 2025031625997410, 2025031568563857, '2025-03-16 15:19:10', '2025-03-16 15:19:10'),
(87, 2025031336548467, 2025031394918087, '2025-03-18 03:46:46', '2025-03-18 03:46:46'),
(89, 2025031336548467, 2025031530206696, '2025-03-19 01:22:15', '2025-03-19 01:22:15'),
(91, 2025031336548467, 2025031568563857, '2025-03-20 01:51:23', '2025-03-20 01:51:23'),
(93, 2025031336548467, 2026120400000103, '2026-12-04 11:52:50', '2026-12-04 11:52:50'),
(94, 2025031336548467, 2026120400000058, '2026-12-04 15:31:45', '2026-12-04 15:31:45');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_01_22_030609_create_bukus_table', 2),
(5, '2025_01_22_040017_create_peminjam_table', 3),
(6, '2025_01_23_231059_create_anggota_table', 4),
(7, '2025_01_23_231059_create_anggotas_table', 5),
(8, '2025_01_23_231819_create__peminjaman_bukus_table', 6),
(9, '2025_01_23_232354_create_peminjaman_bukus_table', 7),
(10, '2025_01_24_102441_create_categories_table', 8),
(11, '2025_02_04_144756_add_role_to_users_table', 9),
(12, '2025_02_10_205343_create_permission_tables', 10),
(13, '2025_02_12_110712_create_peminjamen_table', 11),
(14, '2025_02_12_110712_create_peminjaman_table', 12),
(15, '2025_02_12_132118_create_peminjamen_table', 13),
(16, '2025_02_12_135150_create_peminjamen_table', 14),
(17, '2025_02_12_213105_create_petugas_table', 15),
(18, '2025_02_13_102815_add_categories_to_bukus_table', 16),
(19, '2025_02_16_221552_add_cover_to_bukus_table', 17),
(20, '2025_02_16_231124_add_unique_to_categories', 18),
(21, '2025_02_16_231642_rename_category_to_category_id_in_bukus', 19),
(22, '2025_02_16_232500_add_category_id_to_bukus_table', 20),
(23, '2025_02_16_234643_drop_category_id_from_bukus_table', 21),
(24, '2025_02_16_234909_add_category_id_to_bukus_table', 22),
(25, '2025_02_18_115736_drop_jumlah_from_bukus', 23),
(26, '2025_02_18_142226_create_racks_table', 24),
(27, '2025_02_18_142403_add_rack_id_to_bukus_table', 24),
(28, '2025_02_18_143128_drop_rack_id_from_bukus_table', 25),
(29, '2025_02_18_143321_add_rack_id_to_bukus_table', 26),
(30, '2025_02_20_232851_add_buku_id_to_peminjamen_table', 27),
(31, '2025_02_20_233821_remove_judul_buku_from_peminjamen', 28),
(32, '2025_02_21_000415_remove_uid_from_anggotas', 29),
(33, '2025_02_21_000908_add_anggota_id_to_peminjamen_table', 30),
(34, '2025_02_21_001707_remove_nama_anggota_from_peminjamen', 31),
(35, '2025_02_21_002450_drop_anggota_id_from_peminjamen', 32),
(36, '2025_02_21_002610_add_anggota_id_to_peminjamen_table', 33),
(37, '2025_02_24_094059_add_telepon_to_users_table', 34),
(38, '2025_03_01_195407_create_favorites_table', 35),
(39, '2025_03_01_204608_create_favorites_table', 36),
(40, '2025_03_06_132038_add_custom_fields_to_users_table', 37),
(42, '2025_03_06_132039_add_avatar_url_to_users_table', 38),
(43, '2025_03_06_221954_add_foreign_key_to_peminjamen_table', 39),
(44, '2025_03_07_091659_drop_anggotas_table', 40),
(45, '2025_03_07_224707_modify_deskripsi_column_on_bukus_table', 41),
(48, '2025_03_09_225717_update_status_default_peminjaman', 42),
(49, '2025_03_10_211117_add_stock_on_bukus_table', 42),
(52, '2025_03_10_213232_add_triggers_to_peminjaman', 43),
(53, '2025_03_10_211031_add_atock_on_bukus_table', 44),
(55, '2025_03_11_125427_create_reviews_table', 45),
(56, '2025_03_13_101810_change_code_buku_nullable_in_bukus_table', 46),
(57, '2025_03_13_114942_create_denda_table', 47),
(58, '2025_03_13_133510_update_denda_default_to_peminjaman_table', 48),
(59, '2025_03_16_173708_rename_petugas_to_anggota', 48),
(61, '2025_03_16_174139_add_trigger_to_users', 49),
(62, '2025_03_16_174725_update_uid_foreign_key', 50),
(63, '2025_03_16_175728_add_trigger_to_users', 51),
(64, '2025_03_16_180419_add_trigger_to_users', 52),
(65, '2025_03_16_180932_add_trigger_to_users_update', 53),
(69, '2025_03_19_091642_add_is_hidden_to_reviews', 54),
(70, '2025_03_19_132959_create_settings_table', 55);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 2),
(1, 'App\\Models\\User', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `peminjamen`
--

CREATE TABLE `peminjamen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `buku_id` bigint(20) UNSIGNED DEFAULT NULL,
  `anggota_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tanggal_peminjaman` date NOT NULL,
  `tanggal_pengembalian` date DEFAULT NULL,
  `tanggal_harus_kembali` date NOT NULL,
  `denda` int(11) NOT NULL DEFAULT '0',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu konfirmasi',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjamen`
--

INSERT INTO `peminjamen` (`id`, `buku_id`, `anggota_id`, `tanggal_peminjaman`, `tanggal_pengembalian`, `tanggal_harus_kembali`, `denda`, `status`, `created_at`, `updated_at`) VALUES
(59, 2025031260636435, 2025031336548467, '2025-03-03', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-02-13 06:12:14', '2025-03-14 05:26:20'),
(60, 2025031260636435, 2025031336548467, '2025-03-03', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-13 06:44:14', '2025-03-14 05:26:20'),
(61, 2025031260636435, 2025031336548467, '2025-03-09', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-13 06:45:15', '2025-03-14 05:26:20'),
(62, 2025031394918087, 2025031336548467, '2025-03-13', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-13 09:50:22', '2025-03-14 05:26:20'),
(63, 2025031255373196, 2025031336548467, '2025-03-13', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-13 10:19:09', '2025-03-14 05:26:20'),
(64, 2025031394918087, 9755098220250313, '2025-03-13', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-13 16:50:13', '2025-03-14 05:26:20'),
(65, 2025031260636435, 9755098220250313, '2025-03-07', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-13 17:26:24', '2025-03-14 05:26:20'),
(66, 2025031260636435, 2025031336548467, '2025-03-07', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-13 17:28:44', '2025-03-14 05:26:20'),
(67, 2025031260636435, 9755098220250313, '2025-03-07', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-13 17:29:33', '2025-03-14 05:26:20'),
(68, 2025031394918087, 2025031336548467, '2025-03-14', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-14 00:58:58', '2025-03-14 05:26:20'),
(69, 2025031394918087, 2025031336548467, '2025-03-14', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-14 01:18:58', '2025-03-14 05:26:20'),
(70, 2025031260636435, 2025031336548467, '2025-03-14', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-14 02:58:03', '2025-03-14 05:26:20'),
(71, 2025031260636435, 2025031336548467, '2025-03-14', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-14 03:08:36', '2025-03-14 05:26:20'),
(72, 2025031255373196, 2025031336548467, '2025-03-14', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-14 03:22:09', '2025-03-14 05:26:20'),
(73, 2025031255373196, 2025031336548467, '2025-03-14', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-14 03:25:25', '2025-03-14 05:26:20'),
(74, 2025031260636435, 2025031336548467, '2025-03-14', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-14 05:17:11', '2025-03-14 05:26:20'),
(75, 2025031394918087, 2025031336548467, '2025-03-14', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-14 05:17:31', '2025-03-14 05:26:20'),
(76, 2025031255373196, 9755098220250313, '2025-03-14', '2025-03-14', '2025-03-14', 0, 'dikembalikan', '2025-03-14 05:24:28', '2025-03-14 05:26:20'),
(77, 2025031582939461, 2025031336548467, '2025-03-15', '2025-03-15', '2025-03-22', 0, 'dikembalikan', '2025-03-14 18:42:59', '2025-03-14 18:45:12'),
(78, 2025031572275969, 2025031336548467, '2025-03-15', '2025-03-16', '2025-03-22', 0, 'dikembalikan', '2025-03-14 18:45:55', '2025-03-16 06:57:19'),
(79, 2025031582939461, 2025031576430351, '2025-03-15', '2025-03-15', '2025-03-19', 0, 'dikembalikan', '2025-03-15 04:15:57', '2025-03-15 04:17:33'),
(81, 2025031591448220, 2025031336548467, '2025-03-16', '2025-03-16', '2025-03-21', 0, 'dikembalikan', '2025-03-16 08:48:56', '2025-03-16 08:49:53'),
(82, 2025031591448220, 2025031336548467, '2025-03-16', '2025-03-16', '2025-03-22', 0, 'dikembalikan', '2025-03-16 08:51:05', '2025-03-16 08:52:40'),
(83, 2025031565401889, 2025031336548467, '2025-03-19', '2025-03-19', '2025-03-26', 0, 'dikembalikan', '2025-03-19 01:23:17', '2025-03-19 01:26:16'),
(84, 2025031255373196, 2025031336548467, '2025-03-13', '2025-03-19', '2025-03-17', 16000, 'dikembalikan', '2025-03-19 06:40:00', '2025-03-19 16:04:32'),
(85, 2025031394918087, 2025031625997410, '2025-03-13', '2025-03-19', '2025-03-16', 24000, 'dikembalikan', '2025-03-19 06:51:38', '2025-03-19 16:04:53'),
(87, 2025031511624462, 2025031576430351, '2025-03-12', '2025-03-19', '2025-03-17', 16000, 'dikembalikan', '2025-03-19 16:19:42', '2025-03-19 16:20:51'),
(88, 2025031512547817, 2025031641547436, '2025-03-12', '2025-03-19', '2025-03-16', 30000, 'dikembalikan', '2025-03-19 16:23:03', '2025-03-19 16:23:27'),
(89, 2025031255373196, 2025031336548467, '2025-03-12', '2025-03-19', '2025-03-17', 20000, 'dikembalikan', '2025-03-19 16:26:12', '2025-03-19 16:44:09'),
(90, 2025031568563857, 2025031336548467, '2025-03-12', '2025-03-19', '2025-03-16', 0, 'dikembalikan', '2025-03-19 16:49:16', '2025-03-19 16:50:52'),
(91, 2025031577368193, 2025031336548467, '2025-03-12', '2026-10-06', '2025-03-17', 5680000, 'dikembalikan', '2025-03-19 16:51:35', '2026-10-05 17:51:55'),
(92, 2025031511624462, 2025031336548467, '2025-03-11', '2026-10-06', '2025-03-16', 5690000, 'dikembalikan', '2025-03-19 16:57:01', '2026-10-05 17:51:42'),
(93, 2025031394918087, 2025031336548467, '2025-03-13', '2026-10-06', '2025-03-18', 5670000, 'dikembalikan', '2025-03-19 17:23:50', '2026-10-05 17:51:02'),
(94, 2025031549758051, 2025032020162281, '2025-03-15', '2026-10-06', '2025-03-18', 5670000, 'dikembalikan', '2025-03-20 01:45:47', '2026-10-05 17:51:23'),
(95, 2025031573109503, 2025031336548467, '2025-03-20', '2026-10-06', '2025-03-22', 5630000, 'dikembalikan', '2025-03-20 03:32:00', '2026-10-05 17:50:35'),
(96, 2025031530206696, 2025031336548467, '2025-03-26', '2025-03-26', '2025-03-28', 0, 'dikembalikan', '2025-03-26 04:12:01', '2025-03-26 04:27:44'),
(100, 2025031530206696, 2026111422368908, '2026-11-14', '2026-11-14', '2026-11-21', 0, 'dikembalikan', '2026-11-14 08:21:14', '2026-11-14 08:24:29'),
(101, 2025031530206696, 2026111422368908, '2026-11-18', '2026-11-18', '2026-11-25', 0, 'dikembalikan', '2026-11-18 16:50:48', '2026-11-18 16:53:45'),
(102, 2026120400000058, 2025031336548467, '2026-12-04', '2026-12-09', '2026-12-11', 0, 'dikembalikan', '2026-12-04 15:31:54', '2026-12-09 04:32:25'),
(103, 2026120400000257, 2025031336548467, '2026-12-04', '2026-12-09', '2026-12-11', 0, 'dikembalikan', '2026-12-04 15:51:15', '2026-12-09 04:32:14'),
(104, 2026120400000322, 2025031336548467, '2026-12-09', '2026-12-09', '2026-12-16', 0, 'dikembalikan', '2026-12-09 04:22:54', '2026-12-09 04:32:02');

--
-- Triggers `peminjamen`
--
DELIMITER $$
CREATE TRIGGER `kurangi_stock_saat_dipinjam` AFTER UPDATE ON `peminjamen` FOR EACH ROW BEGIN
                IF NEW.status = "dipinjam" AND OLD.status = "menunggu konfirmasi" THEN
                    UPDATE bukus 
                    SET stock = stock - 1 
                    WHERE id = NEW.buku_id;
                END IF;
            END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `tambah_stock_saat_dikembalikan` AFTER UPDATE ON `peminjamen` FOR EACH ROW BEGIN
                IF NEW.status = "dikembalikan" AND OLD.status = "dipinjam" THEN
                    UPDATE bukus 
                    SET stock = stock + 1 
                    WHERE id = NEW.buku_id;
                END IF;
            END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'access_admin_panel', 'web', '2025-03-17 06:13:32', '2025-03-17 06:13:32'),
(2, 'manage_books', 'web', '2025-03-17 06:13:32', '2025-03-17 06:13:32'),
(3, 'manage_users', 'web', '2025-03-17 06:13:32', '2025-03-17 06:13:32'),
(4, 'approve_loans', 'web', '2025-03-17 06:13:32', '2025-03-17 06:13:32');

-- --------------------------------------------------------

--
-- Table structure for table `racks`
--

CREATE TABLE `racks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rack_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `racks`
--

INSERT INTO `racks` (`id`, `rack_name`, `created_at`, `updated_at`) VALUES
(1, 'RAK NOMOR 1', '2025-02-18 07:42:04', '2025-02-18 07:42:04'),
(2, 'RAK NOMOR 2', '2025-02-18 07:42:14', '2025-02-18 07:42:43'),
(3, 'RAK NOMOR 3', '2025-02-18 07:42:54', '2025-02-18 07:42:54'),
(4, 'RAK NOMOR 4', '2025-02-18 07:43:00', '2025-02-18 07:43:00'),
(5, 'RAK NOMOR 5', '2025-02-18 07:43:05', '2025-02-18 07:43:05'),
(6, 'RAK NOMOR 6', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(7, 'RAK NOMOR 7', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(8, 'RAK NOMOR 8', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(9, 'RAK NOMOR 9', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(10, 'RAK NOMOR 10', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(11, 'RAK NOMOR 11', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(12, 'RAK NOMOR 12', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(13, 'RAK NOMOR 13', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(14, 'RAK NOMOR 14', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(15, 'RAK NOMOR 15', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(16, 'RAK NOMOR 16', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(17, 'RAK NOMOR 17', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(18, 'RAK NOMOR 18', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(19, 'RAK NOMOR 19', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(20, 'RAK NOMOR 20', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(21, 'RAK NOMOR 21', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(22, 'RAK NOMOR 22', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(23, 'RAK NOMOR 23', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(24, 'RAK NOMOR 24', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(25, 'RAK NOMOR 25', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(26, 'RAK NOMOR 26', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(27, 'RAK NOMOR 27', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(28, 'RAK NOMOR 28', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(29, 'RAK NOMOR 29', '2026-12-04 15:37:00', '2026-12-04 15:37:00'),
(30, 'RAK NOMOR 30', '2026-12-04 15:37:00', '2026-12-04 15:37:00');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `buku_id` bigint(20) UNSIGNED NOT NULL,
  `rating` int(11) NOT NULL COMMENT 'Nilai rating dari 1-5',
  `komentar` text COLLATE utf8mb4_unicode_ci,
  `is_hidden` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `buku_id`, `rating`, `komentar`, `is_hidden`, `created_at`, `updated_at`) VALUES
(17, 2025031336548467, 2025031255373196, 4, NULL, 0, '2025-03-13 03:53:02', '2025-03-19 02:44:48'),
(18, 2025031336548467, 2025031260636435, 5, NULL, 0, '2025-03-13 10:19:43', '2025-03-19 02:44:48'),
(20, 2025031336548467, 2025031582939461, 5, NULL, 0, '2025-03-15 03:13:58', '2025-03-20 01:33:15'),
(21, 2025031336548467, 2025031582939461, 5, 'Buku ini sangat bagus, kita jadi tahu bagaimana kehidupan pada zaman kolonial!', 0, '2025-03-15 04:13:59', '2025-03-15 04:13:59'),
(22, 2025031576430351, 2025031582939461, 5, 'Buku ini saat bermanfaat untuk menambah pengetahuan tentang sejarah masa lampau', 0, '2025-03-15 04:18:06', '2025-03-15 04:18:06'),
(23, 2025031627453537, 2025031582939461, 4, 'bagusss banget bukunyaaaa cuyyy', 0, '2025-03-16 06:58:33', '2025-03-16 15:16:36'),
(24, 2025031336548467, 2025031591448220, 5, 'sangat membantu dalam mempelajari jaringan komputer', 0, '2025-03-17 14:57:59', '2025-03-20 01:32:57'),
(25, 2025031336548467, 2025031565401889, 5, 'bukunya bagus banget', 0, '2025-03-19 01:26:37', '2025-03-19 06:50:36'),
(26, 2025031336548467, 2025031591448220, 5, 'buku ini cocok untuk pemula yang ingin memulai mempelajari tentang jaringan komputer', 0, '2025-03-20 01:35:01', '2025-03-26 04:05:49'),
(27, 2025031336548467, 2025031591448220, 4, 'awdnbduhwv', 0, '2025-03-26 03:23:59', '2025-03-26 03:23:59'),
(28, 2025031336548467, 2025031530206696, 5, 'ascsrtdhWGFD', 1, '2025-03-26 04:28:06', '2025-03-26 04:28:29'),
(31, 2026111422368908, 2025031530206696, 5, 'gerald pedofil', 1, '2026-11-14 08:25:39', '2026-11-14 08:26:49'),
(32, 2025031576430351, 2026120400000189, 3, 'Materinya standar namun tetap memberikan informasi dasar yang berguna.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(33, 2026111422368908, 2026120400000177, 4, 'Bukunya bagus dan informatif, hanya saja ada beberapa bagian yang cukup padat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(34, 2025031627453537, 2026120400000085, 5, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(35, 2025031627453537, 2026120400000289, 5, 'Salah satu buku terbaik di kategori ini, sangat membantu menambah pengetahuan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(36, 2025031576430351, 2026120400000074, 5, 'Sangat puas membaca buku ini, banyak sudut pandang baru yang membuka pikiran.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(37, 2026111422368908, 2026120400000100, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(38, 2025031576430351, 2026120400000110, 3, 'Cukup oke untuk pengantar awal sebelum membaca buku yang lebih mendalam.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(39, 2026111422368908, 2026120400000051, 5, 'Referensi yang sangat bermanfaat dan aplikatif untuk dipraktikkan sehari-hari.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(40, 2025031627453537, 2026120400000027, 5, 'Salah satu buku terbaik di kategori ini, sangat membantu menambah pengetahuan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(41, 2025031576430351, 2026120400000111, 4, 'Cukup memuaskan, penjelasannya jelas meskipun temanya tergolong berat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(42, 2025031576430351, 2026120400000179, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(43, 2026111422368908, 2026120400000254, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(44, 2025031627453537, 2026120400000333, 3, 'Cukup oke untuk pengantar awal sebelum membaca buku yang lebih mendalam.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(45, 2025031576430351, 2026120400000258, 3, 'Materinya standar namun tetap memberikan informasi dasar yang berguna.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(46, 2026111422368908, 2026120400000028, 2, 'Pembahasannya terlalu singkat di beberapa bagian penting.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(47, 2025031627453537, 2026120400000302, 5, 'Isinya daging semua, cocok untuk pemula maupun yang sudah berpengalaman.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(48, 2025031576430351, 2026120400000233, 5, 'Salah satu buku terbaik di kategori ini, sangat membantu menambah pengetahuan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(49, 2025031336548467, 2026120400000348, 4, 'Sangat bermanfaat sebagai bahan bacaan tambahan dan referensi belajar.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(50, 2025031576430351, 2026120400000198, 3, 'Materinya standar namun tetap memberikan informasi dasar yang berguna.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(51, 2026111422368908, 2026120400000296, 4, 'Secara keseluruhan sangat menarik untuk dibaca di waktu luang.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(52, 2026111422368908, 2026120400000284, 3, 'Cukup oke untuk pengantar awal sebelum membaca buku yang lebih mendalam.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(53, 2025031336548467, 2026120400000093, 5, 'Buku yang sangat luar biasa, penjelasannya runtut dan mudah dipahami.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(54, 2025031627453537, 2026120400000174, 3, 'Lumayan untuk bacaan ringan, tetapi ekspektasi saya sedikit lebih tinggi.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(55, 2026111422368908, 2026120400000181, 3, 'Cukup oke untuk pengantar awal sebelum membaca buku yang lebih mendalam.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(56, 2026111422368908, 2026120400000091, 4, 'Sangat bermanfaat sebagai bahan bacaan tambahan dan referensi belajar.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(57, 2025031627453537, 2026120400000060, 5, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(58, 2025031336548467, 2026120400000219, 4, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(59, 2025031336548467, 2026120400000321, 2, 'Kurang sesuai dengan ekspektasi saya, alurnya terasa agak lambat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(60, 2025031627453537, 2026120400000346, 5, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(61, 2026111422368908, 2026120400000273, 5, 'Isinya daging semua, cocok untuk pemula maupun yang sudah berpengalaman.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(62, 2025031627453537, 2026120400000156, 5, 'Isinya daging semua, cocok untuk pemula maupun yang sudah berpengalaman.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(63, 2026111422368908, 2026120400000025, 5, 'Alur dan penyajian materinya menarik dari awal sampai halaman terakhir.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(64, 2025031627453537, 2026120400000253, 5, 'Sangat puas membaca buku ini, banyak sudut pandang baru yang membuka pikiran.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(65, 2025031576430351, 2026120400000342, 4, 'Cerita dan penyampaiannya menyentuh, layak untuk dibaca ulang.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(66, 2026111422368908, 2026120400000223, 4, 'Buku yang solid dengan contoh-contoh yang relevan dengan kondisi saat ini.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(67, 2025031576430351, 2026120400000144, 2, 'Pembahasannya terlalu singkat di beberapa bagian penting.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(68, 2025031627453537, 2026120400000350, 4, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(69, 2025031336548467, 2026120400000004, 4, 'Cukup memuaskan, penjelasannya jelas meskipun temanya tergolong berat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(70, 2025031336548467, 2026120400000120, 4, 'Secara keseluruhan sangat menarik untuk dibaca di waktu luang.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(71, 2025031576430351, 2026120400000268, 4, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(72, 2025031336548467, 2025031511624462, 5, 'Kualitas tulisan sangat baik, bahasanya mengalir dan tidak membosankan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(73, 2025031576430351, 2026120400000200, 4, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(74, 2026111422368908, 2026120400000087, 5, 'Isinya daging semua, cocok untuk pemula maupun yang sudah berpengalaman.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(75, 2025031576430351, 2026120400000168, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(76, 2025031576430351, 2026120400000256, 4, 'Pembahasannya cukup lengkap dan mudah diikuti, sangat membantu.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(77, 2025031336548467, 2026120400000024, 4, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(78, 2025031576430351, 2026120400000324, 4, 'Bukunya bagus dan informatif, hanya saja ada beberapa bagian yang cukup padat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(79, 2025031336548467, 2026120400000248, 4, 'Secara keseluruhan sangat menarik untuk dibaca di waktu luang.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(80, 2025031627453537, 2026120400000084, 3, 'Lumayan untuk bacaan ringan, tetapi ekspektasi saya sedikit lebih tinggi.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(81, 2025031627453537, 2026120400000293, 4, 'Sangat bermanfaat sebagai bahan bacaan tambahan dan referensi belajar.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(82, 2026111422368908, 2026120400000304, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(83, 2025031576430351, 2026120400000009, 5, 'Buku yang sangat luar biasa, penjelasannya runtut dan mudah dipahami.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(84, 2025031576430351, 2026120400000166, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(85, 2025031576430351, 2026120400000049, 4, 'Buku yang solid dengan contoh-contoh yang relevan dengan kondisi saat ini.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(86, 2025031336548467, 2026120400000329, 3, 'Lumayan untuk bacaan ringan, tetapi ekspektasi saya sedikit lebih tinggi.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(87, 2026111422368908, 2026120400000065, 5, 'Buku yang sangat luar biasa, penjelasannya runtut dan mudah dipahami.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(88, 2026111422368908, 2026120400000209, 5, 'Alur dan penyajian materinya menarik dari awal sampai halaman terakhir.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(89, 2025031336548467, 2026120400000287, 3, 'Materinya standar namun tetap memberikan informasi dasar yang berguna.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(90, 2025031627453537, 2026120400000073, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(91, 2025031336548467, 2026120400000240, 5, 'Salah satu buku terbaik di kategori ini, sangat membantu menambah pengetahuan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(92, 2025031627453537, 2026120400000292, 4, 'Bukunya bagus dan informatif, hanya saja ada beberapa bagian yang cukup padat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(93, 2026111422368908, 2026120400000001, 4, 'Buku yang solid dengan contoh-contoh yang relevan dengan kondisi saat ini.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(94, 2025031576430351, 2026120400000039, 4, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(95, 2025031627453537, 2025031572275969, 4, 'Cukup memuaskan, penjelasannya jelas meskipun temanya tergolong berat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(96, 2025031576430351, 2026120400000070, 5, 'Buku yang sangat luar biasa, penjelasannya runtut dan mudah dipahami.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(97, 2025031576430351, 2026120400000225, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(98, 2026111422368908, 2026120400000197, 5, 'Referensi yang sangat bermanfaat dan aplikatif untuk dipraktikkan sehari-hari.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(99, 2025031576430351, 2026120400000305, 3, 'Materinya standar namun tetap memberikan informasi dasar yang berguna.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(100, 2025031336548467, 2026120400000309, 2, 'Kurang sesuai dengan ekspektasi saya, alurnya terasa agak lambat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(101, 2025031576430351, 2026120400000317, 5, 'Sangat puas membaca buku ini, banyak sudut pandang baru yang membuka pikiran.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(102, 2026111422368908, 2026120400000056, 5, 'Salah satu buku terbaik di kategori ini, sangat membantu menambah pengetahuan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(103, 2026111422368908, 2026120400000141, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(104, 2025031627453537, 2025031394918087, 4, 'Buku yang solid dengan contoh-contoh yang relevan dengan kondisi saat ini.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(105, 2026111422368908, 2026120400000178, 5, 'Sangat puas membaca buku ini, banyak sudut pandang baru yang membuka pikiran.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(106, 2025031576430351, 2026120400000151, 3, 'Cukup oke untuk pengantar awal sebelum membaca buku yang lebih mendalam.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(107, 2025031576430351, 2026120400000052, 5, 'Alur dan penyajian materinya menarik dari awal sampai halaman terakhir.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(108, 2025031336548467, 2026120400000250, 5, 'Sangat puas membaca buku ini, banyak sudut pandang baru yang membuka pikiran.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(109, 2026111422368908, 2026120400000190, 4, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(110, 2025031627453537, 2026120400000338, 5, 'Isinya daging semua, cocok untuk pemula maupun yang sudah berpengalaman.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(111, 2025031576430351, 2026120400000011, 5, 'Buku yang sangat luar biasa, penjelasannya runtut dan mudah dipahami.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(112, 2026111422368908, 2026120400000326, 5, 'Buku yang sangat luar biasa, penjelasannya runtut dan mudah dipahami.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(113, 2025031627453537, 2026120400000294, 5, 'Kualitas tulisan sangat baik, bahasanya mengalir dan tidak membosankan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(114, 2025031336548467, 2026120400000114, 4, 'Cukup memuaskan, penjelasannya jelas meskipun temanya tergolong berat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(115, 2025031627453537, 2026120400000262, 5, 'Alur dan penyajian materinya menarik dari awal sampai halaman terakhir.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(116, 2025031627453537, 2026120400000314, 4, 'Bukunya bagus dan informatif, hanya saja ada beberapa bagian yang cukup padat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(117, 2025031336548467, 2026120400000047, 5, 'Sangat merekomendasikan buku ini untuk dibaca, isinya penuh wawasan baru.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(118, 2026111422368908, 2026120400000164, 5, 'Sangat puas membaca buku ini, banyak sudut pandang baru yang membuka pikiran.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(119, 2025031576430351, 2026120400000226, 4, 'Bukunya bagus dan informatif, hanya saja ada beberapa bagian yang cukup padat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(120, 2025031336548467, 2026120400000271, 5, 'Kualitas tulisan sangat baik, bahasanya mengalir dan tidak membosankan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(121, 2025031336548467, 2026120400000050, 4, 'Cukup memuaskan, penjelasannya jelas meskipun temanya tergolong berat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(122, 2026111422368908, 2026120400000325, 5, 'Salah satu buku terbaik di kategori ini, sangat membantu menambah pengetahuan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(123, 2026111422368908, 2026120400000192, 5, 'Kualitas tulisan sangat baik, bahasanya mengalir dan tidak membosankan.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(124, 2025031627453537, 2026120400000046, 4, 'Pembahasannya cukup lengkap dan mudah diikuti, sangat membantu.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(125, 2025031576430351, 2026120400000032, 5, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(126, 2025031627453537, 2026120400000043, 5, NULL, 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(127, 2025031627453537, 2026120400000280, 4, 'Cerita dan penyampaiannya menyentuh, layak untuk dibaca ulang.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(128, 2026111422368908, 2026120400000134, 4, 'Pembahasannya cukup lengkap dan mudah diikuti, sangat membantu.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(129, 2025031336548467, 2026120400000072, 4, 'Bukunya bagus dan informatif, hanya saja ada beberapa bagian yang cukup padat.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(130, 2025031627453537, 2026120400000290, 5, 'Isinya daging semua, cocok untuk pemula maupun yang sudah berpengalaman.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00'),
(131, 2026111422368908, 2026120400000259, 4, 'Buku yang solid dengan contoh-contoh yang relevan dengan kondisi saat ini.', 0, '2026-12-09 03:21:00', '2026-12-09 03:21:00');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'web', '2025-02-10 13:59:43', '2025-02-10 13:59:43'),
(2, 'petugas', 'web', '2025-02-10 13:59:43', '2025-02-10 13:59:43'),
(3, 'user', 'web', '2025-02-10 14:03:42', '2025-02-10 14:03:42');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('wH7ljDuxJaqywSFOipEhMMsyWCrfojyAF3NGMICD', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSkZRYVJ4UHUzMUxYaVJzQzJmcTVkTjJDSEV6Vk0waURENG94YjBnViI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7fX0=', 1796790772),
('Y1ebvN9ILi3Sop0ctDqC39z918VeSd7URsDiKyT9', 2025031336548467, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoid0NlV1ZMZ3hoaWtxbzh1QVJWUHhFT3JrVGhjN1cwY2JiV1BUcWlLViI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjIwMjUwMzEzMzY1NDg0Njc7fQ==', 1796790597),
('ZX4CDi687KqjYcJ92gObBXlgUODnLN6Kal8DBqkC', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic25uY2NWWlViWGZQWFBwRHZzT2JmR2had3JISkh4NVMyZWNzSDJjaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796789983);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'denda_per_hari', '10000', NULL, '2025-03-19 16:22:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telepon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `custom_fields` json DEFAULT NULL,
  `avatar_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `telepon`, `alamat`, `photo`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `custom_fields`, `avatar_url`) VALUES
(2025031336548467, 'mzwawannn', 'kurniawanfirdaus@gmail.com', '0895390631152', 'Grogol 8, Parangtritis, Kretek, Bantul', NULL, NULL, '$2y$12$NLMLf4rCQWi8hyIo4Y.cOukRV9/gLNSvjqZGGwbrxEAdZvqUskKe2', 'KH9rzyvApj6zVHitFWMbOj84iXTMCxFi5XF6bIuLwHCnA8MSe1cIr41cndrv', '2025-03-13 03:48:21', '2025-03-19 00:58:53', 'user', NULL, NULL),
(2025031350416552, 'Petugas', 'petugas@gmail.com', '089567893567', 'sabavoscho, smkn1bantul', NULL, NULL, '$2y$12$bUtfJULhSfa6ENPwTIK4..OQfWc21VZRCmpENhLteQSQptEzx1dua', 'kuawG3IFuuKoMmoIgXHc6pBz6u4SKDlwa14RrLizx2uRF6tgwVrFdI7CTBkn', '2025-03-13 03:09:13', '2025-03-13 03:09:13', 'petugas', NULL, NULL),
(2025031576430351, 'kiaaaa', 'zazkia@gmail.com', '0895415532140', 'Semampir, Panjangrejo, Pundong, Bantul', NULL, NULL, '$2y$12$b1Idhqr398enyIqzdw8.YOIRhjLsj1Xdo0Hwd97eoJTmwq5SJyq/C', NULL, '2025-03-15 04:15:19', '2025-03-15 04:15:19', 'user', NULL, NULL),
(2025031625997410, 'Arongg', 'arongg@gmail.com', '0896785387764', 'Giwangan UH7', NULL, NULL, '$2y$12$UJ6wN///tjRKfz0o6ITb/.U8BqF87Be5MRnBzCAs2.Vbar8uCoaOG', 'cs12hYZJCtcT6WvuLTDsNWb2hrlXSLRVYoVAUrG1rDcBhniSGk6vfS1hvf1z', '2025-03-16 11:00:51', '2025-03-16 11:00:51', 'user', NULL, NULL),
(2025031627453537, 'wawannnnsayangggkiaaaaa', 'firdauzzz@gmail.com', '0895415532134', 'Semampir, Panjangrejo, Pundong, Bantul', NULL, NULL, '$2y$12$.3NGy.K02KR2tfxmqtfzhOucrCqwh1mXM.Z4cNYypEWGmTl9PNHai', 'dVWR8EeJYAQ2QsVFhaD8ItX0m4WEAm6ZFBLEKTvyWHea6YnHfeLhvK0lpqqb', '2025-03-16 06:52:58', '2025-03-16 11:20:06', 'petugas', NULL, NULL),
(2025031641547436, 'frdswwn', 'f@gmail.com', '0895678434452', 'Paris, Kretek', NULL, NULL, '$2y$12$8xDrgmmI9Bfh/xtmGbaMKulZcv8zOayvy7vPhSUuX14KPuJcrxPNa', NULL, '2025-03-16 10:35:14', '2025-03-16 10:35:14', 'user', NULL, NULL),
(2025031649675674, 'aronggwp', 'aronggwp@gmail.com', '0896785435567', 'Giwangan UH7, Yogyakarta', NULL, NULL, '$2y$12$5XbzOQlu0d08rAttOwmMh.HlEgL4KKiIym9zl.D03GzIXCYaN.C/S', NULL, '2025-03-16 11:05:50', '2025-03-16 11:13:43', 'petugas', NULL, NULL),
(2025031657229647, 'kreshna', 'kreshna@gmail.com', '09876574321', 'Manding, Jogja', NULL, NULL, '$2y$12$2vFhy9wWtb9FtK0L2efEbegeE7f0I.BwiOtO3CeuBMruccEWl52xC', NULL, '2025-03-16 10:56:39', '2025-03-16 10:56:39', 'user', NULL, NULL),
(2025032020162281, 'tes', 'tes@gmail.com', '098765432', 'tes', NULL, NULL, '$2y$12$eQfS9m2zXjrUB4CkEzvfyOMh1fw.AITtGOsUhD9v7ftlcZmhm9vb2', NULL, '2025-03-20 01:44:25', '2025-03-20 01:44:25', 'user', NULL, NULL),
(2026111422368908, 'Geraldd', 'kurniawanfirdaus2806@gmail.com', '0895390631153', 'Bantul', NULL, NULL, '$2y$12$Cg.pw7qLkpJugasQF/9e4OxlDkooCkJUFmuQ7daMjm.OsHRDJkqc6', NULL, '2026-11-14 08:19:56', '2026-11-14 08:19:56', 'user', NULL, NULL),
(7513181320250313, 'Admin', 'admin@gmail.com', '0895390645584', 'sabavoscho, smkn1bantul', NULL, NULL, '$2y$12$/AiDp70BLto03G3d9pR7COIAJWC.gBLgyyDEBzZc8LQ0MIC4nQjAu', 'oBweQwTlsDCtoof5X9PV5P5MP0kcjRfyHkv9dBu6Wo2yXdnjCDlLGgrQi0Qi', '2025-03-13 03:04:56', '2025-03-13 03:04:56', 'admin', NULL, NULL),
(9755098220250313, 'Anggota', 'anggota@gmail.com', '0895390678945', 'sabavoscho, smkn1bantul', NULL, NULL, '$2y$12$3FmyS0C18YNJpRcbCO./juy3FBYlAlNXvWLREf43sRyn74eCiQITa', 'Jx1v9pM3cFPpBfWL2pWGYHxZthFMR3qqwgx8dA6ePmLjTGOM8XiCJoYya9Qf', '2025-03-13 03:06:49', '2025-03-19 01:34:06', 'petugas', NULL, NULL);

--
-- Triggers `users`
--
DELIMITER $$
CREATE TRIGGER `after_user_insert` AFTER INSERT ON `users` FOR EACH ROW BEGIN
                IF NEW.role = 'user' THEN
                    INSERT INTO anggota (user_id, nama_lengkap, email, alamat, telepon, created_at, updated_at)
                    VALUES (NEW.id, NEW.name, NEW.email, NEW.alamat, NEW.telepon, NOW(), NOW());
                END IF;
            END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `after_user_update` AFTER UPDATE ON `users` FOR EACH ROW BEGIN
            IF OLD.role = 'user' AND NEW.role <> 'user' THEN
                DELETE FROM anggota WHERE user_id = OLD.id;
            END IF;
        END
$$
DELIMITER ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`id`),
  ADD KEY `anggota_user_id_foreign` (`user_id`);

--
-- Indexes for table `bukus`
--
ALTER TABLE `bukus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bukus_category_id_foreign` (`category_id`),
  ADD KEY `bukus_rack_id_foreign` (`rack_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_nama_unique` (`nama`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `favorites_user_id_foreign` (`user_id`),
  ADD KEY `favorites_buku_id_foreign` (`buku_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `peminjamen`
--
ALTER TABLE `peminjamen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `peminjamen_buku_id_foreign` (`buku_id`),
  ADD KEY `peminjamen_anggota_id_foreign` (`anggota_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `racks`
--
ALTER TABLE `racks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_buku_id_foreign` (`buku_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `anggota`
--
ALTER TABLE `anggota`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `bukus`
--
ALTER TABLE `bukus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2026120400000351;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `peminjamen`
--
ALTER TABLE `peminjamen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=105;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `racks`
--
ALTER TABLE `racks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=132;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9755098220250314;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `anggota`
--
ALTER TABLE `anggota`
  ADD CONSTRAINT `anggota_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bukus`
--
ALTER TABLE `bukus`
  ADD CONSTRAINT `bukus_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `bukus_rack_id_foreign` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_buku_id_foreign` FOREIGN KEY (`buku_id`) REFERENCES `bukus` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `peminjamen`
--
ALTER TABLE `peminjamen`
  ADD CONSTRAINT `peminjamen_anggota_id_foreign` FOREIGN KEY (`anggota_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `peminjamen_buku_id_foreign` FOREIGN KEY (`buku_id`) REFERENCES `bukus` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_buku_id_foreign` FOREIGN KEY (`buku_id`) REFERENCES `bukus` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
