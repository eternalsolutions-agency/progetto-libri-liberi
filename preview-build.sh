set -eu
mkdir -p preview-public/assets
cp index.html podcast.html preview.css preview.js robots.txt progetto.html mappa.html galleria.html news.html chi-siamo.html aderisci.html partner.html shop.html contatti.html privacy.html cookie-policy.html informativa.html preview-public/
cp -r assets/img preview-public/assets/
cp assets/style.css assets/icons.css preview-public/assets/

cp templates.html templates.css template-immersive.html template-premium.html template-digital.html template-story.html preview-public/

cp experience.html preview-public/
if [ -f experience.mp4 ]; then cp experience.mp4 preview-public/; fi

# Fetch approved film into static deployment; do not rely on an expiring media URL at runtime.
curl --fail --location --retry 2 --silent --show-error 'https://d2jqrm6oza8nb6.cloudfront.net/datasets/1fae7a96-3c1c-4591-88be-4e59aa1cf712.mp4?_jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJrZXlIYXNoIjoiOWFjYjAwYzQ1NjA5ZTVmZiIsImJ1Y2tldCI6InJ1bndheS1kYXRhc2V0cyIsInN0YWdlIjoicHJvZCIsImV4cCI6MTc5ODU3Mjg2OH0.bYt_frq7VrQkOj-zraRLOO_RlskU2Kl0V-v1n8QV618' -o preview-public/experience.mp4
