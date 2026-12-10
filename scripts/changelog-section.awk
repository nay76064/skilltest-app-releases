# changelog-section.awk — one implementation of "give me the release section".
#
# Used by the releases-repo workflow and the source-repo preflight (both carry
# an identical copy, guarded by tests/test_template_drift.sh), so the two can
# never disagree about what a valid section is.
#
# Usage: awk -f changelog-section.awk -v ver=X.Y.Z CHANGELOG.md
# stdout: the section body (the `## [X.Y.Z]` heading itself is not printed;
#         leading blank lines are trimmed)
# exit 0: heading found (the body may still be empty — callers must check)
# exit 2: no `## [X.Y.Z]` heading starting at column 1
#
# Rules: the heading must start at column 1, `\r` is stripped so a CRLF
# checkout cannot fake a body, and the body ends at the next `## ` heading.
# The first matching heading wins.

{ sub(/\r$/, "") }
index($0, "## [" ver "]") == 1 { found = 1; next }
/^## / && found { exit }
found && !started && $0 == "" { next }
found { started = 1; print }
END { if (!found) exit 2 }
