# Homebrew Tap

Personal Homebrew tap for my open source projects.

## Installation

Tap this repository:

```bash
brew tap jcyrus/tap
```

## Available Formulas

### GhostWire

Secure, ephemeral TUI chat client built with Rust and Ratatui.

```bash
brew install ghostwire
```

**Repository:** [jcyrus/GhostWire](https://github.com/jcyrus/GhostWire)

### Spektr

Blazing-fast TUI utility for cleaning development artifacts.

```bash
brew install spektr
```

**Repository:** [jcyrus/spektr](https://github.com/jcyrus/spektr)

### Vacate

Find and kill whatever is squatting on a port. TUI + CLI, zero bloat.

```bash
brew install vacate
```

**Repository:** [jcyrus/vacate](https://github.com/jcyrus/vacate)

### skx

Manage AI agent skills in one place and sync them to every agent.

```bash
brew install skx
```

**Repository:** [jcyrus/skx](https://github.com/jcyrus/skx)

## Usage

After installation, you can run any of the tools directly:

```bash
ghostwire    # Launch GhostWire
spektr       # Launch Spektr
vacate       # Launch Vacate
skx          # Launch skx
nebulavault  # Launch NebulaVault
```

### NebulaVault

High-performance, secure SSH connection manager with GPU-accelerated GUI.

```bash
brew install nebulavault
```

**Repository:** [jcyrus/nebulavault](https://github.com/jcyrus/nebulavault)

### BrowserPort

A cross-platform browser picker utility.

```bash
brew install --cask browserport
```

**Repository:** [jcyrus/browserport](https://github.com/jcyrus/browserport)

## Development

To test formulas locally:

```bash
brew install --build-from-source Formula/<formula>.rb
```

## License

Individual formulas are licensed according to their respective projects (see each formula's license field).
