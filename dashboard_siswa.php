<?php
include 'koneksi.php';
session_start();

if(!isset($_SESSION['role']) || $_SESSION['role'] != 'siswa') {
    header("Location: login.php");
    exit;
}

// Proses Kirim Laporan
if(isset($_POST['kirim_laporan'])) {
    $id_pelapor = $_SESSION['id'];
    $nama_pelapor = $_SESSION['username'];
    $lokasi = mysqli_real_escape_string($conn, $_POST['lokasi']);
    $kategori = mysqli_real_escape_string($conn, $_POST['kategori']);
    $deskripsi = mysqli_real_escape_string($conn, $_POST['deskripsi']);

    mysqli_query($conn, "INSERT INTO tb_laporan (id_pelapor, nama_pelapor, lokasi, kategori, deskripsi) 
                         VALUES ($id_pelapor, '$nama_pelapor', '$lokasi', '$kategori', '$deskripsi')");
    
    $success = "Laporan berhasil dikirim! Tunggu tanggapan teknisi.";
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Siswa</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-info">
    <div class="container">
        <span class="navbar-brand">📢 Portal Pengaduan Siswa</span>
        <div>
            <span class="text-white me-3">Halo, <?= $_SESSION['username'] ?></span>
            <a href="logout.php" class="btn btn-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row">
        <!-- Form Pelaporan -->
        <div class="col-md-5">
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">Buat Laporan Baru</div>
                <div class="card-body">
                    <?php if(isset($success)) { echo "<div class='alert alert-success'>$success</div>"; } ?>
                    <form method="POST">
                        <div class="mb-3">
                            <label>Lokasi Kerusakan</label>
                            <input type="text" name="lokasi" class="form-control" placeholder="Contoh: Lab Komputer 1" required>
                        </div>
                        <div class="mb-3">
                            <label>Kategori Masalah</label>
                            <select name="kategori" class="form-control" required>
                                <option value="Listrik">Listrik & Lampu</option>
                                <option value="Furniture">Meja & Kursi</option>
                                <option value="AC/Kipas">AC & Kipas Angin</option>
                                <option value="Kebersihan">Kebersihan</option>
                                <option value="Lainnya">Lainnya</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label>Deskripsi Detail</label>
                            <textarea name="deskripsi" class="form-control" rows="4" placeholder="Jelaskan kerusakannya..." required></textarea>
                        </div>
                        <button type="submit" name="kirim_laporan" class="btn btn-success w-100">Kirim Laporan</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Riwayat Laporan -->
        <div class="col-md-7">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white">Riwayat Laporan Anda</div>
                <div class="card-body">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>Tanggal</th>
                                <th>Lokasi</th>
                                <th>Status</th>
                                <th>Tanggapan Teknisi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php
                            $id_siswa = $_SESSION['id'];
                            $laporan = mysqli_query($conn, "SELECT * FROM tb_laporan WHERE id_pelapor = $id_siswa ORDER BY tanggal_lapor DESC");
                            
                            while($l = mysqli_fetch_array($laporan)) {
                                $badge = 'bg-secondary';
                                if($l['status'] == 'Proses') $badge = 'bg-warning text-dark';
                                if($l['status'] == 'Selesai') $badge = 'bg-success';
                            ?>
                            <tr>
                                <td><?= date('d/m/Y H:i', strtotime($l['tanggal_lapor'])) ?></td>
                                <td><?= $l['lokasi'] ?> <br> <small class="text-muted"><?= $l['kategori'] ?></small></td>
                                <td><span class="badge <?= $badge ?>"><?= $l['status'] ?></span></td>
                                <td class="small"><?= $l['tanggapan_admin'] ? $l['tanggapan_admin'] : '<span class="text-muted">Menunggu...</span>' ?></td>
                            </tr>
                            <?php } ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>