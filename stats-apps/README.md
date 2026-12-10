# Interactive Statistics Apps

Free, open classroom apps for introductory business statistics, by **Josephine Sarpong Akosa**. Every app runs in the browser: no R, no server, no sign-in, no data collected. Free to use, share and adapt with credit (see [LICENSE](LICENSE)).

**Live site:** `https://YOUR-USERNAME.github.io/stats-apps/` (replace with your address after publishing)

## The apps

| App | Folder | Topic | Extras |
|---|---|---|---|
| Invoice audit: confidence intervals | `confidence-intervals/` | Estimation | Student activity (`activity.html`), answer key (`answer-key.html`) |
| Where does the variation go? SST = SSR + SSE | `regression-sums-of-squares/` | Regression | — |

Each app is at `https://YOUR-USERNAME.github.io/stats-apps/FOLDER-NAME/`, for example `.../stats-apps/confidence-intervals/`.

**Instructors:** answer keys are not linked from the apps or the student activities, so students won't stumble on them. Open them directly, for example `.../stats-apps/confidence-intervals/answer-key.html`.

## How the folder is organized

```
stats-apps/
├── index.html                      ← home page: lists every app
├── README.md                       ← this page
├── LICENSE
├── confidence-intervals/
│   ├── index.html                  ← the app
│   ├── activity.html               ← student activity (printable)
│   └── answer-key.html             ← instructors
└── regression-sums-of-squares/
    └── index.html                  ← the app
```

Each app lives in its own folder, and the app itself is always that folder's `index.html`. Folder names use lowercase letters and hyphens only (no spaces), because they become part of the web address.

## Publish on GitHub Pages (first time)

1. Sign in at [github.com](https://github.com) (create a free account if needed).
2. Click **+** (top right) → **New repository**. Name it `stats-apps`, choose **Public**, and click **Create repository**.
3. On the new repository's page, click **uploading an existing file**. Open the `stats-apps` folder on your computer, select **everything inside it** (the three files and the two folders), and drag them in. GitHub keeps the folders. Click **Commit changes**.
4. Go to **Settings** → **Pages**. Under **Build and deployment**, set **Source** to **Deploy from a branch**, choose **main** and **/ (root)**, and click **Save**.
5. After a minute or two, refresh the Pages settings. The address appears there: `https://YOUR-USERNAME.github.io/stats-apps/`.

## Add a new app later

1. Make a new folder named for the app (for example `hypothesis-testing`) with the app saved as `index.html` inside it, plus any activity pages.
2. Open the home page's `index.html` and find the block marked **THE LIST OF APPS**. Copy one `{ ... }` entry, paste it at the end of the list, and change the title, folder, topic, tags and text. Apps with the same `topic` are grouped together.
3. Optional: add a `← All apps` link at the top of the new app pointing to `../`, so visitors can get back to the home page.
4. On GitHub, open the repository, click **Add file** → **Upload files**, and drag in the new folder and the updated `index.html`. Commit, and the site updates within a few minutes.

To change an app, upload the new version with the same file name into the same folder; GitHub replaces the old one.

## How to cite

Akosa, J. S. (2026). *Interactive Statistics Apps* [Web apps]. Code under the MIT License; teaching text under CC BY 4.0.
