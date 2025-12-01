<?php
// KODE INI AMAN - GUNAKAN PREPARED STATEMENT
$conn = mysqli_connect("localhost", "root", "password", "praktikum_security");

if(isset($_POST['login'])) {
    $username = $_POST['username'];
    $password = $_POST['password'];

    // SECURE: Menggunakan prepared statement
    $stmt = $conn->prepare("SELECT * FROM users WHERE username=? AND password=?");
    $stmt->bind_param("ss", $username, $password);
    $stmt->execute();
    $result = $stmt->get_result();

    if($result->num_rows > 0) {
        echo "Login Berhasil!";
    } else {
        echo "Login Gagal!";
    }
    $stmt->close();
}
?>

    <form method="POST">
        Username: <input type="text" name="username"><br>
        Password: <input type="password" name="password"><br>
        <button type="submit" name="login">Login</button>
    </form>
<?php
