$input = (gc .\input.txt)

$curent_pos = [char]"r"
$sequence = "roygbv".ToCharArray()

$distance = 0

foreach ($char in $input.ToCharArray()) {
    write-host "going from $curent_pos to $char"

    $i = $sequence[($sequence.IndexOf($curent_pos) + 1) % $sequence.Length]
    $travel = 1
    while ($i -ne $char) {
        $travel += 1
        $index = ($sequence.IndexOf($i) + 1) % $sequence.Length
        echo "index $index"
        $i = $sequence[$index]
        echo $i
    }
    $distance += $travel
    echo $($travel)
    $curent_pos = $char
}
echo "total distance :$distance"
