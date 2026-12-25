class Rustpi < Formula
  desc "Coding agent for the terminal, compatible with Pi"
  homepage "https://vvatsa.github.io/RustPi/"
  version "0.17.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://vvatsa.github.io/RustPi/download/rpi-aarch64-apple-darwin.tar.gz?v=#{version}"
      sha256 "a5195054b0b0d4becebe9c35bea2f6a47742d4e9d738388009ac561d5c045990"
    end
    on_intel do
      url "https://vvatsa.github.io/RustPi/download/rpi-x86_64-apple-darwin.tar.gz?v=#{version}"
      sha256 "f358255709b4dc07babde9de6b7084005d05ee7b4049925b986db28bade3526d"
    end
  end

  on_linux do
    on_arm do
      url "https://vvatsa.github.io/RustPi/download/rpi-aarch64-unknown-linux-musl.tar.gz?v=#{version}"
      sha256 "a54cdfd2b39b35b86db00c93186be2e67c4251b248dcd97a0406a2d62d564c18"
    end
    on_intel do
      url "https://vvatsa.github.io/RustPi/download/rpi-x86_64-unknown-linux-musl.tar.gz?v=#{version}"
      sha256 "b81f17b7e96c518e826df5a4e71044881a1339b396e22b2e05123fb0f17e8f2a"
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
