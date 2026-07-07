# frozen_string_literal: true

require_relative "lib/relaton/iala/version"

Gem::Specification.new do |spec|
  spec.name          = "relaton-iala"
  spec.version       = Relaton::Iala::VERSION
  spec.authors       = ["Ribose Inc."]
  spec.email         = ["open.source@ribose.com"]

  spec.summary       = "Relaton::Iala: Relaton flavor for IALA publications"
  spec.description   = <<~DESCRIPTION
    Relaton::Iala provides the Relaton model extensions for the
    International Organization for Marine Aids to Navigation (IALA)
    publication types — Standards, Recommendations, Guidelines, Manuals,
    Model Courses, Reports, and Resolutions. Extends Relaton::Bib::Item
    with IALA-specific ext fields (urn, webpage, committee, normative,
    supersedes) that round-trip cleanly through YAML and XML.
  DESCRIPTION
  spec.homepage      = "https://github.com/relaton/relaton-iala"
  spec.license       = "BSD-2-Clause"
  spec.required_ruby_version = Gem::Requirement.new(">= 3.0.0")

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    `git ls-files -z 2>/dev/null`.split("\x0").reject { |f| f.match(%r{^(test|spec|features)/}) }
  end
  # Fallback when the gem dir is not yet a git repo (initial release).
  spec.files = Dir["lib/**/*.rb", "*.md", "*.gemspec"] if spec.files.empty?

  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "relaton", ">= 1.20"
end
