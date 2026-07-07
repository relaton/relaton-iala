# frozen_string_literal: true

module Relaton
  module Iala
    # Structured IALA document identifier. Wraps the base DocIdentifier
    # without adding typed fields for now — the docid string itself is the
    # canonical form (e.g. "IALA S1070 Ed 2.0"). Defined as a subclass so
    # future structured variants (URN-aware, parsed Pubid) can hook in.
    class Docidentifier < Bib::Docidentifier; end
  end
end
