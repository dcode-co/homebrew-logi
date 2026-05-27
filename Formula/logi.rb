class Logi < Formula
  desc "CLI for logi — Dcode app-based Identity Provider"
  homepage "https://github.com/dcode-co"
  url "https://rubygems.org/downloads/logi-cli-0.1.0.gem"
  sha256 "3f359c8537d06e27053de9ce4a7c824e7e59d3ce36c51618af37bfc8dc21b9c1"
  license "MIT"
  version "0.1.0"

  depends_on "ruby"

  def install
    # Install the gem and all dependencies into the formula's private libexec
    # so we don't pollute the user's system or Homebrew's Ruby gem path.
    # env_script_all_files at the end wraps each executable with a shim that
    # exports GEM_HOME / GEM_PATH pointing here, so `logi` finds its deps
    # regardless of the user's RBENV / ASDF / system-ruby setup.
    ENV["GEM_HOME"] = libexec
    ENV["GEM_PATH"] = libexec

    system "gem", "install", cached_download,
           "--no-document",
           "--install-dir", libexec,
           "--bindir", libexec/"bin",
           "--ignore-dependencies", "false"

    # Move executables into Homebrew's bin/ via shims (env_script_all_files
    # rewrites them to source GEM_HOME/GEM_PATH first).
    bin.install Dir[libexec/"bin/*"]
    bin.env_script_all_files libexec/"bin",
                              GEM_HOME: ENV["GEM_HOME"],
                              GEM_PATH: ENV["GEM_PATH"]
  end

  test do
    assert_match "logi-cli #{version}", shell_output("#{bin}/logi --version")
  end
end
