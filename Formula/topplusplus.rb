class Topplusplus < Formula
  desc "Multiplatform system information and monitoring tool in C++23"
  homepage "https://github.com/arminms/topplusplus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.17.0/top++-macos-universal.tar.gz"
      sha256 "56a21a818894513a4a479a4bdac8549ca185d42b2582e07aa66aa7d3607dac5c"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.17.0/top++-macos-universal.tar.gz"
      sha256 "56a21a818894513a4a479a4bdac8549ca185d42b2582e07aa66aa7d3607dac5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.17.0/top++-linux-aarch64.tar.gz"
      sha256 "ca18882ba57d6dd4e865511102ad5b2a5e50cd67e605c5716015ef4b53ced88e"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.17.0/top++-linux-x86_64.tar.gz"
      sha256 "73a404e5c03c576c357bb2dacf476f9b3731b3e8b62b058c32ed3919933a2dd2"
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
