# genewalkR <img src="man/figures/logo.png" align="right" height="138" alt="genewalkR logo" />

[![r_package](https://img.shields.io/github/r-package/v/bixverse/genewalkR?label=R_package&color=orange)](https://github.com/bixverse/genewalkR/blob/main/DESCRIPTION)
[![genewalkR status badge](https://bixverse.r-universe.dev/genewalkR/badges/version)](https://bixverse.r-universe.dev/genewalkR)
[![CI](https://github.com/bixverse/genewalkR/actions/workflows/R-cmd-check.yml/badge.svg)](https://github.com/bixverse/genewalkR/actions/workflows/R-cmd-check.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![pkgdown](https://img.shields.io/badge/pkgdown-website-1b5e9f?logo=github)](https://bixverse.github.io/genewalkR/)
[![extendr](https://img.shields.io/badge/extendr-^0.9.0-276DC2)](https://extendr.rs/extendr/extendr_api/)

**Rust-accelerated** graph methods for computational biology in R: diffusion
over networks, node2vec and metapath2vec embeddings, GeneWalk and embedding
drift between two networks.

## Overview

### Diffusion

- **Label diffusion** for "guilt-by-association" approaches, see
  [Tsuda et al.](https://pubmed.ncbi.nlm.nih.gov/16204126/),
  [Vandin et al.](https://pubmed.ncbi.nlm.nih.gov/21385051/),
  [Bersanelli et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC5059623/),
  [Mostafavi et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC2447538/) and
  [Picart-Armada et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC5860365/).
  ([vignette](https://bixverse.github.io/genewalkR/articles/diffusion.html))
- **Diffusion profiles** from
  [Ruiz et al.](https://www.nature.com/articles/s41467-021-21770-8): one
  constrained personalised PageRank per seed over a heterogeneous graph, with
  sink node types and type weights, then distances between the profiles.
  ([vignette](https://bixverse.github.io/genewalkR/articles/diffusion_profiles.html))

### Embeddings

- **[node2vec](https://arxiv.org/abs/1607.00653)** on any edge table.
  ([vignette](https://bixverse.github.io/genewalkR/articles/node2vec.html))
- **[metapath2vec](https://ericdongyx.github.io/papers/KDD17-dong-chawla-swami-metapath2vec.pdf)**
  (and metapath2vec++), the extension of node2vec to heterogeneous graphs. Walks
  follow a metapath over node types, e.g. gene-pathway-gene.
  ([vignette](https://bixverse.github.io/genewalkR/articles/metapath2vec.html))
- **GeneWalk** from
  [Ietswaart et al.](https://genomebiology.biomedcentral.com/articles/10.1186/s13059-021-02264-8),
  original code [here](https://github.com/churchmanlab/genewalk).
  ([vignette](https://bixverse.github.io/genewalkR/articles/genewalk.html))
- **Embedding drift** akin to
  [Jassim et al.](https://www.cell.com/cancer-cell/fulltext/S1535-6108(25)00255-7):
  node2vec over two networks, Procrustes alignment, then find the genes whose
  context differs between the two.
  ([vignette](https://bixverse.github.io/genewalkR/articles/embedding_drift.html))

### Data

Genes, Gene Ontology, Reactome and interactions from STRING, IntAct, SIGNOR,
Reactome and Pathway Commons come as a DuckDB file that downloads on first use.
Updated the package? `reload_db()` fetches the current data release.

## Installation

### r-universe

[r-universe.dev](https://bixverse.r-universe.dev/genewalkR) has pre-compiled
binaries of the latest release, so no Rust needed.

```r
install.packages(
  'genewalkR',
  repos = c('https://bixverse.r-universe.dev', 'https://cloud.r-project.org')
)
```

### From source

That compiles all of the Rust crates from scratch, so you need Rust first.

**macOS and Linux:**

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

**Windows:**

Download and run the installer from [rustup.rs](https://rustup.rs/).

Restart your terminal, check `rustc --version` reports 1.90 or newer, then:

```r
remotes::install_github("bixverse/genewalkR")
```

## How to use the package ... ?

Please check out the [website](https://bixverse.github.io/genewalkR/), it has
the vignettes and the function reference. If you run into issues, please use
GitHub issues.

Working with an LLM coding agent? `install_agent_skill()` drops a genewalkR
skill into your agent set up so it stops guessing at the API. The same skill is
also in [bixverse/skills](https://github.com/bixverse/skills).

## Roadmap

While more complex graph neural networks that use edge and node information are
in vogue at the moment, some simple methods at times tend to do quite well
themselves, while not necessitating massive amounts of (GPU) compute.
metapath2vec and the diffusion profiles are the first steps in that direction:
heterogeneous graphs, still on CPU. A few additional graph-based methods are
also already implemented in [bixverse](https://github.com/GregorLueg/bixverse),
there with more focus on PageRank-based ones and a lot of methods that use kNN
graphs in some colour or shape (specifically for single cell).

## License

Copyright (c) 2025 genewalkR authors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

---

<p align="center">
  <a href="https://github.com/bixverse">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/bixverse/.github/main/profile/assets/bixverse-dark.png">
      <img alt="Part of bixverse" src="https://raw.githubusercontent.com/bixverse/.github/main/profile/assets/bixverse-light.png" width="240">
    </picture>
  </a>
</p>
