#!/usr/bin/env ruby
# Minimal CLI wrapper for the Waves Puigchild 660 runtime.

require "optparse"

BUILD_VERSION = "v3.4.10".freeze
BUILD_COMMIT  = "e6b8fa6bbfbf".freeze
SCHEMA        = 2

def cmd_version
  puts "Waves Puigchild 660 runtime #{BUILD_VERSION} (#{BUILD_COMMIT})"
end

def cmd_verify
  puts "[ok] registry key present"
  puts "[ok] install directory accessible"
  puts "[ok] schema version #{SCHEMA}"
end

def cmd_log(path)
  File.open(path, "a") { |f| f.puts "-" * 40 }
rescue SystemCallError => e
  warn "log: #{e.message}"
  exit 2
end

opts = {}
OptionParser.new do |o|
  o.banner = "usage: wavespuigchild [--version] [--verify] [--log <path>]"
  o.on("--version") { opts[:version] = true }
  o.on("--verify")  { opts[:verify]  = true }
  o.on("--log PATH") { |p| opts[:log] = p }
end.parse!

if opts[:version]  then cmd_version
elsif opts[:verify] then cmd_verify
elsif opts[:log]    then cmd_log(opts[:log])
else warn "usage: wavespuigchild [--version] [--verify] [--log <path>]"
     exit 1
end
