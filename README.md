# Vivgui App Store for umbrelOS

A community app store for [umbrelOS](https://umbrel.com).

| App | Version | Port |
|---|---|---|
| [BookOrbit](https://bookorbit.app), a library and reader for ebooks, audiobooks, comics and PDFs | 3.14.0 | 8968 |
| [Multica](https://multica.ai), a workspace for your team and its coding agents | 0.18.0 | 8967 |

## Add the store

1. In umbrelOS, open the App Store, then the **⋯** menu, then **Community App Stores**.
2. Paste `https://github.com/vivgui/umbrel-app-store` and select **Add**.
3. Open the Vivgui App Store and install the app.

## BookOrbit

**Create your account.** Open BookOrbit and paste the password umbrelOS shows for the app into **Setup token**. Choose your own username and password on the same page. The token stops working once the first account exists.

**Add your books.** Create a library and add the folder `/books`. That's `Downloads/books` on your Umbrel, so you can add files with the Files app or upload them in BookOrbit. To use another folder, change **Books** in the app's settings.

**Use another address.** If you open BookOrbit at a Tailscale name or an IP address, set `APP_URL` to it in the app's settings so emails, notifications, Kobo sync and single sign-on use it.

Umbrel login is off for this app because the mobile apps, Kobo, KOReader and OPDS readers can't pass it. Keep the port on your local network or Tailscale.

### Update it

In `vivgui-bookorbit/`, change the image tag and digest in `docker-compose.yml`, and `version`, `releaseNotes` and the icon URL in `umbrel-app.yml`. BookOrbit's image tags have no `v`, but its Git tags do. Keep PostgreSQL on `pg18-trixie`: a newer major version can't open the existing database.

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
