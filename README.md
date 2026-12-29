# jaronaweb

A single-file web proxy.

`proxy.html` is the proxy, and `server.js` is the server it fetches through. It combines two open source engines:

- **[Sandstone](https://github.com/ading2210/sandstone)** by ading2210 is built into `proxy.html` and needs no service worker.
- **[Scramjet](https://github.com/MercuryWorkshop/scramjet)** by Mercury Workshop runs from `server.js` and handles heavier sites.

## Run it

You need [Node.js](https://nodejs.org) 20 or newer.

- **Windows:** download `start.bat` and double-click it.
- **Mac or Linux:** download `start.sh` and run `sh start.sh`

It gets the latest server from this repo, starts it on your computer and opens the proxy. Keep the window open while you browse.

You can also use the page at https://interloper-mym.github.io/jaronaweb/ or a local copy of `proxy.html`. Both need the server running, or any `wss://` Wisp server (Sandstone only).

## Settings

Set these as environment variables:

| Name | Default | What it does |
|---|---|---|
| `PORT` | `5001` | Port to listen on |
| `HOST` | `127.0.0.1` | `0.0.0.0` accepts connections from other machines |
| `ORIGINS` | none | Extra sites allowed to use the server, separated by commas |

There is no password. If you use `0.0.0.0`, anyone who finds the address can use the server.

## License

AGPL-3.0-only, the same as Sandstone and Scramjet. The Wisp server and libcurl.js inside are LGPL-3.0-or-later. `sandstone-changes.diff` lists the changes made to Sandstone, against commit `6a78ecc`.
