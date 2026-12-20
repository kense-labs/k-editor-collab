import std;
import editor_collab from "..";

fn main() {
    let r = editor_collab::merge_changes(5, 2, 5, 3, 1);
    assert(r.ok && r.shifted && r.transformed_pos == 8);

    let dup = editor_collab::merge_changes(5, 2, 5, 3, 2);
    assert(!dup.ok && dup.rc == 2);
    assert(editor_collab::collab_diagnostic(dup.rc) == "duplicate_site_id");

    let no_shift = editor_collab::merge_changes(5, 1, 5, 3, 2);
    assert(no_shift.ok && !no_shift.shifted && no_shift.transformed_pos == 5);
    assert(editor_collab::collab_diagnostic(0) == "ok");
    assert(editor_collab::collab_diagnostic(1) == "invalid_ot_arguments");
    assert(editor_collab::collab_diagnostic(2) == "duplicate_site_id");
    assert(editor_collab::collab_diagnostic(99) == "unknown_error");
    let cov_r_1 = editor_collab::merge_changes(-1, 2, 5, 3, 1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
