# Interactive Statistics Apps

Free, open classroom apps for introductory business statistics, by **Josephine Sarpong Akosa**. Every app runs in the browser: no R, no server, no sign-in, no data collected. Free to use, share and adapt with credit (see [LICENSE](LICENSE)).

**Open the apps:** [https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/)

The same apps are also available on Josephine Sarpong Akosa's personal website: [https://jsakosa.github.io/](https://jsakosa.github.io/)

## The apps

| App | Topic | Open | Student activity |
|---|---|---|---|
| Invoice audit: confidence intervals | Estimation | [Open the app](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/confidence-intervals/index.html) | [Activity](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/confidence-intervals/activity.html) |
| Where does the variation go? SST = SSR + SSE | Regression | [Open the app](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/regression-sums-of-squares/index.html) | — |
| In-store or online? Interaction terms | Regression | [Open the app](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/interaction-corner-brew/index.html) | — |
| Where does a p-value come from? | Hypothesis testing | [Open the app](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/p-value/index.html) | — |
| The independent t test lab: two groups, two spreads | Hypothesis testing | [Open the app](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/independent-t-test/index.html) | [Activity](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/independent-t-test/activity.html) |
| The one-way ANOVA lab: signal vs noise | Hypothesis testing | [Open the app](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/one-way-anova/index.html) | [Activity](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/one-way-anova/activity.html) |
| Studentized range (q) calculator | Hypothesis testing | [Open the app](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/studentized-range/index.html) | — |

**Instructors:** answer keys are not linked from the apps or the student activities, so students won't stumble on them. The confidence-interval answer key is at [https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/confidence-intervals/answer-key.html](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/confidence-intervals/answer-key.html). The independent t test lab's answer key is at [https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/independent-t-test/answer-key.html](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/independent-t-test/answer-key.html). The one-way ANOVA lab's answer key is at [https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/one-way-anova/answer-key.html](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/one-way-anova/answer-key.html).

### What each app does

**Invoice audit: confidence intervals.** Students act as procurement analysts auditing Maple Table Catering, whose sales rep claims the average event costs $750. Each click draws a random sample of invoices and builds a confidence interval for the true average invoice.
- Settings: sample size (10 to 200), population standard deviation σ ($20 to $100), confidence level (80%, 90%, 95%, 99%), and the *z* method (σ known) or the *t* method (each sample uses its own *s*).
- **Repeated samples** tab: one interval per sample, stacked. **Compare confidence levels** tab: the latest sample's 80%, 90%, 95% and 99% intervals side by side, with a table of critical values.
- **Show the true mean** is off by default, because in real life μ is unknown. When it is on, intervals that miss μ turn red and the app counts how many capture it.
- **Show the $750 claim** draws the rep's claim, which sets up hypothesis testing.

