<html>

<head>
<title>Εργαστήριο 2 - Ερώτημα 2</title>
<meta charset="utf8">
</head>

<body>
<?php
$data = json_decode(file_get_contents("https://freegeoip.app/json/"));

print_label_with_value("IP",$data->ip);
print_label_with_value("Χώρα",$data->country_name);
print_label_with_value("Πόλη",$data->city);
print_label_with_value("Latitude",$data->latitude);
print_label_with_value("Longitude",$data->longitude);

function print_label_with_value($label, $value) {
	echo "<strong>".$label.": </strong>".$value."<br>";
} 
?>
</body>

</html>