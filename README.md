<h1 align="center">Listings Directory</h1>

<p align="center">
  <strong>One page of links to your team's internal tools, with a tab per environment. You describe them in a JSON file, and a tiny container image serves the page.</strong>
</p>

<p align="center">
  <a href="https://github.com/meysam81/listings-directory/actions/workflows/ci.yml"><img alt="CI" src="https://img.shields.io/github/actions/workflow/status/meysam81/listings-directory/ci.yml?branch=main&label=CI&logo=githubactions&logoColor=white&style=flat-square"></a>
  <a href="https://github.com/meysam81/listings-directory/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/meysam81/listings-directory?label=release&logo=github&style=flat-square"></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/github/license/meysam81/listings-directory?style=flat-square"></a>
  <a href="https://developer.mend.io/github/meysam81/listings-directory"><img alt="Renovate" src="https://img.shields.io/badge/renovate-enabled-1f8b4c?logo=renovatebot&logoColor=white&style=flat-square"></a>
  <br>
  <a href="https://hub.docker.com/r/meysam81/listings-directory"><img alt="Docker Hub pulls" src="https://img.shields.io/docker/pulls/meysam81/listings-directory?logo=docker&logoColor=white&style=flat-square"></a>
  <a href="https://hub.docker.com/r/meysam81/listings-directory"><img alt="Docker image size" src="https://img.shields.io/docker/image-size/meysam81/listings-directory/latest?logo=docker&logoColor=white&style=flat-square"></a>
  <a href="https://static-web-server.net/"><img alt="Served by static-web-server" src="https://img.shields.io/badge/served%20by-static--web--server-2496ED?logo=docker&logoColor=white&style=flat-square"></a>
  <a href="https://github.com/meysam81/listings-directory/pkgs/container/listings-directory"><img alt="linux/amd64 and linux/arm64" src="https://img.shields.io/badge/arch-amd64%20%7C%20arm64-2496ED?logo=linux&logoColor=white&style=flat-square"></a>
  <a href="#verify-the-image"><img alt="Image signed with cosign" src="https://img.shields.io/badge/signed-cosign-5b3cc4?logo=sigstore&logoColor=white&style=flat-square"></a>
  <a href="https://meysam81.github.io/listings-directory/"><img alt="Documentation" src="https://img.shields.io/badge/docs-meysam81.github.io-2f6fed?style=flat-square"></a>
</p>

Every team ends up with a pile of internal URLs: Prometheus here, an admin panel there, each one
different per environment. Listings Directory is the page you bookmark instead. You write the
links into one `listings.json`, grouped by environment, and mount it into the container. Visitors
get a tab per environment, a sort button and a dark mode.

![The Listings Directory page with DEV and PROD tabs and one link in the DEV tab](./docs/static/readme-demo.png)

_The sample `listings.json` from this page, cropped._

## Quick start

Save this as `listings.json`. Each top-level key is an environment, and each entry is a link:

```json
{
  "dev": [
    { "label": "Prometheus dev", "url": "https://prometheus.dev.example.com" }
  ],
  "prod": [
    { "label": "Prometheus prod", "url": "https://prometheus.example.com" }
  ]
}
```

Then run the image and open `http://localhost:8080`:

```shell
docker run -d --name listings-directory -p 8080:8080 \
  -v "$(pwd)/listings.json:/public/listings.json:ro" \
  ghcr.io/meysam81/listings-directory:latest
```

The same image is on Docker Hub as `meysam81/listings-directory`, for `linux/amd64` and
`linux/arm64`. `:latest` is the newest CI build of `main`, not the newest release: pin
`:v<version>` for a release.

## Configuration

The page reads `/listings.json` from the web root, which is `/public/listings.json` in the image.
Mount your file there.

| Field      | Required | Meaning                                                              |
| ---------- | -------- | -------------------------------------------------------------------- |
| key        | yes      | Environment name, shown as an upper-case tab (`dev` becomes `DEV`)   |
| `label`    | yes      | Name of the link, also the sort key                                  |
| `url`      | yes      | Where the link goes; opens in a new tab                              |
| `icon_url` | no       | Image shown beside the link; a generic icon is used when it is empty |

- **One environment, no tabs.** The tabs only appear when the file has two or more environments.
- **Browser state.** The chosen tab, the sort order (A to Z by default) and dark mode are kept in
  the browser's local storage, so a reload comes back to where you were.
- **Not access control.** The whole file goes to every visitor, whichever tab they open. Put the
  page behind your own login or network rules if the links should not be public.
- **Server.** The image runs [static-web-server](https://static-web-server.net/) on port 8080.
  Its `SERVER_*` environment variables apply, for example `-e SERVER_PORT=9000`. `GET /health`
  answers `200`, which suits a Kubernetes probe.
- **Missing file.** Without a mounted `listings.json` the page loads but stays empty.

## Verify the image

Images are signed with cosign through GitHub Actions:

```shell
cosign verify ghcr.io/meysam81/listings-directory:v<version> \
  --certificate-identity-regexp "https://github\.com/meysam81/listings-directory/.+" \
  --certificate-oidc-issuer "https://token.actions.githubusercontent.com"
```

## Documentation

The [documentation site](https://meysam81.github.io/listings-directory/) has the same quick
start. To work on the code or the docs, see [CONTRIBUTING.md](CONTRIBUTING.md). Report
vulnerabilities privately, as [SECURITY.md](SECURITY.md) describes.

## License

[Apache-2.0](LICENSE).

---

If Listings Directory saved you a wiki page of stale links, a
[star](https://github.com/meysam81/listings-directory) helps other people find it.
