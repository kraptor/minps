# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

import bus

type Cpu* = ref object
  bus: Bus

proc create*(t: type Cpu, bus: Bus): Cpu =
  Cpu(bus: bus)
