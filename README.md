# Vivgui App Store for umbrelOS

A community app store for [umbrelOS](https://umbrel.com).

| App | Version | Port |
|---|---|---|
| [Multica](https://multica.ai), a workspace for your team and its coding agents | 0.18.0 | 8967 |

## Add the store

1. In umbrelOS, open the App Store, then the **⋯** menu, then **Community App Stores**.
2. Paste `https://github.com/vivgui/umbrel-app-store` and select **Add**.
3. Open the Vivgui App Store and install the app.

## Multica

**Sign in.** Enter your email and request a code. Without SMTP, the code only appears in the app's logs: right-click Multica on the home screen, choose **Troubleshoot**, and look for `Verification code`. SMTP details go in the app's settings.

**Connect a computer.** Run this on the computer that has your coding tools, using the address you open Multica at:

```bash
brew install multica-ai/tap/multica
multica setup self-host --server-url http://umbrel.local:8967 --app-url http://umbrel.local:8967
```

**Use another address.** If you open Multica at a Tailscale name or an IP address, set `FRONTEND_ORIGIN` to it in the app's settings so invitation links and setup commands use it.

Umbrel login is off for this app because the Multica CLI and daemon can't pass it. Keep the port on your local network or Tailscale.

### Update it

In `vivgui-multica/`, change the image tags and digests in `docker-compose.yml`, and `version`, `releaseNotes` and the image URLs in `umbrel-app.yml`. `multica-web` and `multica-backend` must be on the same version.
