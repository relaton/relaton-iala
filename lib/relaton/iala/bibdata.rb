# frozen_string_literal: true

require_relative "item"

module Relaton
  module Iala
    # BibData wraps Item — semantically the same shape but tagged for
    # bibdata-style XML output (the relaton-cli convention).
    class BibData < Item; end
  end
end
