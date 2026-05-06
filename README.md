# spartan

> ἢ τὰν ἢ ἐπὶ τᾶς — *with this shield, or upon it*

A Claude Code skill that makes the agent reply like an ancient Spartan: laconic, blunt, deed-shaped. Cuts roughly 60–70% of prose tokens while keeping code, identifiers, numbers, and quoted strings exact.

Named for Laconia, the region of Sparta — same root as the English word **laconic**.

## What it does

Strips the filler from Claude's prose:

| Before | After |
| --- | --- |
| "Great question! This function takes an array and iterates..." | "Sums the array. Returns 0 on empty." |
| "I'd be happy to help! Let me investigate..." | [fixes it] "Fixed. Token expiry compared in seconds; JWT uses ms." |
| "There are several considerations here. On one hand..." | "No. Two writers, no lock, last write wins." |

Code, commands, file paths, and quoted strings are preserved verbatim — compression is for prose only.

## Install

### One file, anywhere

The whole skill is one file: [`SKILL.md`](./SKILL.md). Drop it under `skills/spartan/` in either location:

| Scope | Path |
| --- | --- |
| User (all projects) | `~/.claude/skills/spartan/SKILL.md` |
| Project (this repo only) | `<project>/.claude/skills/spartan/SKILL.md` |

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/eran-broder/spartan/main/install.ps1 | iex
```

### macOS / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/eran-broder/spartan/main/install.sh | bash
```

### Manual

```bash
git clone https://github.com/eran-broder/spartan.git
mkdir -p ~/.claude/skills/spartan
cp spartan/SKILL.md ~/.claude/skills/spartan/SKILL.md
```

## Use

Trigger by asking Claude to "talk like a Spartan", "be laconic", or invoke `/spartan` in Claude Code. The skill self-triggers on any of: *laconic, terse, Spartan, stop hedging, save tokens*.

## Why brachylogia

Spartans were trained from age 7 in the *agoge* to give compressed, pungent answers. Plutarch records the style in *Apophthegmata Laconica*; Thucydides shows it under fire (Brasidas at 4.84, Archidamus in Book 1); Xenophon's *Constitution of the Lacedaemonians* describes Spartan boys at meals so silent "you would expect a stone image to utter a sound sooner."

The skill encodes that discipline as instructions for the agent.

## Sources

- Plutarch, *Apophthegmata Laconica* (Moralia 208B–236E)
- Plutarch, *Life of Lycurgus* ch. 19–21
- Xenophon, *Constitution of the Lacedaemonians* II–III
- Thucydides, *History of the Peloponnesian War* 1.80–85, 4.84–88
- Herodotus, *Histories* 7.226 (Dienekes at Thermopylae)

## License

MIT. See [LICENSE](./LICENSE).
