# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

import bios

type Bus* = ref object
  bios: Bios

proc create*(t: type Bus, bios: Bios): Bus =
  Bus(bios: bios)
