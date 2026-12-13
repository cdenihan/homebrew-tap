class VmwareToUtm < Formula
  desc "Import VMware Linux virtual machines into UTM on Apple Silicon"
  homepage "https://github.com/GreatMillsHighSchool/CyberPatriot-VMware-To-UTM"
  url "https://github.com/GreatMillsHighSchool/CyberPatriot-VMware-To-UTM/archive/refs/tags/v4.0.1.tar.gz"
  sha256 "a8cff78bf6f83db4d30aa3bc58a93a6447ab9d49f75c34332c68862ab441bb5e"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "qemu"

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/vmware-to-utm"
  end

  def caveats
    <<~EOS
      Full imports require UTM 5.0.9 or newer. Run vmware-to-utm doctor to check access.
      Use --convert-only to convert disks without UTM.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/vmware-to-utm --version").strip
    (testpath/"source").mkpath
    (testpath/"source/test.vmx").write <<~VMX
      guestOS = "ubuntu-64"
      memsize = "4096"
      numvcpus = "2"
      scsi0:0.fileName = "disk.vmdk"
    VMX
    system formula_opt_bin("qemu")/"qemu-img", "create", "-f", "vmdk", "source/disk.vmdk", "8M"
    report = JSON.parse(shell_output("#{bin}/vmware-to-utm migrate source --convert-only --json"))
    assert_equal "converted-and-verified", report["phase"]
    assert_equal 8192, report.dig("plan", "memory")
    assert_equal 4, report.dig("plan", "cores")
    assert_equal "virtio-vga-gl", report.dig("plan", "display")
  end
end
