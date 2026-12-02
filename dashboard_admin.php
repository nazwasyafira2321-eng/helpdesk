<?php
include 'koneksi.php';
session_start();

if(!isset($_SESSION['role']) || $_SESSION['role'] != 'admin') {
    header("Location: login.php");
    exit;
}

// Proses Update Status & Tanggapan
if(isset($_POST['update_status'])) {
    $id_laporan = $_POST['id_laporan'];
    $status = $_POST['status'];
    $tanggapan = mysqli_real_escape_string($conn, $_POST['tanggapan']);

    mysqli_query($conn, "UPDATE tb_laporan SET status='$status', tanggapan_admin='$tanggapan' WHERE id=$id_laporan");
    header("Location: dashboard_admin.php");
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
    <div class="container">
        <span class="navbar-brand">🛠️ Panel Admin HelpDesk</span>
        <div>
            <span class="text-white me-3">Teknisi: <?= $_SESSION['username'] ?></span>
            <a href="logout.php" class="btn btn-danger btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <h4 class="mb-3">Daftar Masuk Pengaduan</h4>
    
    <div class="card shadow-sm">
        <div class="card-body">
            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Pelapor</th>
                        <th>Lokasi & Masalah</th>
                        <th>Deskripsi</th>
                        <th>Status</th>
                        <th>Aksi Tindak Lanjut</th>
                    </tr>
                </thead>
                <tbody>
                    <?php
                    $laporan = mysqli_query($conn, "SELECT * FROM tb_laporan ORDER BY tanggal_lapor DESC");
                    while($l = mysqli_fetch_array($laporan)) {
                    ?>
                    <tr>
                        <td>#<?= $l['id'] ?></td>
                        <td><?= $l['nama_pelapor'] ?></td>
                        <td>
                            <strong><?= $l['lokasi'] ?></strong><br>
                            <span class="badge bg-info"><?= $l['kategori'] ?></span>
                        </td>
                        <td><?= $l['deskripsi'] ?></td>
                        <td>
                            <span class="badge 
                                <?= $l['status']=='Pending'?'bg-danger':'' ?>
                                <?= $l['status']=='Proses'?'bg-warning text-dark':'' ?>
                                <?= $l['status']=='Selesai'?'bg-success':'' ?>">
                                <?= $l['status'] ?>
                            </span>
                        </td>
                        <td>
                            <form method="POST" class="d-flex flex-column gap-2">
                                <input type="hidden" name="id_laporan" value="<?= $l['id'] ?>">
                                
                                <select name="status" class="form-select form-select-sm">
                                    <option value="Pending" <?= $l['status']=='Pending'?'selected':'' ?>>Pending</option>
                                    <option value="Proses" <?= $l['status']=='Proses'?'selected':'' ?>>Sedang Diperbaiki</option>
                                    <option value="Selesai" <?= $l['status']=='Selesai'?'selected':'' ?>>Selesai</option>
                                </select>
                                
                                <textarea name="tanggapan" class="form-control form-control-sm" placeholder="Catatan perbaikan..."><?= $l['tanggapan_admin'] ?></textarea>
                                
                                <button type="submit" name="update_status" class="btn btn-primary btn-sm">Update Status</button>
                            </form>
                        </td>
                    </tr>
                    <?php } ?>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>