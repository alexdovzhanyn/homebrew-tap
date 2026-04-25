class Substrate < Formula
  desc "Persistent local context layer for AI agents"
  homepage "https://github.com/alexdovzhanyn/substrate"
  license "Apache-2.0"

  if Hardware::CPU.arm?
    url "https://github.com/alexdovzhanyn/substrate/releases/download/v0.1.2/substrate-v0.1.2-aarch64-apple-darwin.tar.gz"
    sha256 "d48fa690c036ea1ea510bf1feec50ce8042ca7c6e2216a38fecc22d7edd61bc6"
  else
    url "https://github.com/alexdovzhanyn/substrate/releases/download/v0.1.2/substrate-v0.1.2-x86_64-apple-darwin.tar.gz"
    sha256 "36fefd7b177c882a5ab7c9478f1b547a25884570c1c5e43cda819f795c014805"
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"substrate"
  end

  test do
    system "#{bin}/substrate", "status"
  end
end
