class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.10/sqlike-0.4.10-darwin-arm64.tar.gz"
      sha256 "8040bbb5fa61fdd7c97aa0015833dfcf1c97c4921abb2db049f61c032b137117"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.10/sqlike-0.4.10-darwin-x64.tar.gz"
      sha256 "34bd6ca1e253be35be4af9d0848e895a442f08fc5a56d69819dd4bb51b5d31ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.10/sqlike-0.4.10-linux-arm64.tar.gz"
      sha256 "98db2b39e60208b03acb183951cebaadacc52b2faf4f9effd46ea52e70057d2d"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.10/sqlike-0.4.10-linux-x64.tar.gz"
      sha256 "aeb113c0365021d1207d7491017d40c29edaa6185ab5e1c197023e811764a523"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
