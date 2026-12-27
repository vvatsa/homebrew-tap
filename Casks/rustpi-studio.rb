cask "rustpi-studio" do
  version "0.18.1"
  sha256 "c93eccf12acf288d526cf9f577e22a001b5bf429ad68d59fab56b8ee477052a5"

  url "https://vvatsa.github.io/RustPi/download/rpi-studio-aarch64-apple-darwin.tar.gz?v=#{version}"
  name "RustPi Studio"
  desc "Build and run agent workflows"
  homepage "https://vvatsa.github.io/RustPi/"

  depends_on arch: :arm64
  depends_on :macos

  app "RustPi Studio.app"
end
