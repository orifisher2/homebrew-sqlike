class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.17"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.17/sqlike-0.4.17-darwin-arm64.tar.gz"
      sha256 "52530deb9f17e95e59cba092705b10027e8b92aa459c2957ac29eff31bb4c4eb"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.17/sqlike-0.4.17-darwin-x64.tar.gz"
      sha256 "643d8767fc0698064d98bbd902f755fd0e69d9ec10d179f604c65b843db1dd20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.17/sqlike-0.4.17-linux-arm64.tar.gz"
      sha256 "e695ebf63d9e9991293a15942ac8357d9a077bc66a7f594fb4dc02de474f8996"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.17/sqlike-0.4.17-linux-x64.tar.gz"
      sha256 "0fc5c1fc1c28338394d3dafce0026be1829c96d16f495a3a1035ff5a7e214e0b"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
