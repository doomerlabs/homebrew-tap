class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.6.1-beta.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.6.1-beta.1/doomer_2026.12.6.1-beta.1_darwin_amd64.tar.gz"
      sha256 "1330ca00a50b12dae95b00bdf1918aa95f60b7da6d444be7bb51343299b4a6ea"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.6.1-beta.1/doomer_2026.12.6.1-beta.1_darwin_arm64.tar.gz"
      sha256 "ff4c5ec663bb6ff6f48d49c03094167522072ff048c7d2e457b2e1d55f53e868"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.6.1-beta.1/doomer_2026.12.6.1-beta.1_linux_amd64.tar.gz"
      sha256 "5295967454cc87689c0c2f685d2268113cf10c3d7ade1fca53dee7dff3a839a5"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.6.1-beta.1/doomer_2026.12.6.1-beta.1_linux_arm64.tar.gz"
      sha256 "4d40a887bf8d0dd8d1f51626949947cf7ed7f25133ce776be4a7503531b300d0"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
