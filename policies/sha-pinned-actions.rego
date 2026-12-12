package chocolate.factory.policies

# Full 40-hex SHA match.
is_full_sha(s) {
  count(s) == 40
  s =~ "[0-9a-fA-F]{40}"
}

# Collect all workflow files from the input.
files[file] {
  some path in input.files
  file := {"path": path, "content": read(path)}
}

# Every `uses:` line in every workflow file must be pinned to a full SHA.
violated[v] {
  some file in files[_]
  some line := split(file.content, "\n")[_]
  contains(line, "uses:")
  # Strip any trailing comment starting with #.
  ref := trim(line, " ")
  ref := replace(ref, "#.*", "")
  # Take everything after the last @.
  index := find(ref, "@")
  ref := ref[index + 1:]
  ref := trim(ref, " ")
  not is_full_sha(ref)
  v := {
    "file": file.path,
    "line": line,
    "msg": sprintf("%s is not pinned to a full commit SHA", [line])
  }
}