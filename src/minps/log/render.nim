# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

import std/terminal
import std/strutils

import defects
import command
import level

proc renderBasic*(c: Command, f: File) =
  ## A basic command renderer
  case c.command
  of WriteMessage:
    writeLine f,
      align(c.info.filename[0 ..^ 5], 10),
      ":",
      align($c.info.line, 4),
      " │ ",
      $c.topic,
      " ",
      $c.level,
      " ",
      "  ".repeat(c.indentation),
      c.message
  else:
    raise new_exception(LogDefect, "Unknown command: " & $c)

proc renderColor*(c: Command, f: File) =
  ## A basic command renderer with color

  let color =
    case c.level
    of Critical: fgRed
    of Error: fgRed
    of Warning: fgYellow
    of Info: fgDefault
    of Debug: fgCyan
    of Trace: fgMagenta
    of NoLevel: fgBlue

  case c.command
  of WriteMessage:
    styledWriteLine f,
      color,
      align(c.info.filename[0 ..^ 5], 10),
      ":",
      alignleft($c.info.line, 3),
      " │ ",
      $c.topic,
      " ",
      $c.level,
      " │ ",
      "  ".repeat(c.indentation),
      c.message
  else:
    raise new_exception(LogDefect, "Unknown command: " & $c)
