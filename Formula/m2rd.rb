class M2rd < Formula
  desc "Render Mermaid diagrams in the terminal and export SVG"
  homepage "https://github.com/yowainwright/m2rd"
  url "https://github.com/yowainwright/m2rd/releases/download/v0.1.0/yowainwright-m2rd-0.1.0.tgz"
  sha256 "fadf33d93d561642dfab90aa096628c26da5a959592c5790934d266960b59c27"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/"example.mmd").write "flowchart LR\n  A[Start] --> B[Finish]\n"
    system bin/"m2rd", testpath/"example.mmd", "--output", testpath/"diagram.svg"
    svg = (testpath/"diagram.svg").read
    assert_match "<svg", svg
    assert_match "Start", svg
    assert_match "Finish", svg
  end
end
