class Freki < Formula
  desc "Interactive coding-CLI agent with its own agent loop, tools, and swappable model provider"
  homepage "https://github.com/lixni/Freki"
  version "0.0.10"
  url "https://github.com/lixni/freki-releases/releases/download/freki-v0.0.10/freki-osx-arm64.tar.gz"
  sha256 "0223dca35a0bd992bbddea7ed1e81f4389d487556853f8ecc5f8173de4b207e6"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"freki"
  end

  test do
    assert_predicate bin/"freki", :exist?
  end
end
