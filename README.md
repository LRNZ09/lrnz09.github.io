# lorenzopieri.dev

My personal site. It is a real Unix man page, `lorenzo(7)`, that `mandoc` converts to HTML.

Read it on the web at [lorenzopieri.dev](https://lorenzopieri.dev), or in a terminal:

```sh
curl -O https://lorenzopieri.dev/lorenzo.7
man ./lorenzo.7
```

## Files

| File | Purpose |
| :--- | :--- |
| `lorenzo.7` | The text of the page, in [mdoc](https://man.openbsd.org/mdoc.7) |
| `head.html` | The HTML head: title, description, icon and stylesheet |
| `style.css` | The look of the page |
| `favicon.svg` | The icon in the browser tab |
| `Makefile` | The build |

## Build

macOS includes `mandoc` and `man`. On Debian or Ubuntu, install `mandoc` and `make` first.

```sh
make
open dist/index.html
```

`make` also checks `lorenzo.7`. The build stops if `mandoc` finds a mistake.

When you edit the text, update the date in the first line of `lorenzo.7`. The site stays one man page: put new content in a section of `lorenzo.7`, not in a second page.

The published page is built on Ubuntu with `mandoc` 1.14.6. The macOS version writes different HTML tags, and different class names in the footer. In `style.css`, do not style a tag that differs. Check style changes on the Ubuntu output:

```sh
docker run --rm -v "$PWD:/site" -w /site ubuntu:26.04 sh -c 'apt-get update && apt-get install --yes mandoc make && make'
```

## Deployment

A push to `main` builds the site and publishes it to GitHub Pages. See [`deploy.yml`](.github/workflows/deploy.yml).

## License

MIT. See [LICENSE](LICENSE).
