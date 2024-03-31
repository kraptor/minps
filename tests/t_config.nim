# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

import unittest
import strutils
import sequtils

import minps/api

proc deleteWhitespace(text: string): string =
  multireplace(
    text, (" ", ""), ("\t", ""), ("\v", ""), ("\r", ""), ("\l", ""), ("\f", "")
  )

const defaultConfig =
  deleteWhitespace""" 
    {
    } 
  """

suite "Configuration":
  setup:
    var c = Configuration()

  test "Default configuration":
    check:
      c.dumpJson() == defaultConfig

  test "Configuration load and store is idempotent":
    check:
      c.dumpJson() == Configuration.loadJson(defaultConfig).dumpJson()
