# SolsticeProfit — Link Hub → GitHub Pages

`WEBSITE/` folder hi poori website hai — koi build step nahi, seedha GitHub Pages par live ho jati hai.

## Site mein kya hai

| File / folder | Kya hai |
|---|---|
| `index.html` | Single-page link hub (CSS + JS inline, koi external CDN nahi) |
| `assets/` | `og-image.png` (1200×630 share card) · `avatar_256.png` / `avatar_512.png` · `apple-touch-icon.png` · `favicon-16.png` / `favicon-32.png` · `logo_mark.png` |
| `fonts/` | Space Grotesk · Barlow · Barlow Condensed (self-hosted, OFL licenses saath) |
| `favicon.ico` | Browser tab icon (16/32/48) |
| `site.webmanifest` | PWA / home-screen icon + theme color |
| `robots.txt` | Search engines ke liye allow-all |
| `.nojekyll` | GitHub Pages ko batata hai ki Jekyll processing nahi chahiye |
| `PUBLISH-GITHUB-PAGES.bat` | Double-click publish helper (git init + commit + push) |

## Links jo site par lage hain

| Order | Card | URL |
|---|---|---|
| 1 (featured) | YouTube — Main channel | `https://www.youtube.com/@solsticeprofit` |
| 2 | Instagram | `https://www.instagram.com/solsticeprofit` |
| 3 | TikTok | `https://www.tiktok.com/@solsticeprofit` |
| 4 | X (Twitter) | `https://x.com/solsticeprofit` |
| 5 | Telegram | `https://t.me/solsticeprofit` |
| 6 | Kick | `https://kick.com/solsticeprofit` |
| 7 | Discord | `https://discord.gg/cm94zgA8jZ` |
| Contact | Business enquiries (mailto + Copy button) | `solsticeprofit@gmail.com` |

Brand rules: koi day/time printed nahi · "Education only — not financial advice." visible · koi profit/signal claim nahi.

---

## Publish — Option A (recommended): alag repo `links`

Live URL: `https://USERNAME.github.io/links/`

1. [github.com](https://github.com) par login karein → **New repository**.
2. Repository name: `links` (ya `solsticeprofit-links`). Visibility: **Public**. **"Add a README file" ko tick NA karein** (repo khali hona chahiye). → **Create repository**.
3. `PUBLISH-GITHUB-PAGES.bat` par **double-click** karein → repo URL paste karein, misal:
   `https://github.com/USERNAME/links.git`
   → GitHub sign-in window aa sakti hai, sign in karein → push ho jayega.
4. GitHub repo → **Settings** → **Pages** → *Build and deployment*:
   - **Source:** `Deploy from a branch`
   - **Branch:** `main` · folder: `/ (root)` → **Save**
5. 1–2 minute ruk kar `https://USERNAME.github.io/links/` kholein. ✅

### Manual push (agar bat pasand na aaye)

```powershell
cd D:\SOLSTICEPROFIT\WEBSITE
git init -b main
git config user.name "SolsticeProfit"
git config user.email "solsticeprofit@gmail.com"
git add -A
git commit -m "Add SolsticeProfit link hub"
git remote add origin https://github.com/USERNAME/links.git
git push -u origin main
```

---

## Publish — Option B: root site `<username>.github.io`

Live URL: `https://USERNAME.github.io/` (repo ka naam **exactly** `USERNAME.github.io` hona chahiye)

1. GitHub par new repo banayein: `USERNAME.github.io` (Public, README tick na karein).
2. Wahi `PUBLISH-GITHUB-PAGES.bat` chalayein aur `https://github.com/USERNAME/USERNAME.github.io.git` paste karein.
3. Settings → Pages → Deploy from a branch → `main` / `/ (root)` → Save.

> Dono options mein site ka content wahi `WEBSITE/` folder hai. Badalna ho to sirf `index.html` edit karke dobara commit/push (ya bat dobara chalayein).

---

## Live hone ke baad — zaroori steps

1. **Site test karein:** har card ka link, email `mailto:`, Copy button (toast: "Email copied").
2. **Social share preview theek karein** — `WEBSITE/index.html` ke `<head>` mein:
   - `og:image` aur `twitter:image` ko absolute URL banayein:
     `https://USERNAME.github.io/links/assets/og-image.png`
   - `<meta property="og:url" content="https://USERNAME.github.io/links/">` aur `<link rel="canonical" href="https://USERNAME.github.io/links/">` add karein.
   - (Relative `og:image` ko WhatsApp/X/Discord previews ignore karte hain — isliye ye step zaroori hai.)
   - Phir `git add -A && git commit -m "Set canonical + OG URLs" && git push` (ya bat dobara chalayein).
3. **Profiles par live URL lagayein:** jin files mein `[LINK HUB URL]` likha hai:
   `YOUTUBE/PROFILE.md` (description + Links), `INSTAGRAM/PROFILE.md`, `TIKTOK/PROFILE.md`, `X/PROFILE.md` (Website), `KICK/PROFILE.md` (socials), `TELEGRAM/PROFILE.md`, `PROFILE_KIT.md`, `START_HERE.md`.
4. **Business email** `solsticeprofit@gmail.com` profiles mein add karein (docs mein already fill hai).
5. *(Optional)* **Custom domain** (baad mein): repo Settings → Pages → Custom domain → misal `links.solsticeprofit.com` → apne domain provider par CNAME record `links` → `USERNAME.github.io` → "Enforce HTTPS" tick karein.

---

## Local preview

```powershell
python -m http.server 8765 --directory WEBSITE
# phir browser mein: http://localhost:8765
```

Ya `WEBSITE/index.html` par seedha double-click bhi kaam karta hai (fonts/icons local hain).

## Edit / rebuild

- **Links ya text badalna:** sirf `WEBSITE/index.html` edit karein (har card ek `<li>` hai, URL `href` mein hai).
- **Avatar / favicon / OG share card / fonts dobara generate karne ke liye:** `python TOOLS/build_website_assets.py`
- Brand rule: kisi bhi asset par day/time hardcode na karein.
