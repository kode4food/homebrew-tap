class Toe < Formula
  desc "Opinionated modal terminal editor for systems programming"
  homepage "https://github.com/kode4food/toe"
  url "https://github.com/kode4food/toe/archive/refs/tags/v0.4.27.tar.gz"
  sha256 "8b5dc906237f85289564758174249655390609c939abb14bcb366b9f240bd047"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"toe"), "./cmd/toe"
  end

  test do
    assert_match "toe health: ok", shell_output("#{bin}/toe --health")
  end
end
