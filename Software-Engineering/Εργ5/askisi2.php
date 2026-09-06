<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "phone_catalog";

$conn = mysqli_connect($servername, $username, $password, $dbname);

if (!$conn) { die(mysqli_connect_error()); }

// echo "Connected successfully<br>";
?>
<html>

<head>
<title>Εργαστήριο 5 - Άσκηση 2</title>
<meta charset="utf8">
<style>
    table, th, td {
        border: 1px solid black;
    }
    [type="text"] {
        width: 100%;
        border: none;
    }
</style>
</head>

<body>
<h2 id="myh2">New Contact</h2>

<form action="" method="POST">
<table style="width:100%">
    <colgroup>
        <col span="1" style="width:25%">
        <col span="1" style="width:15%">
        <col span="1" style="width:20%">
        <col span="1" style="width:15%">
        <col span="1" style="width:10%">
        <col span="1" style="width:15%">
    </colgroup>
    <tr>
        <th>Name</th>
        <th>Nickname</th>
        <th>Address</th>
        <th>City</th>
        <th>Postal Code</th>
        <th>Country</th>
    </tr>
    <tr>
        <td><input type="text" name="nameNew"></td>
        <td><input type="text" name="nicknameNew"></td>
        <td><input type="text" name="addressNew"></td>
        <td><input type="text" name="cityNew"></td>
        <td><input type="text" name="postalNew"></td>
        <td><input type="text" name="countryNew"></td>
    </tr>
</table><br>

<input type="submit" value="Create">
</form>

<?php
if (isset($_POST["nameNew"]) && isset($_POST["nicknameNew"]) && isset($_POST["addressNew"]) && isset($_POST["cityNew"]) && isset($_POST["postalNew"]) && isset($_POST["countryNew"])) {
    $nameNew = "";
    $nicknameNew = "";
    $addressNew = "";
    $cityNew = "";
    $postalNew = "";
    $countryNew = "";

    if ($_POST["nameNew"] != "") {
        $nameNew = mysqli_real_escape_string($conn, $_POST["nameNew"]);
    }
    if ($_POST["nicknameNew"] != "") {
        $nicknameNew = mysqli_real_escape_string($conn, $_POST["nicknameNew"]);
    }
    if ($_POST["addressNew"] != "") {
        $addressNew = mysqli_real_escape_string($conn, $_POST["addressNew"]);
    }
    if ($_POST["cityNew"] != "") {
        $cityNew = mysqli_real_escape_string($conn, $_POST["cityNew"]);
    }
    if ($_POST["postalNew"] != "") {
        $postalNew = mysqli_real_escape_string($conn, $_POST["postalNew"]);
    }
    if ($_POST["countryNew"] != "") {
        $countryNew = mysqli_real_escape_string($conn, $_POST["countryNew"]);
    }

    if ($nameNew != "" && $nicknameNew != "" && $addressNew != "" && $cityNew != "" && $postalNew != "" && $countryNew != "") {
        $entry_query = "INSERT INTO contacts (ID, Name, Nickname, Address, City, PostalCode, Country) VALUES (NULL, '$nameNew', '$nicknameNew', '$addressNew', '$cityNew', '$postalNew', '$countryNew')";

        $results = mysqli_query($conn, $entry_query);

        if ($results) { echo "<br>Entry successful!"; }
        else { echo "<br>Error: " . $entry_query . "<br>" . mysqli_error($conn); }
    } else {
        echo "<br>Please fill all fields.";
    }
}
?>
</body>

</html>