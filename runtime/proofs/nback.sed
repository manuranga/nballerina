# Turns integer consts of the compiler into C macros prefixed with NB_
/^(public )?const [A-Z_]+ *= *[^"]*;/!d
s/t:BT_/BT_/g
s/(^|[^0-9A-Za-z_])([A-Z][A-Z_]*)/\1NB_\2/g
s/(^|[^0-9A-Za-z_])(0x[0-9A-Fa-f]+|[0-9]+)/\1((uint64_t)\2)/g
s/^(public )?const (NB_[A-Z_]+) *= *(.*);.*/#define \2 (\3)/
