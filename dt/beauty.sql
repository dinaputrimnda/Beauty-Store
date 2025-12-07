-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:4306
-- Generation Time: Dec 07, 2025 at 01:42 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `beauty`
--

-- --------------------------------------------------------

--
-- Table structure for table `details`
--

CREATE TABLE `details` (
  `id_orders` int(10) NOT NULL,
  `id_barang` int(10) NOT NULL,
  `harga_satuan` int(99) NOT NULL,
  `qty` int(99) NOT NULL,
  `rating` int(1) DEFAULT 0,
  `ulasan` longtext DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `details`
--

INSERT INTO `details` (`id_orders`, `id_barang`, `harga_satuan`, `qty`, `rating`, `ulasan`, `foto`) VALUES
(14, 45, 91000, 1, 0, NULL, NULL),
(14, 47, 208000, 1, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `jasa_kirim`
--

CREATE TABLE `jasa_kirim` (
  `id_jasa` int(10) NOT NULL,
  `nama_jasa` varchar(99) NOT NULL,
  `harga_jasa` int(99) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jasa_kirim`
--

INSERT INTO `jasa_kirim` (`id_jasa`, `nama_jasa`, `harga_jasa`) VALUES
(1, 'Sicepat', 24000),
(2, 'JNE', 25000),
(3, 'J&T', 23000);

-- --------------------------------------------------------

--
-- Table structure for table `keranjang`
--

CREATE TABLE `keranjang` (
  `id_keranjang` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_barang` int(11) NOT NULL,
  `qty` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `keranjang`
--

INSERT INTO `keranjang` (`id_keranjang`, `id_user`, `id_barang`, `qty`) VALUES
(1, 5, 4, 1),
(2, 5, 2, 1),
(3, 5, 6, 1),
(4, 5, 12, 1),
(5, 5, 16, 1),
(6, 5, 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `metode`
--

CREATE TABLE `metode` (
  `id_metode` int(10) NOT NULL,
  `nama_metode` varchar(99) NOT NULL,
  `harga_admin` int(10) NOT NULL,
  `va` bigint(99) NOT NULL,
  `qr` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metode`
--

INSERT INTO `metode` (`id_metode`, `nama_metode`, `harga_admin`, `va`, `qr`) VALUES
(1, 'Bank BNI', 2000, 8241002201150001, 'assets/img/qr_others.jpg'),
(2, 'Bank BRI', 2000, 888100876543214, 'assets/img/qr_others.jpg'),
(3, 'Bank Mandiri', 2000, 89630011000001, 'assets/img/qr_others.jpg'),
(4, 'Bank BTN', 2000, 934590010000000013, 'assets/img/qr_others.jpg'),
(5, 'Dana', 2000, 85806203920, 'assets/img/qr_dana.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id_orders` int(10) NOT NULL,
  `id_user` int(10) NOT NULL,
  `id_jasa` int(10) NOT NULL,
  `id_metode` int(10) NOT NULL,
  `tanggal` datetime NOT NULL,
  `pesan` varchar(255) NOT NULL,
  `konfirmasi` varchar(99) NOT NULL,
  `status` varchar(99) NOT NULL,
  `bukti_pembayaran` varchar(255) NOT NULL,
  `resi` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id_orders`, `id_user`, `id_jasa`, `id_metode`, `tanggal`, `pesan`, `konfirmasi`, `status`, `bukti_pembayaran`, `resi`) VALUES
(14, 5, 1, 1, '2025-12-07 19:20:27', 'Nama: Dina Putri | Alamat: Telang. Kab bangkalan. Jawa Timur | Payment: cod', 'Terkonfirmasi', 'Selesai', '', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_admin`
--

CREATE TABLE `tb_admin` (
  `id_admin` int(10) NOT NULL,
  `username` varchar(99) NOT NULL,
  `password` varchar(99) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_admin`
--

INSERT INTO `tb_admin` (`id_admin`, `username`, `password`) VALUES
(1, 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `tb_barang`
--

CREATE TABLE `tb_barang` (
  `id_barang` int(10) NOT NULL,
  `nama_barang` varchar(99) NOT NULL,
  `harga` int(99) NOT NULL,
  `img` varchar(99) NOT NULL,
  `kategori` varchar(99) NOT NULL,
  `merk` varchar(99) NOT NULL,
  `keterangan` varchar(5000) NOT NULL,
  `stok` int(10) NOT NULL,
  `terjual` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_barang`
--

INSERT INTO `tb_barang` (`id_barang`, `nama_barang`, `harga`, `img`, `kategori`, `merk`, `keterangan`, `stok`, `terjual`) VALUES
(27, 'Flawless Foundation', 156000, 'assets/img/6935674a5f1d9.jpeg', 'Makeup', 'Pond\\\'s', 'Foundation dengan hasil natural dan tahan lama, formulasikan untuk meratakan warna kulit tanpa terasa berat. Manfaat : - Menyamarkan pori dan noda secara natural. - Memberikan tampilan matte lembut sepanjang hari. - Tidak mudah cakey dan terasa ringan di kulit. Cara Pakai : Aplikasikan tipis menggunakan sponge atau brush, mulai dari bagian tengah wajah. Cocok untuk : Semua jenis kulit, termasuk kulit sensitif.', 100, 0),
(28, 'Cushion Foundation', 208000, 'assets/img/693568788af76.webp', 'Makeup', 'Hada Labo', 'Cushion ringan yang memberikan hasil glowing sehat dan coverage menengah. Manfaat : - Membuat kulit tampak lebih cerah dan lembap. - Menghasilkan finish glowing namun tidak berminyak. - Mudah dibawa dan digunakan untuk touch-up. Cara Pakai : Tekan puff secara perlahan lalu tap merata ke seluruh wajah. Cocok untuk : Kulit normal, kering, dan kombinasi.', 105, 0),
(29, 'Glow BB Cream', 143000, 'assets/img/6935691d3d4d6.jpeg', 'Makeup', 'Make Over', 'BB Cream dengan tekstur ringan yang memberikan hasil natural glowing. Manfaat: - Meratakan warna kulit tanpa tampak tebal. - Mengandung moisturizer untuk kulit lebih lembap. - Cocok untuk penggunaan sehari-hari. Cara Pakai:\\r\\nAplikasikan ke wajah lalu ratakan dengan jari, sponge, atau brush. Cocok untuk: Kulit normal hingga kering.', 100, 0),
(30, 'Sweet Blush On', 91000, 'assets/img/69356979d1aaf.webp', 'Makeup', 'Emina', 'Blush on lembut dengan warna natural yang memberikan rona segar pada pipi.  Manfaat: - Memberikan efek merona alami. - Tekstur halus dan mudah dibaurkan. - Tahan lama tanpa membuat kulit berminyak. Cara Pakai: Sapukan tipis di area tulang pipi dengan brush. Cocok untuk: Semua jenis kulit.', 88, 0),
(31, 'Perfect Line Eyeliner', 65000, 'assets/img/69356a6a2492f.jpeg', 'Makeup', 'YOU', 'Eyeliner waterproof dengan ujung presisi yang mudah digunakan. Manfaat: - Warna hitam pekat sekali oles. - Tahan air dan keringat. - Cocok untuk tightline dan wing eyeliner. Cara Pakai: Tarik garis tipis dari ujung dalam ke luar sesuai bentuk mata. Cocok untuk: Pemula hingga profesional.', 98, 0),
(32, 'Soft Matte Powder', 169000, 'assets/img/69356af50a5a9.avif', 'Makeup', 'Make Over', 'Bedak matte halus untuk tampilan bebas kilap sepanjang hari. Manfaat: - Mengontrol minyak berlebih. - Membuat kulit tampak halus dan lembut. - Tidak menyumbat pori. Cara Pakai: Aplikasikan menggunakan brush atau sponge setelah foundation. Cocok untuk: Kulit berminyak dan kombinasi.', 90, 0),
(33, 'Soft Compact Powder', 162499, 'assets/img/69356b568279f.jpeg', 'Makeup', 'Make Over', 'Bedak compact ringan yang memberikan hasil matte natural. Manfaat: - Membantu mengunci makeup. - Tidak membuat kulit terasa kering. - Mudah dibawa untuk touch-up. Cara Pakai: Tap ringan pada area wajah yang membutuhkan. Cocok untuk: Semua jenis kulit.', 100, 0),
(34, 'Velvet Matte Lipstick', 117000, 'assets/img/69356bb0a8c19.webp', 'Makeup', 'Hada Labo', 'Lipstik matte lembut dengan warna intens dan tidak membuat bibir kering. Manfaat: - Pigmentasi tinggi sekali oles. - Tekstur creamy namun tetap matte. - Tahan lama dan ringan. Cara Pakai: Aplikasikan langsung pada bibir atau gunakan lip brush. Cocok untuk: Penggunaan harian dan acara spesial.', 100, 0),
(35, 'Shiny Lip Gloss', 65000, 'assets/img/69356bf5467a7.jpg', 'Makeup', 'The Originote', 'Lip gloss dengan efek berkilau yang membuat bibir tampak penuh. Manfaat: - Memberikan kilau natural. - Tidak lengket. - Dapat digunakan sendiri atau di atas lipstick. Cara Pakai: Oleskan tipis di seluruh bibir. Cocok untuk: Semua jenis bibir.', 110, 0),
(36, 'Volume Lash Mascara', 104000, 'assets/img/69356c4376cd0.jpeg', 'Makeup', 'Somethinc', 'Maskara volumizing yang membuat bulu mata tampak lebih panjang dan tebal. Manfaat: - Memberi volume tanpa menggumpal. - Tahan air dan smudge-proof. - Brush melentikkan bulu mata secara natural.  Cara Pakai: Aplikasikan dari pangkal bulu mata ke atas. Cocok untuk:\\r\\nBulu mata pendek maupun lurus.', 100, 0),
(37, 'Glow Highlighter', 175500, 'assets/img/69356c9485f2c.png', 'Makeup', 'YOU', 'Highlighter dengan kilau lembut untuk tampilan glowing natural. Manfaat: - Memberikan efek radiant tanpa berlebihan. - Tekstur halus dan mudah dibaurkan. - Tahan lama. Cara Pakai: Aplikasikan di tulang pipi, hidung, dan area yang ingin disorot. Cocok untuk: Semua jenis kulit.', 99, 0),
(38, 'Natural Eyeshadow Palette', 129999, 'assets/img/69356cda36c46.webp', 'Makeup', 'Make Over', 'Palet eyeshadow warna natural yang cocok untuk tampilan sehari-hari maupun glam. Manfaat: - Pigmentasi lembut namun buildable. - Warna mudah dibaurkan. - Cocok untuk pemula. Cara Pakai: Gunakan warna matte untuk base dan shimmer untuk highlight.\\r\\n\\r\\nCocok untuk:\\r\\nSemua tone kulit.', 199, 0),
(39, 'Soft Touch Concealer', 115699, 'assets/img/69356d2e712a8.jpeg', 'Makeup', 'Pond\\\'s', 'Concealer lembut yang menutupi noda dan lingkar mata tanpa creasing. Manfaat: - Coverage medium-high. - Ringan dan mudah dibaurkan. - Tidak menggumpal sepanjang hari. \\r\\nCara Pakai: Beri titik kecil pada area yang ingin ditutupi lalu tap ringan. Cocok untuk: Kulit normal hingga berminyak.', 89, 0),
(40, 'Bright Glow Serum', 102699, 'assets/img/69356d8660cc5.jpg', 'Serum', 'Scarlett', 'Serum brightening dengan kandungan Niacinamide dan Vitamin C. Manfaat: - Mencerahkan kulit kusam. - Membantu menyamarkan noda hitam. - Meningkatkan kekenyalan kulit. Cara Pakai: Gunakan 3 tetes setelah toner, pijat hingga meresap. Cocok untuk: Kulit kusam dan tidak merata.', 100000, 0),
(41, 'Hydrating Face Mist', 130000, 'assets/img/69356dd7da9a1.avif', 'Facial Wash', 'MS Glow', 'Face mist menyegarkan dengan aroma lembut yang melembapkan kulit. Manfaat: - Menghidrasi kulit kering. - Menyegarkan wajah sepanjang hari. - Dapat digunakan sebelum dan setelah makeup. Cara Pakai: Semprotkan dari jarak 20 cm. Cocok untuk: Semua jenis kulit.', 120, 0),
(42, 'Smooth Skin Primer', 128700, 'assets/img/69356e613f20a.jpg', 'Skincare', 'Wardah', 'Primer dengan tekstur halus yang membuat makeup lebih tahan lama. Manfaat: - Menyamarkan pori.- Mengurangi kilap. - Membuat foundation lebih smooth. Cara Pakai:\\r\\nGunakan sebelum foundation pada area T-zone. Cocok untuk: Kulit berminyak dan kombinasi.', 88, 0),
(43, 'Pure Cleansing Oil', 169000, 'assets/img/69356ee5eba2d.webp', 'Tonner', 'Garnier', 'Cleansing oil lembut yang membersihkan makeup waterproof tanpa iritasi. Manfaat: - Melarutkan makeup berat. - Tidak membuat kulit kering. - Menjaga skin barrier.  Cara Pakai: Pijat pada wajah kering lalu bilas dengan air. Cocok untuk : Semua jenis kulit.', 80, 0),
(44, 'Rose Water Toner', 117000, 'assets/img/69356f312605b.webp', 'Tonner', 'The Originote', 'Toner dengan kandungan ekstrak mawar yang menenangkan kulit. Manfaat: - Menyegarkan wajah. - Menghidrasi kulit sebelum serum. - Mengurangi kemerahan ringan. Cara Pakai: Tuang pada kapas atau tepuk langsung ke kulit. Cocok untuk: Kulit kering, sensitif, dan normal.', 90, 0),
(45, 'Gentle Makeup Remover', 91000, 'assets/img/69356f7e1cbd4.jpeg', 'Makeup', 'Garnier', 'Makeup remover lembut yang efektif menghapus makeup tanpa membuat kulit iritasi. Manfaat: - Menghapus makeup ringan maupun berat. - Lembut di mata. - Tidak meninggalkan rasa lengket. Cara Pakai: Tuang pada kapas lalu usapkan perlahan. Cocok untuk: Kulit sensitif.', 67000, 0),
(46, 'Soft Clean Facial Foam', 115440, 'assets/img/69356fd696765.jpg', 'Facial Wash', 'Azarine', 'Facial foam lembut yang membersihkan wajah tanpa membuat kulit kering. Manfaat: - Membersihkan minyak dan kotoran. - Busa lembut dan nyaman di kulit. - Tidak membuat wajah terasa tertarik. Cara Pakai: Busakan dengan air lalu pijat lembut ke seluruh wajah. Cocok untuk: Kulit normal dan berminyak.', 89, 0),
(47, 'Stay Fresh Setting Spray', 208000, 'assets/img/6935701c5d6e5.jpeg', 'Makeup', 'YOU', 'Setting spray yang membuat makeup tahan lama dan tetap segar. Manfaat: - Mengunci makeup hingga berjam-jam. - Memberikan finish natural. - Mengurangi tampilan powdery. \\r\\nCara Pakai: Semprotkan merata setelah makeup selesai. Cocok untuk: Semua jenis makeup.', 120, 0),
(48, 'Natural Brow Pencil', 26000, 'assets/img/693570641344d.jpg', 'Makeup', 'Implora', 'Pensil alis natural yang mudah digunakan untuk membentuk alis rapi dan lembut. Manfaat: - Warna natural tidak berlebihan. - Tidak mudah luntur. - Mudah dibentuk dan dibaurkan. Cara Pakai: Bingkai alis lalu isi bagian dalam dengan goresan halus. Cocok untuk: Pemula dan pengguna harian.', 87, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tb_pengeluaran`
--

CREATE TABLE `tb_pengeluaran` (
  `id_pengeluaran` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `nama_pengeluaran` varchar(100) DEFAULT NULL,
  `harga` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `total` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_pengeluaran`
--

INSERT INTO `tb_pengeluaran` (`id_pengeluaran`, `tanggal`, `nama_pengeluaran`, `harga`, `qty`, `total`) VALUES
(1, '2024-01-10', 'Beli kabel LAN', 50000, 2, 100000),
(2, '2025-11-29', 'Make Over Intense Matte Lip Cream', 80769, 5, 403846),
(3, '2025-12-07', 'Flawless Foundation', 120000, 100, 12000000),
(4, '2025-12-07', 'Cushion Foundation', 160000, 105, 16800000),
(5, '2025-12-07', 'Glow BB Cream', 110000, 100, 11000000),
(6, '2025-12-07', 'Sweet Blush On', 70000, 88, 6160000),
(7, '2025-12-07', 'Perfect Line Eyeliner', 50000, 98, 4900000),
(8, '2025-12-07', 'Soft Matte Powder', 130000, 90, 11700000),
(9, '2025-12-07', 'Soft Compact Powder', 124999, 100, 12499900),
(10, '2025-12-07', 'Velvet Matte Lipstick', 90000, 100, 9000000),
(11, '2025-12-07', 'Shiny Lip Gloss', 50000, 110, 5500000),
(12, '2025-12-07', 'Volume Lash Mascara', 80000, 100, 8000000),
(13, '2025-12-07', 'Glow Highlighter', 135000, 99, 13365000),
(14, '2025-12-07', 'Natural Eyeshadow Palette', 99999, 199, 19899801),
(15, '2025-12-07', 'Soft Touch Concealer', 88999, 89, 7920911),
(16, '2025-12-07', 'Bright Glow Serum', 78999, 100000, 2147483647),
(17, '2025-12-07', 'Hydrating Face Mist', 100000, 120, 12000000),
(18, '2025-12-07', 'Smooth Skin Primer', 99000, 88, 8712000),
(19, '2025-12-07', 'Pure Cleansing Oil', 130000, 80, 10400000),
(20, '2025-12-07', 'Rose Water Toner', 90000, 90, 8100000),
(21, '2025-12-07', 'Gentle Makeup Remover', 70000, 67000, 2147483647),
(22, '2025-12-07', 'Soft Clean Facial Foam', 88800, 89, 7903200),
(23, '2025-12-07', 'Stay Fresh Setting Spray', 160000, 120, 19200000),
(24, '2025-12-07', 'Natural Brow Pencil', 20000, 87, 1740000);

-- --------------------------------------------------------

--
-- Table structure for table `tb_rate`
--

CREATE TABLE `tb_rate` (
  `id_user` int(10) NOT NULL,
  `id_barang` int(10) NOT NULL,
  `rating` int(10) NOT NULL,
  `ulasan` longtext NOT NULL,
  `foto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_refund`
--

CREATE TABLE `tb_refund` (
  `id_refund` int(11) NOT NULL,
  `id_orders` int(11) NOT NULL,
  `alasan` text DEFAULT NULL,
  `bukti` varchar(255) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `status` enum('Menunggu','Diterima','Ditolak') DEFAULT 'Menunggu',
  `status_refund` enum('Menunggu','Diproses','Diterima','Ditolak') DEFAULT 'Menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_user`
--

CREATE TABLE `tb_user` (
  `id_user` int(10) NOT NULL,
  `username` varchar(99) NOT NULL,
  `nama` varchar(99) NOT NULL,
  `alamat` varchar(99) NOT NULL,
  `email` varchar(99) NOT NULL,
  `password` varchar(99) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_user`
--

INSERT INTO `tb_user` (`id_user`, `username`, `nama`, `alamat`, `email`, `password`) VALUES
(4, 'herapuspanita', 'Hera Puspanita', 'Jl. Gresik', 'hera@gmail.com', '123456'),
(5, 'dina', 'dinaputri', 'sidoarjo', 'dinakecil26@gmail.com', '$2y$10$Yu2WTwG6b07Q7uW9t1PBTOwE4V4.1qs9agDbAHo9eF5479nGCfoty');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `details`
--
ALTER TABLE `details`
  ADD PRIMARY KEY (`id_orders`,`id_barang`),
  ADD KEY `id_orders` (`id_orders`,`id_barang`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indexes for table `jasa_kirim`
--
ALTER TABLE `jasa_kirim`
  ADD PRIMARY KEY (`id_jasa`);

--
-- Indexes for table `keranjang`
--
ALTER TABLE `keranjang`
  ADD PRIMARY KEY (`id_keranjang`),
  ADD UNIQUE KEY `id_user` (`id_user`,`id_barang`);

--
-- Indexes for table `metode`
--
ALTER TABLE `metode`
  ADD PRIMARY KEY (`id_metode`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_orders`),
  ADD KEY `id_user` (`id_user`,`id_jasa`,`id_metode`),
  ADD KEY `id_jasa` (`id_jasa`),
  ADD KEY `id_metode` (`id_metode`);

--
-- Indexes for table `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `tb_barang`
--
ALTER TABLE `tb_barang`
  ADD PRIMARY KEY (`id_barang`);

--
-- Indexes for table `tb_pengeluaran`
--
ALTER TABLE `tb_pengeluaran`
  ADD PRIMARY KEY (`id_pengeluaran`);

--
-- Indexes for table `tb_rate`
--
ALTER TABLE `tb_rate`
  ADD PRIMARY KEY (`id_user`,`id_barang`),
  ADD KEY `id_user` (`id_user`,`id_barang`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indexes for table `tb_refund`
--
ALTER TABLE `tb_refund`
  ADD PRIMARY KEY (`id_refund`),
  ADD KEY `fk_refund_orders` (`id_orders`);

--
-- Indexes for table `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jasa_kirim`
--
ALTER TABLE `jasa_kirim`
  MODIFY `id_jasa` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `keranjang`
--
ALTER TABLE `keranjang`
  MODIFY `id_keranjang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `metode`
--
ALTER TABLE `metode`
  MODIFY `id_metode` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id_orders` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `id_admin` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tb_barang`
--
ALTER TABLE `tb_barang`
  MODIFY `id_barang` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `tb_pengeluaran`
--
ALTER TABLE `tb_pengeluaran`
  MODIFY `id_pengeluaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `tb_refund`
--
ALTER TABLE `tb_refund`
  MODIFY `id_refund` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `id_user` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `details`
--
ALTER TABLE `details`
  ADD CONSTRAINT `details_ibfk_1` FOREIGN KEY (`id_orders`) REFERENCES `orders` (`id_orders`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `details_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `tb_barang` (`id_barang`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `tb_user` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`id_jasa`) REFERENCES `jasa_kirim` (`id_jasa`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`id_metode`) REFERENCES `metode` (`id_metode`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tb_rate`
--
ALTER TABLE `tb_rate`
  ADD CONSTRAINT `tb_rate_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `tb_user` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tb_rate_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `tb_barang` (`id_barang`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tb_refund`
--
ALTER TABLE `tb_refund`
  ADD CONSTRAINT `fk_refund_orders` FOREIGN KEY (`id_orders`) REFERENCES `orders` (`id_orders`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
