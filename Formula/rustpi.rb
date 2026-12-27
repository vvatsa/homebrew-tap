class Rustpi < Formula
  desc "Coding agent for the terminal, compatible with Pi"
  homepage "https://vvatsa.github.io/RustPi/"
  version "0.18.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://vvatsa.github.io/RustPi/download/rpi-aarch64-apple-darwin.tar.gz?v=#{version}"
      sha256 "0c4d33d2f970b57e071699883d539ab663cd09e71509d6b1f530a2dc0cd58ad0"
    end
    on_intel do
      url "https://vvatsa.github.io/RustPi/download/rpi-x86_64-apple-darwin.tar.gz?v=#{version}"
      sha256 "4f8c3757311bff1fa51fd29566331ddd2211feb2f544435b62814f0e4dadfd03"
    end
  end

  on_linux do
    on_arm do
      url "https://vvatsa.github.io/RustPi/download/rpi-aarch64-unknown-linux-musl.tar.gz?v=#{version}"
      sha256 "dc953b9fb690ed8badce795f2d64754f0a28a830717eadbdd15c8fd56d2a23a4"
    end
    on_intel do
      url "https://vvatsa.github.io/RustPi/download/rpi-x86_64-unknown-linux-musl.tar.gz?v=#{version}"
      sha256 "3b58879da7cabe4af3ff769d4d610421a09ea9f692c3b8353ee1ad1dfbe418b5"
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
