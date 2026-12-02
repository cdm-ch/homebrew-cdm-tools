class Adc < Formula
  desc "CDM tool: adc"
  homepage "https://github.com/cdm-ch"
  version "1.38.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://nexus.cdm.smis.ch/repository/homebrew-binaries/adc/1.38.0/adc-1.38.0-darwin-intel.tar.gz"
      sha256 "21a0e61b56f6ec0dbf405703b6bcb1a0fb7d1332dacac961c0643d5212c81b01"
    else
      url "https://nexus.cdm.smis.ch/repository/homebrew-binaries/adc/1.38.0/adc-1.38.0-darwin-arm.tar.gz"
      sha256 "d1c70d2bae5dede8e792a7f05b50bbbf320ed6d71c63596ad3b3b8fc0dc7c8f4"
    end
  end

  def install
    bin.install "adc"
  end

  test do
    system "#{bin}/adc", "--version"
  end
end
