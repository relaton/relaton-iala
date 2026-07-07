# frozen_string_literal: true

require "spec_helper"

RSpec.describe Relaton::Iala::Ext do
  it "round-trips IALA-specific fields through YAML" do
    hash = {
      "doctype"    => { "content" => "standard" },
      "flavor"     => "iala",
      "urn"        => "urn:mrn:iala:pub:s1070:ed2.0",
      "webpage"    => "https://www.iala.int/product/s1070/",
      "committee"  => "DTEC",
      "normative"  => "Nor",
      "supersedes" => ["IALA S1070 Ed 1.0"],
    }
    ext = described_class.from_hash(hash)
    expect(ext.urn).to eq("urn:mrn:iala:pub:s1070:ed2.0")
    expect(ext.webpage).to eq("https://www.iala.int/product/s1070/")
    expect(ext.committee).to eq("DTEC")
    expect(ext.normative).to eq("Nor")
    expect(ext.supersedes.to_a).to eq(["IALA S1070 Ed 1.0"])
  end
end
