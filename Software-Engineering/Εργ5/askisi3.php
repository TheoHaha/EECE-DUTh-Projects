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
<title>Εργαστήριο 5 - Άσκηση 3</title>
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
<table class="required_fields" style="width:100%">
    <colgroup>
        <col span="1" style="width:25%">
        <col span="1" style="width:15%">
        <col span="1" style="width:20%">
        <col span="1" style="width:15%">
        <col span="1" style="width:10%">
        <col span="1" style="width:15%">
    </colgroup>
    <tr>
        <th>Name *</th>
        <th>Nickname *</th>
        <th>Address *</th>
        <th>City *</th>
        <th>Postal Code *</th>
        <th>Country *</th>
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
<table class="optional_fields" style="width:25%">
    <colgroup>
        <col span="1" style="width:15%">
        <col span="1" style="width:10%">
    </colgroup>
    <tr>
        <th>Email Address</th>
        <th>Phone Number</th>
    </tr>
    <tr>
        <td><input type="text" name="emailNew"></td>
        <td><input type="text" name="numberNew"></td>
    </tr>
</table>
<h5>* fields marked with an asterisk are required</h5>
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
    $emailNew = "";
    $numberNew = "";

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
    if ($_POST["emailNew"] != "") {
        $emailNew = mysqli_real_escape_string($conn, $_POST["emailNew"]);
    }
    if ($_POST["numberNew"] != "") {
        $numberNew = mysqli_real_escape_string($conn, $_POST["numberNew"]);
    }

    if ($nameNew != "" && $nicknameNew != "" && $addressNew != "" && $cityNew != "" && $postalNew != "" && $countryNew != "") {
        $entry_query = "INSERT INTO contacts (ID, Name, Nickname, Address, City, PostalCode, Country) VALUES (NULL, '$nameNew', '$nicknameNew', '$addressNew', '$cityNew', '$postalNew', '$countryNew')";
        $entry_results = mysqli_query($conn, $entry_query);

        // Για να προσθέσουμε μια εγγραφή στον πίνακα emails ή/και στον πίνακα phones πρέπει να γνωρίζουμε το ID της εγγραφής του contacts στην οποία αντιστοιχεί.
        // Στη συγκεκριμένη περίπτωση θέλουμε να αντιστοιχήσουμε το email ή/και το phone number με τη νέα εγγραφή στον πίνακα contacts.
        // Γι' αυτό θα χρειαστούμε το ID της νέας εγγραφής, το οποίο δίνεται αυτόματα.
        // Η συνάρτηση mysqli_insert_id() επιστρέφει αυτό ακριβώς. Το αποθηκεύουμε σε μια μεταβλητή, για να το χρησιμοποιήσουμε αργότερα στα queries που το απαιτούν.
        $entryID = mysqli_insert_id($conn);

        if ($entry_results) { echo "<br>Contact entry successful! New contact at ID: ".$entryID."."; }
        else { echo "<br>Error: " . $entry_query . "<br>" . mysqli_error($conn); }

        if ($emailNew != "") {
            $email_query = "INSERT INTO emails (email_ID, ID, email) VALUES (NULL, '$entryID', '$emailNew')";
            $email_results = mysqli_query($conn, $email_query);

            if ($email_results) { echo "<br>Email entry successful!"; }
            else { echo "<br>Error: " . $email_query . "<br>" . mysqli_error($conn); }
        } else { echo "<br>No email entry."; }
        if ($numberNew != "") {
            $number_query = "INSERT INTO phones (phone_ID, ID, phoneNumber) VALUES (NULL, '$entryID', '$numberNew')";
            $number_results = mysqli_query($conn, $number_query);

            if ($email_results) { echo "<br>Phone number entry successful!"; }
            else { echo "<br>Error: " . $number_query . "<br>" . mysqli_error($conn); }
        } else { echo "<br>No phone number entry."; }
    } else {
        echo "<br>Please fill all the required fields.";
    }
}
?>
</body>

</html>