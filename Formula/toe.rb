class Toe < Formula
  desc "Opinionated modal terminal editor for systems programming"
  homepage "https://github.com/kode4food/toe"
  url "https://github.com/kode4food/toe/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "1d3d37e75e28a1df88ef985acf7fb8015b8f710bd07ea38d5c78c4ed604c0716"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"toe"), "./cmd/toe"
  end

  test do
    assert_match "toe health: ok", shell_output("#{bin}/toe --health")
  end
end
