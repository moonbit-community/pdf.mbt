///|
pub impl Format for UInt16 with fn write(value, buffer, start) {
  let value32 = value.to_uint()
  Format::write(value32, buffer, start)
}

///|
/// supremum
pub impl Format for UInt16 with fn count(_) -> Int32 {
  UInt16_Digits10
}

///|
pub impl LittleEndianFormat for UInt16 with fn write(value, buffer, start) {
  let b0 = (value.to_uint() & 0xFF).to_byte()
  let b1 = ((value.to_uint() >> 8) & 0xFF).to_byte()
  buffer[start + 0] = b0
  buffer[start + 1] = b1
  2
}

///|
/// supremum
pub impl LittleEndianFormat for UInt16 with fn count(_) -> Int32 {
  2
}

///|
pub impl BigEndianFormat for UInt16 with fn write(value, buffer, start) {
  let b0 = ((value.to_uint() >> 8) & 0xFF).to_byte()
  let b1 = (value.to_uint() & 0xFF).to_byte()
  buffer[start + 0] = b0
  buffer[start + 1] = b1
  2
}

///|
/// supremum
pub impl BigEndianFormat for UInt16 with fn count(_) -> Int32 {
  2
}

///|
pub impl HexLowerFormat for UInt16 with fn write(value, buffer, start) {
  let value_uint = value.to_uint() & 0xFFFF
  HexLowerFormat::write(value_uint, buffer, start)
}

///|
/// supremum
pub impl HexLowerFormat for UInt16 with fn count(_) -> Int32 {
  4
}

///|
pub impl HexUpperFormat for UInt16 with fn write(value, buffer, start) {
  let value_uint = value.to_uint() & 0xFFFF
  HexUpperFormat::write(value_uint, buffer, start)
}

///|
/// supremum
pub impl HexUpperFormat for UInt16 with fn count(_) -> Int32 {
  4
}

///|
fn reverse(xs : Memory, start : Int32, end : Int32) -> Unit {
  let mut i = start
  let mut j = end - 1
  while i < j {
    let temp = xs[i]
    xs[i] = xs[j]
    xs[j] = temp
    i += 1
    j -= 1
  }
}

///|
pub impl Format for UInt32 with fn write(value, buffer, start) {
  if value == 0 {
    buffer[start + 0] = b'0'
    return 1
  }
  let mut value = value
  let mut offset = start
  while value > 0 {
    let rem = value % 10
    buffer[offset] = UInt32::to_byte(rem + b'0'.to_uint())
    value /= 10
    offset += 1
  }
  reverse(buffer, start, offset)
  offset - start
}

///|
/// supremum
pub impl Format for UInt32 with fn count(_) -> Int32 {
  UInt_Digits10
}

///|
pub impl LittleEndianFormat for UInt32 with fn write(value, buffer, start) {
  let b0 = (value & 0xFF).to_byte()
  let b1 = ((value >> 8) & 0xFF).to_byte()
  let b2 = ((value >> 16) & 0xFF).to_byte()
  let b3 = ((value >> 24) & 0xFF).to_byte()
  buffer[start + 0] = b0
  buffer[start + 1] = b1
  buffer[start + 2] = b2
  buffer[start + 3] = b3
  4
}

///|
/// supremum
pub impl LittleEndianFormat for UInt32 with fn count(_) -> Int32 {
  4
}

///|
pub impl BigEndianFormat for UInt32 with fn write(value, buffer, start) {
  let b0 = ((value >> 24) & 0xFF).to_byte()
  let b1 = ((value >> 16) & 0xFF).to_byte()
  let b2 = ((value >> 8) & 0xFF).to_byte()
  let b3 = (value & 0xFF).to_byte()
  buffer[start + 0] = b0
  buffer[start + 1] = b1
  buffer[start + 2] = b2
  buffer[start + 3] = b3
  4
}

///|
/// supremum
pub impl BigEndianFormat for UInt32 with fn count(_) -> Int32 {
  4
}

