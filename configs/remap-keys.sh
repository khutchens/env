#! /usr/bin/env zsh
set -eu

f13=0x700000068
f14=0x700000069
f15=0x70000006A
f16=0x70000006B
f17=0x70000006C
f18=0x70000006D
f19=0x70000006E
f20=0x70000006F

caps_lock=0x700000039
right_option=0x7000000E6
right_command=0x7000000E7

# Source then destination, one pair per line.
mappings=(
  # $caps_lock $f20
  # $right_option $f20
  $right_command $f20
)

items=()

for src dst in $mappings; do
  items+=("{\"HIDKeyboardModifierMappingSrc\":$src,\"HIDKeyboardModifierMappingDst\":$dst}")
done

hidutil property --set "{\"UserKeyMapping\":[${(j:,:)items}]}"
