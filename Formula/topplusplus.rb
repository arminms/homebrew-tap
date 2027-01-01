class Topplusplus < Formula
  desc "Multiplatform system information and monitoring tool in C++23"
  homepage "https://github.com/arminms/topplusplus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.19.0/top++-macos-universal.tar.gz"
      sha256 "bd1e2cf9306960e6bb07b0df5a47c80d1b088e36c10f0ad69b31fb8e363bc126"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.19.0/top++-macos-universal.tar.gz"
      sha256 "bd1e2cf9306960e6bb07b0df5a47c80d1b088e36c10f0ad69b31fb8e363bc126"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arminms/topplusplus/releases/download/0.19.0/top++-linux-aarch64.tar.gz"
      sha256 "34ff033954e94e560091202dd432285cf0698901957b968b4ad06c8d95cd03a5"
    end
    on_intel do
      url "https://github.com/arminms/topplusplus/releases/download/0.19.0/top++-linux-x86_64.tar.gz"
      sha256 "79e0ca7b285da4cacf297c644c46f25b2fe4cb87cac720759600e1fd1f1d0092"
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
