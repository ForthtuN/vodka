[CmdletBinding()]
param([string]$Config = (Join-Path $PSScriptRoot 'custom-performance.psd1'))
$ErrorActionPreference = 'Stop'
$allowed = [ordered]@{
    LARP_COMMITTED_RT_PLACED_TEST = @('0','1')
    LARP_ALIAS_SHARE = @('0')
    LARP_SHADOW_SLABS = @('0','legacy','1')
    LARP_DEFER_LISTS = @('0','1','auto')
}
$values = Import-PowerShellDataFile -LiteralPath $Config
foreach ($key in $values.Keys) {
    if ($key -notin $allowed.Keys) { throw "Unknown performance flag: $key" }
}
$result = [ordered]@{}
foreach ($key in $allowed.Keys) {
    if (-not $values.ContainsKey($key)) { throw "Missing performance flag: $key" }
    $value = [string]$values[$key]
    if ($value -notin $allowed[$key]) {
        if ($key -eq 'LARP_ALIAS_SHARE') { throw 'PR #6272 is not validated for Vodka; alias sharing must remain off.' }
        throw "Invalid performance flag: $key=$value"
    }
    $result[$key] = $value
}
$result
