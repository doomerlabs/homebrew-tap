class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.8.1-beta.2"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.8.1-beta.2/doomer_2026.12.8.1-beta.2_darwin_amd64.tar.gz"
      sha256 "7646425960210a885ab7f39e2974436ea964eb24041ac8be1f4d7bb4a05e2353"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.8.1-beta.2/doomer_2026.12.8.1-beta.2_darwin_arm64.tar.gz"
      sha256 "aec7414fddacff4d5832c23ecdfcc123478a7653927e947cdd39a904ddfeb928"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.8.1-beta.2/doomer_2026.12.8.1-beta.2_linux_amd64.tar.gz"
      sha256 "7af7f5893bc18011cdcd1c0ba418a77f2d33a90550c9411c8646501284526071"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.8.1-beta.2/doomer_2026.12.8.1-beta.2_linux_arm64.tar.gz"
      sha256 "77ee48fe516e554e0e85aa254fff601fe3c21719ea00edcd721d67d3725071a3"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
