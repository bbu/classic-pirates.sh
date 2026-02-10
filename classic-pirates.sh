#!/bin/sh

case "$1" in
    all ) sets="W|-|[0-9]";;
    want) sets="W";;
    dont) sets="-";;
    have) sets="[0-9]";;
    fav ) sets="W|[0-9]";;
    ""  ) sets="W|-|[0-9]";;

    *)
    echo 1>&2 "Specify which sets to show: all, want, dont, have, fav"
    exit 1
    ;;
esac

if [ ! -f Piratefile ]; then
    echo 1>&2 "The Piratefile does not exist"
    exit 1
fi

if [ ! -r Piratefile ]; then
    echo 1>&2 "The Piratefile is not readable"
    exit 1
fi

for year in 89 91 92 93 94 95 96 97 01 02; do
    if [[ $year = 01 || $year = 02 ]]; then
        century=20
    else
        century=19
    fi

    case $year in
        89) descr="First wave, French blue-coats";;
        91) descr="Additions to first wave";;
        92) descr="Second wave, British red-coats";;
        93) descr="The Schooner replaces the Barracuda";;
        94) descr="Islanders";;
        95) descr="More bases";;
        96) descr="Third wave, Spanish Armada";;
        97) descr="Additions to third wave";;
        01) descr="Re-releases";;
        02) descr="Final re-release";;
    esac

    printf "\033[4;97m${century}${year}\033[0m \e[3m${descr}\e[0m\n"

    awk -v YEAR=$year '$2 == YEAR && $3 ~ /^'"$sets"'$/' Piratefile | \
        sort -k1n | cut -d' ' -f1,3,4- | \
        awk '{ print "\033[0;" ($2 == "W" ? 96 : ($2 == "-" ? 90 : 92)) "m"$0"\033[0m"; }'

    echo ""
done
