class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.11.30.1-beta.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.11.30.1-beta.1/doomer_2026.11.30.1-beta.1_darwin_amd64.tar.gz"
      sha256 "57d6ce89aca6850a90ba0688b4ce6a184b0b80c8e2ff1f759418a40f20a38f39"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.11.30.1-beta.1/doomer_2026.11.30.1-beta.1_darwin_arm64.tar.gz"
      sha256 "79616e8718b601019a8ce05a1319cf60621979d1cae4c085291b38a388a5974b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.11.30.1-beta.1/doomer_2026.11.30.1-beta.1_linux_amd64.tar.gz"
      sha256 "c0462c219bdf9849d7254817dc586a4ab8e6c381badef19c3f446add5281b970"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.11.30.1-beta.1/doomer_2026.11.30.1-beta.1_linux_arm64.tar.gz"
      sha256 "b8535f8f45c85107961166876b85ce076b3a32cc43c3fb5de63af756e121d77b"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
