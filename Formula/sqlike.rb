class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.13"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.13/sqlike-0.4.13-darwin-arm64.tar.gz"
      sha256 "9a1ea2bcb69a96d191e59b9fb0edd52cc0e6b895313f89f7cfc7a38e3a8c60e7"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.13/sqlike-0.4.13-darwin-x64.tar.gz"
      sha256 "50a096a1d0c75146efa9c1d972118ab8f76ba36d2a76c3f652ad3584bdbed21b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.13/sqlike-0.4.13-linux-arm64.tar.gz"
      sha256 "d813743cc329a53130f1eca7c27a4c9fc397cea59fb261fce382fea494f8a6e1"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.13/sqlike-0.4.13-linux-x64.tar.gz"
      sha256 "dcd50a9e25945c70c4687c50800624104a4cf6b2492b07233412ede5b9857464"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
