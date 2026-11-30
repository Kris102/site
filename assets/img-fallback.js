/* If a local image is missing, fall back to the original hosted copy.
   Run download-images.command once and this is never needed. */
(function () {
  var REMOTE = {
  "assets/img/boot-cat.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1752665861/dfe97e9ab1df9b450ae92d750ac53dc7-removebg-preview_1_zxcvzv.png",
  "assets/img/icons/portfolio.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713184775/gsi358jzbdg1xbxx8ixe.png",
  "assets/img/icons/instagram.png": "https://i.ibb.co/z7YDck2/580b57fcd9996e24bc43c521.png",
  "assets/img/icons/spotify.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1714729139/ufqpkeastb27pmzai58e.png",
  "assets/img/logo.png": "https://i.ibb.co/drs8JSR/vbcvbcvbcb-1.png",
  "assets/img/icons/pinterest.png": "https://upload.wikimedia.org/wikipedia/commons/0/08/Pinterest-logo.png",
  "assets/img/icons/discord.png": "https://www.freepnglogos.com/uploads/discord-logo-png/discord-logo-logodownload-download-logotipos-1.png",
  "assets/img/icons/youtube.png": "https://i.ibb.co/3R6NTpr/hd-youtube-logo-png-transparent-background-20.png",
  "assets/img/icons/nihongo-notes.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713191833/wwxrrsszsq4ndzud0j15.png",
  "assets/img/icons/soundcloud.png": "https://i.ibb.co/PhtHmPW/58af04446c252499281ae91f.png",
  "assets/img/icons/anime-list.jpg": "https://64.media.tumblr.com/970e765eb0187dc862ceb720d80aa5f6/0e6f1532c0e057a2-c9/s1280x1920/5c4e6e8e6750b07034713611f15ab737a3b6fd52.jpg",
  "assets/img/icons/yoda.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1752140280/Untitled_design_7_jaijat.png",
  "assets/img/bg-main.png": "https://i.ibb.co/hyPLLVN/gdfgdfgbkjkbjk.png",
  "assets/img/bg-space.jpg": "https://i.ibb.co/Z1m2YXJ/lh.jpg",
  "assets/img/portfolio/klb4ub33pm9pmcstmdsk.jpg": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713201415/klb4ub33pm9pmcstmdsk.jpg",
  "assets/img/portfolio/yroaxx8pzgmrryuxbfef.gif": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713191857/yroaxx8pzgmrryuxbfef.gif",
  "assets/img/portfolio/f4bq3qomtdehbyd2gcfu.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713199535/f4bq3qomtdehbyd2gcfu.png",
  "assets/img/portfolio/pen3crqjbr4lredczhm0.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200383/pen3crqjbr4lredczhm0.png",
  "assets/img/portfolio/lw0c2sl8pxml8krm0f8h.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200378/lw0c2sl8pxml8krm0f8h.png",
  "assets/img/portfolio/a6tcdekt0ecyriw5wqzr.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200386/a6tcdekt0ecyriw5wqzr.png",
  "assets/img/portfolio/r1kdwdjpsv4rieol1y48.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200385/r1kdwdjpsv4rieol1y48.png",
  "assets/img/portfolio/by4ovlhgnpnovminheal.jpg": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713200382/by4ovlhgnpnovminheal.jpg",
  "assets/img/portfolio/ovfbqzxdvpldqr4ot0zx.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713204092/ovfbqzxdvpldqr4ot0zx.png",
  "assets/img/portfolio/effp2itdnb5gpidwsjki.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713204084/effp2itdnb5gpidwsjki.png",
  "assets/img/portfolio/ctoluowe9astixly9qib.png": "https://res.cloudinary.com/dw1jjbbe3/image/upload/v1713207015/ctoluowe9astixly9qib.png",
  "assets/img/yoda-page.png": "https://i.ibb.co/F0csQ6Z/Yoda-Star-Wars-Transparent-Image.png"
};
  document.addEventListener('error', function (e) {
    var t = e.target;
    if (!t || t.tagName !== 'IMG' || t.dataset.fb) return;
    var r = REMOTE[t.getAttribute('src')];
    if (r) { t.dataset.fb = '1'; t.src = r; }
  }, true);
})();
