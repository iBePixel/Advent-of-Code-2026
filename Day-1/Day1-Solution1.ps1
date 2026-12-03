$lines = Get-Content .\input.txt
$counts = @{}
$result = 0

foreach($i in $lines){
    if($counts.ContainsKey($i)) {
        $counts[$i]++
    }
    else {
        $counts[$i] = 1
    }
}
$output = $counts.GetEnumerator() | Sort-Object -Property Value -Descending | Select-Object -First 3

$result = [int]$output[0].Name

For($i = 1; $i -lt $output.Length; $i++){
    Write-Host $result 
    $result = $result * [int]$output[$i].Name
}

$result 