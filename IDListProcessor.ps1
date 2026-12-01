# Day one of Advent of Code 2026
# Parameters:
# Inputs:
# - ID List - .txt file newline delimited
# Outputs:
# - Top Three IDs in ID List

param($IDList);

function IDListProcessor($list) {
	$items = Get-Content -Path $IDList;
	
	$idCount = New-Object int[] 1000;

	foreach($id in $items) {
		$idCount[$id]++;
	}

	$topThree = IndexOfTopThree($idCount);
	
	return $topThree;
}

function IndexOfTopThree($a)
{
    $topThree = $null, $null, $null;
    $indexOfTopThree = -1, -1, -1;

    for ($i = 0; $i -lt $a.Length; ++$i) {
        if ($topThree[0] -eq $null -or $a[$i] -gt $topThree[0]) {
            $topThree[0] = $a[$i];
            $indexOfTopThree[0] = $i;
        }		
    }
	for ($i = 0; $i -lt $a.Length; ++$i) {
        if (($topThree[1] -eq $null -or $a[$i] -gt $topThree[1]) -and $i -ne $indeOfTopThree[0]) {
            $topThree[1] = $a[$i];
            $indexOfTopThree[1] = $i;
        }		
    }
	for ($i = 0; $i -lt $a.Length; ++$i) {
        if (($topThree[2] -eq $null -or $a[$i] -gt $topThree[2]) -and ($i -ne $indeOfTopThree[0] -and $i -ne $indeOfTopThree[1])) {
            $topThree[2] = $a[$i];
            $indexOfTopThree[2] = $i;
        }		
    }
	
	Write-Host $topThree;

    return $IndexOfTopThree;
}

$result = IDListProcessor($IDList);

Write-Host $result;