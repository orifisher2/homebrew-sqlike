class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.11"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.11/sqlike-0.4.11-darwin-arm64.tar.gz"
      sha256 "69afc818a1bc0cb907e4bf65d482776a7eeaf2a15adf693e699763a513a48f66"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.11/sqlike-0.4.11-darwin-x64.tar.gz"
      sha256 "bc00ed6e24cd1ad8518ee9f54461a907318f286f4f8c333d77774f6a9715df0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.11/sqlike-0.4.11-linux-arm64.tar.gz"
      sha256 "a75e95b0bc0ca0c3af2837f4a7b0d707603b6b8a8a3afcb8a48bbcc8c6d5d04a"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.11/sqlike-0.4.11-linux-x64.tar.gz"
      sha256 "6b189e1d7b537630d80e52d315ed5aec230c4dab97aaa111d096757022b86f06"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
