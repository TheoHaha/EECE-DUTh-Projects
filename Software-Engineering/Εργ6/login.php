<?php

$servername = "localhost";
$db_username = "root";
$db_password = "";
$dbname = "login_info_test";

$conn = mysqli_connect($servername, $db_username, $db_password, $dbname);

if (!$conn) { die(mysqli_connect_error()); }

$username_or_email = mysqli_real_escape_string($conn, $_POST["username_or_email"]);
$password = mysqli_real_escape_string($conn, $_POST["password"]);

$sql_query = "SELECT * FROM users WHERE username = '$username_or_email' OR email = '$username_or_email'";

$results = mysqli_query($conn, $sql_query);

if ($results) { 
    $matching_user = mysqli_fetch_assoc($results);
    if ($matching_user) {
        if (password_verify($password, $matching_user["password"])) {
            echo "Logged in as ".$matching_user["username"];
        } else {
            echo "Password incorrect!";
        }
    } else {
        echo "There is no user by the credentials '$username_or_email'. Perhaps you'd like to <a href='signup.html'>sign up</a>?";
    }
}
else { echo "Error: " . $sql_query . "<br>" . mysqli_error($conn); }

echo "<br><br><a href='index.html'>Home</a>";
