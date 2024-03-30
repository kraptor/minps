# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

##[
  Checks if the build is a PROFILER build and enables the Nim profiler
]##

when defined(MINPS_PROFILER):
  import nimprof
