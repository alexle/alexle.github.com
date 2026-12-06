# Apps

All apps are self-contained single-file Jekyll pages at `apps/{name}/index.md` using vanilla JS, scoped CSS variables, and the `app` layout.

Running time and pace inputs use `type="text" inputmode="numeric" data-time` and `{% include time-input.html %}`, which inserts colons as digits are typed (`2145` shows `21:45`).

## Café au Le

Coffee ordering app with push notifications via [ntfy.sh](https://ntfy.sh).

### Setup

Pick a random topic string (e.g. `cafe-au-le-x7k9m2p`) and use it in both steps below.

**Phone** — receive notifications:

1. Install the ntfy app ([iOS](https://apps.apple.com/app/ntfy/id1625396347) / [Android](https://play.google.com/store/apps/details?id=io.heckel.ntfy))
2. Tap **+**, enter your topic string, subscribe

**GitHub** — connect the app to your topic:

1. Add the topic as a GitHub repo secret:
   - **Terminal**: `gh secret set COFFEE_SUB`
   - **Browser/mobile**: Repo → Settings → Secrets and variables → Actions → New repository secret → Name: `COFFEE_SUB` (GitHub mobile app does not support secrets — use a phone browser in desktop mode)
2. After setting or changing the secret, trigger a rebuild (deploys only run on push):

   ```bash
   gh workflow run deploy.yml
   ```

3. For local development, create `_config_secrets.yml` (gitignored):

   ```yaml
   coffee_sub: your-topic-here
   ```

4. Run locally with the secrets config:

   ```bash
   bundle exec jekyll serve --config _config.yml,_config_secrets.yml
   ```

### How it works

- The topic is injected at build time via GitHub Actions (never in source code)
- `_config_secrets.yml` is generated during CI from the `COFFEE_SUB` secret
- Jekyll merges it via `--config _config.yml,_config_secrets.yml`
- Orders send a POST to `ntfy.sh/{topic}` which pushes to your phone

## Adding a New App

1. Create `apps/{name}/index.md`
2. Use frontmatter:

   ```yaml
   ---
   layout: app
   title: "App Title"
   permalink: /app-name/
   ---
   ```

3. Add the app to `_pages/apps.md` under **Running** or **Other**
