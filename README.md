## DSCI 522 individual assignment: reproducible reports with Quarto (R)

This is the template repository
for the individual assignment on Quarto reproducible reports
in DSCI 522 (Data Science Workflows).
The instructions are on the DSCI 522 course website.

### Dependencies

- [Docker](https://www.docker.com/)

The image runs on Intel/AMD and ARM (Apple silicon) computers.

### Usage

#### Setup

> On Windows or Mac, make sure Docker Desktop is running.

1. Clone this GitHub repository and `cd` into it.

#### Running the analysis

1. From the root of this project, start the container:

    ```bash
    docker compose up
    ```

2. Open <http://localhost:8787> in your browser
   and log in with username `rstudio` and password `password`.

3. To run the analysis,
   open a terminal in RStudio (**Tools** > **Terminal** > **New Terminal**) and run:

    ```bash
    Rscript scripts/generate_figures.R --input_dir="data/00030067-eng.csv" \
        --out_dir="results"

    quarto render reports/qmd_example.qmd --to html
    quarto render reports/qmd_example.qmd --to typst
    ```

    The second render makes the PDF (`reports/qmd_example.pdf`) with Typst.

#### Clean up

Press `Ctrl` + `C` in the terminal where you ran `docker compose up`,
then run:

```bash
docker compose down
```

## Developer notes (teaching team)

The image is built from the `Dockerfile`:
`rocker/rstudio` (R, RStudio Server and Quarto)
plus the R packages pinned in `renv.lock`.

### Adding or updating an R package

1. On a new branch, start R in the container and run
   `renv::install("<package>")`, use it in the code,
   then `renv::snapshot()` to update `renv.lock`.
   If you change the R version, change the `FROM` line in the `Dockerfile` to match.
2. Commit and push.
   GitHub Actions (`.github/workflows/publish-dockerhub.yml`) builds the image
   for Intel/AMD and ARM, publishes it on Docker Hub,
   and commits the new image tag to `docker-compose.yml`.
   It needs the repository secrets `DOCKER_USERNAME` and `DOCKER_PASSWORD`,
   and it only runs in the UBC-MDS template repository.
3. `git pull`, then `docker compose pull` and check that the analysis still runs.
4. Open a pull request to merge the changes into `main`.

### License

This repository is derived from the DSCI 310 individual assignment template
by Jordan Bourak and Tiffany Timbers, and was modified by Sky (Kehan) Sheng
for DSCI 522.

The non-software content of this template repository is licensed under the
[Creative Commons Attribution 4.0 International (CC BY 4.0) License](https://creativecommons.org/licenses/by/4.0/).
The software content of this template repository is licensed under the [MIT License](https://spdx.org/licenses/MIT.html).
See the [license file](LICENSE) for more information.

Report: https://wangjams.github.io/DSCI_522_dsci-individual-assignment-quarto-r/
