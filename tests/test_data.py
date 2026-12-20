import sqlite3
from datetime import datetime, timedelta, timezone

from codex_usage_widget.data import _extract_rate_limits, load_thread


NOW = datetime(2026, 7, 20, 12, 0, tzinfo=timezone.utc)


def event(primary=None, secondary=None):
    return {"timestamp": NOW.timestamp(), "payload": {"rate_limits": {"primary": primary, "secondary": secondary}}}


def window(minutes, used, reset):
    return {"window_minutes": minutes, "used_percent": used, "resets_at": reset.timestamp()}


def test_valid_five_hour_and_weekly_data():
    snapshot = _extract_rate_limits(
        event(
            window(300, 12, NOW + timedelta(hours=2)),
            window(10080, 34, NOW + timedelta(days=3)),
        ),
        NOW,
    )

    assert snapshot.five_hour.used_percent == 12
    assert snapshot.five_hour.reset_at == NOW + timedelta(hours=2)
    assert snapshot.weekly.used_percent == 34
    assert snapshot.weekly.reset_at == NOW + timedelta(days=3)


def test_expired_weekly_window_is_stale():
    snapshot = _extract_rate_limits(
        event(
            window(300, 12, NOW + timedelta(hours=2)),
            window(10080, 34, NOW - timedelta(minutes=1)),
        ),
        NOW,
    )

    assert not snapshot.weekly.has_data
    assert snapshot.weekly.stale_reason == "expired"


def test_missing_weekly_data_is_stale():
    snapshot = _extract_rate_limits(event(window(300, 12, NOW + timedelta(hours=2)), None), NOW)

    assert not snapshot.weekly.has_data
    assert snapshot.weekly.stale_reason == "missing"


def test_weekly_window_can_appear_in_primary_slot():
    snapshot = _extract_rate_limits(
        event(
            window(10080, 8, NOW + timedelta(days=6, hours=20)),
            None,
        ),
        NOW,
    )

    assert snapshot.weekly.used_percent == 8
    assert snapshot.weekly.reset_at == NOW + timedelta(days=6, hours=20)


def test_expired_five_hour_window_leaves_weekly_window_available():
    snapshot = _extract_rate_limits(
        event(
            window(10080, 8, NOW + timedelta(days=3)),
            window(300, 12, NOW - timedelta(minutes=1)),
        ),
        NOW,
    )

    assert not snapshot.five_hour.has_data
    assert snapshot.five_hour.stale_reason == "expired"
    assert snapshot.weekly.used_percent == 8


def test_load_thread_uses_newest_interactive_thread(tmp_path):
    state_db = tmp_path / "state.sqlite"
    with sqlite3.connect(state_db) as db:
        db.execute(
            """create table threads (
                source text, model text, reasoning_effort text, updated_at integer,
                cwd text, title text, tokens_used integer
            )"""
        )
        db.executemany(
            "insert into threads (source, model, updated_at) values (?, ?, ?)",
            [
                ("cli", "cli-model", 100),
                ("vscode", "desktop-model", 200),
                ('{"subagent":"review"}', "subagent-model", 300),
            ],
        )

    assert load_thread(state_db).model == "desktop-model"

    with sqlite3.connect(state_db) as db:
        db.execute("update threads set updated_at = 400 where source = 'cli'")

    assert load_thread(state_db).model == "cli-model"
