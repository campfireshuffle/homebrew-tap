class Clowder < Formula
  desc "Pair your machines into a private group over tailcat"
  homepage "https://github.com/campfireshuffle/clowder"
  url "https://github.com/campfireshuffle/clowder/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "076735ad4c4f955e59b326c3a5aef95de205c8bde99997eec7edb7a46fce5e19"
  license "BSD-3-Clause"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match "clowder #{version}", shell_output("#{bin}/clowder version")
  end
end
