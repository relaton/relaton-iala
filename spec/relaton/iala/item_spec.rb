# frozen_string_literal: true

require "spec_helper"

RSpec.describe Relaton::Iala::Item do
  let(:hash) do
    {
      "id" => "S1070-2.0",
      "type" => "standard",
      "title" => [{ "language" => "eng", "content" => "Information Services", "type" => "main" }],
      "docidentifier" => [{
        "content" => "IALA S1070 Ed 2.0", "type" => "IALA", "primary" => true,
      }],
      "ext" => {
        "doctype"   => { "content" => "standard" },
        "flavor"    => "iala",
        "urn"       => "urn:mrn:iala:pub:s1070:ed2.0",
        "webpage"   => "https://www.iala.int/product/s1070/",
        "committee" => "DTEC",
      },
    }
  end

  it "round-trips IALA ext fields through YAML" do
    item = described_class.from_hash(hash)
    yaml = item.to_yaml
    restored = described_class.from_yaml(yaml)

    expect(restored.ext.urn).to eq("urn:mrn:iala:pub:s1070:ed2.0")
    expect(restored.ext.webpage).to eq("https://www.iala.int/product/s1070/")
    expect(restored.ext.committee).to eq("DTEC")
    expect(yaml).to include("urn:mrn:iala:pub:s1070:ed2.0")
    expect(yaml).to include("committee: DTEC")
  end
end
