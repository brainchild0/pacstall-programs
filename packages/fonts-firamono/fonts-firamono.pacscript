pkgname="fonts-firamono"

arch=("all")

pkgver="3.206"

source=("https://carrois.com/downloads/Fira/Fira_Mono_3_2.zip")

pkgdesc="The Fira Project: A global free font family"

license="OFL-1.1"

maintainer=("brainchild@mailbox.org")

depends=(
    fontconfig
)

_ttf_dir="/usr/share/fonts/truetype/firamono"

function package() {

    cd Fira_Mono*/Fonts

    mkdir --parents --mode 755 -- "${pkgdir}/${_ttf_dir}"

    local f

    find -name '*.otf' -print0 | while read -r -d '' f; do
         install --owner 0 --group 0 --mode 644 -- "${f}" "${pkgdir}/${_ttf_dir}"
    done

}p

function post_install() {

    fc-cache "${_ttf_dir}"

}

function post_remove() {

    fc-cache

}
