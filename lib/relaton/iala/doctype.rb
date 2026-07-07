# frozen_string_literal: true

module Relaton
  module Iala
    # IALA publication doctype vocabulary. The seven document categories
    # IALA publishes; validated against this list as data is loaded.
    class Doctype < Bib::Doctype
      DOCTYPES = %w[
        standard
        recommendation
        guideline
        manual
        model-course
        report
        resolution
      ].freeze

      # Warn (don't raise) on unknown doctype so loading legacy data never
      # breaks; the value is preserved and the warning surfaces in CI logs.
      def self.warn_unknown!(content)
        return unless content
        return if DOCTYPES.include?(content.to_s)

        warn "Relaton::Iala: unknown doctype #{content.inspect}; expected one of #{DOCTYPES.join(', ')}"
      end
    end
  end
end
