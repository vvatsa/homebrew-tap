class Rustpi < Formula
  desc "Coding agent for the terminal, compatible with Pi"
  homepage "https://vvatsa.github.io/RustPi/"
  version "0.18.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://vvatsa.github.io/RustPi/download/rpi-aarch64-apple-darwin.tar.gz?v=#{version}"
      sha256 "1777fee3363e0c80030b845d10f9e8fe4bbd033b1b81c3448ca70f27806720e2"
    end
    on_intel do
      url "https://vvatsa.github.io/RustPi/download/rpi-x86_64-apple-darwin.tar.gz?v=#{version}"
      sha256 "04e700f89e5ad0ebb86289cc09725170fbfa4751709237dd122ec3b2f4a3fb04"
    end
  end

  on_linux do
    on_arm do
      url "https://vvatsa.github.io/RustPi/download/rpi-aarch64-unknown-linux-musl.tar.gz?v=#{version}"
      sha256 "f330d708bd7275c4f3297fe3d6b3eeb760be84bcbbabe90ae9573f31589d188e"
    end
    on_intel do
      url "https://vvatsa.github.io/RustPi/download/rpi-x86_64-unknown-linux-musl.tar.gz?v=#{version}"
      sha256 "436dca9b7535f939706c9d583ba7d3c4072b40d71f00fdf234fe436e3b3915f5"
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
