class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.15.1-beta.4"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.4/doomer_2026.12.15.1-beta.4_darwin_amd64.tar.gz"
      sha256 "807192b5effa4a3407e4897eddfee37f6759a764efdec0fda9434f61826c3add"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.4/doomer_2026.12.15.1-beta.4_darwin_arm64.tar.gz"
      sha256 "6852531ff8bcd43a29fb28933737feeb7aa3e3a0639bf89e0b3016aae81f1f62"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.4/doomer_2026.12.15.1-beta.4_linux_amd64.tar.gz"
      sha256 "c7943b5eb73bc3d56eee8c58dd599025ed0b1b622bf89c16e9dc4a51a2b25ab2"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.4/doomer_2026.12.15.1-beta.4_linux_arm64.tar.gz"
      sha256 "60a00cb9471ce58dce0ffeeb23f8ea933631dc69ef028d5cba860d045d4efd79"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
