class MnAdv < Formula
  desc "Mongolian Wind Ch.1-2 Demo powered by the Rust/Bevy mn-adv ADV engine"
  homepage "https://github.com/wawe-llc/mn-adv"
  version "0.1.0"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wawe-llc/mn-adv/releases/download/v#{version}/mn-adv-v#{version}-macos-aarch64.tar.gz"
      sha256 "cf97a8ab63f5af38b67f9aef6566b8a33ba906ff345ca7cf09f908caed0666b2"
    end
    on_intel do
      url "https://github.com/wawe-llc/mn-adv/releases/download/v#{version}/mn-adv-v#{version}-macos-x86_64.tar.gz"
      sha256 "8b9569956dba58e2727d2112c803709ccbe8834cc3708c55867788611710caca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wawe-llc/mn-adv/releases/download/v#{version}/mn-adv-v#{version}-linux-x86_64.tar.gz"
      sha256 "0355116d5fb033ac51d34052d776d77a17855f48fb8674c5c6454d00a34bac20"
    end
  end

  def install
    libexec.install Dir["*"]
    (bin/"mn-adv").write_exec_script libexec/"mn-adv"
  end

  test do
    assert_match "mn-adv #{version}", shell_output("#{bin}/mn-adv --version")
  end
end