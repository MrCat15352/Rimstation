# PowerShell 7. Run in a local developer checkout with the normal BYOND and rust-g prerequisites.
param(
    [string]$Bin = 'C:\Program Files (x86)\BYOND\bin',
    [switch]$CompileOnly
)

$ErrorActionPreference = 'Stop'
Push-Location (Join-Path $PSScriptRoot '../..')
try {
    $tag = [guid]::NewGuid().ToString('N').Substring(0, 10)
    $base = "tgstation.wa$tag.test"
    $dir = 'data/weapon_audit'
    New-Item -ItemType Directory "$dir/config/bubbers" -Force | Out-Null
    $flags = @('#define CBT')
    $extra = @()
    if (!$CompileOnly) {
        $flags += @('#define FORCE_MAP "runtimestation_minimal"', '#define CIBUILDING')
        $source = 'modular_rimstation/shiptest_weapons/code'
        $paths = Get-ChildItem $source -Recurse -Filter '*.dm' |
            Select-String -Pattern '^/(obj|datum|mob|atom)(/\w+)+\s*$' |
            ForEach-Object { $_.Line.Trim() } | Sort-Object -Unique
        $paths | ConvertTo-Json | Set-Content "$dir/types.json" -Encoding utf8NoBOM
        $probe = '#include "tools\shiptest_audit\probe.dm"'
        $focus = @('shiptest_inventory_probe', 'gun_go_bang', 'rimstation_storyteller_eta',
            'rimstation_storyteller_vote', 'rimstation_storyteller_point_gain')
        $focus += Get-ChildItem "$source/tests" -Filter '*.dm' |
            Select-String -Pattern '^/datum/unit_test/(\w+)/Run\(' |
            ForEach-Object { $_.Matches[0].Groups[1].Value }
        $extra += $focus | ForEach-Object { "TEST_FOCUS(/datum/unit_test/$_)" }
        Copy-Item -LiteralPath config/bubbers/storytellers.json -Destination "$dir/config/bubbers"
    }
    $sourceDme = Get-Content tgstation.dme -Raw -Encoding utf8
    if (!$CompileOnly) {
        $unitTests = '#include "code\modules\unit_tests\_unit_tests.dm"'
        # Keep the project's assertion macros and runner. Include just this suite
        # in the temporary DME, without changing the developer's test selection.
        # Some CI-only checks in game code refer directly to these test types.
        $required = @('unit_test.dm', 'projectiles.dm', 'crafting.dm', 'create_and_destroy.dm',
            'dcs_check_list_arguments.dm', 'fish_unit_tests.dm', 'focus_only_tests.dm',
            'make_vegan_wellington.dm', 'mapping.dm', 'organs.dm', 'required_map_items.dm', 'say.dm',
            # The minimal map also validates every entry in its ignored test list at startup.
            'spies.dm', 'nuke_cinematic.dm', 'modify_fantasy_variable.dm', 'map_landmarks.dm',
            'mapload_space_verification.dm', 'dragon_expiration.dm', 'cargo_dep_order_locations.dm',
            'atmospherics_sanity.dm')
        $suite = foreach ($line in Get-Content code/modules/unit_tests/_unit_tests.dm -Encoding utf8) {
            if ($line -match '^#include "(.+)"') {
                $testFile = $Matches[1]
                if ($testFile -in $required -or
                    $testFile -match 'shiptest_weapons/code/tests/|colony_campaign/tests/storyteller\.dm$') {
                    '#include "code/modules/unit_tests/' + $testFile + '"'
                }
            } else {
                $line
            }
        }
        $sourceDme = $sourceDme.Replace($unitTests, (($suite + $probe) -join "`n"))
    }
    $flags + @($sourceDme) + $extra |
        Set-Content "$base.dme" -Encoding utf8NoBOM
    & "$Bin/dm.exe" "$base.dme" 2>&1 | Tee-Object "$dir/$tag-build.log"
    if ($LASTEXITCODE) { throw "Dream Maker failed. See $dir/$tag-build.log" }
    if ($CompileOnly) { return }

    if (Test-Path "$dir/snapshot.json") {
        Move-Item -LiteralPath "$dir/snapshot.json" -Destination "$dir/old-$tag.json"
    }
    $log = "$dir/$tag-dd.log"
    & "$Bin/dd.exe" "$base.dmb" -close -trusted -invisible -verbose -params "log-directory=weapon_audit_$tag;config-directory=$dir/config" *> $log
    $status = $LASTEXITCODE
    $passes = Select-String -Path $log -Pattern '^PASS /datum/unit_test/'
    $errors = Select-String -Path $log -Pattern 'FAILURE #|Runtime in |runtime error:|::error::FAIL|Test run failed'
    $passes.Line
    $errors.Line
    if ($status -or $errors -or $passes.Count -ne $focus.Count -or !(Test-Path "$dir/snapshot.json")) {
        throw "DreamDaemon tests failed. See $log"
    }
    python tools/shiptest_audit/inventory.py
    if ($LASTEXITCODE) { throw 'Inventory verification failed' }
}
finally {
    Pop-Location
}
