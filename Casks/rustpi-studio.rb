cask "rustpi-studio" do
  version "0.17.1"
  sha256 "0ed90e5bbf6da902834d5a57d1b7c33467507d0c75bc3d7ac409b9b61b026c47"

  url "https://vvatsa.github.io/RustPi/download/rpi-studio-aarch64-apple-darwin.tar.gz?v=#{version}"
  name "RustPi Studio"
  desc "Build and run agent workflows"
  homepage "https://vvatsa.github.io/RustPi/"

  depends_on arch: :arm64
  depends_on :macos

  app "RustPi Studio.app"
end
