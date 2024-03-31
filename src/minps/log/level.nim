# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

type LogLevel* = enum
  ## Available log levels.
  ## 
  ## Levels are listed in order of priority, therefore the 
  ## `Exception` level is the most critical level while
  ## `Trace` is the least important.
  ## 
  ## Default log level can be set by `log_set_default_level`. See
  ## `log_default_level` default value if not defaul log level is
  ## set.
  Critical = "!"
  Error = "E"
  Warning = "W"
  Info = "I"
  Debug = "D"
  Trace = "T"
  NoLevel = "?"
