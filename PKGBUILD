# Maintainer: LvBaos <https://github.com/LvBaos>
pkgname=cachy-bootloader-switch
pkgver=1.1.0
pkgrel=1
pkgdesc='Switch the UEFI bootloader (GRUB, systemd-boot, Limine, rEFInd) on CachyOS'
arch=('any')
url='https://github.com/LvBaos/cachy-bootloader-switch'
license=('GPL-3.0-or-later')
depends=('bash' 'coreutils' 'util-linux' 'efibootmgr' 'pacman' 'polkit'
         'gawk' 'sed' 'grep' 'tar')
optdepends=('kdialog: graphical interface on KDE Plasma'
            'zenity: graphical interface on GNOME/GTK'
            'libnotify: desktop notification while switching')
source=('cachy-bootloader-switch'
        'cachy-bootloader-switch-gui'
        'cachy-bootloader-switch.desktop'
        'org.cachyos.bootloader-switch.policy'
        '99-cachy-bootloader-switch.hook')
sha256sums=(
            'fd8d42605e3034c9f82cdf49cf5240bdcc74709ff006d1c6b922e35ae02c19da'
            'f3d2de5e5666000d091bf7a0398e8bb46fb3c1bf548bcfa62672209a4bb063c8'
            '84b25baa9161ea3e159700a87a675e0afcb3bb34155a684cbf5c9dcd7f07817b'
            '68a91b458470f03740d3b706ca803a767c94d366924ecfda23e7c6f7e81e1f76'
            '8302d057b243311bc4401935dd987710bcce11d186f2631e25229a23d4e37467'
)

package() {
  install -Dm755 cachy-bootloader-switch     "$pkgdir/usr/bin/cachy-bootloader-switch"
  install -Dm755 cachy-bootloader-switch-gui "$pkgdir/usr/bin/cachy-bootloader-switch-gui"
  install -Dm644 cachy-bootloader-switch.desktop \
    "$pkgdir/usr/share/applications/cachy-bootloader-switch.desktop"
  install -Dm644 org.cachyos.bootloader-switch.policy \
    "$pkgdir/usr/share/polkit-1/actions/org.cachyos.bootloader-switch.policy"
  install -Dm644 99-cachy-bootloader-switch.hook \
    "$pkgdir/usr/share/libalpm/hooks/99-cachy-bootloader-switch.hook"
}
