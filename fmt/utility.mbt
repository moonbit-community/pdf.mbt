///|
/// private utility functions for memory manipulation
fn memory_copy_backward(
  dst~ : Memory,
  dst_start~ : Int32,
  src~ : Memory,
  src_start~ : Int32,
  len~ : Int32,
) -> Unit {
  for dst_ofs = dst_start + len - 1, src_ofs = src_start + len - 1
      dst_ofs >= dst_start
      dst_ofs = dst_ofs - 1, src_ofs = src_ofs - 1 {
    dst[dst_ofs] = src[src_ofs]
  }
}

///|
fn memory_fill(
  memory~ : Memory,
  start~ : Int32,
  len~ : Int32,
  value~ : Byte,
) -> Unit {
  for ofs = start; ofs < start + len; ofs = ofs + 1 {
    memory[ofs] = value
  }
}
