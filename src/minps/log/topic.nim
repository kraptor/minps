# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

type LogTopic* {.pure.} = enum
  ## Available log topics.
  ## 
  ## A topic allows to group a log message together with other
  ## related messages. 
  NoTopic = "   "
    ## Messages with no specific topics. Normally these are 
    ## generic messages.
  Log = "LOG"
    ## Log messages by the log itself.
    ## 
  Config = "CFG"
    ## Messages related to configuration.
    ##
  Host = "HST"
    ## Messages related to the emulation host.
    ##
  Emulator = "EMU" ## Messages related to the emulator itself.
