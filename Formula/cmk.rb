class Cmk < Formula
  desc "🧹 A free, open-source macOS terminal app that safely locks your keyboard so you can wipe it clean"
  homepage "https://github.com/heisenberg-611/cmk"
  url "https://github.com/heisenberg-611/cmk/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "1965581ff5e069f0239bb00e7b2ae0da36b2aa7b3cc9858aea936ef0594b532c"
  license "MIT"

  depends_on "swift" => :build

  def install
    system "swift", "build", "-c", "release"
    bin.install ".build/release/cmk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmk --version 2>&1", 1)
  end
end
