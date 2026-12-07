class Toe < Formula
  desc "Opinionated modal terminal editor for systems programming"
  homepage "https://github.com/kode4food/toe"
  url "https://github.com/kode4food/toe/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "343b318a23a9557570b1b08fe09492cc1c15a989e0cc46ea76be3fb0da34ba8c"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"toe"), "./cmd/toe"
  end

  test do
    assert_match "toe health: ok", shell_output("#{bin}/toe --health")
  end
end
