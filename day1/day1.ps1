# Day one of Advent of Code 2026
# Parameters:
# Inputs:
# - ID List - .txt file newline delimited
# Outputs:
# - Top Three and Bottom Three IDs in ID List

# Take in IDList as command line argument
param($IDList);

# Counts the number of times each ID appears in the IDList - assumes all IDs are 3 digit.
# Returns an array indexed by the IDs in the original list with how many times they appear as the value at that index
function IDListProcessor($list) {
	$items = Get-Content -Path $IDList;
	
	$idCount = New-Object int[] 1000;

	foreach($id in $items) {
		$idCount[$id]++;
	}
	
	return $idCount;
}

# Takes in a list and returns the indexes of the top three values in that list.
function IndexOfTopThree($a) {
    $topThree = $null, $null, $null;
    $indexOfTopThree = -1, -1, -1;

    for ($i = 0; $i -lt $a.Length; ++$i) {
        if ($topThree[0] -eq $null -or $a[$i] -gt $topThree[0]) {
            $topThree[0] = $a[$i];
            $indexOfTopThree[0] = $i;
        }		
    }
	for ($i = 0; $i -lt $a.Length; ++$i) {
		if ($topThree[1] -eq $null -or $a[$i] -gt $topThree[1] -and $i -ne $indexOfTopThree[0]) {
            $topThree[1] = $a[$i];
            $indexOfTopThree[1] = $i;
        }		
    }
	for ($i = 0; $i -lt $a.Length; ++$i) {
        if ($topThree[2] -eq $null -or $a[$i] -gt $topThree[2] -and $i -ne $indexOfTopThree[0] -and $i -ne $indexOfTopThree[1]) {
            $topThree[2] = $a[$i];
            $indexOfTopThree[2] = $i;
        }		
    }

    return $IndexOfTopThree;
}

# Takes in a list and returns the indexes of the bottom three values in that list.
function IndexOfBottomThree($a) {
    $bottomThree = $null, $null, $null;
    $indexOfBottomThree = -1, -1, -1;

    for ($i = 0; $i -lt $a.Length; ++$i) {
        if ($bottomThree[0] -eq $null -or $a[$i] -lt $bottomThree[0] -and $a[$i] -ne 0) {
            $bottomThree[0] = $a[$i];
            $indexOfBottomThree[0] = $i;
        }		
    }
	for ($i = 0; $i -lt $a.Length; ++$i) {
        if ($bottomThree[1] -eq $null -or $a[$i] -lt $bottomThree[1] -and $i -ne $indexOfBottomThree[0] -and $a[$i] -ne 0) {
            $bottomThree[1] = $a[$i];
            $indexOfBottomThree[1] = $i;
        }		
    }
	for ($i = 0; $i -lt $a.Length; ++$i) {
        if ($bottomThree[2] -eq $null -or $a[$i] -lt $bottomThree[2] -and $i -ne $indexOfBottomThree[0] -and $i -ne $indexOfBottomThree[1] -and $a[$i] -ne 0) {
            $bottomThree[2] = $a[$i];
            $indexOfBottomThree[2] = $i;
        }		
    }

    return $IndexOfBottomThree;
}

# process the IDList and find top and bottom three
#$result = IDListProcessor($IDList);
#$topThree = IndexOfTopThree($result);
#$bottomThree = indexOfBottomThree($result);

# Attempt 2 after seeing Jason's Day 1
$topThree = get-content $IDList | group | sort Count -descending | select -first 3 | %{[int32]$_.Name};
$bottomThree = get-content $IDList | group | sort Count -descending | select -last 3 | %{[int32]$_.Name};

Write-Host $topThree;
Write-Host $bottomThree;