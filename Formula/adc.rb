class Adc < Formula
  desc "CDM tool: adc"
  homepage "https://github.com/cdm-ch"
  version "1.39.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://nexus.cdm.smis.ch/repository/homebrew-binaries/adc/1.39.0/adc-1.39.0-darwin-intel.tar.gz"
      sha256 "677a3255c4ffd93e6dd8ae3816fa952274dc844f3651c9145347456a6f8c3af1"
    else
      url "https://nexus.cdm.smis.ch/repository/homebrew-binaries/adc/1.39.0/adc-1.39.0-darwin-arm.tar.gz"
      sha256 "e656e7dc8026f6ca8f09ac8aa705e1a3c47440f121f3d810e23412486d829165"
    end
  end

  def install
    bin.install "adc"
  end

  test do
    system "#{bin}/adc", "--version"
  end
end
