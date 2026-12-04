class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.4.1-beta.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.4.1-beta.1/doomer_2026.12.4.1-beta.1_darwin_amd64.tar.gz"
      sha256 "8379007106d47cb424ace12d8aaaeaab610d4696449ee0c79c2750398ec20444"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.4.1-beta.1/doomer_2026.12.4.1-beta.1_darwin_arm64.tar.gz"
      sha256 "ff01181f12ba051525bd4d738fa1a2f25e6106e3262a2ece962f02c09a140f63"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.4.1-beta.1/doomer_2026.12.4.1-beta.1_linux_amd64.tar.gz"
      sha256 "29e68d86f01b633df0cb4f00b8edb1c47b6c963991bf9e88c1b109d1d3ecfdfc"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.4.1-beta.1/doomer_2026.12.4.1-beta.1_linux_arm64.tar.gz"
      sha256 "f20bfd7469a8da5bbe74011715b1f67aebf45b10468017322ca5e8c365c34341"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
