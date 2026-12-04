
$array = (Get-Content -path .\input.txt) -split [Environment]::NewLine
$topmost = $($array | Group-Object | sort -Property Count -Descending | Select-Object -First 3)
$mul = 1
$topmost | ForEach-Object { $mul *= $_.name }; $mul


$bottommost = $($array | Group-Object | sort -Property Count | Select-Object -First 3)
$mul = 1
$bottommost | ForEach-Object { $mul *= $_.name }; $mul

