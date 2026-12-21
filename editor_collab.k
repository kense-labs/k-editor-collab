namespace editor_collab;

import std;
import .internal.editor_collab_core;

struct MergeResult {
    ok:              bool = false,
    rc:              i64  = 0,
    transformed_pos: i64  = 0,
    shifted:         bool = false,
}

inline fn collab_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ot_arguments"; }
    if rc == 2 { return "duplicate_site_id"; }
    return "unknown_error";
}

inline fn merge_changes(local_pos: i64, local_site: i64, remote_pos: i64, remote_len: i64, remote_site: i64) -> MergeResult {
    if local_pos < 0 || remote_pos < 0 || remote_len <= 0 || local_site <= 0 || remote_site <= 0 {
        return MergeResult { ok: false, rc: 1, .. };
    }
    if local_site == remote_site {
        return MergeResult { ok: false, rc: 2, .. };
    }
    if remote_pos < local_pos || (remote_pos == local_pos && remote_site < local_site) {
        return MergeResult { ok: true, rc: 0, transformed_pos: editor_collab_core::shift_offset(local_pos, remote_len), shifted: true };
    }
    return MergeResult { ok: true, rc: 0, transformed_pos: local_pos, shifted: false };
}
