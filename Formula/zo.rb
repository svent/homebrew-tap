class Zo < Formula
  desc "Chat with language models through OpenRouter from the terminal"
  homepage "https://zo.svent.dev/"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svent/zo/releases/download/v#{version}/zo-aarch64-apple-darwin.tar.gz"
      sha256 "f3e4523a96ed0a2140fc8fe37be63653e6d9f10588baf16b16b26387e069ed64"
    end
    on_intel do
      url "https://github.com/svent/zo/releases/download/v#{version}/zo-x86_64-apple-darwin.tar.gz"
      sha256 "91bf3474c0739c0659b77a62758508b8077af77aa0cbc97360529244b88b8e58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/svent/zo/releases/download/v#{version}/zo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb12f6094e971bbb0448d68793374f049bf47e3a0d81b9f3566a313829a49057"
    end
    on_intel do
      url "https://github.com/svent/zo/releases/download/v#{version}/zo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aa6adf465b17587258a8b3c516916a31bd1754fa1c64dc4d05b290f637764702"
    end
  end

  def install
    bin.install "zo"
  end

  test do
    assert_equal "zo #{version}", shell_output("#{bin}/zo --version").strip
  end
end
