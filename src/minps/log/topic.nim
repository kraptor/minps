# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

type LogTopic* = enum
  ## Available log topics.
  ## 
  ## A topic allows to group a log message together with other
  ## related messages. 
  NoTopic = "   "
    ## Messages with no specific topics. Normally these are 
    ## generic messages.
  Log = "LOG"
    ## Log messages by the log itself
  Config = "CFG"
    ## Messages related to configuration
