<?php

$servername = "localhost";
$db_username = "root";
$db_password = "";
$dbname = "login_info_test";

$conn = mysqli_connect($servername, $db_username, $db_password, $dbname);

if (!$conn) { die(mysqli_connect_error()); }

$username = mysqli_real_escape_string($conn, $_POST["username"]);
$email = mysqli_real_escape_string($conn, $_POST["email"]);
$password = mysqli_real_escape_string($conn, $_POST["password"]);

$hash = password_hash($password, PASSWORD_DEFAULT);

$sql_query = "INSERT INTO `users` (`ID`, `username`, `password`, `email`) VALUES (NULL, '$username', '$hash', '$email')";

$results = mysqli_query($conn, $sql_query);

if ($results) { echo "Signed up as '$username' with email '$email'"; }
else { echo "Error: " . $sql_query . "<br>" . mysqli_error($conn); }

echo "<br><br><a href='index.html'>Home</a>";