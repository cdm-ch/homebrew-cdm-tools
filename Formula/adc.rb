class Adc < Formula
  desc "CDM tool: adc"
  homepage "https://github.com/cdm-ch"
  version "1.37.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://nexus.cdm.smis.ch/repository/homebrew-binaries/adc/1.37.0/adc-1.37.0-darwin-intel.tar.gz"
      sha256 "1537b93a5462cc9e9cf67f49bd1e199bf91a4ac0558fd35a18d42248c5d0c86e"
    else
      url "https://nexus.cdm.smis.ch/repository/homebrew-binaries/adc/1.37.0/adc-1.37.0-darwin-arm.tar.gz"
      sha256 "c2e928793d9a61446ae95e4ef208aa5df2c3323da5490e5e3194b80dd7018083"
    end
  end

  def install
    bin.install "adc"
  end

  test do
    system "#{bin}/adc", "--version"
  end
end