///|
pub impl HexLowerFormat for UInt32 with fn write(value, buffer, start) {
  if value == 0 {
    buffer[start + 0] = b'0'
    return 1
  }
  let mut value = value
  let mut offset = start
  while value > 0 {
    let rem = value & 0xF
    buffer[offset] = lower_digit_table[rem.reinterpret_as_int()]
    value = value >> 4
    offset += 1
  }
  reverse(buffer, start, offset)
  offset - start
}

///|
/// supremum
pub impl HexLowerFormat for UInt32 with fn count(_) -> Int32 {
  8
}

///|
pub impl HexUpperFormat for UInt32 with fn write(value, buffer, start) {
  if value == 0 {
    buffer[start + 0] = b'0'
    return 1
  }
  let mut value = value
  let mut offset = start
  while value > 0 {
    let rem = value & 0xF
    buffer[offset] = upper_digit_table[rem.reinterpret_as_int()]
    value = value >> 4
    offset += 1
  }
  reverse(buffer, start, offset)
  offset - start
}

///|
/// supremum
pub impl HexUpperFormat for UInt32 with fn count(_) -> Int32 {
  8
}

///|
pub impl Format for Int16 with fn write(value, buffer, start) {
  let value32 = value.to_int()
  Format::write(value32, buffer, start)
}

///|
/// supremum
pub impl Format for Int16 with fn count(_) -> Int32 {
  Int16_Digits10
}

///|
pub impl LittleEndianFormat for Int16 with fn write(value, buffer, start) {
  let b0 = (value.to_int() & 0xFF).to_byte()
  let b1 = ((value.to_int() >> 8) & 0xFF).to_byte()
  buffer[start + 0] = b0
  buffer[start + 1] = b1
  2
}

///|
/// supremum
pub impl LittleEndianFormat for Int16 with fn count(_) -> Int32 {
  2
}

///|
pub impl BigEndianFormat for Int16 with fn write(value, buffer, start) {
  let b0 = ((value.to_int() >> 8) & 0xFF).to_byte()
  let b1 = (value.to_int() & 0xFF).to_byte()
  buffer[start + 0] = b0
  buffer[start + 1] = b1
  2
}

///|
/// supremum
pub impl BigEndianFormat for Int16 with fn count(_) -> Int32 {
  2
}

///|
pub impl HexLowerFormat for Int16 with fn write(value, buffer, start) {
  let value_uint = value.to_int().reinterpret_as_uint() & 0xFFFF
  HexLowerFormat::write(value_uint, buffer, start)
}

///|
/// supremum
pub impl HexLowerFormat for Int16 with fn count(_) -> Int32 {
  4
}

///|
pub impl HexUpperFormat for Int16 with fn write(value, buffer, start) {
  let value_uint = value.to_int().reinterpret_as_uint() & 0xFFFF
  HexUpperFormat::write(value_uint, buffer, start)
}

///|
/// supremum
pub impl HexUpperFormat for Int16 with fn count(_) -> Int32 {
  4
}

///|
pub impl Format for Int32 with fn write(value, buffer, start) {
  if value >= 0 {
    let value = value.reinterpret_as_uint()
    Format::write(value, buffer, start)
  } else {
    let value = (-value).reinterpret_as_uint()
    buffer[start] = b'-'
    Format::write(value, buffer, start + 1) + 1
  }
}

///|
/// supremum
pub impl Format for Int32 with fn count(_) -> Int32 {
  Int_Digits10
}

///|
pub impl LittleEndianFormat for Int32 with fn write(value, buffer, start) {
  LittleEndianFormat::write(value.reinterpret_as_uint(), buffer, start)
}

///|
/// supremum
pub impl LittleEndianFormat for Int32 with fn count(_) -> Int32 {
  4
}

///|
pub impl BigEndianFormat for Int32 with fn write(value, buffer, start) {
  BigEndianFormat::write(value.reinterpret_as_uint(), buffer, start)
}

///|
/// supremum
pub impl BigEndianFormat for Int32 with fn count(_) -> Int32 {
  4
}

///|
pub impl HexLowerFormat for Int32 with fn write(value, buffer, start) {
  HexLowerFormat::write(value.reinterpret_as_uint(), buffer, start)
}

///|
/// supremum
pub impl HexLowerFormat for Int32 with fn count(_) -> Int32 {
  8
}

