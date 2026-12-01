#!/bin/bash
# Downloads every image the site uses into assets/img/ (run once; safe to re-run).
# Double-click this file, or:  bash download-images.command
cd "$(dirname "$0")" || exit 1
mkdir -p assets/img/icons assets/img/portfolio
fail=0
dl() { [ -s "assets/img/$1" ] && return; curl -fsSL --retry 2 -A "Mozilla/5.0" -o "assets/img/$1" "$2" && echo "ok  $1" || { echo "FAILED  $1"; rm -f "assets/img/$1"; fail=1; }; }
dl "boot-cat.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1752665861/dfe97e9ab1df9b450ae92d750ac53dc7-removebg-preview_1_zxcvzv.png"
dl "logo.png" "https://i.ibb.co/drs8JSR/vbcvbcvbcb-1.png"
dl "bg-main.png" "https://i.ibb.co/hyPLLVN/gdfgdfgbkjkbjk.png"
dl "bg-space.jpg" "https://i.ibb.co/Z1m2YXJ/lh.jpg"
dl "portfolio/klb4ub33pm9pmcstmdsk.jpg" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713201415/klb4ub33pm9pmcstmdsk.jpg"
dl "portfolio/yroaxx8pzgmrryuxbfef.gif" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713191857/yroaxx8pzgmrryuxbfef.gif"
dl "portfolio/f4bq3qomtdehbyd2gcfu.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713199535/f4bq3qomtdehbyd2gcfu.png"
dl "portfolio/pen3crqjbr4lredczhm0.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200383/pen3crqjbr4lredczhm0.png"
dl "portfolio/lw0c2sl8pxml8krm0f8h.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200378/lw0c2sl8pxml8krm0f8h.png"
dl "portfolio/a6tcdekt0ecyriw5wqzr.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200386/a6tcdekt0ecyriw5wqzr.png"
dl "portfolio/r1kdwdjpsv4rieol1y48.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200385/r1kdwdjpsv4rieol1y48.png"
dl "portfolio/by4ovlhgnpnovminheal.jpg" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200382/by4ovlhgnpnovminheal.jpg"
dl "portfolio/ovfbqzxdvpldqr4ot0zx.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713204092/ovfbqzxdvpldqr4ot0zx.png"
dl "portfolio/effp2itdnb5gpidwsjki.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713204084/effp2itdnb5gpidwsjki.png"
dl "portfolio/ctoluowe9astixly9qib.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713207015/ctoluowe9astixly9qib.png"
dl "yoda-page.png" "https://i.ibb.co/F0csQ6Z/Yoda-Star-Wars-Transparent-Image.png"
[ $fail = 0 ] && echo "All done." || echo "Some files failed - the site still falls back to the hosted copies."
