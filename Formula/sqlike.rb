class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.12"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.12/sqlike-0.4.12-darwin-arm64.tar.gz"
      sha256 "1091e9060407a45d7a6c1f8a8c3189a29457851d49532462724c73bc2c4a943e"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.12/sqlike-0.4.12-darwin-x64.tar.gz"
      sha256 "b4adc8fb98077e639a5402fc89de96746a7022c697cb09de46eebd193a3bbfc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.12/sqlike-0.4.12-linux-arm64.tar.gz"
      sha256 "a96789d890ab644caab65dd9f2646f5a0121faa043006d682c4a1852408744f9"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.12/sqlike-0.4.12-linux-x64.tar.gz"
      sha256 "0c4e4793c2af9943bc5b1d150db19ca9125ec36d21605736d4c2ac291817ccbd"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
