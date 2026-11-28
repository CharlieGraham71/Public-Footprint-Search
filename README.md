# Public Footprint Search

**OSINT, people search, family tree and history lookups in one place.**

Looking someone up properly means visiting dozens of websites and typing the
same name into each one. Public Footprint Search does the legwork: type a
**name**, **username** or **email address** once, and it lines up ready-made
searches on public sites, sorted into groups, for you to open with a click.

Use it to see what the internet shows about you or your business, to trace a
relative for a family tree, or to check where a username or email address turns
up. It runs as a terminal program, a window (GUI) program, or a web page, and
needs nothing beyond Python 3.

![A name search on the web page version, showing search engine and social media tiles](screenshots/web-name-search.png)

## What you get

**Type a name** and get 50 searches:

- **Search engines:** exact-phrase searches on Google, Bing, DuckDuckGo and Yandex, plus news, images and PDFs.
- **Social media:** people searches on 18 networks, most popular first (Instagram, Facebook, TikTok, YouTube, X, Snapchat, LinkedIn and more).
- **Death notices and graves:** the Ryerson Index, Australian Cemeteries Index, Trove newspapers, Find a Grave, BillionGraves, public Facebook notices and obituaries.
- **Family trees and history:** FamilySearch, Ancestry, Findmypast, WikiTree, Geni and MyHeritage.
- **Australian records:** each state's births, deaths and marriages index, the National Archives and the Australian War Memorial.
- **Business records:** ABN Lookup and OpenCorporates.

![The death notices, family tree and Australian records groups](screenshots/web-family-history.png)

**Type a username** and get direct links to where that profile would be on 18
networks, a username checker, and web searches for the name.

**Type an email address** and get data breach checks, searches for where the
address appears, and public records for the email's own domain.

### The full awesome-osint directory

A second tab holds a searchable copy of the
[awesome-osint](https://github.com/jivoi/awesome-osint) directory: 1,332 tools
and sites in 69 categories. Type a word such as `breach` or `telegram` to narrow
it down.

![The directory tab filtered to the word breach](screenshots/web-directory.png)

## Three ways to use it

### Window version

`python3 footprint.py --gui`

![The window version showing a name search](screenshots/window-name-search.png)

![The window version's directory tab filtered to telegram](screenshots/window-directory.png)

### Terminal version

`python3 footprint.py`

```
Public Footprint Search
Builds searches on public sites and opens the ones you pick in your browser.

Name, username or email (d = browse the full directory, q = quit): John Citizen
Search type: name. Press Enter to accept, or type n (name), u (username), e (email):

Death notices and graves
------------------------
 26. Ryerson Index  (surname copied, press Ctrl+V)
 27. Australian Cemeteries Index  (surname copied, press Ctrl+V)
 28. Trove newspapers
 29. Find a Grave
 30. BillionGraves
 31. Facebook notices (via Google)
 32. Google (obituaries)

Type numbers to open (like 1 4 7), 'all' for everything, or Enter to go back: 26 28
Opening Ryerson Index
  Copied 'Citizen'. Click the site's search box and press Ctrl+V.
Opening Trove newspapers
```

(The listing above is shortened. A name search prints all six groups.)

### Web page version

Open `index.html` through a web server. See "Run it" below.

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
