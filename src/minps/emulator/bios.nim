# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

type Bios* = ref object

proc create*(t: type Bios): Bios =
    discard