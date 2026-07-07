# frozen_string_literal: true

require_relative "ext"

module Relaton
  module Iala
    # IALA bibliographic item. Overrides the +ext+ attribute to use the
    # IALA-specific Ext subclass so typed IALA fields round-trip natively.
    #
    # We don't override the writer — lutaml-model's cast_value already
    # instantiates Iala::Ext via the declared attribute type.
    class Item < Bib::Item
      attribute :ext, Ext
    end
  end
end
