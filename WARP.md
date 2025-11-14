# WARP.md

This file provides guidance to WARP (warp.dev) when working with code in this repository.

## Project Overview

This is a Quarto website project using R with renv for dependency management. The site is configured as a blog-style website with a listing page that displays posts from the `posts/` directory. The project uses a custom deployment workflow to GitHub Pages via a separate deployment branch.

## Architecture

- **Quarto Configuration**: `_quarto.yml` defines the website structure with navbar, theme (lumen), and formatting
- **Content Files**: 
  - `index.qmd` - landing page with blog listing functionality
  - `about.qmd` - about page using the "jolla" template
- **Build Output**: Static HTML generated to `_site/` directory
- **R Environment**: Uses renv for package management (activated via `.Rprofile`)
- **Deployment**: Custom shell scripts for git operations and website updates

## Minimum Required Folder Structure

For the website to function properly, you need:

```
.
├── _quarto.yml          # Site configuration
├── index.qmd            # Landing page
├── about.qmd            # About page
├── posts/               # Blog posts directory (REQUIRED)
│   ├── _metadata.yml    # Common settings for all posts
│   └── post-name/       # Each post in its own subdirectory
│       └── index.qmd    # Post content
├── renv/                # R package management (created by renv)
├── .Rprofile            # Auto-activates renv
└── _site/               # Generated output (ignored by git)
```

**Important**: The `posts/` directory must exist for the listing page to render without errors. Each post should be in its own subdirectory under `posts/` with an `index.qmd` file.

## Development Commands

### Building the Site

```bash
# Render the entire website (requires Quarto installed)
quarto render

# Preview the site with live reload
quarto preview

# Render a single document
quarto render index.qmd
```

### Git Operations

The project uses custom SSH key authentication scripts:

```bash
# First time push to set upstream
./git-push-first.sh

# Regular push (uses custom SSH key)
./git-push.sh

# Pull updates
./git-pull.sh
```

**Note**: Update the SSH key path in these scripts (`~/.ssh/your-key-name`) to match your own SSH key.

### Deploying to GitHub Pages

```bash
# Update the static website (switches to deployment branch, copies _site to docs/, commits and pushes)
./update-website.sh "Your commit message"
```

**Important**: The `update-website.sh` script:
1. Switches to the deployment branch (e.g., `gh-pages` or your custom branch name)
2. Copies all content from `_site/` to `docs/`
3. Commits changes with provided message
4. Pushes to remote using SSH authentication

Always ensure the site is freshly rendered before running this script.

**Setup for students**: Update the deployment branch name in `update-website.sh` to match your GitHub Pages configuration.

## R Environment

This project uses renv for R package management:

```r
# Restore R packages (in R console)
renv::restore()

# Snapshot current package state
renv::snapshot()
```

The `.Rprofile` automatically activates renv when opening the project in RStudio.

## File Structure Notes

- Each post should be in its own subdirectory under `posts/` with an `index.qmd` file
- The `posts/_metadata.yml` file contains common settings applied to all posts (like `freeze: true` for computational output)
- Social links in `_quarto.yml` and `about.qmd` contain placeholders (`<your-user-name>`, etc.) that **must be updated** with your information
- The project uses custom SVG icons (`Cc-sa.svg`, `stack-overflow.svg`) stored in the root
- Profile image reference in `about.qmd` should match your actual image filename

## Git Branch Strategy

- Main development happens on the primary branch
- A separate deployment branch contains the deployed static site in the `docs/` folder
- GitHub Pages serves from the `docs/` directory on the deployment branch
- **Students should configure their own deployment branch name** in the deployment script

## SSH Authentication

All git operations use SSH key authentication via custom scripts.

**Setup required**: Update the SSH key path in `git-push.sh`, `git-push-first.sh`, and `git-pull.sh` to match your own SSH key (e.g., `~/.ssh/id_ed25519` or `~/.ssh/id_rsa`).

When working with git, always use the provided shell scripts rather than direct git commands to ensure proper SSH key loading.
