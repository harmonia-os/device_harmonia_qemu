pkgname=device-qemu
pkgver=0.1
pkgrel=0
pkgdesc="Harmonia OS device tree for QEMU virtual machines"
url="https://github.com/harmonia-os/device_harmonia_qemu"
arch="x86_64"
license="Apache-2.0"
depends="harmonia-base"
options="!check !strip"

_kernel=1d4643962de178ec599d55e8f6e84a058ee5e857
_modules="virtio_pci_modern_dev.ko virtio_pci_legacy_dev.ko virtio_pci.ko virtio_blk.ko virtio_console.ko"
source="
	gki-x86_64-$_kernel.tar::git+https://android.googlesource.com/kernel/prebuilts/6.6/x86-64#commit=$_kernel&path=kernel-6.6,virtio_pci_modern_dev.ko,virtio_pci_legacy_dev.ko,virtio_pci.ko,virtio_blk.ko,virtio_console.ko
	"
builddir="$srcdir"

package() {
	local k="$srcdir/gki-x86_64-$_kernel"
	install -Dm644 "$k/kernel-6.6" "$pkgdir/boot/kernel"
	install -Dm644 "$startdir/boot/cmdline" "$pkgdir/boot/cmdline"
	for m in $_modules; do
		install -Dm644 "$k/$m" "$pkgdir/vendor/lib/modules/$m"
	done
	install -m644 "$startdir/modules/modules.load" "$startdir/modules/modules.dep" "$pkgdir/vendor/lib/modules/"
	install -Dm644 "$startdir/rootdir/etc/fstab.qemu" "$pkgdir/vendor/etc/fstab.qemu"
	install -Dm644 "$startdir/rootdir/etc/init.qemu.rc" "$pkgdir/vendor/etc/init/hw/init.qemu.rc"
	install -Dm644 "$startdir/rootdir/etc/ueventd.qemu.rc" "$pkgdir/vendor/etc/ueventd.rc"
	install -Dm644 "$startdir/props/vendor.prop" "$pkgdir/vendor/build.prop"
	install -Dm755 "$startdir/tests/qemu-smoketest" "$pkgdir/vendor/bin/qemu-smoketest"
}

sha512sums="
b200dc2b6549bc6b1464e8d0c4b97eebbc86424e5d82a89166b4f0943d18f3c5bb94739f2025386fc4c82b0e4bc3a0876da8dfa05cb5c7b48cc4d860ba696b1b  gki-x86_64-1d4643962de178ec599d55e8f6e84a058ee5e857.tar
"
