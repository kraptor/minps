# Copyright (c) 2024 kraptor
# 
# This software is released under the MIT License.
# https://opensource.org/licenses/MIT

##[
  Implementation of the [Configuration] de/serialization.
]##

import std/json
import std/syncio

import pkg/jsony

import log/log

logTopic Config

const DefaultConfigFile* = "minps.cfg"

type Configuration* = ref object ## Default configuration.
  discard

proc dumpJson*(self: Configuration, pretty: bool = false): string =
  ## Dump configuration as a JSON string.
  if pretty:
    return self.toJson().parseJson().pretty()
  self.toJson()

proc loadJson*(t: type Configuration, json: string): Configuration =
  ## Load a configuration from a JSON string.
  from_json(json, Configuration)

proc fromFile*(t: type Configuration, jsonFile: string = DefaultConfigFile): Configuration =
  ## Load a configuration from a JSON file.  
  log "Loading config file: " & jsonFile

  logIndent:
    var f: File
    try:
      f = jsonFile.open(fmRead)
      return loadJson(Configuration, f.readAll())
    except IOError:
      log Warning, "Config file load error: " & get_current_exception_msg()
    finally:
      f.close()

    log Info, "Using default configuration."
  Configuration()
