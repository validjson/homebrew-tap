class Valjson < Formula
  include Language::Python::Virtualenv

  desc "Field-level quality diagnostics for structured JSON output from LLMs"
  homepage "https://validjson.com"
  url "https://files.pythonhosted.org/packages/source/v/valjson/valjson-1.0.0.tar.gz"
  sha256 "a8752fbdad636d61a47efcee235185d05f7a44ffdc6a0445409c840e6c0cc4e9"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    # Verify CLI is available
    assert_match "Per-grammar-role loss", shell_output("#{bin}/valjson --help")
  end
end
