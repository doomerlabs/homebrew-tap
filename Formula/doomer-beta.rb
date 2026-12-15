class DoomerBeta < Formula
  desc "Connect to the Doomer SaaS"
  homepage "https://github.com/doomerlabs/doomer"
  version "2026.12.15.1-beta.3"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.3/doomer_2026.12.15.1-beta.3_darwin_amd64.tar.gz"
      sha256 "44b1b40eaf3ae7a412f526ae808b7a953b17ba7907974d61e60f1ce30f8af426"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.3/doomer_2026.12.15.1-beta.3_darwin_arm64.tar.gz"
      sha256 "79eb03449ed3ef7adc9693430b6fb8359acfa51562e860e62c640d2e77d5f47c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.3/doomer_2026.12.15.1-beta.3_linux_amd64.tar.gz"
      sha256 "3493ed5b535b64d9295a3d38041255a06a8a48f098c4fde769e9e0477f3fdfc4"
    end

    on_arm do
      url "https://github.com/doomerlabs/doomer/releases/download/2026.12.15.1-beta.3/doomer_2026.12.15.1-beta.3_linux_arm64.tar.gz"
      sha256 "7409e90fbd89664f41bbd92206d74e7ba07670b670513320ca1d94f1d02baf93"
    end
  end

  def install
    bin.install "doomer" => "doomer-beta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doomer-beta version")
  end
end
