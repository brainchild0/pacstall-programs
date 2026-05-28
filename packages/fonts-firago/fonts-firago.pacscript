pkgname="fonts-firago"

arch=("all")

pkgver="1.0"

source=("https://carrois.com/downloads/FiraGO/Download_Folder_FiraGO_1001.zip")

pkgdesc="The Fira Project: A global free font family"

license="OFL-1.1"

maintainer=("brainchild@mailbox.org")

depends=(
    fontconfig
)

_ttf_dir="/usr/share/fonts/truetype/firago"

package() {

    cd Download*/Fonts

    mkdir --parents --mode 755 -- "${pkgdir}/${_ttf_dir}"

    local f

    find -name '*.otf' -print0 | while read -r -d '' f; do
         install --owner 0 --group 0 --mode 644 -- "${f}" "${pkgdir}/${_ttf_dir}"
    done

}

function post_install() {

    fc-cache "${_ttf_dir}"

}

function post_remove() {

    fc-cache

}
