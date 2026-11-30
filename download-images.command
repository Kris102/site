#!/bin/bash
# Downloads every image the site uses into assets/img/ (run once; safe to re-run).
# Double-click this file, or:  bash download-images.command
cd "$(dirname "$0")" || exit 1
mkdir -p assets/img/icons assets/img/portfolio
fail=0
dl() { [ -s "assets/img/$1" ] && return; curl -fsSL --retry 2 -A "Mozilla/5.0" -o "assets/img/$1" "$2" && echo "ok  $1" || { echo "FAILED  $1"; rm -f "assets/img/$1"; fail=1; }; }
dl "boot-cat.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1752665861/dfe97e9ab1df9b450ae92d750ac53dc7-removebg-preview_1_zxcvzv.png"
dl "icons/portfolio.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713184775/gsi358jzbdg1xbxx8ixe.png"
dl "icons/instagram.png" "https://i.ibb.co/z7YDck2/580b57fcd9996e24bc43c521.png"
dl "icons/spotify.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1714729139/ufqpkeastb27pmzai58e.png"
dl "logo.png" "https://i.ibb.co/drs8JSR/vbcvbcvbcb-1.png"
dl "icons/pinterest.png" "https://upload.wikimedia.org/wikipedia/commons/0/08/Pinterest-logo.png"
dl "icons/discord.png" "https://www.freepnglogos.com/uploads/discord-logo-png/discord-logo-logodownload-download-logotipos-1.png"
dl "icons/youtube.png" "https://i.ibb.co/3R6NTpr/hd-youtube-logo-png-transparent-background-20.png"
dl "icons/nihongo-notes.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713191833/wwxrrsszsq4ndzud0j15.png"
dl "icons/soundcloud.png" "https://i.ibb.co/PhtHmPW/58af04446c252499281ae91f.png"
dl "icons/anime-list.jpg" "https://64.media.tumblr.com/970e765eb0187dc862ceb720d80aa5f6/0e6f1532c0e057a2-c9/s1280x1920/5c4e6e8e6750b07034713611f15ab737a3b6fd52.jpg"
dl "icons/yoda.png" "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1752140280/Untitled_design_7_jaijat.png"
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
