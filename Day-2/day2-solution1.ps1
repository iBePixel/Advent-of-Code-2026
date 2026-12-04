$program = Get-Content .\input.txt
$instr = 'r'
$total = 0

for($i = 0; $i -lt $program.length; $i++){
    if($instr -eq 'r'){
        switch ($program[$i]) {
            'r'{$total += 6}
            'o'{$total += 1}
            'y'{$total += 2}
            'g'{$total += 3}
            'b'{$total += 4}
            'v'{$total += 5}
        }
    }
    elseif($instr -eq 'o'){
        switch ($program[$i]) {
            'r'{$total += 5}
            'o'{$total += 6}
            'y'{$total += 1}
            'g'{$total += 2}
            'b'{$total += 3}
            'v'{$total += 4}
        }
    }
    elseif($instr -eq 'y'){
        switch ($program[$i]) {
            'r'{$total += 4}
            'o'{$total += 5}
            'y'{$total += 6}
            'g'{$total += 1}
            'b'{$total += 2}
            'v'{$total += 3}
        }
    }
    elseif($instr -eq 'g'){
        switch ($program[$i]) {
            'r'{$total += 3}
            'o'{$total += 4}
            'y'{$total += 5}
            'g'{$total += 6}
            'b'{$total += 1}
            'v'{$total += 2}
        }
    }
    elseif($instr -eq 'b'){
        switch ($program[$i]) {
            'r'{$total += 2}
            'o'{$total += 3}
            'y'{$total += 4}
            'g'{$total += 5}
            'b'{$total += 6}
            'v'{$total += 1}
        }
    }
    elseif($instr -eq 'v'){
        switch ($program[$i]) {
            'r'{$total += 1}
            'o'{$total += 2}
            'y'{$total += 3}
            'g'{$total += 4}
            'b'{$total += 5}
            'v'{$total += 6}
        }
    }
    $instr = $program[$i]
}

$total