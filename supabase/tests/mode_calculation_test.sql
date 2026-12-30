-- Generated from test/fixtures/mode_calculation_cases.json.
-- Do not edit by hand. Run supabase/tests/generate_mode_calculation_test.ps1.
-- Each case is compared with M1-07 expected_effective_mode and expected_next_change_at.

begin;

\ir harness.psql

select plan(69);

create function tests.mode_calculation_fixture()
returns jsonb
language sql
immutable
set search_path = ''
as $$
  select $fixture$
{
  "comment": "Shared M1-07 / M1-15 cases. Times are UTC ISO-8601. Modes: available, quiet, catch_up, dnd. days: Monday is bit 0. Schedule windows are start-inclusive and end-exclusive. A skipped local time moves to the next valid time; a repeated local time uses the first occurrence.",
  "cases": [
    {
      "name": "no schedules is available with no next change",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": null
    },
    {
      "name": "quiet schedule is active inside its window",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-06-15T17:00:00.000Z"
    },
    {
      "name": "before a schedule starts the mode is available",
      "now": "2026-06-15T08:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-06-15T09:00:00.000Z"
    },
    {
      "name": "schedule start is inclusive",
      "now": "2026-06-15T09:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-06-15T17:00:00.000Z"
    },
    {
      "name": "schedule end is exclusive",
      "now": "2026-06-15T17:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-06-16T09:00:00.000Z"
    },
    {
      "name": "override until turned off wins over an active schedule",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": "dnd",
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "dnd",
      "expected_next_change_at": "2026-06-15T17:00:00.000Z"
    },
    {
      "name": "timed override wins and ends before the schedule",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": "dnd",
      "override_ends_at": "2026-06-15T14:00:00.000Z",
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "dnd",
      "expected_next_change_at": "2026-06-15T14:00:00.000Z"
    },
    {
      "name": "ended override is ignored",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": "dnd",
      "override_ends_at": "2026-06-15T11:00:00.000Z",
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-06-15T17:00:00.000Z"
    },
    {
      "name": "override available ends a scheduled mode early",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": "available",
      "override_ends_at": "2026-06-15T17:00:00.000Z",
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-06-15T17:00:00.000Z"
    },
    {
      "name": "overlapping schedules prefer dnd over catch_up and quiet",
      "now": "2026-06-15T13:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "18:00",
          "enabled": true
        },
        {
          "id": "s-catch",
          "circle_id": "c1",
          "mode": "catch_up",
          "days": 127,
          "starts_at": "10:00",
          "ends_at": "16:00",
          "enabled": true
        },
        {
          "id": "s-dnd",
          "circle_id": "c1",
          "mode": "dnd",
          "days": 127,
          "starts_at": "12:00",
          "ends_at": "14:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "dnd",
      "expected_next_change_at": "2026-06-15T14:00:00.000Z"
    },
    {
      "name": "overlapping schedules prefer catch_up over quiet",
      "now": "2026-06-15T11:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "18:00",
          "enabled": true
        },
        {
          "id": "s-catch",
          "circle_id": "c1",
          "mode": "catch_up",
          "days": 127,
          "starts_at": "10:00",
          "ends_at": "16:00",
          "enabled": true
        },
        {
          "id": "s-dnd",
          "circle_id": "c1",
          "mode": "dnd",
          "days": 127,
          "starts_at": "12:00",
          "ends_at": "14:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "catch_up",
      "expected_next_change_at": "2026-06-15T12:00:00.000Z"
    },
    {
      "name": "overlapping schedules prefer quiet over available",
      "now": "2026-06-15T09:30:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "18:00",
          "enabled": true
        },
        {
          "id": "s-catch",
          "circle_id": "c1",
          "mode": "catch_up",
          "days": 127,
          "starts_at": "10:00",
          "ends_at": "16:00",
          "enabled": true
        },
        {
          "id": "s-dnd",
          "circle_id": "c1",
          "mode": "dnd",
          "days": 127,
          "starts_at": "12:00",
          "ends_at": "14:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-06-15T10:00:00.000Z"
    },
    {
      "name": "disabled stricter schedule is ignored",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-dnd",
          "circle_id": "c1",
          "mode": "dnd",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": false
        },
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-06-15T17:00:00.000Z"
    },
    {
      "name": "midnight crossing is active on the evening it started",
      "now": "2026-06-15T23:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-night",
          "circle_id": "c1",
          "mode": "dnd",
          "days": 1,
          "starts_at": "22:00",
          "ends_at": "07:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "dnd",
      "expected_next_change_at": "2026-06-16T07:00:00.000Z"
    },
    {
      "name": "midnight crossing still belongs to the start day after midnight",
      "now": "2026-06-16T06:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-night",
          "circle_id": "c1",
          "mode": "dnd",
          "days": 1,
          "starts_at": "22:00",
          "ends_at": "07:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "dnd",
      "expected_next_change_at": "2026-06-16T07:00:00.000Z"
    },
    {
      "name": "midnight crossing ends on the following morning",
      "now": "2026-06-16T07:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-night",
          "circle_id": "c1",
          "mode": "dnd",
          "days": 1,
          "starts_at": "22:00",
          "ends_at": "07:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-06-22T22:00:00.000Z"
    },
    {
      "name": "midnight crossing does not start on a day that is not selected",
      "now": "2026-06-16T23:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-night",
          "circle_id": "c1",
          "mode": "dnd",
          "days": 1,
          "starts_at": "22:00",
          "ends_at": "07:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-06-22T22:00:00.000Z"
    },
    {
      "name": "weekday schedule waits until the selected day",
      "now": "2026-06-14T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 1,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-06-15T09:00:00.000Z"
    },
    {
      "name": "catch-up release is the next change while catch-up is active",
      "now": "2026-06-15T10:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-catch",
          "circle_id": "c1",
          "mode": "catch_up",
          "days": 127,
          "starts_at": "08:00",
          "ends_at": "20:00",
          "enabled": true
        }
      ],
      "catch_up_times": [
        {
          "id": "t-noon",
          "circle_id": "c1",
          "days": 127,
          "release_at": "12:00"
        },
        {
          "id": "t-evening",
          "circle_id": "c1",
          "days": 127,
          "release_at": "18:00"
        }
      ],
      "expected_effective_mode": "catch_up",
      "expected_next_change_at": "2026-06-15T12:00:00.000Z"
    },
    {
      "name": "at a catch-up release the next change is the following event",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-catch",
          "circle_id": "c1",
          "mode": "catch_up",
          "days": 127,
          "starts_at": "08:00",
          "ends_at": "20:00",
          "enabled": true
        }
      ],
      "catch_up_times": [
        {
          "id": "t-noon",
          "circle_id": "c1",
          "days": 127,
          "release_at": "12:00"
        },
        {
          "id": "t-evening",
          "circle_id": "c1",
          "days": 127,
          "release_at": "18:00"
        }
      ],
      "expected_effective_mode": "catch_up",
      "expected_next_change_at": "2026-06-15T18:00:00.000Z"
    },
    {
      "name": "catch-up release still sets next change during an override",
      "now": "2026-06-15T10:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": "dnd",
      "override_ends_at": "2026-06-15T19:00:00.000Z",
      "schedules": [
        {
          "id": "s-catch",
          "circle_id": "c1",
          "mode": "catch_up",
          "days": 127,
          "starts_at": "08:00",
          "ends_at": "20:00",
          "enabled": true
        }
      ],
      "catch_up_times": [
        {
          "id": "t-noon",
          "circle_id": "c1",
          "days": 127,
          "release_at": "12:00"
        }
      ],
      "expected_effective_mode": "dnd",
      "expected_next_change_at": "2026-06-15T12:00:00.000Z"
    },
    {
      "name": "spring clock change moves a skipped start to the next valid time",
      "now": "2026-03-08T06:30:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "02:30",
          "ends_at": "05:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-03-08T07:00:00.000Z"
    },
    {
      "name": "spring clock change starts the schedule at the next valid time",
      "now": "2026-03-08T07:00:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "02:30",
          "ends_at": "05:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-03-08T09:00:00.000Z"
    },
    {
      "name": "spring clock change moves a skipped end to the next valid time",
      "now": "2026-03-08T06:30:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "01:00",
          "ends_at": "02:30",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-03-08T07:00:00.000Z"
    },
    {
      "name": "spring clock change ends the schedule at the next valid time",
      "now": "2026-03-08T07:00:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "01:00",
          "ends_at": "02:30",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-03-09T05:00:00.000Z"
    },
    {
      "name": "fall clock change uses the first occurrence of a repeated start",
      "now": "2026-11-01T05:15:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "01:00",
          "ends_at": "01:45",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-11-01T05:45:00.000Z"
    },
    {
      "name": "fall clock change ends at the first occurrence of a repeated end",
      "now": "2026-11-01T05:45:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "01:00",
          "ends_at": "01:45",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-11-02T06:00:00.000Z"
    },
    {
      "name": "fall clock change does not restart during the second repeated hour",
      "now": "2026-11-01T06:15:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "01:00",
          "ends_at": "01:45",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-11-02T06:00:00.000Z"
    },
    {
      "name": "fall clock change releases catch-up at the first repeated time",
      "now": "2026-11-01T05:00:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-catch",
          "circle_id": "c1",
          "mode": "catch_up",
          "days": 127,
          "starts_at": "00:00",
          "ends_at": "06:00",
          "enabled": true
        }
      ],
      "catch_up_times": [
        {
          "id": "t-repeat",
          "circle_id": "c1",
          "days": 127,
          "release_at": "01:30"
        }
      ],
      "expected_effective_mode": "catch_up",
      "expected_next_change_at": "2026-11-01T05:30:00.000Z"
    },
    {
      "name": "time zone change reads the same schedules in Cairo",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "Africa/Cairo",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-06-15T14:00:00.000Z"
    },
    {
      "name": "time zone change reads the same schedules in New York",
      "now": "2026-06-15T12:00:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 127,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "available",
      "expected_next_change_at": "2026-06-15T13:00:00.000Z"
    },
    {
      "name": "weekday uses the local date when UTC is already the next day",
      "now": "2026-06-16T02:00:00.000Z",
      "time_zone": "America/New_York",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 1,
          "starts_at": "21:00",
          "ends_at": "23:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-06-16T03:00:00.000Z"
    },
    {
      "name": "midnight crossing uses the local start day when UTC is still the previous date",
      "now": "2026-06-15T22:00:00.000Z",
      "time_zone": "Africa/Cairo",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-night",
          "circle_id": "c1",
          "mode": "dnd",
          "days": 1,
          "starts_at": "22:00",
          "ends_at": "07:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "dnd",
      "expected_next_change_at": "2026-06-16T04:00:00.000Z"
    },
    {
      "name": "Sunday uses bit 6 of the weekday mask",
      "now": "2026-06-14T12:00:00.000Z",
      "time_zone": "UTC",
      "override_mode": null,
      "override_ends_at": null,
      "schedules": [
        {
          "id": "s-quiet",
          "circle_id": "c1",
          "mode": "quiet",
          "days": 64,
          "starts_at": "09:00",
          "ends_at": "17:00",
          "enabled": true
        }
      ],
      "catch_up_times": [],
      "expected_effective_mode": "quiet",
      "expected_next_change_at": "2026-06-14T17:00:00.000Z"
    }
  ]
}

$fixture$::jsonb;
$$;

select is(
  jsonb_array_length(tests.mode_calculation_fixture() -> 'cases'),
  34,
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