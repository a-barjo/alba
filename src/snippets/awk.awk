#!/usr/bin/awk -f

# print lines where field 3 > 100
$3 > 100 {
  printf "%s: %d\n", $1, $NF
}
