cask "rustpi-studio" do
  version "0.18.0"
  sha256 "bb8eec0b5bd952f206bc1ae2cc19c0876e990035bc03d9f2483089ac4f3d05fa"

  url "https://vvatsa.github.io/RustPi/download/rpi-studio-aarch64-apple-darwin.tar.gz?v=#{version}"
  name "RustPi Studio"
  desc "Build and run agent workflows"
  homepage "https://vvatsa.github.io/RustPi/"

  depends_on arch: :arm64
  depends_on :macos

  app "RustPi Studio.app"
end
