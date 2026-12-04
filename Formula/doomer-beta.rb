class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.3.1-beta.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.3.1-beta.1/doomer_2026.12.3.1-beta.1_darwin_amd64.tar.gz"
      sha256 "770cf06d2fd79fa477b50712a9ba39145416c70d0db6df52d185bdb320a4e7c3"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.3.1-beta.1/doomer_2026.12.3.1-beta.1_darwin_arm64.tar.gz"
      sha256 "d5bfd38c738d8e0f84b7e6cf9dd5cc30caecdd512875d1bf06722d039bfa3dc5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.3.1-beta.1/doomer_2026.12.3.1-beta.1_linux_amd64.tar.gz"
      sha256 "a9220e2b6910c4dce74875477b94fd6e19d7b9ab481d053bf8d1d241a0e7cd59"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.3.1-beta.1/doomer_2026.12.3.1-beta.1_linux_arm64.tar.gz"
      sha256 "5fcab266281bbe58685674b22ba301567495a2525aa37b0bed8440fc401ed165"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
