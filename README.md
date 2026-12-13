# Socioeconomic Factors and Presidential Voting Patterns in the United States

![R](https://img.shields.io/badge/R-statistical%20computing-276DC3) ![Quarto](https://img.shields.io/badge/Quarto-reproducible%20report-39729E) ![Study years](https://img.shields.io/badge/Study%20years-2008%20to%202024-lightgrey)

## Overview

How do income, educational attainment and poverty relate to presidential voting patterns and electoral participation? This STA 418/518 final group project integrates U.S. presidential election returns and state-level American Community Survey data to investigate these associations across four elections: 2008, 2012, 2016 and 2024.

The unit of analysis is a state-year (50 states and DC; 204 expected observations). The outcomes are Democratic two-party vote share and votes cast per resident, not official eligible-voter turnout.

## Research objectives

- Evaluate associations between income, education, poverty and vote share.
- Compare electoral and socioeconomic patterns over time.
- Examine participation across states and income groups.
- Use two-sided permutation tests to evaluate education differences by winning party and poverty–participation correlations in 2024.

## Data and methods

The analysis joins MIT Election Data and Science Lab returns (1976–2024) with course-provided ACS state data (2008–2024), using state FIPS and year. The 2020 election is omitted because the course ACS data lack standard 2020 estimates.

Workflow: import → inspect missingness → clean strings and IDs → aggregate candidate votes → construct socioeconomic and per-capita features → join → summarize → visualize → run 5,000 permutations per test.

## Key findings reported in the original analysis

| Finding | Reported result |
|---|---|
| Income and Democratic vote share | Correlation increased from approximately 0.51 (2008) to 0.72 (2024). |
| Education and Democratic vote share | Approximately 0.84 correlation in 2024. |
| Education by winning party | Democratic-won states averaged about 9.4 percentage points higher college attainment in 2024. |
| Poverty and participation | Higher poverty was associated with fewer votes per resident. |
| Electoral change | Nine states reportedly flipped from Democratic to Republican between 2008 and 2024. |

These are findings stated in the supplied report; they have not been independently recalculated in this repository preparation. Associations are not causal effects.

## Visualizations

The report generates 11 PNG charts and two interactive HTML files. See the [figure inventory](figures/README.md). After rendering, open `docs/index.html` for the complete interactive report and `figures/` for standalone outputs.

| Visualization | Generated file |
|---|---|
| Average state poverty rate and college attainment in each election year | `figures/fig-census-trends.png` |
| Number of states (including DC) won by each party | `figures/fig-states-won.png` |
| College attainment and Democratic vote share, by election year | `figures/fig-college-scatter.png` |
| Median household income by winning party in each election | `figures/fig-income-box.png` |
| Poverty rate and votes cast per 100 residents, by election year | `figures/fig-poverty-participation.png` |
| Democratic and Republican votes per 100 residents, by state income group | `figures/fig-party-percapita.png` |
| Distribution of Democratic vote share across states | `figures/fig-share-density.png` |
| Change in Democratic vote share from 2008 to 2024 in each state | `figures/fig-dumbbell.png` |
| Correlation of each socioeconomic variable with vote share and with votes per capita | `figures/fig-corr-heatmap.png` |
| Permutation null distribution of the difference in mean college attainment | `figures/fig-perm.png` |
| Permutation null distribution of the correlation between poverty and votes per capita | `figures/fig-perm-corr.png` |
| Democratic two-party vote share by state, 2024 | `figures/fig-map.html` |
| Median income and Democratic vote share (interactive) | `figures/fig-interactive-scatter.html` |

## Repository structure

```text
├── index.qmd            # Full analysis and figure-export code
├── _quarto.yml           # Report build configuration
├── data/                # Input CSV instructions
├── figures/             # Generated visualizations
├── scripts/             # Package installation and render helpers
├── docs/                # Generated HTML report for GitHub Pages
├── .gitignore
└── README.md
```

## Reproduce the analysis

Install R (4.1 or newer), Quarto and optionally RStudio. Place the two original CSVs in `data/` as described in [data instructions](data/README.md). Run from the repository root:

```sh
Rscript scripts/install-packages.R
quarto render
```

Open `docs/index.html`. The R packages used include tidyverse, knitr, scales, plotly and htmlwidgets. The original random seeds are preserved. Generated figures can be committed alongside the HTML report after inspecting them.

## Limitations

State-level associations cannot establish individual behavior or causation. Votes per capita includes ineligible residents in its denominator. DC may influence correlations; income is nominal rather than inflation-adjusted; third-party votes are excluded from two-party share. The permutation tests assume exchangeability under their null hypotheses.

## Contributors

Peter Otieno, Collins Kemboi, and Phil Collins — STA 418/518 final group project, December 2026.

## License and data attribution

No license is assigned in this package. Agree on a code license with all contributors and verify source data redistribution terms before publishing.

## Interactive Visualizations

Explore the interactive visualizations in the full research report:

- [2024 US Presidential Election Map](https://oburah-peter.github.io/us-presidential-voting-patterns/)
- [Interactive Income and Democratic Vote Share](https://oburah-peter.github.io/us-presidential-voting-patterns/)

The interactive report supports hovering, zooming, and exploring state-level electoral patterns.

<!-- GALLERY START -->
## Figure gallery

![fig-census-trends](figures/fig-census-trends.png)

![fig-college-scatter](figures/fig-college-scatter.png)

![fig-corr-heatmap](figures/fig-corr-heatmap.png)

![fig-dumbbell](figures/fig-dumbbell.png)

![fig-income-box](figures/fig-income-box.png)

![fig-party-percapita](figures/fig-party-percapita.png)

![fig-perm-corr](figures/fig-perm-corr.png)

![fig-perm](figures/fig-perm.png)

![fig-poverty-participation](figures/fig-poverty-participation.png)

![fig-share-density](figures/fig-share-density.png)

![fig-states-won](figures/fig-states-won.png)

<!-- GALLERY END -->
