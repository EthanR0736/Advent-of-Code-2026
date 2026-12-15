

# Take in available buttons as command line argument
param($buttonsIn);

#Declare global variable for numbers found so far
$currNums = @(0)*9999;

# Processes buttons
# First finds the buttons taht can be pressed first to get away from 0
# Reutnrs all possible button combinations from that point.
function processButtons ($buttonsIn) {
	$buttons = get-content -Path $buttonsIn -Delimiter ' ';
	$buttons[$buttons.length - 1] += " ";
	$potentialFirsts = findPotentialFirsts $buttons;
	
	[string[]] $buttonCombinations = @();
	<# foreach ($firstButton in $potentialFirsts) {
		$buttonCombinations += $firstButton;
		foreach ($button2 in $buttons) {
			$buttonCombinations += ($firstButton + $button2);
			foreach ($button3 in $buttons) {
				$buttonCombinations += ($firstButton + $button2 + $button3);
			}
		}
	} #>
	foreach ($first in $potentialFirsts) {
		$temp = (processCombo $first) -split ':';
		if ($currNums[([int]$temp[0])] -eq 0) {
			$currNums[([int]$temp[0])] = 1;
			$buttonCombinations += $first;
		}
		$buttonCombinations += (processAllButtonCombos $buttons $first 0);
	}
	return $buttonCombinations;
}

function processAllButtonCombos ($buttons, $combo, $iteration) {
	if ($iteration -gt 100) {return @();}
	[string[]] $output = @();
	foreach ($button in $buttons) {
		$temp = (processCombo ($combo + $button)) -split ':';
		if (([int]$temp[0]) -lt 9999) {
			if ($currNums[([int]$temp[0])] -eq 0) {
				$currNums[([int]$temp[0])] = 1;
				$output += ($combo + $button);
				$output += processAllButtonCombos $buttons ($combo + $button) ($iteration + 1);
			}
		}
	}
	return $output;
}

# finds potential first buttons that can be pressed to get away from 0
# [?] - where ? is a number
# [0->?] - where ? is a number
function findPotentialFirsts($buttons) {
	[string[]] $potentialFirsts = @();
	foreach ($button in $buttons) {
		if (((asNum $button[1]) -gt 0 -and $button[2] -eq ']') -or ((asNum $button[1]) -eq 0 -and $button[2] -eq '-')) {
			$potentialFirsts += $button;
			continue;
		}
	}
	return $potentialFirsts;
}

# takes a character and represents it as an integer
# if not an integer, returns -1
function asNum ($char) {
	if ($char -eq '0') {return 0;}
	if ($char -eq '1') {return 1;}
	if ($char -eq '2') {return 2;}
	if ($char -eq '3') {return 3;}
	if ($char -eq '4') {return 4;}
	if ($char -eq '5') {return 5;}
	if ($char -eq '6') {return 6;}
	if ($char -eq '7') {return 7;}
	if ($char -eq '8') {return 8;}
	if ($char -eq '9') {return 9;}
	return -1;
}

# processes button combos
# Does the math to find out what number pressing the buttons would produce, then adds it to the list.
function processButtonCombos ($combos) {
	[string[]] $outcomes = @();
	foreach ($combo in $combos) {
		$outcomes += processCombo($combo);
	}
	return $outcomes;
}

#performs the math
function processCombo($combo) {
	$output = "0";
	$buttons = $combo -split ' ';
	foreach ($button in $buttons) {
		# Has to be a number case (eg. [4]) - appends that number to end of output - 0 becomes 4, 4 becomes 44.
		if ($button[2] -eq ']') {
			if ($output -eq "0") {
				$output = [string]$button[1];
			} else {
				$output += $button[1];
			}
		} 
		# Has to be multiplication (eg. [*4])
		elseif ($button[1] -eq '*') {
			$temp1 = [int]$output;
			$temp2 = asNum $button[2];
			$temp3 = $temp1 * $temp2;
			$output = [string]$temp3;
		}
		# Has to be division (e.g. [/4])
		elseif ($button[1] -eq '/') {
			$temp1 = [int]$output;
			$temp2 = asNum $button[2];
			$temp3 = [int][Math]::Floor($temp1 / $temp2);
			$output = [string]$temp3;
		}
		# Has to be conversion (e.g. [1->2]) - Changes all instances of first number to be second number
		elseif ($button[2] -eq '-') {
			$output = $output -replace $button[1], $button[4];
		}
		# Has to be octal conversion - converts from decimal to octal
		elseif ($button[1] -eq 'o') {
			$temp = [int]$output;
			$output = [Convert]::ToString($temp, 8);
		}
		# Has to be backspace - removes one character off end of output (doesn't change 0 and changes one digit to zero
		elseif ($button[1] -eq 'b') {
			if ($output.length -eq 1) {
				$output = "0";
			} else {
				$output = $output.substring(0, $output.length-1);
			}
		}
	}
	return ($output + ": " + $combo);
}

# Finds all the unique outcomes - removing duplicates
function processOutcomes($outcomes) {
	[string[]] $uniqueOutcomes = @();
	:outer foreach ($outcome in $outcomes) {
		$temp = $outcome -split ':';
		$num1 = [int]$temp[0];
		foreach ($uniqueOutcome in $uniqueOutcomes) {
			$temp = $uniqueOutcome -split ':';
			$num2 = [int]$temp[0];
			if ($num1 -eq $num2) {
				continue outer;
			}
		}
		$uniqueOutcomes += $outcome;
	}
	return $uniqueOutcomes;
}





$buttonCombos = processButtons($buttonsIn);
$outcomes = processButtonCombos($buttonCombos);
$uniqueOutcomes = processOutcomes($outcomes);
$sum = 0;
foreach ($outcome in $uniqueOutcomes) {
	Write-Host $outcome;
	$temp = $outcome -split ':';
	$sum += [int]$temp[0];
}
Write-Host $sum;