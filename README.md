# SPARTAN Website

Website for the Strategic Platform for Autonomous Resilient and Trusted Agents @ NUS.

Live at: https://spartan-nus.github.io

## How to update the site (easy way: forms, no code)

News, Events, Publications, Research projects and People can be edited through
simple forms using [Pages CMS](https://app.pagescms.org).

1. Go to https://app.pagescms.org and click **Sign in with GitHub**.
2. Pick the `spartan-nus.github.io` repository.
3. Choose what to edit in the left menu (News, Events, Publications, ...).
4. Click **Add an entry** (or edit an existing one), fill in the form, and drag
   entries to reorder them. Newest items go at the **top**.
5. Click **Save**. The website updates within a minute or two.

For people's photos, use the **Photo** field to upload a picture; it is stored
in the `people/` folder automatically. Use the **Media** section to upload
other images.

**If the website didn't update:** a safety check found a problem in what was
saved (for example a missing title, a photo that wasn't uploaded, or a link
without `https://`). Open the repository on GitHub, click the **Actions** tab,
open the newest run with a red ✗, and read the message under "Check data files".
It says which file and entry to fix. GitHub also emails the person who saved.

**One-time setup (done once by a repository admin):**
- The editor needs a GitHub account with write access to this repository
  (Settings → Collaborators → Add people).
- The first time she signs in, Pages CMS asks to install its GitHub app on the
  repository. Approve it for `spartan-nus/spartan-nus.github.io` (an
  organization owner may need to approve).

The forms are defined in `.pages.yml`. If you add a new field to a data file,
add it there too so it shows up in the form.

---

## How to update the site (by editing files on GitHub)

All content lives in simple text files. You can also edit them directly on GitHub.

1. Go to the file you want to edit (see sections below)
2. Click the pencil icon (Edit) in the top-right corner
3. Make your changes
4. Click "Commit changes" at the bottom

The site will automatically rebuild and go live within a minute or two.

---

### Add or edit an Event

Edit `_data/events.yml`. Each event looks like this:

```yaml
- date: "3 Jun 2026"
  title: "AI4Code Roundtable – NYC"
  description: "A one day roundtable event in New York City on trustworthy AI for code."
  link: "https://spartan-nus.github.io/ai4code-roundtable-nyc.html"
```

To add a new event, copy the block above and paste it at the **top** of the file (newest first). Fill in your own date, title, description, and link. The link is optional — remove that line if you don't need it.

---

### Add or edit a News item

Edit `_data/news.yml`. Same format as events:

```yaml
- date: "Feb 19, 2025"
  title: "Sonar Acquires AutoCodeRover"
  description: "Short summary of the news item."
  link: "https://example.com/article"
```

Add new items at the **top** of the file (newest first).

---

### Add or edit a Research topic

Edit `_data/research.yml`:

```yaml
- title: "VeriGrey: Agent Security Assurance"
  description: "Security testing of Agents like OpenClaw"
  link: "https://example.com/project-page"
```

---

### Add or edit a Person

Edit `_data/people.yml`. People are grouped into four sections:

- `pi` — Principal Investigators & Professors
- `collaborators` — External collaborators
- `team` — PhD Students & Postdoctoral Researchers
- `alumni` — Graduating & Alumni

Each person looks like this:

```yaml
  - name: "Jane Doe"
    role: "Postdoctoral Researcher - AI for Security"
    image: "/people/jane.jpg"
    homepage: "https://janedoe.com"
```

To add a new person:
1. Add their photo to the `people/` folder (upload it via GitHub)
2. Add their entry under the right section in `_data/people.yml`

If the person doesn't have a photo yet, use initials instead of an image:

```yaml
  - name: "Z. Liu (Tony)"
    role: "(Incoming) PhD student"
    initials: "ZL"
    homepage: "https://example.com"
```

---

### Add or edit a Publication

Edit `_data/publications.yml`. Each entry looks like this:

```yaml
- venue: "ICSE"
  title: "My Paper Title"
  authors: "Author One, Author Two, Abhik Roychoudhury"
  where: "ACM/IEEE International Conference on Software Engineering, 2026"
  note: "Optional note, e.g. Best Paper Award"
  link: "https://arxiv.org/abs/..."
```

`note` and `link` are optional — remove those lines if not needed. Publications appear in the order listed, so put the newest ones at the top.

---

### Edit the About page

Edit `index.md`.

### Edit the navigation bar

Edit `_includes/header.html`.

### Edit the home page highlights

The four picture cards on the home page come from `_data/highlights.yml`
(or **Home page highlights** in Pages CMS). Each card has a kind (Video,
Paper, ...), a title, a picture and a link. Use wide pictures, about 800 x 450 px.
The "Latest news" section shows the first three items of `_data/news.yml`
automatically.

Site-wide colours, fonts and spacing are in `assets/css/style.css`.

---

## Where things are

```
_data/
  events.yml        ← Events on the News & Events page
  news.yml          ← News items on the News & Events page
  research.yml      ← Research topics on the Upcoming Efforts page
  highlights.yml    ← Picture cards on the home page
  people.yml        ← Everyone on the People page
  publications.yml  ← All publications

people/            ← Photos of team members
assets/images/     ← Other images (logos, highlight pictures, etc.)

index.md           ← About page
.pages.yml         ← Pages CMS form definitions
.github/scripts/check-data.rb ← Safety check run before each deploy
news.md            ← News & Events page
research.md        ← Upcoming Efforts page
people.md          ← People page (template, reads from _data/people.yml)
publications.md    ← Publications page (template, reads from _data/publications.yml)
contact.md         ← Contact page
agentfuture.md     ← Coding Agents of The Future page

_includes/
  header.html      ← Navigation bar
  footer.html      ← Footer

_layouts/
  default.html     ← Main page layout
```

## Adding images

Please resize photos before uploading: around 400 px for headshots and at most
1600 px wide for other pictures. Large originals straight from a camera or phone
make the site slow to load.

Upload images via GitHub into the appropriate folder:
- Team member photos go in `people/`
- Other images go in `assets/images/`

Then reference them in your content as `/people/filename.jpg` or `/assets/images/filename.png`.
