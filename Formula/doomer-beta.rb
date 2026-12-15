class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.15.1-beta.2"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.2/doomer_2026.12.15.1-beta.2_darwin_amd64.tar.gz"
      sha256 "205c905d72b9f6dbebf0c1b3e7c31ec418cf9db8c000c4a16dd8dc3be1bb29fb"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.2/doomer_2026.12.15.1-beta.2_darwin_arm64.tar.gz"
      sha256 "65ce63e791a9b31373d4697adebdc0f87242567fcc05434d620c2a3b2fd519c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.2/doomer_2026.12.15.1-beta.2_linux_amd64.tar.gz"
      sha256 "f6486efadb1ee619564600c59d3f9bd4bafa8dcb070aec97c28c0d5d34e672f7"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.2/doomer_2026.12.15.1-beta.2_linux_arm64.tar.gz"
      sha256 "47f7e719d57eb514752cec58f560ac3d82dd3eadfa4f9b5c32a2fdfb2b63f2aa"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
