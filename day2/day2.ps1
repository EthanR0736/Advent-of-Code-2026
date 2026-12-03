
# roygbv

# Take in program as command line argument
param($programIn);

function findDistance($program, $maximise) {
	$commands = get-content -Path $program -Raw
	Write-Host $commands;
	if ($maximise) {$commands = customSort $commands;}
	Write-Host $commands;
	$commandsNum = new-object int[] $commands.length;
	for ($i = 0; $i -lt $commands.length; ++$i) {
		if($commands[$i] -eq 'r') {$commandsNum[$i] = 1;}
		if($commands[$i] -eq 'o') {$commandsNum[$i] = 2;}
		if($commands[$i] -eq 'y') {$commandsNum[$i] = 3;}
		if($commands[$i] -eq 'g') {$commandsNum[$i] = 4;}
		if($commands[$i] -eq 'b') {$commandsNum[$i] = 5;}
		if($commands[$i] -eq 'v') {$commandsNum[$i] = 6;}
	}
	$currWaypointNum = 1;
	$distance = 0;
	for($i = 0; $i -lt $commandsNum.length; ++$i) {
		if ($commandsNum[$i] -eq $currWaypointNum) {
			$distance = $distance + 6;
		} elseif ($commandsNum[$i] -gt $currWaypointNum) {
			$distance = $distance + $commandsNum[$i] - $currWaypointNum;
		} elseif ($commandsNum[$i] -lt $currWaypointNum) {
			$distance = $distance + 6 - ($currWaypointNum - $commandsNum[$i])
		}
		$currWaypointNum = $commandsNum[$i];
	}
	return $distance
}

function customSort($list) {
	$newList = new-object string[] $list.length;
	$num_r = 0;
	$num_o = 0;
	$num_y = 0;
	$num_g = 0;
	$num_b = 0;
	$num_v = 0;
	$curr = 'r';
	for($i = 0; $i -lt $list.length; ++$i) {
		if ($list[$i] -eq 'r') {$num_r++;}
		if ($list[$i] -eq 'o') {$num_o++;}
		if ($list[$i] -eq 'y') {$num_y++;}
		if ($list[$i] -eq 'g') {$num_g++;}
		if ($list[$i] -eq 'b') {$num_b++;}
		if ($list[$i] -eq 'v') {$num_v++;}
	}
	for($i = 0; $i -lt $list.length; ++$i) {
		$curr = findFarthest $curr $num_r $num_o $num_y $num_g $num_b $num_v;
		if ($curr -eq 'r') {$num_r--;}
		if ($curr -eq 'o') {$num_o--;}
		if ($curr -eq 'y') {$num_y--;}
		if ($curr -eq 'g') {$num_g--;}
		if ($curr -eq 'b') {$num_b--;}
		if ($curr -eq 'v') {$num_v--;}
		$newList[$i] = $curr;
	}
	return $newList;
}

function findFarthest($c, $nr, $no, $ny, $ng, $nb, $nv) {
	$options = 'r', 'o', 'y', 'g', 'b', 'v';
	$remaining = $nr, $no, $ny, $ng, $nb, $nv;
	$weights = 1, 2, 3, 4, 5, 6;
	$result = '';
	for ($i = 0; $i -lt $options.length; ++$i) {
		if ($c -eq $options[$i]) {
			if ($remaining[$i] -gt 0) {
				$result = $options[$i];
			} else {
				if ($weights[$i] -eq 1) {
					$result = findFarthest $options[5] $nr $no $ny $ng $nb $nv;
				} else {
					$result = findFarthest $options[$i - 1] $nr $no $ny $ng $nb $nv;
				}
			}
			break;
		}
	}
	return $result;
}

$totalDistance = findDistance $programIn 0;

Write-Host $totalDistance;
