class Ccs < Formula
  desc "Switch Claude Code accounts on macOS with one command"
  homepage "https://github.com/zyx1121/ccs"
  url "https://github.com/zyx1121/ccs/releases/download/v0.2.0/ccs-macos.tar.gz"
  version "0.2.0"
  sha256 "49c9ccb65ded0a3540da138b0217f8df727505cc2cc9020befe871535b63f73c"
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
