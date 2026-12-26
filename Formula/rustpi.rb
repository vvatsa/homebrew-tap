class Rustpi < Formula
  desc "Coding agent for the terminal, compatible with Pi"
  homepage "https://vvatsa.github.io/RustPi/"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://vvatsa.github.io/RustPi/download/rpi-aarch64-apple-darwin.tar.gz?v=#{version}"
      sha256 "1fc1b01c5650ba11e7cf1e5629f52d5c5697b6d645349cf732d3df8f08bb5251"
    end
    on_intel do
      url "https://vvatsa.github.io/RustPi/download/rpi-x86_64-apple-darwin.tar.gz?v=#{version}"
      sha256 "e5f112b3293dc8361f6c1d7d77bf43dbac31a93e95226546a1f04730f71e44c4"
    end
  end

  on_linux do
    on_arm do
      url "https://vvatsa.github.io/RustPi/download/rpi-aarch64-unknown-linux-musl.tar.gz?v=#{version}"
      sha256 "200b24c403b3164c3e89afccf6a7685a20d0e3078d054c8a52c8cc2440c77154"
    end
    on_intel do
      url "https://vvatsa.github.io/RustPi/download/rpi-x86_64-unknown-linux-musl.tar.gz?v=#{version}"
      sha256 "43d0f32292ceb7ff103e1bb8d4ab43b8a3492834b9d11e429eaac69e60afad29"
    end
  end

  def install
    # Together: rpi looks for the sandbox of Python tools next to itself.
    bin.install "rpi", "rpi-monty-worker"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rpi --version")
  end
end
