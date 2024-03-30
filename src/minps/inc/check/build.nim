# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

##[
  Checks that all compile-time defs are set during compilation.
]##

when not defined(MINPS_VERSION):
  {.
    fatal:
      """
MinPS needs to have MINPS_VERSION defined.

*** Use `nimble build_release` if you don't know what to do. ***
"""
  .}

when not defined(MINPS_MODE):
  {.
    fatal:
      """
MinPS needs to have MINPS_MODE defined.

*** Use `nimble build_release` if you don't know what to do. ***
"""
  .}
