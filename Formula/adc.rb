class Adc < Formula
  desc "CDM tool: adc"
  homepage "https://github.com/cdm-ch"
  version "1.40.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://nexus.cdm.smis.ch/repository/homebrew-binaries/adc/1.40.0/adc-1.40.0-darwin-intel.tar.gz"
      sha256 "e3d510b3d8e98daaab2ffd16d6990127b0a764e1f746f718d72799202fe2d356"
    else
      url "https://nexus.cdm.smis.ch/repository/homebrew-binaries/adc/1.40.0/adc-1.40.0-darwin-arm.tar.gz"
      sha256 "006041bfd677b5a3a6965391a8d8746d8641f8c5da3d767e9053e80b67676791"
    end
  end

  def install
    bin.install "adc"
  end

  test do
    system "#{bin}/adc", "--version"
  end
end
