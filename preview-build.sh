set -eu
mkdir -p preview-public/assets
cp index.html podcast.html preview.css preview.js robots.txt progetto.html mappa.html galleria.html news.html chi-siamo.html aderisci.html partner.html shop.html contatti.html privacy.html cookie-policy.html informativa.html preview-public/
cp -r assets/img preview-public/assets/
cp assets/style.css assets/icons.css preview-public/assets/

cp templates.html templates.css template-immersive.html template-premium.html template-digital.html template-story.html preview-public/

cp experience.html preview-public/
if [ -f experience.mp4 ]; then cp experience.mp4 preview-public/; fi
