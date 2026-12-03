
# Take in map as command line argument
param($map);

# Searchs for squares in the tree map.
# for each index, check for squares to the left and above
function findSquares($mapIn) {
	$numSquares = 0;
	$map = get-content -Path $mapIn;
	for ($i = 0; $i -lt $map.length; ++$i) {
		for ($j = 0; $j -lt $map[$i].length; ++$j) {
			if ($map[$i][$j] -eq '#') {
				if ($i -lt $j) {$a = $i;} else {$a = $j;}
				for ($k = 1; $k -lt $a + 1; ++$k) {
					if (($map[$i-$k][$j] -eq '#') -and ($map[$i][$j-$k] -eq '#') -and ($map[$i-$k][$j-$k] -eq '#')) {
						$numSquares++;
					}
				}
			}
		}
	}	
	return $numSquares;
}

function findSquares2($mapIn) {
	$numSquares = 0;
	$map = get-content -Path $mapIn;
	for ($i = 0; $i -lt $map.length; ++$i) {
		for ($j = 0; $j -lt $map[$i].length; ++$j) {
			if ($map[$i][$j] -eq '#') {
				if ($i -gt $j) {$a = $i;} else {$a = $j;}
				for ($k = 1; $k -lt $a + 1; ++$k) {
					$numSquares = $numSquares + (squaresDetected $map $i $j $k);
				}
			}
		}
	}	
	return $numSquares;
}

function squaresDetected($map, $i, $j, $k) {
	# ($map[$i-$k][$j] -eq '#') -and ($map[$i][$j-$k] -eq '#') -and ($map[$i-$k][$j-$k] -eq '#')
	# ($map[$i-$k+$a][$j+$a] -eq '#') -and ($map[$i-$a][$j-$k+$a] -eq '#') -and ($map[$i-$k][$j-$k+$a+$a] -eq '#')
	$numSquares = 0;
	for ($a = 0; $a -lt $k; ++$a) {
		if (($i-$k+$a -lt 0) -or ($i-$a -lt 0) -or ($j-$k+$a -lt 0) -or ($i-$k -lt 0) -or ($j-$k+$a+$a -lt 0)) {continue;}
		if (($map[$i-$k+$a][$j+$a] -eq '#') -and ($map[$i-$a][$j-$k+$a] -eq '#') -and ($map[$i-$k][$j-$k+$a+$a] -eq '#')) {
			$numSquares++;
		}
	}
	return $numSquares;
}

$numSquares = findSquares2 $map;

Write-Host $numSquares;