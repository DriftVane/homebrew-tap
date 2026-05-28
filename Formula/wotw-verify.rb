class WotwVerify < Formula
  desc "Customer-verifiable trust primitive for wotw Compliance Packs"
  homepage "https://github.com/3030-Labs/wotw-verify"
  license "Apache-2.0"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/3030-Labs/wotw-verify/releases/download/v#{version}/wotw-verify_#{version}_darwin_arm64.tar.gz"
      sha256 "39616288c1fd64387a82039e6d4085cf902d6a1f612536711a9835207f2368db"
    end
    on_intel do
      url "https://github.com/3030-Labs/wotw-verify/releases/download/v#{version}/wotw-verify_#{version}_darwin_x86_64.tar.gz"
      sha256 "b1a39d550449bc5c427757d021fe68e70724c61d3581b338e6c5b0e6491aeae7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/3030-Labs/wotw-verify/releases/download/v#{version}/wotw-verify_#{version}_linux_arm64.tar.gz"
      sha256 "d35e454bd23dc03f351020efd92bcf67465907e16d0f6b9f9577a99223444ece"
    end
    on_intel do
      url "https://github.com/3030-Labs/wotw-verify/releases/download/v#{version}/wotw-verify_#{version}_linux_x86_64.tar.gz"
      sha256 "53176e81b1fb0900eef0d0644bad6c31ea081f973625003087981fec45a9c576"
    end
  end

  def install
    bin.install "wotw-verify"
    doc.install "README.md", "LICENSE" if File.exist?("README.md")
    (doc/"docs").install Dir["docs/*"] if File.directory?("docs")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wotw-verify --version")
    # Embedded self-test exercises the 5 fixture scenarios.
    system bin/"wotw-verify", "--self-test"
  end
end
