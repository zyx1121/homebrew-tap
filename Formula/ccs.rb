class Ccs < Formula
  desc "Switch Claude Code accounts on macOS with one command"
  homepage "https://github.com/zyx1121/ccs"
  url "https://github.com/zyx1121/ccs/releases/download/v0.3.1/ccs-macos.tar.gz"
  version "0.3.1"
  sha256 ""
  license "MIT"

  depends_on :macos

  def install
    bin.install "ccs"
    generate_completions_from_executable(bin/"ccs", "completions", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccs --version")
  end
end
