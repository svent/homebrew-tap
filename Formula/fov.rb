class Fov < Formula
  desc "Build and preview shell pipelines from plain-language requests"
  homepage "https://fov.svent.dev/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svent/fov/releases/download/v#{version}/fov-aarch64-apple-darwin.tar.gz"
      sha256 "a39147013cd2311f54916edafbac8691d4ea11b1299cc5f59372a443c2b527c9"
    end
    on_intel do
      url "https://github.com/svent/fov/releases/download/v#{version}/fov-x86_64-apple-darwin.tar.gz"
      sha256 "b2c0e0f8575e6ba28e25a67ac9e5ff120d547f4dacc4f2dad97b322a1eefd623"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/svent/fov/releases/download/v#{version}/fov-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eb255a5c20e7d82e026bac0c834ec33e412e4010f1eeb56f64b37ceee69d9e07"
    end
    on_intel do
      url "https://github.com/svent/fov/releases/download/v#{version}/fov-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08f74266dbaa0616ebc2a46d43bd66ec3b6f8fd14a7d1dac867348b1e8c2215c"
    end
  end

  def install
    bin.install "fov"
  end

  test do
    assert_equal "fov #{version}", shell_output("#{bin}/fov --version").strip
  end
end
