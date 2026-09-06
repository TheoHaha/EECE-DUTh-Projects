<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "phone_catalog";

$conn = mysqli_connect($servername, $username, $password, $dbname);

if (!$conn) { die(mysqli_connect_error()); }

//echo "Connected successfully<br>";
?>
<html>

<head>
<title>Εργαστήριο 5 - Άσκηση 1</title>
<meta charset="utf8">
<style>
    table, th, td {
        border: 1px solid black;
    }
</style>
</head>

<body>
<h2 id="myh2">Contact Search</h2>

<form action="" method="POST">
Search by name: <input type="text" name="nameSearch"><br>
<i>and/or</i><br>
Search by city: <input type="text" name="citySearch"><br><br>

<input type="submit" value="Search">
</form>
<br>
<table style="width:100%">
    <colgroup>
        <col span="2" style="width:2.5%">
        <col span="1" style="width:20%">
        <col span="1" style="width:15%">
        <col span="1" style="width:20%">
        <col span="1" style="width:15%">
        <col span="1" style="width:10%">
        <col span="1" style="width:15%">
    </colgroup>
    <tr>
        <th>Index</th>
        <th>ID</th>
        <th>Name</th>
        <th>Nickname</th>
        <th>Address</th>
        <th>City</th>
        <th>Postal Code</th>
        <th>Country</th>
    </tr>
<?php
if (isset($_POST["nameSearch"]) || isset($_POST["citySearch"])) {
    $nameSearch = "";
    $citySearch = "";

    if ($_POST["nameSearch"] != "") {
        $nameSearch = mysqli_real_escape_string($conn, $_POST["nameSearch"]);
    }
    if ($_POST["citySearch"] != "") {
        $citySearch = mysqli_real_escape_string($conn, $_POST["citySearch"]);
    }

    if ($nameSearch != "" || $citySearch != "") {
        $query = "SELECT * FROM contacts WHERE Name LIKE '%$nameSearch%' AND City LIKE '%$citySearch%'";

        $results = mysqli_query($conn, $query);
        $count = 0;

        if (mysqli_num_rows($results) > 0) {
            while ($row = mysqli_fetch_assoc($results)) {
                $count++;
                $str = "<tr><td>".$count."</td><td>".$row["ID"]."</td><td>".$row["Name"]."</td><td>".$row["Nickname"]."</td><td>".$row["Address"]."</td><td>".$row["City"]."</td><td>".$row["PostalCode"]."</td><td>".$row["Country"]."</td></tr>";
                echo $str;
            }
        }
        echo "</table><br>";
        echo mysqli_num_rows($results)." entries found";
    }
}
?>
</body>

</html>