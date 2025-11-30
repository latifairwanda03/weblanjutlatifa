-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2025 at 06:39 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lala_land`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `id_booking` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telepon` varchar(20) NOT NULL,
  `tanggal` date NOT NULL,
  `jumlah` int(11) NOT NULL,
  `khusus` varchar(50) DEFAULT NULL,
  `pembayaran` varchar(50) NOT NULL,
  `bukti` varchar(200) NOT NULL,
  `status` enum('pending','diterima') DEFAULT 'pending',
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp(),
  `id_negara` int(11) DEFAULT NULL,
  `id_tiket` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`id_booking`, `nama`, `email`, `telepon`, `tanggal`, `jumlah`, `khusus`, `pembayaran`, `bukti`, `status`, `dibuat_pada`, `id_negara`, `id_tiket`) VALUES
(1, 'Zaky Irly Alqifari ', 'zakyirly@gmail.com', '089754576467', '2025-11-12', 2, '', 'Transfer Mandiri', 'bukti_1764505835_transfertiga.jpg', 'diterima', '2025-11-30 12:30:35', 3, 1),
(2, 'Mutiara ', 'mutiara@gmail.com', '08654345678', '2025-10-12', 1, 'Payung', 'DANA', 'bukti_1764506021_transfersatu.jpg', 'diterima', '2025-11-30 12:33:41', 2, 2),
(3, 'Naura Ayu', 'nauraa@gmail.com', '0898765432', '2025-11-26', 4, 'Akses Troler', 'Transfer Mandiri', 'bukti_1764506212_transferdua.jpg', 'diterima', '2025-11-30 12:36:52', 3, 1),
(4, 'Kylie Jenner', 'jennerr@gmail.com', '0876543567', '2025-11-29', 3, 'Akses Troler', 'Transfer BNI', 'bukti_1764506337_transfersatu.jpg', 'diterima', '2025-11-30 12:38:57', 10, 1),
(5, 'Mutiara Qolbi', 'mutiaraaaa@gmail.com', '0898765436', '2025-11-26', 2, 'Portable fan', 'Transfer BCA', 'bukti_1764506409_transferempat.jpg', 'diterima', '2025-11-30 12:40:09', 4, 2),
(6, 'Aulia Fitrah', 'auliaaaul@gmail.com', '089876545', '2025-11-23', 2, 'Portable fan', 'Transfer BRI', 'bukti_1764506515_transfertiga.jpg', 'diterima', '2025-11-30 12:41:55', 4, 1),
(7, 'Saniatil Wadai ', 'sann@gmail.com', '089776543', '2025-11-24', 2, 'Raincoat', 'Transfer BRI', 'bukti_1764506616_transfertiga.jpg', 'diterima', '2025-11-30 12:43:36', 1, 1),
(8, 'Naila Alazka', 'nailaa@gmail.com', '080987654', '2025-11-25', 1, 'Portable fan', 'Transfer Mandiri', 'bukti_1764506701_transfertiga.jpg', 'diterima', '2025-11-30 12:45:01', 2, 2),
(9, 'Renjana Manohara', 'renjana@gmail.com', '08967577787', '2025-11-27', 2, 'Payung', 'DANA', 'bukti_1764506755_transfersatu.jpg', 'diterima', '2025-11-30 12:45:55', 5, 2),
(10, 'Kintan Ananda', 'kintann@gmail.com', '089876543', '2025-11-25', 1, 'Portable fan', 'Transfer BNI', 'bukti_1764506866_transferdua.jpg', 'diterima', '2025-11-30 12:47:46', 10, 1),
(11, 'Muhammad Salsabil', 'ebill@gmail.com', '089876543', '2025-11-25', 1, '', 'DANA', 'bukti_1764506945_transfersatu.jpg', 'diterima', '2025-11-30 12:49:05', 4, 2),
(12, 'Muhammad Ihsan', 'ihsaann@gmail.com', '0898765432', '2025-11-29', 4, 'Payung', 'OVO', 'bukti_1764507043_transfersatu.jpg', 'diterima', '2025-11-30 12:50:43', 4, 1),
(13, 'Cala Alletha', 'calaa@gmail.com', '0897876543', '2025-11-27', 3, 'Akses Troler', 'Transfer BCA', 'bukti_1764507146_transfersatu.jpg', 'diterima', '2025-11-30 12:52:26', 3, 1),
(14, 'Andinii', 'andinii@gmail.com', '08987654', '2025-11-25', 2, 'Portable fan', 'OVO', 'bukti_1764507248_transfertiga.jpg', 'diterima', '2025-11-30 12:54:08', 10, 1),
(15, 'Iqbaal Ramadhan', 'baale@gmail.com', '08889878675', '2025-11-26', 3, 'Baby carrier', 'Transfer BNI', 'bukti_1764507308_transferdua.jpg', 'diterima', '2025-11-30 12:55:08', 3, 1),
(16, 'Milea Adnan Husein', 'mileaaa@gmail.com', '0887654345', '2025-11-25', 6, 'Portable fan', 'Transfer BNI', 'bukti_1764507366_transfertiga.jpg', 'diterima', '2025-11-30 12:56:06', 4, 2),
(17, 'Ancika Mehrunisa Rabu', 'ancikaaaa@gmail.com', '08098765432', '2025-11-25', 3, 'Kursi Roda', 'Transfer Mandiri', 'bukti_1764507426_transferempat.jpg', 'diterima', '2025-11-30 12:57:06', 5, 1),
(18, 'Algani Rayhan Irwanda', 'alganii@gmail.com', '089876543', '2025-11-28', 5, 'Portable fan', 'Transfer BRI', 'bukti_1764508254_transfersatu.jpg', 'diterima', '2025-11-30 13:10:54', 4, 1),
(19, 'Radipta Alfari', 'radipta@gmail.com', '089876543', '2025-11-28', 1, '', 'Transfer Mandiri', 'bukti_1764512995_transfersatu.jpg', 'pending', '2025-11-30 14:29:55', 5, 1),
(20, 'Jingga Jashelia', 'jingga@gmail.com', '08098765432', '2025-11-24', 2, 'Portable fan', 'Transfer Mandiri', 'bukti_1764513210_transfersatu.jpg', 'pending', '2025-11-30 14:33:30', 5, 2),
(21, 'Nabilla Cheryl ', 'nabila@gmail.com', '089876543', '2025-11-27', 2, 'Raincoat', 'Transfer BRI', 'bukti_1764520587_transfersatu.jpg', 'pending', '2025-11-30 16:36:27', 4, 2),
(22, 'Gissocha Bennifi ', 'ocha@gmail.com', '0898765432', '2025-11-27', 1, 'Payung', 'DANA', 'bukti_1764521429_transfersatu.jpg', 'pending', '2025-11-30 16:50:29', 5, 2);

