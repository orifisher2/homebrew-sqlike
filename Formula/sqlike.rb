class Sqlike < Formula
  desc "Deterministic SQL static analysis and query-equivalence checking"
  homepage "https://sqlike.com"
  version "0.4.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.15/sqlike-0.4.15-darwin-arm64.tar.gz"
      sha256 "557f5949f5d937a14e77b24c46b528965855901e1a0959bb02bcf59121e95372"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.15/sqlike-0.4.15-darwin-x64.tar.gz"
      sha256 "979f3200abb5ed29223ecadefe9724b424db6210679e48fb2e174606199e4d1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.15/sqlike-0.4.15-linux-arm64.tar.gz"
      sha256 "8fa1c5a68afc81e083f645ac25522e1e1e1fa15e453954bd123dec9aeea01309"
    end
    on_intel do
      url "https://github.com/orifisher2/sqlike/releases/download/cli-v0.4.15/sqlike-0.4.15-linux-x64.tar.gz"
      sha256 "a76ef30603ca7e3c439524759e5d98bd0f9329b70c7030b06122616ddc9c4f89"
    end
  end

  def install
    bin.install "sqlike"
  end

  test do
    assert_match "sqlike", shell_output("#{bin}/sqlike --help")
  end
end
