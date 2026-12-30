class EsCheck < Formula
  desc "Check JavaScript files against a requested ECMAScript version"
  homepage "https://github.com/yowainwright/es-check"
  url "https://registry.npmjs.org/es-check/-/es-check-9.10.0.tgz"
  sha256 "57810a49cd1b55c903b4bd916e6b284b347132038886c2d004c8132b9124da5f"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args, "--ignore-scripts"
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    system bin/"es-check", "--version"
    system bin/"es-check", "--help"
  end
end
