<?php
// ============================
// Konfigurasi Koneksi Database
// ============================
$host     = "localhost";
$user     = "root";
$password = "";
$database = "crud_login";

$koneksi = mysqli_connect($host, $user, $password, $database);

if (!$koneksi) {
    die("Koneksi database gagal: " . mysqli_connect_error());
}
