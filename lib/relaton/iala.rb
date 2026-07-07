# frozen_string_literal: true

require "relaton/bib"
require "relaton/index"
require_relative "iala/version"

# Relaton flavor for IALA (International Organization for Marine Aids to
# Navigation). Provides Ext/Doctype subclasses that add IALA-specific
# fields (urn, webpage, committee, normative, supersedes) and a typed
# Item that uses them — so the fields round-trip cleanly through both
# YAML and XML without per-repo merge hacks.
module Relaton
  module Iala
    class Error < StandardError; end

    INDEXFILE = "index-v2".freeze

    autoload :Doctype,      "#{__dir__}/iala/doctype"
    autoload :Ext,          "#{__dir__}/iala/ext"
    autoload :Item,         "#{__dir__}/iala/item"
    autoload :BibItem,      "#{__dir__}/iala/bibitem"
    autoload :BibData,      "#{__dir__}/iala/bibdata"
    autoload :Processor,    "#{__dir__}/iala/processor"
    autoload :Docidentifier, "#{__dir__}/iala/docidentifier"

    # MD5 of the bundled XML grammar — relaton-db uses this for cache
    # invalidation. The IALA grammars ship in this gem.
    def self.grammar_hash
      Digest::MD5.hexdigest Relaton::VERSION
    end
  end
end
