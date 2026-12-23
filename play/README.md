# Local playtest

```bash
cd "artifacts/robots-vs-zombies-miniclip/play"
python3 -m http.server 8000
```

Open <http://localhost:8000>. To jump straight to Level 9 without clearing 1-8, open <http://localhost:8000/?unlock=9>.

Rebuild `rvz.swf` after editing anything in `../mod/scripts/`:

```bash
cd "artifacts/robots-vs-zombies-miniclip"
./build.sh
```

`level9/` holds the winter art the game loads at runtime; the SWF must be served from this folder for those images to load.
