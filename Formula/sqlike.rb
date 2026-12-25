class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.20"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.20/sqlike-0.4.20-darwin-arm64.tar.gz"
      sha256 "37ba564a329e2717d7fcaa417d92c0ba2d87460410f385db447ac95d1fa7d53f"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.20/sqlike-0.4.20-darwin-x64.tar.gz"
      sha256 "b2307a0930fd7c66e89eb4d508b18c5d1a568cd73ce1ceedbb8968ed6c044dd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.20/sqlike-0.4.20-linux-arm64.tar.gz"
      sha256 "4ef3df0acf0f14d2869cebbd72e5afcea32bc488a2c78920365593d4098522f3"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.20/sqlike-0.4.20-linux-x64.tar.gz"
      sha256 "8d871daf1bdf88d979c67110c082b03f78464750e8cecd59884a71a33046797b"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
