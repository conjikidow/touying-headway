#let _assert-known-keys(name, given, known-keys) = {
  for key in given.keys() {
    assert(
      key in known-keys,
      message: "unknown " + name + " key: " + key + " (expected one of: " + known-keys.join(", ") + ")",
    )
  }
}
