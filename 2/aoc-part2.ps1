function Get-MaxDistance([string]$program) {
    $sequence = "roygbv".ToCharArray()
    $counts = @{}
    foreach ($c in $sequence) { $counts[$c] = 0 }
    foreach ($c in $program.Trim().ToCharArray()) {
        if ($counts.ContainsKey($c)) {
            $counts[$c]++
        }
    }

    $curIdx = 0 # starts at 'r'
    $distance = 0
    $remaining = ($counts.Values | Measure-Object -Sum).Sum

    while ($remaining -gt 0) {
        for ($d = 6; $d -ge 1; $d--) {
            $nextIdx = ($curIdx + $d) % 6
            $nextChar = $sequence[$nextIdx]
            if ($counts[$nextChar] -gt 0) {
                $distance += $d
                $counts[$nextChar]--
                $curIdx = $nextIdx
                $remaining--
                break
            }
        }
    }

    return $distance
}

$puzzleInput = (Get-Content -Raw (Join-Path $PSScriptRoot "input.txt")).Trim()
$distance = Get-MaxDistance $puzzleInput
Write-Output "total distance : $distance"
