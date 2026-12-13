# Read the file
$content = Get-Content "C:\Users\ADMIN\pydex\pydex-app\src\data\course.ts" -Raw

# Find the first occurrence of "export const chapters: Chapter[] = [" after the lessons array
# We want to remove everything from the first "export const chapters: Chapter[] = [" up to (but not including) the second one

$firstIndex = $content.IndexOf("export const chapters: Chapter[] = [")
$secondIndex = $content.IndexOf("export const chapters: Chapter[] = [", $firstIndex + 1)

if ($firstIndex -ge 0 -and $secondIndex -gt $firstIndex) {
    # Remove the first chapters array (from firstIndex to secondIndex)
    $before = $content.Substring(0, $firstIndex)
    $after = $content.Substring($secondIndex)
    $newContent = $before + $after

    # Write back
    Set-Content "C:\Users\ADMIN\pydex\pydex-app\src\data\course.ts" -Value $newContent -NoNewline
    Write-Host "Fixed: Removed duplicate chapters array"
} else {
    Write-Host "Could not find the expected pattern"
    Write-Host "First index: $firstIndex"
    Write-Host "Second index: $secondIndex"
}