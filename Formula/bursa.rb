# typed: false
# frozen_string_literal: true

class Bursa < Formula
  desc "Cardano command-line wallet and key tooling built in Go"
  homepage "https://github.com/blinklabs-io/bursa"
  url "https://github.com/blinklabs-io/bursa/archive/refs/tags/v0.30.0.tar.gz"
  sha256 "a14968f97fc4da39dd8c0843319f8d7b788a5f26a85022afab2fb697aea4fc31"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    # Mirror upstream's Makefile build: CGO-free with the internal/version
    # package stamped. A release tarball carries no git metadata, so the
    # tag's commit is recorded here and must be updated alongside the url.
    ENV["CGO_ENABLED"] = "0"
    ldflags = %W[
      -s -w
      -X github.com/blinklabs-io/bursa/internal/version.Version=v#{version}
      -X github.com/blinklabs-io/bursa/internal/version.CommitHash=db1471e
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/bursa"
  end

  test do
    # The CLI has no version command; the root help lists the command tree.
    assert_match "Usage:", shell_output("#{bin}/bursa --help")
    assert_match "wallet", shell_output("#{bin}/bursa --help")

    # An unknown subcommand must fail.
    assert_match "unknown command", shell_output("#{bin}/bursa not-a-command 2>&1", 1)
  end
end
