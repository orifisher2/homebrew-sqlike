class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.19"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.19/sqlike-0.4.19-darwin-arm64.tar.gz"
      sha256 "e62042dae8b3f116fb0afadfff392737170fcb323b1c5db5dff0e7a3047f241d"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.19/sqlike-0.4.19-darwin-x64.tar.gz"
      sha256 "51002257d57ac2fcb290711259b4f3aaf32d2951ca710d14ee52ef1cc199a6c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.19/sqlike-0.4.19-linux-arm64.tar.gz"
      sha256 "5dc769d060866162f1d803c2d5bad3234d0abb58e2a088f81fd5535a2699e1a4"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.19/sqlike-0.4.19-linux-x64.tar.gz"
      sha256 "4accdbb5d2f4d305c94b41d8487fff6cd65b25941eac5450641f96713697e521"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
