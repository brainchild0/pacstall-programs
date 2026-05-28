pkgname="fonts-firasans"

arch=("all")

pkgver="4.301"

source=("https://carrois.com/downloads/Fira/Download_Folder_FiraSans_4301.zip")

pkgdesc="The Fira Project: A global free font family"

license="OFL-1.1"

maintainer=("brainchild@mailbox.org")

depends=(
    fontconfig
)

_ttf_dir="/usr/share/fonts/truetype/firasans"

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
