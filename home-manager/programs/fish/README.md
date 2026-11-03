# Move to trash

`mtt PATH...` uses macOS's native Foundation trash API via the built-in
`osascript` JavaScript runtime. No additional packages are required. macOS
handles trash locations (including other volumes) and duplicate names.

Quote spaces and shell metacharacters: `mtt 'some folder/file'`. Absolute and
relative paths, Unicode, directories, and multiple operands are supported.
Leading hyphens are literal; an optional initial `--` is consumed, so use
`mtt -- --` to trash a file named `--`. Symlinks are trashed as links, including
dangling links and links given with trailing slashes.

Each operand is attempted even after a failure. Status is 0 if all succeed,
1 if any fail, and 2 for missing operands. Errors identify the original path.
There is no permanent-delete fallback; successful operations are not rolled
back when another fails. Empty paths, root, and operands ending in `.` or `..`
are refused; name the item explicitly.

Apply the configuration and start a new Fish session to load the new function.
