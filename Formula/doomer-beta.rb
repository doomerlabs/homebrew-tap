class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.2.1-beta.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.2.1-beta.1/doomer_2026.12.2.1-beta.1_darwin_amd64.tar.gz"
      sha256 "13561570cd80052ce4a1391b6473aac8adeb0abda82cee7388531b36a730866c"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.2.1-beta.1/doomer_2026.12.2.1-beta.1_darwin_arm64.tar.gz"
      sha256 "b8d5f1a8f8932ce1506f9230f0fbc06b1cc023c379848332210f93a520b58791"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.2.1-beta.1/doomer_2026.12.2.1-beta.1_linux_amd64.tar.gz"
      sha256 "09d89dcd92409a5c30a6962cc53d261e8fef917e4cedabf2cc98d786ddb02ef9"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.2.1-beta.1/doomer_2026.12.2.1-beta.1_linux_arm64.tar.gz"
      sha256 "785bbc63f94c1466e660a298c00559f661d005eb1b14e70304d712ff4916f9ce"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
