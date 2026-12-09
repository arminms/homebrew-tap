class Topplusplus < Formula
  desc "Multiplatform system information and monitoring tool in C++23"
  homepage "https://github.com/arminms/topplusplus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.15.0/top++-macos-universal.tar.gz"
      sha256 "921fd24174127ee1b5972b84ae93f4ff436b4f48474d2029e80e1f20df6180fb"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.15.0/top++-macos-universal.tar.gz"
      sha256 "921fd24174127ee1b5972b84ae93f4ff436b4f48474d2029e80e1f20df6180fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.15.0/top++-linux-x86_64.tar.gz"
      sha256 "c7bca6cbcd1cffa4120cf4ed9cfb290f20b440311b8b893af84d3dda72f3f2b4"
      disable! date: "2026-12-09", because: "does not provide ARM Linux binaries"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.15.0/top++-linux-x86_64.tar.gz"
      sha256 "c7bca6cbcd1cffa4120cf4ed9cfb290f20b440311b8b893af84d3dda72f3f2b4"
    end
  end

  def install
    bin.install "top++"
  end

  test do
    assert_path_exists bin/"top++"
    assert_predicate bin/"top++", :executable?
  end
end
