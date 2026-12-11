class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.14"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.14/sqlike-0.4.14-darwin-arm64.tar.gz"
      sha256 "0b3c41e9d24d42f0baba91c460970d1fd752fe1a20d91f94bdee1aac48fc2f8e"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.14/sqlike-0.4.14-darwin-x64.tar.gz"
      sha256 "6333bc080af1deccea224d440eb45f5eebc4d95f59c4033164bdbe5a77a41386"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.14/sqlike-0.4.14-linux-arm64.tar.gz"
      sha256 "edfd889ea8201aa0ac82bf17a1f7b89eb3f4083b295fb7a60b189374ca09af60"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.14/sqlike-0.4.14-linux-x64.tar.gz"
      sha256 "7212fd24e56fd5fc0055cd3719c0632c65dc93b3b157ed836af1aed23ba45a0b"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
