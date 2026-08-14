<?php
include 'config/cek_login.php';
include 'config/koneksi.php';

if (isset($_GET['id'])) {
    $id = (int) $_GET['id'];
    $query = "DELETE FROM siswa WHERE id = $id";
    mysqli_query($koneksi, $query);
}

header("Location: index.php?status=hapus");
exit;
