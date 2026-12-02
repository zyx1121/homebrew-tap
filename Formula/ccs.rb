class Ccs < Formula
  desc "Switch Claude Code accounts on macOS with one command"
  homepage "https://github.com/zyx1121/ccs"
  url "https://github.com/zyx1121/ccs/releases/download/v0.3.0/ccs-macos.tar.gz"
  version "0.3.0"
  sha256 "52fa1e74c55ffe8b40f980460e2f34c16737eb15f8f977a201ec53b75dc9cfd9"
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
