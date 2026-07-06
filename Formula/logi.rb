class Logi < Formula
  desc "CLI for logi — Dcode app-based Identity Provider"
  homepage "https://github.com/dcode-co"
  url "https://rubygems.org/downloads/logi-cli-0.2.0.gem"
  version "0.2.0"
  sha256 "3ad8ab464804a869f7b374b09aef555b3f85dffaa8fc5986941da3418e55c2ee"
  license "MIT"

  depends_on "ruby"

  def install
    # Install the gem and ALL its runtime dependencies into the formula's
    # private libexec so we don't pollute the user's system or Homebrew's
    # default gem path. env_script_all_files at the end wraps each exe with
    # a shim that exports GEM_HOME / GEM_PATH pointing here, so `logi` finds
    # its deps regardless of the user's rbenv / asdf / system-ruby setup.
    #
    # NOTE: we install BY NAME from RubyGems instead of `cached_download` so
    # `gem install` resolves and fetches transitive deps (thor, tty-prompt,
    # tty-table, pastel, jwt, webrick). Installing the local .gem alone
    # silently skips deps and produces a broken executable
    # (`Gem::MissingSpecError`).
    ENV["GEM_HOME"] = libexec
    ENV["GEM_PATH"] = libexec

    system "gem", "install", "logi-cli",
           "--version", version.to_s,
           "--no-document",
           "--install-dir", libexec,
           "--bindir", libexec/"bin"

    bin.install Dir[libexec/"bin/*"]
    bin.env_script_all_files libexec/"bin",
                              GEM_HOME: ENV["GEM_HOME"],
                              GEM_PATH: ENV["GEM_PATH"]
  end

  test do
    assert_match "logi-cli #{version}", shell_output("#{bin}/logi --version")
  end
end
