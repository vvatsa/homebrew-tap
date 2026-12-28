cask "rustpi-studio" do
  version "0.18.2"
  sha256 "c211c2996bdc3594e045bd838afdc61b77837d99314c27ad58a9c617aad51bc0"

  url "https://vvatsa.github.io/RustPi/download/rpi-studio-aarch64-apple-darwin.tar.gz?v=#{version}"
  name "RustPi Studio"
  desc "Build and run agent workflows"
  homepage "https://vvatsa.github.io/RustPi/"

  depends_on arch: :arm64
  depends_on :macos

  app "RustPi Studio.app"
end
