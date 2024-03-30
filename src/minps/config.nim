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

import log

const DefaultConfigFile* = "minps.cfg"

type Configuration* = object ## Default configuration.
  discard

proc dump_json*(self: Configuration, pretty: bool = false): string =
  ## Dump configuration as a JSON string.
  if pretty:
    return self.toJson().parseJson().pretty()
  self.to_json()

proc load_json*(t: typedesc[Configuration], json: string): Configuration =
  ## Load a configuration from a JSON string.
  from_json(json, Configuration)

proc load_file*(t: typedesc[Configuration], json_file: string = DefaultConfigFile): Configuration =
  ## Load a configuration from a JSON file.  
  log "Loading config file: " & json_file
  var f: File
  try:
    f = json_file.open(fmRead)
    result = load_json(Configuration, f.read_all())
  except IOError:
    log LogLevel.Warning, get_current_exception_msg()
  finally:
    f.close()
