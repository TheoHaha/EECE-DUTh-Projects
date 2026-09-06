<html>

<head>
<title>Εργαστήριο 3 - Άσκηση 1</title>
<meta charset="utf8">
</head>

<body>
<?php
if ($_GET["val1"] != "") $value1 = $_GET["val1"];
else $value1 = 0;

if ($_GET["val2"] != "") $value2 = $_GET["val2"];
else $value2 = 0;

$operation = $_GET["op"];

$result = my_math($value1, $value2, $operation);

echo $value1." ".$operation." ".$value2." = <strong>".$result."</strong>";

function my_math($value1, $value2, $operation) {
	if ($value1 == "") $value1 = 0;
	if ($value2 == "") $value2 = 0;
	
	if ($operation == "+"){
		return $value1 + $value2;
	} elseif ($operation == "-") {
		return $value1 - $value2;
	} elseif ($operation == "*") {
		return $value1 * $value2;
	} elseif ($operation == "/") {
		if ($value2 != 0) {
			return $value1 / $value2;
		} else return "NULL";
	}
}
?>
<br><button onclick="window.history.back()">Back</button>
</body>
</html>