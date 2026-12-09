require 'helper'

describe SoundCloud::PKCE do
  describe ".verifier" do
    it "returns a fresh 43 character URL-safe verifier" do
      verifier = described_class.verifier
      expect(verifier).to match(/\A[A-Za-z0-9_-]{43}\z/)
      expect(described_class.verifier).not_to eq(verifier)
    end
  end

  describe ".challenge" do
    it "returns the unpadded URL-safe S256 challenge" do
      # RFC 7636 appendix B
      expect(described_class.challenge("dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk")).to eq("E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM")
    end
  end
end
