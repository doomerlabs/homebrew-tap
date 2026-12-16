class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.16.1-beta.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.16.1-beta.1/doomer_2026.12.16.1-beta.1_darwin_amd64.tar.gz"
      sha256 "da0d907ba0a352c8b588ca35968372c91272206c3d4000d8908a8e51f7dab33d"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.16.1-beta.1/doomer_2026.12.16.1-beta.1_darwin_arm64.tar.gz"
      sha256 "4a29cb0a20839a3003c5ae1f5c51446571277161f62e98b679d3ebb12ce3fb93"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.16.1-beta.1/doomer_2026.12.16.1-beta.1_linux_amd64.tar.gz"
      sha256 "5c48d54d5ad9501be386541498d563d3a3b244babe16e37ac52e748ae6f441ed"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.16.1-beta.1/doomer_2026.12.16.1-beta.1_linux_arm64.tar.gz"
      sha256 "f64c38360fcc341ae09612d6074c3322153c469ceacd5568b902c300863eb200"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
