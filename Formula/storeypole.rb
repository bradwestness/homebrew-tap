class Storeypole < Formula
  desc "VerifiedMark executable Markdown specs and Z3 formal proofs for Go"
  homepage "https://storeypole.westness.cc/"
  url "https://github.com/bradwestness/storeypole/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "75c32552e47eb3db4f68f7aa71ec1544823e3cdeea74a66cd358ce2c4d7afaef"
  license "MIT"

  depends_on "go" => :build
  depends_on "z3"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/storeypole"
  end

  test do
    assert_match "usage: storeypole", shell_output("#{bin}/storeypole --help 2>&1")
  end
end
