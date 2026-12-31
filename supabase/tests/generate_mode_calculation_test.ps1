# Generates supabase/tests/mode_calculation_test.sql from the shared fixture.
# The database test must not retype cases. Run this after the fixture changes.

$ErrorActionPreference = 'Stop'

$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$fixturePath = Join-Path $root 'test\fixtures\mode_calculation_cases.json'
$outPath = Join-Path $PSScriptRoot 'mode_calculation_test.sql'

$raw = Get-Content -Raw -Path $fixturePath
$fixture = $raw | ConvertFrom-Json
$cases = @($fixture.cases)
if ($cases.Count -lt 1) {
  throw "No cases in $fixturePath"
}

if ($raw.Contains('$fixture$')) {
  throw 'Fixture contains the dollar-quote tag used by the generated test'
}

$sql = @"
-- Generated from test/fixtures/mode_calculation_cases.json.
-- Do not edit by hand. Run supabase/tests/generate_mode_calculation_test.ps1.
-- Each case is compared with M1-07 expected_effective_mode and expected_next_change_at.

begin;

\ir harness.psql

select plan($($cases.Count * 2 + 1));

create function tests.mode_calculation_fixture()
returns jsonb
language sql
immutable
set search_path = ''
as `$`$
  select `$fixture`$
$raw
`$fixture`$::jsonb;
`$`$;

select is(
  jsonb_array_length(tests.mode_calculation_fixture() -> 'cases'),
  $($cases.Count),
  'the generated test contains every shared fixture case'
);

select is(
  (
    private.calculate_mode(
      (c ->> 'now')::timestamptz,
      c ->> 'time_zone',
      c ->> 'override_mode',
      (c ->> 'override_ends_at')::timestamptz,
      c -> 'schedules',
      c -> 'catch_up_times'
    )
  ).effective_mode,
  c ->> 'expected_effective_mode',
  (c ->> 'name') || ' : effective mode'
)
from jsonb_array_elements(tests.mode_calculation_fixture() -> 'cases') as c;

select is(
  (
    private.calculate_mode(
      (c ->> 'now')::timestamptz,
      c ->> 'time_zone',
      c ->> 'override_mode',
      (c ->> 'override_ends_at')::timestamptz,
      c -> 'schedules',
      c -> 'catch_up_times'
    )
  ).next_change_at,
  (c ->> 'expected_next_change_at')::timestamptz,
  (c ->> 'name') || ' : next change'
)
from jsonb_array_elements(tests.mode_calculation_fixture() -> 'cases') as c;

select * from finish();
rollback;
"@

[System.IO.File]::WriteAllText($outPath, $sql.Replace("`r`n", "`n"))
Write-Host "Wrote $($cases.Count) cases to $outPath"
