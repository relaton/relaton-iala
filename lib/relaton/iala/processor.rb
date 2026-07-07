# frozen_string_literal: true

module Relaton
  module Iala
    # Relaton processor for the IALA flavor — registers the flavor with
    # relaton-cli for `relaton fetch iala ...` lookups. Mirrors the
    # shape used by other flavor gems.
    class Processor < Relaton::Processor
      attr_reader :id

      def initialize
        @short = :iala
        @prefix = "IALA"
        @defaultprefix = %w[IALA IALA-AISM]
        @idtype = "IALA"
        @datasets = %w[relaton-data-iala]
      end

      def get(code, year, opts = {})
        Relaton::Db.instance.fetch("IALA", code, year, opts) || fetch_iala(code, year, opts)
      end

      def fetch_iala(_code, _year, _opts)
        nil
      end

      def grammar_hash
        Relaton::Iala.grammar_hash
      end
    end
  end
end
