class Clowder < Formula
  desc "Pair your machines into a private group over tailcat"
  homepage "https://github.com/campfireshuffle/clowder"
  url "https://github.com/campfireshuffle/clowder/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "c869a7b7a235dca94e3105f8da1ac6c283750282c3143bded440dc101e7d0aab"
  license "BSD-3-Clause"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match "clowder #{version}", shell_output("#{bin}/clowder version")
  end
end
