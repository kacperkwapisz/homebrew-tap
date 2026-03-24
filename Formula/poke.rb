# typed: false
# frozen_string_literal: true

# Homebrew formula for poke-go — the Go CLI for poke.com
# Install via:
#   brew tap kacperkwapisz/tap
#   brew install kacperkwapisz/tap/poke
#
# NOTE: Update the sha256 checksums after publishing a GitHub Release
# with pre-built binaries, or let brew handle source builds via `go build`.

class Poke < Formula
  desc "Connect local servers to Poke — login, logout, and tunnel commands"
  homepage "https://github.com/kacperkwapisz/poke-go"
  url "https://github.com/kacperkwapisz/poke-go/archive/refs/tags/v0.1.0.tar.gz"
  # Update this sha256 once v0.1.0 is tagged and the tarball exists:
  #   curl -L https://github.com/kacperkwapisz/poke-go/archive/refs/tags/v0.1.0.tar.gz | sha256sum
  sha256 "PLACEHOLDER_UPDATE_AFTER_TAGGING"
  license "MIT"
  head "https://github.com/kacperkwapisz/poke-go.git", branch: "main"

  bottle do
    # Bottles will be populated when a CI release workflow is added.
    # For now users build from source (fast — Go stdlib only, no deps).
  end

  # Only dependency is Go itself — no external Go modules.
  depends_on "go" => :build

  def install
    system "go", "build",
           "-ldflags", "-s -w -X main.version=#{version}",
           "-o", bin/"poke",
           "./cmd/poke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/poke version")
  end
end
