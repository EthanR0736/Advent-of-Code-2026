# Thank you Tom P for this wonderful approach to solving day 4


# Take in barcodes as command line argument
param($barcodesIn);

# reads in barcodes and formats them correctly from input file
# loops through lines and processes each individually
function processBarcodes($barcodesIn) {
	$totalInstructions = 0;
	
	
	#part 1
	<# $barcodes = get-content -Path $barcodesIn;
	foreach($barcode in $barcodes) {
		$totalInstructions += processBarcode($barcode);
	} #>
	
	#part 2
	$barcode = (get-content -Path $barcodesIn -Raw) -replace '\r?\n', '';
	$totalInstructions = processBarcode($barcode);
	
	return $totalInstructions;
}

# processes an individual barcode.
# gets the minimum instruction length for each and totals them
function processBarcode($barcode) {
	Write-Host $barcode;
	$instLength = minBarcodeLength $barcode
	#Write-Host $instLength;
	return $instLength;
}

# finds the minimum possible instruction length for the given barcode
function minBarcodeLength ($barcode) {
	for ($i=1; $i -lt $barcode.length; ++$i) {
		if ((checkInstructionLength $barcode $i)) {return $i;}
	}
	return $barcode.length;
}

# for the first "inst" items in the barcode, chgecks that iterating that instruction would be valid
# eg $length = 3
# barcode[0] = barcode[3] = barcode[6]
# barcoed[1] = barcode[4] = barcode[7]
# barcode[2] = barcode[5] = barcode[8]
function checkInstructionLength ($barcode, $length) {
	for ($i=0; $i -lt $length; ++$i) {
		$i_val = $barcode[$i]
		for ($j=0; $j -lt $barcode.length; ++$j) {
			if ($j % $length -eq $i) {
				if ($i_val -eq '?') {
					$i_val = $barcode[$j]
					continue;
				}
				if ($i_val -ne $barcode[$j] -and $barcode[$j] -ne '?') {
					return 0;
				}
			}
		}
	}
	return 1;
}

# Checks that an instruction works for a given barcode.
function checkInstruction($code, $inst) {
	for($i = 0; $i -lt $code.length; ++$i) {
		if ($code[$i] -eq '?') {continue;}
		if ($code[$i] -ne $inst[($i % $inst.length)]) {return false;}
	}
	return true;
}


$output = processBarcodes($barcodesIn);
Write-Host $output;