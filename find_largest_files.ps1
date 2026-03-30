# 查找 C 盘下最占空间的 5 个文件
$results = Get-ChildItem -Path C:\ -Recurse -File -ErrorAction SilentlyContinue |
    Sort-Object Length -Descending |
    Select-Object -First 5 |
    Select-Object @{Name='大小(MB)';Expression={[math]::Round($_.Length / 1MB, 2)}},
                  @{Name='文件路径';Expression={$_.FullName}}

$results | Format-Table -AutoSize

# 导出结果到 CSV
$results | Export-Csv -Path "$PSScriptRoot\largest_files.csv" -NoTypeInformation -Encoding UTF8
Write-Host "`n结果已保存到 $PSScriptRoot\largest_files.csv"
