class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.11.29.1-beta.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.11.29.1-beta.1/doomer_2026.11.29.1-beta.1_darwin_amd64.tar.gz"
      sha256 "66354bd9fbd594ae5ad1576980f2294f5bfcb3ce92fa135dbfea1e85cef94662"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.11.29.1-beta.1/doomer_2026.11.29.1-beta.1_darwin_arm64.tar.gz"
      sha256 "0135695a78dd2706025459325b0913dc014e9d0f505ef31ca1ce30f18dcb3d89"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.11.29.1-beta.1/doomer_2026.11.29.1-beta.1_linux_amd64.tar.gz"
      sha256 "be41f100d1a19353ac164462df9a05c3786d3520723668fa180eab206bb46427"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.11.29.1-beta.1/doomer_2026.11.29.1-beta.1_linux_arm64.tar.gz"
      sha256 "fd949f30ed20d03d626aeb972da0d45809aad895763d40ae5522836f3f434081"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
