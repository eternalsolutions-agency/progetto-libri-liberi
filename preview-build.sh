set -eu
mkdir -p preview-public/assets
cp index.html podcast.html preview.css preview.js robots.txt progetto.html mappa.html galleria.html news.html chi-siamo.html aderisci.html partner.html shop.html contatti.html privacy.html cookie-policy.html informativa.html preview-public/
cp -r assets/img preview-public/assets/
cp assets/style.css assets/icons.css preview-public/assets/

cp templates.html templates.css template-immersive.html template-premium.html template-digital.html template-story.html preview-public/

cp experience.html preview-public/
# Reassemble versioned video with the approved soundtrack; no temporary media URL.
cat .preview-film/part-* > preview-public/experience.mp4
printf '%s  %s\n' '58df680557bfa51faf3503f1aba9c757797b7102d80e3a4d97ce693d8e29a2fb' 'preview-public/experience.mp4' | sha256sum -c -
