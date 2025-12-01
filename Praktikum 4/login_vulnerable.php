<?php
// KODE INI VULNERABLE - JANGAN DIGUNAKAN DI PRODUCTION!
$conn = mysqli_connect("localhost", "root", "", "praktikum_security");

if(isset($_POST['login'])) {
    $username = $_POST['username'];
    $password = $_POST['password'];

    // VULNERABLE: Tidak ada sanitasi input
    $query = "SELECT * FROM users WHERE username='$username' AND password='$password'";
    $result = mysqli_query($conn, $query);

    if(mysqli_num_rows($result) > 0) {
        echo "Login Berhasil!";
    } else {
        echo "Login Gagal!";
    }
}
?>

<form method="POST">
    Username: <input type="text" name="username"><br>
    Password: <input type="password" name="password"><br>
    <button type="submit" name="login">Login</button>
</form>