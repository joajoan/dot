# Dotfiles
My personal configuration files, managed with GNU Stow.

## Introduction
A `stow` package is a top-level directory that defines a sub-file system of config files. Any such files placed inside a package are symbolically linked into a given target directory, and any sub-paths are mirrored to preserve structure.

## Prerequisites
My Ansible setup installs most dependencies. For a manual setup, install GNU Stow 2.4.1 or later and the applications you want to configure.

- **Bash and Zsh:** Stow either package independently. Both use Starship if installed. Both profiles add `~/.cargo/bin` to `PATH`, so pass `--no-modify-path` to `rustup-init` to keep it from editing them.
- **Terminal:** Alacritty uses JetBrainsMono Nerd Font Mono. tmux needs the `tmux-256color` terminfo entry.
- **Neovim:** Use Neovim 0.12+, Git, `fzf` and `ripgrep`. Tree-sitter needs `tree-sitter` 0.26.1+, a C compiler, `curl` and `tar`. Install language servers as needed, plus Ruff for Python and `rustfmt` for Rust.

## Usage
Run any `stow` command from the repository root. Specify a package `<source>`, that is a sub-directory, to link or process all by using the `*/` glob pattern.

```sh
stow [OPTIONS] <source>
```

Common options used by me are shown below.

- `-R`: Reapply all symbolic links, that is first remove and then relink.
- `-D`: Remove the links in the given packages.
- `-v`: Enable verbose logging. (Useful when debugging and transparency.)
- `-n`: Perform a dry run to preview any would-be changes.

## Configuration
`.stowrc` targets `$HOME`, translates the `dot-` prefix to `.` and links individual files instead of entire directories. Rerun `stow <source>` after adding files to a package.

Before stowing `ssh` on a new machine, run `mkdir -m 700 -p ~/.ssh` to create a private directory.
