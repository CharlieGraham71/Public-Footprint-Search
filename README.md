# Public Footprint Search

OSINT, people search, family tree and history lookups in one place.

Type a **name**, **username** or **email address**. The program builds ready-made
searches on public sites and opens the ones you pick in your web browser. It also
carries a searchable copy of the [awesome-osint](https://github.com/jivoi/awesome-osint)
directory (1,332 links in 69 categories).

It comes in three forms: a terminal program, a window (GUI) program, and a web page.

## What it searches

| You type | You get |
| --- | --- |
| A name | Search engines, 18 social networks, death notices and graves, family trees, Australian records, business records |
| A username | Profile pages on 18 networks (most popular first), a username checker, search engines |
| An email | Data breach checks, where the address appears, and records for the email's domain |

The family history side leans Australian: the Ryerson Index, Australian Cemeteries
Index, Trove, each state's births, deaths and marriages index, the National
Archives and the Australian War Memorial, alongside Find a Grave, FamilySearch,
Ancestry, WikiTree and others.

## How it works

The program does not scrape or log in to anything. It builds the web address for
each search and opens it in your browser, where you read the results yourself.

- Where a site accepts a search in its web address, the search is filled in for you.
- Where a site only has its own search form, the text is copied to your clipboard
  so you can paste it with Ctrl+V. These are marked in the list.
- Some sites need you to be logged in. These are marked too.

A "not found" or 404 page on a profile link means nobody has that username on that site.

## Run it

You need Python 3. Nothing else has to be installed for the terminal version.

```
git clone https://github.com/CharlieGraham71/Public-Footprint-Search.git
cd Public-Footprint-Search
python3 footprint.py          # terminal version
python3 footprint.py --gui    # window version
```

In the terminal version, type `d` at the first prompt to browse or search the
full directory.

Optional extras on Kali, Debian or Ubuntu:

```
sudo apt install python3-tk   # needed for the window version
sudo apt install xclip        # lets the terminal version copy text for you
```

### Add it to the applications menu

```
sh install.sh
```

This copies the program to `~/.local/share/footprint` and adds two menu entries,
one for the window version and one for the terminal version.

### Web page version

Open `index.html` through a web server (it loads `directory.json` from the same
folder), for example:

```
python3 -m http.server 8000
```

then visit `http://localhost:8000`.

## Use it responsibly

This is for checking your own public footprint, your own business, family
history research, or someone who has asked you to look. A match on a username
only means someone uses that name on that site. It may not be the person you
have in mind.

The directory's People Investigations, Phone Number Research and Vehicle
Research sections are left out on purpose. Follow the law where you live and the
terms of each site you search.

## What has been tested

- The terminal and window versions were run on Linux with Python 3.12 and 3.13.
- The web page was loaded in a headless browser with no errors.
- **Most of the search links have not been checked one by one.** Many sites block
  automated checks, and websites change their search addresses over time. If a
  link opens the wrong page, please open an issue.

## Credits and licences

- Program code: MIT licence. See [LICENSE](LICENSE).
- Directory data (`directory.json` and the `DIRECTORY` list inside
  `footprint.py`): copied from
  [jivoi/awesome-osint](https://github.com/jivoi/awesome-osint) on 28 November
  2026, trimmed to names, links and short descriptions, with three sections
  removed. It is licensed
  [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). See
  [LICENSE-DATA.txt](LICENSE-DATA.txt). Thanks to jivoi, spmedia and the
  awesome-osint contributors.
- The one-click searches are a separate hand-picked set and are not taken from
  the directory.

This project is not affiliated with awesome-osint or with any of the sites it links to.
