# frozen_string_literal: true

RSpec.describe Kitchen::Dsc do
  let(:gemspec) { Gem::Specification.load(File.expand_path("../../kitchen-dsc.gemspec", __dir__)) }

  describe "VERSION" do
    subject(:version) { described_class::VERSION }

    it "is a frozen string" do
      expect(version).to be_a(String).and be_frozen
    end

    it "is a dotted release number" do
      expect(version).to match(/\A\d+\.\d+\.\d+(?:\.[A-Za-z0-9]+)*\z/)
    end

    it "matches the version the gemspec builds against" do
      expect(gemspec.version.to_s).to eq(version)
    end
  end

  describe "gem requirements" do
    it "requires Ruby 4.0 or newer on the host" do
      expect(gemspec.required_ruby_version).not_to be_satisfied_by(Gem::Version.new("3.4"))
      expect(gemspec.required_ruby_version).to be_satisfied_by(Gem::Version.new("4.0"))
    end

    it "accepts Test Kitchen 5 alongside Test Kitchen 4" do
      kitchen = gemspec.runtime_dependencies.find { |dependency| dependency.name == "test-kitchen" }

      expect(kitchen).to be_match("test-kitchen", "4.2.1")
      expect(kitchen).to be_match("test-kitchen", "5.0.0")
    end
  end
end
