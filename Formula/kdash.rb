
# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
class Kdash < Formula
  desc "A fast and simple dashboard for Kubernetes written in Rust"
  homepage "https://github.com/kdash-rs/kdash"
  if OS.mac? and Hardware::CPU.arm?
    url "https://github.com/kdash-rs/kdash/releases/download/v2.1.2/kdash-macos-arm64.tar.gz"
    sha256 "6b0aa17820d45bbe2d35d02236166e60189c3da007015df27eeaff8392334506"
  elsif OS.mac? and Hardware::CPU.intel?
    url "https://github.com/kdash-rs/kdash/releases/download/v2.1.2/kdash-macos.tar.gz"
    sha256 "c9eec8df6a25f4a1b28de9a06b42e1f617d313e0521c6cac2e87727ac131154d"
  else
    url "https://github.com/kdash-rs/kdash/releases/download/v2.1.2/kdash-linux-musl.tar.gz"
    sha256 "bae0b300c61ac5a1b70745d970a95156963b82dff76d3ce65d960ea96268953d"
  end
  version "v2.1.2"
  license "MIT"

  def install
    bin.install "kdash"
    ohai "You're done!  Run with \"kdash\""
    ohai "For runtime flags, see \"kdash --help\""
  end
end