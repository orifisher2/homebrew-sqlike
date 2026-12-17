class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.16"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.16/sqlike-0.4.16-darwin-arm64.tar.gz"
      sha256 "f045d641608e5d63bb3ac7c142fbbf6e0d7d5aa9c864d01772b789bce1ede395"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.16/sqlike-0.4.16-darwin-x64.tar.gz"
      sha256 "17a8e5ed27e0b7b5a2a52f3e9c67dba81283c148b7ab82a4a8693da2c0ed91f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.16/sqlike-0.4.16-linux-arm64.tar.gz"
      sha256 "7feed32e7af934ad9c68315b775c36ee4a379c4ce176feae38bcb2332a184224"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.16/sqlike-0.4.16-linux-x64.tar.gz"
      sha256 "fbb9da7570953524dd47e906f1e9020f73df9bc2351ee03229b0a80c260980d9"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
