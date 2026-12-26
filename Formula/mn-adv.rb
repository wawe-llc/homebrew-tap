class MnAdv < Formula
  desc "Mongolian Wind Ch.1-2 Demo powered by the Rust/Bevy mn-adv ADV engine"
  homepage "https://github.com/wawe-llc/mn-adv"
  version "0.2.0"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/wawe-llc/mn-adv/releases/download/v#{version}/mn-adv-v#{version}-macos-aarch64.tar.gz"
      sha256 "3f168a4db6d6853e53771025faf1b0802b3e95fe8e70a1b401398d89efe37d30"
    end
    on_intel do
      url "https://github.com/wawe-llc/mn-adv/releases/download/v#{version}/mn-adv-v#{version}-macos-x86_64.tar.gz"
      sha256 "3d389125bbb9c6052e26c484a84b484fc43bd8aad0700c9c54e098b47feca3a0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wawe-llc/mn-adv/releases/download/v#{version}/mn-adv-v#{version}-linux-x86_64.tar.gz"
      sha256 "c092f9ccf03e89dfb474e4f769d74b354a24371c1e404b9a0777677d636d8d36"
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