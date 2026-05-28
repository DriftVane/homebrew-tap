class WotwVerify < Formula
  desc "Customer-verifiable trust primitive for wotw Compliance Packs"
  homepage "https://github.com/3030-Labs/wotw-verify"
  license "Apache-2.0"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/3030-Labs/wotw-verify/releases/download/v#{version}/wotw-verify_#{version}_darwin_arm64.tar.gz"
      sha256 "f47b506cd77ecd3f81f16884b2519f6136f16a35b03ab3453810fb5540ca2b2a"
    end
    on_intel do
      url "https://github.com/3030-Labs/wotw-verify/releases/download/v#{version}/wotw-verify_#{version}_darwin_x86_64.tar.gz"
      sha256 "6c81c10072e6452f1642246cb1d11eddf9a274b02fa5f062f0aa789afe30ca80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/3030-Labs/wotw-verify/releases/download/v#{version}/wotw-verify_#{version}_linux_arm64.tar.gz"
      sha256 "11e6c05ba3120c459c0a73cf742fecff575685871b7d6d105b89c754016ea65b"
    end
    on_intel do
      url "https://github.com/3030-Labs/wotw-verify/releases/download/v#{version}/wotw-verify_#{version}_linux_x86_64.tar.gz"
      sha256 "1d6b45a25032bc543a07f53cf7bb8fea0d7d183cd7fb1322cd36ac3f56a61361"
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
