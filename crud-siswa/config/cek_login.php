<?php
session_start();

// Jika belum login, tendang ke halaman login
if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit;
}
