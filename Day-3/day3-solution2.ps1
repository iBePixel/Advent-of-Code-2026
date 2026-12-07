$map = Get-Content .\input.txt
$count = 0


function checkForGrid {
    param(
        $row,
        $column
    )
    $out = 0
    for($c = $column + 1; $c -lt 141; $c++){
        if($map[$row][$c] -eq '#'){
            $space = ($c - $column)
            if($column + $space -lt 141 -and $row + $space -lt 141){
                if($map[$row + $space][$column] -eq '#' -and $map[$row + $space][$c] -eq '#'){
                    $out++ 
                }
            }
        }
    }
    for($d = $column +1; $d -lt 141; $d++){
        for($e = $row + 1; $e -lt 141; $e++){
            if ($map[$e][$d] -eq '#'){
                
            }
    }
    return $out 
}

For($i =0; $i -lt $map.Length; $i++){
    For($a = 0; $a -lt $map[$i].length; $a++){
        if($map[$i][$a] -eq '#'){
            $count += checkForGrid -row $i -column $a
        }
    }
}

$count