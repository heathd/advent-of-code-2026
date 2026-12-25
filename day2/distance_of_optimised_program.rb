#!/usr/bin/env ruby

$LOAD_PATH << File.dirname(__FILE__)
require "day2"

puts Day2.new(0).distance_of_optimised_program(ARGF.read)
