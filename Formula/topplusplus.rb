class Topplusplus < Formula
  desc "Multiplatform system information and monitoring tool in C++23"
  homepage "https://github.com/arminms/topplusplus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.18.0/top++-macos-universal.tar.gz"
      sha256 "2a8996a1a3447702262aa6c99ae4cae904f36ba38891351128aa17e046834068"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.18.0/top++-macos-universal.tar.gz"
      sha256 "2a8996a1a3447702262aa6c99ae4cae904f36ba38891351128aa17e046834068"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.18.0/top++-linux-aarch64.tar.gz"
      sha256 "8326fd50001998bddbc2441ddee659ea2286d2eaf1644d6c655d38c6dfe1be92"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.18.0/top++-linux-x86_64.tar.gz"
      sha256 "22308af5ab605c66b584885a4ba5b0cf586851c223a227df3f202434f99c44b8"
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
