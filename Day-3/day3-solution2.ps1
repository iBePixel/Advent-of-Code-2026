$map = Get-Content .\input.txt
$size = $map.Length
$count = 0


function checkForGrid {
    param(
        $row,
        $column
    )
    $out = 0
    for ($c = $column + 1; $c -lt $size; $c++) {
        if ($map[$row][$c] -eq '#') {
            $space = ($c - $column)
            if ($column + $space -lt $size -and $row + $space -lt $size) {
                if ($map[$row + $space][$column] -eq '#' -and $map[$row + $space][$c] -eq '#') {
                    $out++ 
                }
            }
        }
    }
    for ($d = $column + 1; $d -lt $size; $d++) {
        for ($e = $row + 1; $e -lt $size; $e++) {
            if ($map[$e][$d] -eq '#') {
                $RowDiff = $d - $column
                $colDiff = $row - $e
                if ($row + $RowDiff -lt $size -and $column + $colDiff -ge 0 -and $e + $RowDiff -lt $size) { 
                    $corner3 = $map[$row + $RowDiff][$column + $colDiff]
                    $corner4 = $map[$e + $RowDiff][$d + $colDiff] 
                    if ($corner3 -eq '#' -and $corner4 -eq '#' ) {
                        $out++
                    }
                }
            }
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