-- --------------------------------------------------------

--
-- Table structure for table `jenis_tiket`
--

CREATE TABLE `jenis_tiket` (
  `id_tiket` int(11) NOT NULL,
  `nama_tiket` varchar(50) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jenis_tiket`
--

INSERT INTO `jenis_tiket` (`id_tiket`, `nama_tiket`, `deskripsi`, `harga`, `gambar`) VALUES
(1, 'VIP', 'Tour guide pribadi selama berada di dalam taman,\r\n\r\nAkses cepat (fast lane) ke semua wahana populer,\r\n\r\nTempat duduk khusus untuk parade dan pertunjukan,\r\n\r\nAkses ke VIP Lounge untuk istirahat nyaman,\r\n\r\nMeet & Greet eksklusif dengan karakter Disney tanpa antre,\r\n\r\nPrioritas pemesanan restoran premium,\r\n\r\nSouvenir atau merchandise edisi VIP,\r\n\r\nMasuk lebih awal sebelum taman dibuka,\r\n\r\nAkses khusus setelah taman tutup (area tertentu),\r\n\r\nBantuan concierge untuk pengaturan jadwal dan kebutuhan khusus,', 6500000, 'tiketvip.jpeg'),
(2, 'Regular', 'Akses masuk ke seluruh area taman dan wahana umum,\r\n\r\nBisa menikmati parade, show, dan atraksi standar,\r\n\r\nHarga lebih terjangkau untuk semua kalangan,\r\n\r\nCocok untuk kunjungan santai dan keluarga,\r\n\r\nFleksibel: bebas memilih waktu bermain sendiri,', 2000000, 'tiketregular.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

CREATE TABLE `login` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`id_user`, `nama`, `email`, `password`, `role`) VALUES
(1, 'admin', 'admin@gmail.com', '0192023a7bbd73250516f069df18b500', 'admin'),
(2, 'user', 'user@gmail.com', '6ad14ba9986e3615423dfca256d04e3f', 'user');

-- --------------------------------------------------------

--
-- Table structure for table `makanan`
--

CREATE TABLE `makanan` (
  `id_makanan` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `deskripsi` varchar(255) DEFAULT NULL,
  `harga` int(11) NOT NULL,
  `gambar` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `makanan`
--

INSERT INTO `makanan` (`id_makanan`, `nama`, `deskripsi`, `harga`, `gambar`) VALUES
(1, 'Churros Classic', 'Churros manis bertabur cinnamon sugar yang jadi ikon Disneyland.', 70000, 'makanansatu.jpeg'),
(2, 'Turkey Leg', 'Daging kalkun besar khas Disneyland', 150000, 'makanandua.jpeg'),
(3, 'Mickey-Shaped Ice Cream Bar', 'Es krim vanilla berlapis coklat berbentuk kepala Mickey', 65000, 'makanantiga.jpeg'),
(4, 'Dole Whip Pineapple', 'Soft-serve nanas segar yang super menyegarkan', 60000, 'makananempat.jpeg'),
(5, 'Corn Dog Disneyland', 'Corn dog tebal dan crunchy dengan sosis juicy di dalamnya', 85000, 'makananlima.jpeg'),
(6, 'Popcorn Disney', 'Popcorn renyah dengan rasa unik seperti caramel, honey, atau strawberry', 55000, 'makananenam.jpeg'),
(9, 'Mickey Pretzel', 'Pretzel besar berbentuk Mickey yang gurih dan lembut\r\n\r\n', 75000, 'makanantujuh.jpeg'),
(10, 'Blue Milk (Star Wars Galaxy’s Edge)', 'Minuman biru creamy futuristik dari dunia Star Wars', 90000, 'makanandelapan.jpeg'),
(11, 'Green Milk (Star Wars)', 'Varian hijau dengan rasa tropis yang lebih segar', 90000, 'makanansembilan.jpeg'),
(12, 'Disney Cotton Candy', 'Gulali warna-warni super fluffy yang cantik difoto', 45000, 'makanansepuluh.jpeg'),
(13, 'Mickey Waffle', 'Waffle bentuk Mickey yang manis dan empuk', 80000, 'makanansebelas.jpeg'),
(14, 'Pixar Lemonade', 'Lemonade segar berwarna biru/merah ala Pixar Pier', 55000, 'makananduabelas.jpeg'),
(15, 'Ramen Jepang (Tokyo DisneySea)', 'Ramen hangat dengan kuah gurih dan topping khas Jepang', 120000, 'makanantigabelas.jpeg'),
(16, 'Gyoza Dog', 'Pao panjang isi gyoza yang lembut dan gurih', 90000, 'makananempatbelas.jpeg'),
(17, 'Popcorn Bucket Special', 'Popcorn dalam bucket karakter lucu yang bisa dibawa pulang', 250000, 'makananlimabelas.jpeg'),
(18, 'Croque Monsieur', 'Roti panggang keju dan ham ala Prancis yang creamy', 110000, 'makananenambelas.jpeg'),
(19, 'Hot Cocoa Disney', 'Coklat panas manis yang cocok diminum saat parade malam', 50000, 'makanantujuhbelas.jpeg'),
(20, 'Apple Caramel Stick', 'Apel besar berlapis karamel tebal dan crunchy', 85000, 'makanandelapanbelas.jpeg'),
(21, 'Little Green Alien Mochi', 'Mochi isi custard berbentuk alien imut Toy Story', 100000, 'makanansembilanbelas.jpeg'),
(22, 'Lobster Roll', 'Roti bao lembut berbentuk Mickey dengan isian ayam/char siu', 75000, 'makananduapuluh.jpeg'),
(23, 'Bao Bun Mickey', 'Roti bao lembut berbentuk Mickey dengan isian ayam/char siu.', 75000, 'makananduasatu.jpeg'),
(24, 'Smoked Chicken Leg', 'Paha ayam panggang smoky yang juicy dan gurih', 120000, 'makananduadua.jpeg'),
(25, 'Mickey Pizza Slice', 'Pizza mini berbentuk kepala Mickey', 85000, 'makananduatiga.jpeg'),
(26, 'Frozen Mango Slush', 'Minuman slush mangga segar, manis dan dingin', 55000, 'makananduaempat.jpeg'),
(27, 'Chocolate Lava', 'Kue coklat dengan lelehan creamy di dalamnya', 95000, 'makanandualima.jpeg'),
(28, 'Mickey Crispy Treat', 'Rice crispy marshmallow berbentuk Mickey yang manis dan chewy', 65000, 'makananduaenam.jpeg'),
(29, 'Grilled Chicken Skewer', 'Sate ayam panggang bumbu manis-gurih ala Adventureland.', 70000, 'makananduatujuh.jpeg'),
(30, 'Macaron Minnie Pink', 'Macaron cantik warna pink manis dengan filling creamy.', 85000, 'makananduadelapan.jpeg'),
(31, 'Fruit Cup Disney', 'Potongan buah segar untuk pilihan ringan dan sehat', 50000, 'makananduasembilan.jpeg'),
(32, 'Sparkling Apple Drink', 'Minuman apel bersoda yang manis, segar, dan ringan.', 55000, 'makanantigapuluh.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `negara`
--

CREATE TABLE `negara` (
  `id_negara` int(11) NOT NULL,
  `nama_negara` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `negara`
--

INSERT INTO `negara` (`id_negara`, `nama_negara`, `deskripsi`, `gambar`) VALUES
(1, '🇺🇸 Disneyland Resort – California', 'Disneyland California adalah taman Disney pertama di dunia, tempat semua keajaiban bermula. Suasananya klasik, penuh nostalgia, dan terasa paling “Disney” dibanding yang lain. Di sini, pengunjung bisa menikmati wahana-wahana original dan parade ikonik yang membawa kembali kenangan masa kecil.', 'disneyland_california.jpeg'),
(2, 'Walt Disney World Florida', 'Walt Disney World Florida\r\n\r\nWalt Disney World merupakan kompleks Disney terbesar di dunia dengan empat taman besar dan ratusan atraksi. Pengalaman di sini terasa paling lengkap, mulai dari petualangan, teknologi, hingga hiburan megah yang tidak ada di tempat lain. Cocok untuk yang ingin menikmati Disney dalam skala besar dan spektakuler.', 'disneyland_florida.jpeg'),
(3, 'Tokyo Disneyland', 'Tokyo Disneyland terkenal sebagai Disney paling cantik dan paling rapi. Pelayanannya luar biasa berkat budaya omotenashi Jepang, membuat pengunjung merasa sangat diperhatikan. Setiap detailnya dibuat sempurna, menjadikannya destinasi ideal bagi keluarga maupun pencinta keindahan visual.', 'disneyland_tokyo.jpeg'),
(4, 'Disneyland Paris', 'Disneyland Paris menawarkan pesona fantasi dengan nuansa romantis khas Eropa. Arsitekturnya elegan, kastilnya aesthetic, dan suasananya terasa seperti masuk ke dunia dongeng yang anggun. Sangat cocok untuk pasangan, honeymoon, atau siapa pun yang mencari pengalaman Disney yang lebih berkelas dan memanjakan mata.', 'disneyland_paris.jpeg'),
(5, 'Hong Kong Disneyland', 'Hong Kong Disneyland adalah pilihan paling dekat dan paling ramah keluarga. Ukurannya tidak terlalu besar, sehingga nyaman untuk anak-anak dan tidak membuat lelah. Antriannya cenderung lebih singkat, dan suasananya hangat, cocok untuk liburan santai tanpa ribet.', 'disneyland_hongkong.jpeg'),
(10, 'Shanghai Disneyland', 'Shanghai Disneyland adalah taman Disney paling modern dengan teknologi wahana yang canggih. Kastilnya merupakan yang terbesar di seluruh dunia, dan atraksi seperti TRON Lightcycle memberikan pengalaman futuristik yang keren dan berbeda dari Disney lain. Tempat ini cocok untuk pengunjung yang ingin merasakan Disney versi masa depan.', 'disneyland_cina.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan_makanan`
--

CREATE TABLE `pesanan_makanan` (
  `id_pesan` int(11) NOT NULL,
  `id_booking` int(11) NOT NULL,
  `id_makanan` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `total` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesanan_makanan`
--

INSERT INTO `pesanan_makanan` (`id_pesan`, `id_booking`, `id_makanan`, `jumlah`, `total`) VALUES
(37, 1, 16, 1, 90000),
(38, 1, 3, 1, 65000),
(39, 2, 21, 1, 100000),
(40, 3, 30, 1, 85000),
(41, 3, 5, 2, 170000),
(42, 3, 10, 4, 360000),
(43, 4, 3, 2, 130000),
(44, 5, 4, 1, 60000),
(45, 6, 6, 1, 55000),
(46, 7, 2, 1, 150000),
(47, 7, 11, 2, 180000),
(48, 8, 17, 1, 250000),
(49, 8, 31, 1, 50000),
(50, 9, 32, 1, 55000),
(51, 9, 27, 1, 95000),
(52, 9, 12, 1, 45000),
(53, 11, 1, 1, 70000),
(54, 10, 14, 1, 55000),
(55, 10, 19, 1, 50000),
(56, 12, 5, 1, 85000),
(57, 12, 9, 3, 225000),
(58, 12, 18, 4, 440000),
(59, 13, 2, 1, 150000),
(60, 13, 22, 3, 225000),
(61, 14, 12, 1, 45000),
(62, 15, 23, 1, 75000),
(63, 16, 25, 1, 85000),
(64, 17, 24, 1, 120000),
(65, 17, 26, 1, 55000),
(66, 18, 2, 1, 150000),
(67, 20, 3, 1, 65000),
(68, 21, 19, 1, 50000),
(69, 21, 28, 1, 65000),
(70, 21, 6, 1, 55000),
(71, 22, 3, 1, 65000);

-- --------------------------------------------------------

--
-- Table structure for table `ulasan`
--

CREATE TABLE `ulasan` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `pesan` text NOT NULL,
  `waktu` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ulasan`
--

INSERT INTO `ulasan` (`id`, `nama`, `email`, `pesan`, `waktu`) VALUES
(1, 'Zaky Irly Alqifari', 'zakyirly@gmail.com', 'Pengalaman luar biasa! Semua wahana terasa sangat hidup, antriannya panjang tapi terbayar dengan suasana yang magis', '2025-11-30 12:04:33'),
(2, 'Mutiara cantik', 'mutiara@gmail.com', 'Agak kecewa karena beberapa wahana tutup untuk perawatan, tapi parade malamnya tetap bikin merinding', '2025-11-30 12:05:12'),
(3, 'Naura Ayu ', 'nauraa@gmail.com', 'Harga es krimnya 80 ribu. Aku beli sambil ketawa, pas makan sambil nangis', '2025-11-30 12:07:34'),
(4, 'Kylie Jenner', 'jennerr@gmail.com', 'Bertemu Mickey Mouse, tapi anakku malah nangis karena mikir itu tikus raksasa. Ya bener sih', '2025-11-30 12:08:39'),
(5, 'Algani Rayhan Irwanda', 'alganii@gmail.com', 'Kalau bisa kasih saran: perlu lebih banyak tempat duduk di area outdoor. Capek banget jalan keliling', '2025-11-30 12:09:40'),
(6, 'Mutiara Qolbi', 'mutiaraaaaa@gmail.com', 'Wahana Space Mountain benar-benar bikin ketagihan! Sampai naik dua kali', '2025-11-30 12:10:48'),
(7, 'Aulia Fitrah', 'auliaaaul@gmail.com', 'Sempat hujan, tapi makin seru. Rasa-rasanya kayak ikut film musikal. Tinggal kurang nyanyi aja ', '2025-11-30 12:12:33'),
(8, 'Saniatil wadai', 'sann@gmail.com', 'Sebenarnya bagus, tapi cuaca panas bikin pengalaman agak melelahkan. Perlu lebih banyak area berteduh', '2025-11-30 12:13:28'),
(9, 'Naila alazka', 'nailaa@gmail.com', 'Pas liat kembang api, tiba-tiba keinget mantan yang dulu janji mau ke sini bareng… eh dia ke sini sama orang lain duluan. Sakit tapi indah', '2025-11-30 12:15:18'),
(10, 'Renjana Manohara', 'renjana@gmail.com', 'Tempatnya indah, tapi kaki ku sakit seolah habis naik gunung. Tapi nggak apa-apa, demi vibes', '2025-11-30 12:16:56'),
(11, 'Kintan Ananda', 'kintann@gmail.com', 'Dapet foto sama Elsa! Tapi fotonya blur. Katanya itu efek kekuatan es… ya udahlah', '2025-11-30 12:18:16'),
(12, 'Muhammad Salsabil', 'ebill@gmail.com', 'Beli churros 100 ribu lebih, tapi enak. Mungkin tepungnya ada campuran glitter kebahagiaan', '2025-11-30 12:19:54'),
(13, 'Muhammad Ihsan', 'ihsaann@gmail.com', 'Ke Disneyland berempat, pulang tinggal bertiga. Satu hilang tapi ketemu di toko suvenir', '2025-11-30 12:21:16'),
(14, 'Cala Alletha', 'calaa@gmail.com', 'Tempat paling magical di dunia! Musik, dekorasi, petugasnya — semuanya terasa seperti mimp', '2025-11-30 12:23:03'),
(15, 'Andinii', 'andinii@gmail.com', 'Atmosfernya bikin nostalgia masa kecil. Setiap sudut seperti di film animasi', '2025-11-30 12:23:44'),
(16, 'Iqbaal Ramadhan', 'baale@gmail.com', 'Main wahana air sampai basah, tapi ketawa terus. Kayak cinta… kadang nyebelin tapi seru', '2025-11-30 12:25:17'),
(17, 'Milea Adnan Husein', 'mileaa@gmail.com', 'Menonton pertunjukan kembang api sambil mendengar lagu-lagu klasik Disney membuat hati terasa penuh', '2025-11-30 12:27:21'),
(18, 'Ancika Mehrunisa Rabu', 'ancikaaaa@gmail.com', 'Tempat ini mengingatkan saya bahwa kebahagiaan masa kecil itu sederhana: warna-warni, tawa, dan rasa takjub', '2025-11-30 12:28:33'),
(19, 'Radipta Alfari', 'radipta@gmail.com', 'keren\r\n', '2025-11-30 14:33:55'),
(20, 'Jingga Jashelia', 'jingga@gmail.com', 'Ada yang cosplay Rapunzel rambut panjang banget. Aku pengen nanya shampoonya apa', '2025-11-30 14:41:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id_booking`),
  ADD KEY `fk_negara` (`id_negara`),
  ADD KEY `fk_tiket` (`id_tiket`);

--
-- Indexes for table `jenis_tiket`
--
ALTER TABLE `jenis_tiket`
  ADD PRIMARY KEY (`id_tiket`);

--
-- Indexes for table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `makanan`
--
ALTER TABLE `makanan`
  ADD PRIMARY KEY (`id_makanan`);

--
-- Indexes for table `negara`
--
ALTER TABLE `negara`
  ADD PRIMARY KEY (`id_negara`);

--
-- Indexes for table `pesanan_makanan`
--
ALTER TABLE `pesanan_makanan`
  ADD PRIMARY KEY (`id_pesan`),
  ADD KEY `id_booking` (`id_booking`),
  ADD KEY `id_makanan` (`id_makanan`);

--
-- Indexes for table `ulasan`
--
ALTER TABLE `ulasan`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `id_booking` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `jenis_tiket`
--
ALTER TABLE `jenis_tiket`
  MODIFY `id_tiket` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `login`
--
ALTER TABLE `login`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `makanan`
--
ALTER TABLE `makanan`
  MODIFY `id_makanan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `negara`
--
ALTER TABLE `negara`
  MODIFY `id_negara` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pesanan_makanan`
--
ALTER TABLE `pesanan_makanan`
  MODIFY `id_pesan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `ulasan`
--
ALTER TABLE `ulasan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `fk_negara` FOREIGN KEY (`id_negara`) REFERENCES `negara` (`id_negara`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tiket` FOREIGN KEY (`id_tiket`) REFERENCES `jenis_tiket` (`id_tiket`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pesanan_makanan`
--
ALTER TABLE `pesanan_makanan`
  ADD CONSTRAINT `pesanan_makanan_ibfk_1` FOREIGN KEY (`id_booking`) REFERENCES `booking` (`id_booking`),
  ADD CONSTRAINT `pesanan_makanan_ibfk_2` FOREIGN KEY (`id_makanan`) REFERENCES `makanan` (`id_makanan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
