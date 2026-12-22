class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.18"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.18/sqlike-0.4.18-darwin-arm64.tar.gz"
      sha256 "5c8f1bc201ae9949be01fbeaf9ccdab22fa794ab146fb9ad885f0910b2355646"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.18/sqlike-0.4.18-darwin-x64.tar.gz"
      sha256 "2b69bd734ba25e3bd5113140a9f47bf39f47d0b753ece4da72d35b7564e99c4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.18/sqlike-0.4.18-linux-arm64.tar.gz"
      sha256 "ba08b31b837813bbecb7779b4ef17ce560da0f8fad6b95207007f677a008d7a8"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.18/sqlike-0.4.18-linux-x64.tar.gz"
      sha256 "8ef3bfcfc1b0f52e098a1b1b4b650bbc34a8b782ee62c54387ddbdfa0ee52690"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
