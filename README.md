# Personal Website

Plain HTML + CSS, no build step. Hosted with GitHub Pages.

## Layout

```
personal-website/
├── index.html              # the whole page: About, News, Publications, Experience, Education
├── style.css               # colors and fonts at the top (:root)
├── update-cv.sh            # pulls the resume from Overleaf, builds it, copies the PDF to assets/files/cv.pdf
├── resume/                 # Overleaf resume project (its own git repo, not part of this one)
└── assets/
    ├── img/profile.jpg     # your photo (portrait, 4:5 works best)
    ├── img/*.png           # paper thumbnails
    └── files/cv.pdf        # the built CV that the site links to
```

## Update the CV

Edit the resume on Overleaf (or in `resume/` and push it), then run:

```bash
./update-cv.sh
```

and commit the new `assets/files/cv.pdf`. GitHub Pages can't see inside `resume/`,
which is why the built PDF is copied into `assets/files/`.

## Preview locally

Open `index.html` in a browser, or run:

```bash
python3 -m http.server 8931
```
Then open http://localhost:8931

## Publish on GitHub Pages

1. Create a GitHub repo named `<your-username>.github.io` (empty, no README).
2. `git remote add origin git@github.com:<your-username>/<your-username>.github.io.git`
3. `git push -u origin main`
4. Site goes live at `https://<your-username>.github.io` within a minute or two.
