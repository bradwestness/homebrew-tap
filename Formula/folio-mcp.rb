class FolioMcp < Formula
  desc "Token-blind, read-only-by-default MCP server for Mail, Calendar & Contacts"
  homepage "https://folio-mcp.westness.cc/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/folio-mcp/releases/download/v0.6.0/folio-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "be8ac97ba5771872f2316f027c3ce3fe308a07dc1d461df2a253091b3a54f767"
    end
    on_intel do
      url "https://github.com/bradwestness/folio-mcp/releases/download/v0.6.0/folio-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "ab7ccc21d2a7c32b36f22b0e36611fd81b7a4c704baa97c94a7be60ae7cf8376"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/folio-mcp/releases/download/v0.6.0/folio-mcp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03f9617fcb33073c9f009d26186a3ca61ca3207ae45c309d615e17368fab0b15"
    end
    on_intel do
      url "https://github.com/bradwestness/folio-mcp/releases/download/v0.6.0/folio-mcp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d1d5ab6ce23a3f4160268cc945bce552214b478115034f1d21535b2b048751f"
    end
  end

  def install
    bin.install "folio-mcp"
  end

  test do
    assert_match "folio-mcp #{version}", shell_output("#{bin}/folio-mcp --version")
  end
end
