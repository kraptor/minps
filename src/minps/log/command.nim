# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

import level
import topic

type
  ModuleInfo* = tuple[filename: string, line: int, column: int]
    ## Module intantiation information

  CommandKind* = enum
    ## Kind of commands that the logging thread may receive
    WriteMessage
    UseRenderer
    Exit

  Command* = object ## Available commands for the logging thread
    case command*: CommandKind
    of WriteMessage:
      level*: LogLevel = NoLevel
      topic*: LogTopic = NoTopic
      indentation*: uint = 0
      message*: string
      info*: ModuleInfo
    of UseRenderer:
      renderer*: string
    of Exit:
      discard
