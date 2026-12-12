#!/bin/sh
# Run from the repository root. Default builds must work without crash_writer.
set -eu
cargo test --locked --test crash_recovery --test persistent_btree --test compaction_workflow
cargo test --locked --features crash-test --test crash_recovery --test persistent_btree --test compaction_workflow