///|
pub impl HexUpperFormat for Int32 with fn write(value, buffer, start) {
  HexUpperFormat::write(value.reinterpret_as_uint(), buffer, start)
}

///|
/// supremum
pub impl HexUpperFormat for Int32 with fn count(_) -> Int32 {
  8
}

///|
pub impl Format for Double with fn write(value, buffer, start) {
  let repr = ryu_to_repr(value)
  match repr {
    Nan => memcpy(buffer, start, b"NaN")
    Negative(Zero) => memcpy(buffer, start, b"0")
    Negative(Infinity) => memcpy(buffer, start, b"-Infinity")
    Negative(Normal(v)) =>
      write_floating_decimal64_to_memory(buffer, start, v, true)
    Positive(Zero) => memcpy(buffer, start, b"0")
    Positive(Infinity) => memcpy(buffer, start, b"Infinity")
    Positive(Normal(v)) =>
      write_floating_decimal64_to_memory(buffer, start, v, false)
  }
}

///|
/// upper bound
pub impl Format for Double with fn count(_) -> Int32 {
  /// https://en.cppreference.com/w/cpp/types/numeric_limits/max_digits10.html
  25
}

///|
pub impl Format for Bytes with fn write(value, buffer, start) {
  for i in 0..<value.length() {
    buffer[start + i] = value[i]
  }
  value.length()
}

///|
/// supremum
pub impl Format for Bytes with fn count(self) -> Int32 {
  self.length()
}

///|
pub impl Format for BytesView with fn write(value, buffer, start) {
  for i in 0..<value.length() {
    buffer[start + i] = value[i]
  }
  value.length()
}

///|
/// supremum
pub impl Format for BytesView with fn count(self) -> Int32 {
  self.length()
}

///|
pub impl Format for Byte with fn write(value, buffer, start) {
  buffer[start] = value
  1
}

///|
/// supremum
pub impl Format for Byte with fn count(_) -> Int32 {
  1
}

///|
pub impl[A : Format] Format for Iter[A] with fn write(value, buffer, start) {
  let mut offset = start
  offset += Format::write(b'[', buffer, offset)
  for x in value {
    offset += Format::write(x, buffer, offset)
    offset += Format::write(b',', buffer, offset)
  }
  // overwrite last ',' with ']'
  buffer[offset - 1] = b']'
  offset - start
}

///|
/// supremum
pub impl[A : Format] Format for Iter[A] with fn count(self) -> Int32 {
  // init = 1 for '['
  // +1 for each ','
  // overwrite last ',' with ']'
  self.fold(init=1, (acc, x) => acc + x.count() + 1)
}

///|
pub impl[A : Format, B : Format] Format for Iter2[A, B] with fn write(
  value,
  buffer,
  start,
) {
  let mut offset = start
  offset += Format::write(b'[', buffer, offset)
  for x, y in value {
    offset += Format::write(b'(', buffer, offset)
    offset += Format::write(x, buffer, offset)
    offset += Format::write(b',', buffer, offset)
    offset += Format::write(y, buffer, offset)
    offset += Format::write(b')', buffer, offset)
    // delimiter for pairs
    offset += Format::write(b',', buffer, offset)
  }
  // overwrite last ',' with ']'
  buffer[offset - 1] = b']'
  offset - start
}

///|
/// supremum
pub impl[A : Format, B : Format] Format for Iter2[A, B] with fn count(self) -> Int32 {
  let mut supremum = 1 // for '['
  for x, y in self {
    // 4 for '(', ',', ')', ','
    supremum += 4 + x.count() + y.count()
  }
  // overwrite last ',' with ']'
  supremum
}

///|
pub impl[A : Format, B : Format] Format for (A, B) with fn write(
  value,
  buffer,
  start,
) {
  let mut offset = start
  offset += Format::write(b'(', buffer, offset)
  offset += Format::write(value.0, buffer, offset)
  offset += Format::write(b',', buffer, offset)
  offset += Format::write(value.1, buffer, offset)
  offset += Format::write(b')', buffer, offset)
  offset - start
}

///|
pub impl[A : Format, B : Format] Format for (A, B) with fn count(self) -> Int32 {
  // 3 for '(', ',', ')'
  3 + self.0.count() + self.1.count()
}
