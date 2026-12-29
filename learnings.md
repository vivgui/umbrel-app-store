# Learnings

## Packaging

- Read Umbrel's packaging guide first: `.agents/skills/umbrel-package-app/SKILL.md` in `getumbrel/umbrel-apps`. It has a section on community stores.
- App IDs and folder names start with `vivgui-`, and containers are named `<app-id>_<service>_1`.
- Ports must not clash with the official store. Check `port:` in every `umbrel-app.yml` of `getumbrel/umbrel-apps`.
- Pin images as `tag@sha256:<index digest>` and check that they support `amd64` and `arm64`.
- Generate secrets with `derive_entropy` in `exports.sh`. It returns 64 hex characters.
- For an app that needs a one-time setup token, set the token to `${APP_PASSWORD}` and add `deterministicPassword: true`. umbrelOS then shows it to the owner (BookOrbit).
- For a folder inside Downloads, mount `${UMBREL_ROOT}/data/storage/downloads/<folder>` and use the `folderAccess` id `umbrel-downloads:<folder>`. Docker creates a missing folder as root, so a `pre-start` hook has to create it for `1000:1000`.
- Turn off the Umbrel login (`PROXY_AUTH_ADD: "false"`) only when an app has its own accounts and its clients can't pass that login.

## Releasing

- Push to `main`. Umbrel picks up the change after about 2 minutes.
- For a packaging-only change, add `-patch.N` to `version`; otherwise Umbrel doesn't offer an update.
- Updates copy only `docker-compose.yml`, `*.template`, `exports.sh`, `torrc`, `hooks` and the manifest. A new folder under `data/` doesn't reach existing installs.
