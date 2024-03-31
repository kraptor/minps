# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

##[
  Implementation of an asynchronouse logger.
]##

import std/tables
import std/isolation

import threading/channels

import defects, level, topic, command, render
export LogLevel, LogTopic, LogDefect

var
  logChannel = newChan[Command](1000)
    ## Channel to communicate with the logging thread. 
    ## 
    ## The channel is used to send messages to the loggin threads.
  logThread: Thread[void]
    ## The logging thread.
    ## 
    ## The logging thread is started by [log_initialize] and stopped
    ## by [log_finalize]. It's possible to use the 
    ## [log][template log(level: LogLevel; body: untyped): untyped] 
    ## template instead and let it initialize/finalize the logging
    ## thread automatically.
  logMinimumLevel: LogLevel = Info
    ## Current minimum log level to display
    ## 
    ## All messages above this level are ignored.
  logDisabledTopics: set[LogTopic] = {}
    ## The set of disabled topics. 
    ## 
    ## By default all topics are available and logged (as far as the
    ## level check is satisfied). Use [logEnableTopic] and 
    ## [logDisableTopic] to update this set.
  logDefaultLevel: LogLevel = Info
    ## Default level.
    ## 
    ## Used when a log message has no specific level. See
    ## [log_set_default_level].
  logIndentationLevel: uint = 0
    ## Log indentation level.
    ## 
    ## Use [logIndent] template to automatically manage this value

proc asyncLog() {.thread.} =
  ## Function that logs messages asynchronously and run in its own
  ## thread.
  const renderers = {"basic": renderBasic, "color": renderColor}.toTable()

  var
    currentRenderer = renderers["basic"]
    output = stdout

  while true:
    var c: Command
    logChannel.recv(c)
    case c.command
    of WriteMessage:
      currentRenderer(c, output)
    of UseRenderer:
      currentRenderer = renderers[c.renderer]
    of Exit:
      break

proc logImpl(level: LogLevel, topic: LogTopic, message: string, info: ModuleInfo) =
  ## Log a message with a topic and a log level
  if level.ord <= logMinimumLevel.ord and not (topic in logDisabledTopics):
    logChannel.send Command(
      command: WriteMessage,
      level: level,
      topic: topic,
      info: info,
      message: message,
      indentation: logIndentationLevel,
    )

template log*(level: LogLevel, topic: LogTopic, message: string) =
  ## Log a message with a loglevel and a topic
  logImpl level, topic, message, instantiationInfo()

template log*(topic: LogTopic, message: string) =
  ## Log a message with a topic (uses default level)
  logImpl logDefaultLevel, topic, message, instantiationInfo()

proc logUseRenderer*(renderer: string) =
  ## Use a specific renderer when writing log messages
  logChannel.send Command(command: UseRenderer, renderer: renderer)

proc logDisableTopic*(topic: LogTopic) =
  ## Disable a topic to be loged
  logDisabledTopics.incl(topic)

proc logDisableTopic*(topic: set[LogTopic]) =
  ## Disable a set of topics to be loged
  for t in topic:
    logDisableTopic(t)

proc logEnableTopic*(topic: LogTopic) =
  ## Enable a topic to be logged
  logDisabledTopics.excl(topic)

proc logEnableTopic*(topic: set[LogTopic]) =
  ## Enable a set of topics to be logged
  for t in topic:
    logEnableTopic(t)

proc logSetMinimumLevel*(level: LogLevel) =
  ## Set the minimum log level
  logMinimumLevel = level

proc logSetDefaultLevel*(level: LogLevel) =
  ## Set default log level
  logDefaultLevel = level

proc logInitialize*(renderer: string = "basic") =
  ## Initialize the logger
  if logThread.running:
    return
  createThread logThread, asyncLog
  logUseRenderer renderer
  log Trace, Log, "Log is initialized"

proc logFinalize*() =
  ## Finish logging and terminate logging thread
  if logThread.running == false:
    return
  logChannel.send Command(command: Exit)
  joinThread logThread

template log*(level: LogLevel, renderer: string, body: untyped): untyped =
  ## Template to safely setup the logging system (with level and renderer)
  logSetMinimumLevel level
  logInitialize renderer
  try:
    body
  finally:
    logFinalize()

template log*(level: LogLevel, body: untyped): untyped =
  ## Template to safelyu setup the logging system (only with level)
  log level, "basic", body

template logIndent*(body: untyped): untyped =
  ## Template that manages indentation levels automatically
  inc logIndentationLevel
  body
  dec logIndentationLevel

template logTopic*(topic: LogTopic) =
  ## Template to generate log calls using specified topic as default

  template log(level: LogLevel, message: string) =
    logImpl level, topic, message, instantiationInfo()

  template log(message: string) =
    logImpl logDefaultLevel, topic, message, instantiationInfo()
