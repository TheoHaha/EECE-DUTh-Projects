<html>

<head>
<title>Εργαστήριο 3 - Άσκηση 2</title>
<meta charset="utf8">
</head>

<body>

<h2 id="myh2">Simple Calculator</h2>

<form action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]);?>" method="POST">
Value 1:<br>
<input type="text" id="val1" name="val1"><br>
Value 2:<br>
<input type="text" id="val2" name="val2"><br><br>

Operation:<br>
<select name="op">
	<option value="+">Addition (+)</option>
	<option value="-">Subtraction (-)</option>
	<option value="*">Multiplication (*)</option>
	<option value="/">Division (/)</option>
</select>

<input type="submit" value="Result">
</form>

<?php
$str = "";

if ($_SERVER["REQUEST_METHOD"]=="POST") {
    if ($_POST["val1"] != "") $value1 = $_POST["val1"];
    else $value1 = 0;
    
    if ($_POST["val2"] != "") $value2 = $_POST["val2"];
    else $value2 = 0;
    
    $operation = $_POST["op"];

    $result = my_math($value1, $value2, $operation);

    $str = $value1." ".$operation." ".$value2." = <strong>".$result."</strong>";
}

echo $str;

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

</body>
</html>