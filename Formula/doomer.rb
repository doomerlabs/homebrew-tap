class Doomer < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.16.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.16.1/doomer_2026.12.16.1_darwin_amd64.tar.gz"
      sha256 "3187dd66d83fcfd66b68189ffab3860311a39e7235aeb95cb9e4a1fccd1f55ea"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.16.1/doomer_2026.12.16.1_darwin_arm64.tar.gz"
      sha256 "9a8d69d49d61346662f986ab18e1a481502976c52f5281071f3deb016442dfa2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.16.1/doomer_2026.12.16.1_linux_amd64.tar.gz"
      sha256 "aad5de7d3c8289f35d624bb9057bb4990b1114fc75d1e62f598390024d410ca8"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.16.1/doomer_2026.12.16.1_linux_arm64.tar.gz"
      sha256 "c83789e0f2a9680d3b711281913954d4e51fe683f1b9e32eacd14ad16d39b20f"
    end
  end

  def install
    bin.install "doomer" => "doomer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer version")
  end
end
