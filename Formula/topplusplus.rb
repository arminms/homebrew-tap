class Topplusplus < Formula
  desc "Multiplatform system information and monitoring tool in C++23"
  homepage "https://github.com/arminms/topplusplus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.16.0/top++-macos-universal.tar.gz"
      sha256 "cccdf3e973224a93fe55eab9fcaa8999d953e7eea6e3537788629fdbc5cdf368"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.16.0/top++-macos-universal.tar.gz"
      sha256 "cccdf3e973224a93fe55eab9fcaa8999d953e7eea6e3537788629fdbc5cdf368"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.16.0/top++-linux-x86_64.tar.gz"
      sha256 "b5997a055098048574316b3f4dadccc451345c2c9b5087b600f8f018e2e07e26"
      disable! date: "2026-12-09", because: "does not provide ARM Linux binaries"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.16.0/top++-linux-x86_64.tar.gz"
      sha256 "b5997a055098048574316b3f4dadccc451345c2c9b5087b600f8f018e2e07e26"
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
