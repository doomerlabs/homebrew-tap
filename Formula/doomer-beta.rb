class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.15.1-beta.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.1/doomer_2026.12.15.1-beta.1_darwin_amd64.tar.gz"
      sha256 "c4b599b81c74facf2337c65d86653dd0083261143a425ab80175cc43e500d9b5"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.1/doomer_2026.12.15.1-beta.1_darwin_arm64.tar.gz"
      sha256 "bc26bf77f33c280ab6fed354464021abd20adfccce7856e75dcb46b267ba37ff"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.1/doomer_2026.12.15.1-beta.1_linux_amd64.tar.gz"
      sha256 "86dfe7941a221ef4babd80109674345103a3dfaf78db616147c85e3a84655cee"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.1/doomer_2026.12.15.1-beta.1_linux_arm64.tar.gz"
      sha256 "31f07c49e6a1a9117768f286f0e8bea771cbe163ec6a1d3871f33a2686c05bed"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