**Where does the variation go? SST = SSR + SSE.** Students move the points of a small regression example (managers' stress vs. employees supervised) and watch the total variation (SST) split into what the line explains (SSR) and what it misses (SSE), with r and r². The page explains every quantity, includes a worked table, guided "Try this" tasks and "Check yourself" questions, so it can be used without lecture slides.

**In-store or online? Interaction terms.** Corner Brew, a coffee chain, ran 40 weekly ad campaigns (20 in-store, 20 online). Students fit sales on ad spend and channel without and with an interaction term (Ads × Online) and see what leaving the interaction out can cause:
- **A misleading channel effect:** without the interaction, Online looks not significant (p = 0.24), even though the channels behave very differently.
- **Patterned residuals:** a residual plot with a trend line for each channel shows the online residuals tilting up and the in-store residuals tilting down; with the interaction, both trends flatten.
- **Wrong decisions and a worse fit:** the model without interaction ranks the channels the same way at every budget, and a side-by-side table compares R², adjusted R², the standard error and the p-values of both models.

With the interaction, the lines go from parallel to crossing at about $2.5K a week. The app shows the population model (β's and ε), the fitted equation, the regression output, each channel's intercept and slope, and predicted sales in each channel at any budget. A **What if?** slider changes how much more an extra $1K of ads pays off online, so students can see both models agree when there is no interaction and diverge as it grows. Explanation sections include "Try this" tasks and "Check yourself" questions. The simulated data download as `CornerBrew_ads.csv`.

**Where does a p-value come from?** A coffee shop's drive-thru sign says the average wait is 4 minutes; the manager times 25 random orders and gets 4.60 minutes. In six short steps, students pretend the sign is right and take pretend samples from that shop (one sample is animated: 25 orders drop out of the shop, their average is found and lands on a pile of averages, as in a sampling-distribution simulation). The samples as far off as the manager's, or farther, turn dark red (the pile is light cyan, like the null distribution in the power app), and their share is the p-value; with 100,000 pretend samples it matches the exact p-value (0.0161 upper-tailed). Students choose a lower-, upper- or two-tailed test (two-tailed counts both sides: 3.40 or less, or 4.60 or more), compare the three p-values for the same sample, and decide by comparing the p-value with α. Plain-language wording throughout, a true/false check at the end, and "Change the numbers" for any claim, sample average, σ and sample size.

**Studentized range (q) calculator.** The q cutoff for Tukey's HSD test from the number of groups *k*, the error degrees of freedom (with a ∞ row) and the experimentwise α (α_EW), so no printed q table is needed; or the Tukey p-value (R's `p adj`) for a pair's q. A curve of the studentized range distribution shades the right-tail area, and each answer shows the matching R code (`qtukey()` or `ptukey()`). The running example is the Lesson 13A sneaker brand names study (k = 3, df = 27, MSE = 7.944): q cutoff 3.506, HSD 3.13 rating points, only Nike vs New Balance differs (Tukey p = 0.026). Explanation sections cover the q statistic for a pair, where the cutoff comes from, the HSD, what changes the cutoff, R, misreadings, "Try this" and "Check yourself". Values are computed in the browser and match R and SciPy.

All data are simulated or small teaching examples.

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
├── regression-sums-of-squares/
│   └── index.html                  ← the app
├── interaction-corner-brew/
│   ├── index.html                  ← the app
│   └── CornerBrew_ads.csv          ← the data
├── p-value/
│   └── index.html                  ← the app
├── independent-t-test/
│   ├── index.html                  ← the app
│   ├── activity.html               ← student activity (printable)
│   └── answer-key.html             ← instructors
├── one-way-anova/
│   ├── index.html                  ← the app
│   ├── activity.html               ← student activity (printable)
│   └── answer-key.html             ← instructors
└── studentized-range/
    └── index.html                  ← the app
```

Each app lives in its own folder, and the app itself is always that folder's `index.html`. Folder names use lowercase letters and hyphens only (no spaces), because they become part of the web address.

## Where the files are hosted

- **Course hub:** the `stats-apps` folder in the repository [data-and-stats-course-hub/ITAO-20200](https://github.com/data-and-stats-course-hub/ITAO-20200), published at [https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/](https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/).
- **Personal website:** a copy on [https://jsakosa.github.io/](https://jsakosa.github.io/).

When an app changes, update both copies so they stay identical.

## Update an app or add a new one

**Update an app:** in the repository, open the `stats-apps` folder, then the app's folder. Click **Add file** → **Upload files**, drag in the changed file (same name as before), and click **Commit changes**. GitHub replaces the old file, and the site updates within a few minutes.

**Add a new app:**
1. Make a new folder named for the app (for example `hypothesis-testing`), with the app saved as `index.html` inside it, plus any activity pages.
2. Open the home page's `index.html` (in `stats-apps`) and find the block marked **THE LIST OF APPS**. Copy one `{ ... }` entry, paste it at the end of the list, and change the title, folder, topic, tags and text. Apps with the same topic are grouped together.
3. Add a `← All apps` link at the top of the new app, pointing to `../index.html`, so visitors can get back to the home page.
4. In the repository, open the `stats-apps` folder, click **Add file** → **Upload files**, drag in the new folder and the updated `index.html`, and commit.
5. Add the app to the table at the top of this README.

## Use these apps in your own course

Link students directly to the addresses above, or download the `stats-apps` folder and host it on your own website. Please keep the credit line, as the license requires.

## How to cite

Akosa, J. S. (2026). *Interactive Statistics Apps* [Web apps]. https://data-and-stats-course-hub.github.io/ITAO-20200/stats-apps/. Code under the MIT License; teaching text under CC BY 4.0.
