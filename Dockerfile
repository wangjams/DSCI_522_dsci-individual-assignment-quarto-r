# Image for the DSCI 522 Quarto assignment:
# RStudio Server, R and Quarto, built for Intel/AMD and ARM computers.

# Start from Ubuntu Linux with R 4.6.2 and RStudio Server.
# It also comes with Quarto (the one RStudio's Render button uses),
# which renders PDFs with Typst, so no LaTeX is needed.
# The R version must match the one in renv.lock.
FROM rocker/rstudio:4.6.2

# System libraries the R packages need:
# fonts and images (ragg, systemfonts, textshaping from the tidyverse),
# libxml2 for xml2, libuv and cmake for fs, libcurl for curl, libx11 for clipr
RUN apt-get update && apt-get install --yes --no-install-recommends \
    cmake \
    libcurl4-openssl-dev \
    libx11-dev \
    libfontconfig1-dev \
    libfreetype-dev \
    libfribidi-dev \
    libharfbuzz-dev \
    libjpeg-dev \
    libpng-dev \
    libtiff-dev \
    libuv1-dev \
    libwebp-dev \
    libxml2-dev \
  && rm -rf /var/lib/apt/lists/*

# The project folder is mounted at /home/rstudio,
# so the R packages go in /opt instead
WORKDIR /home/rstudio

# R packages (renv) go in /opt/renv/library.
# The cache is turned off so the packages are real files there
# (not links into root's cache), which the rstudio user can read.
RUN echo "RENV_PATHS_LIBRARY=/opt/renv/library" >> /usr/local/lib/R/etc/Renviron.site
COPY renv.lock .Rprofile ./
COPY renv/activate.R renv/settings.json renv/
RUN RENV_CONFIG_CACHE_ENABLED=FALSE Rscript -e "renv::restore()"
