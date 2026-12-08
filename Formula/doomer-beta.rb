class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.8.1-beta.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.8.1-beta.1/doomer_2026.12.8.1-beta.1_darwin_amd64.tar.gz"
      sha256 "8d80a69265194c391ee6c4be52d448b46fd93a4bc873344dd27fc56885047062"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.8.1-beta.1/doomer_2026.12.8.1-beta.1_darwin_arm64.tar.gz"
      sha256 "5614aa0663a2c5acd950657d1117a43175d69158587a36e9d3155dc7bbed1324"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.8.1-beta.1/doomer_2026.12.8.1-beta.1_linux_amd64.tar.gz"
      sha256 "ecde7c17883701e6c97164b4b9aad9179e0f247382dc5b1b158ddb63ae4172ad"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.8.1-beta.1/doomer_2026.12.8.1-beta.1_linux_arm64.tar.gz"
      sha256 "3581c5cffa8449aff6ce633c2e63ae9eeac045d8279b939161e99b99dfabea61"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
