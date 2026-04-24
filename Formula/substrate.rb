class Substrate < Formula
  desc "A persistent local context layer for AI agents"
  homepage "https://github.com/alexdovzhanyn/substrate"
  version "0.1.2"
  license "NOASSERTION"

  if Hardware::CPU.arm?
    url "https://github.com/alexdovzhanyn/substrate/releases/download/v0.1.2/substrate-v0.1.2-aarch64-apple-darwin.tar.gz"
    sha256 "e1deb52e13424b477cee8ad28e3bd71d4db33761bf66a79159e27df1aacaabc5"
  else
    url "https://github.com/alexdovzhanyn/substrate/releases/download/v0.1.2/substrate-v0.1.2-x86_64-apple-darwin.tar.gz"
    sha256 "fe5881b14cc7726d3335994fb0a2db949d365e74eb1bb9f73745071cf3b73e81"
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"substrate"
  end

  test do
    system "#{bin}/substrate", "status"
  end
end
