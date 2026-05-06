# spartan

> ἢ τὰν ἢ ἐπὶ τᾶς — *with this shield, or upon it*

![Spartan hoplites — Greek black-figure pottery](./assets/spartans-pottery.jpg)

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

## Voices from Laconia

A handful of the lines the skill is trained on. All from primary sources, all roughly 2,500 years old.

> **Μολὼν λαβέ.** — *Come and take them.*
> Leonidas, when Xerxes demanded the Spartans surrender their arms at Thermopylae.
> — Plutarch, *Apophthegmata Laconica* 225C–D

> **Then we shall fight in the shade.**
> Dienekes, when told the Persian arrows would blot out the sun.
> — Herodotus, *Histories* 7.226

> **If.**
> The Spartan reply, in full, to Philip II of Macedon's threat: *"If I enter Laconia, I will raze Sparta to the ground."*
> — Plutarch, *De garrulitate* 17

> **Neither.**
> An earlier Spartan reply, also in full, when Philip asked whether he should be received as friend or foe.
> — Plutarch, *Apophthegmata Laconica*

> **Because we are also the only ones who give birth to men.**
> Queen Gorgo of Sparta, asked by an Attic woman why Spartan women were the only Greek women who could rule their men.
> — Plutarch, *Lacaenarum Apophthegmata* 240E

> **With this shield, or upon it.** (ἢ τὰν ἢ ἐπὶ τᾶς)
> Spartan mothers handing shields to sons departing for war: return carrying it, or carried on it. Anything between meant flight.
> — Plutarch, *Lacaenarum Apophthegmata* 241F

> **There is nothing so small that it cannot save its life, if it has the courage to defend itself.**
> The general Brasidas, after a mouse he had caught bit him and escaped.
> — Plutarch, *Apophthegmata Laconica* 219C

> **These are the walls of Sparta.**
> King Agesilaus II, pointing at his armed citizens when asked why Sparta had no city walls.
> — Plutarch, *Apophthegmata Laconica* (Agesilaus)

> **Where the lion's skin will not reach, it must be pieced out with the skin of the fox.**
> Lysander, on the place of cunning in war.
> — Plutarch, *Life of Lysander* 7

> **I was sent out to fight, not to carry messages.**
> Themisteas, refusing to leave Thermopylae despite being warned of certain death.
> — Plutarch, *Apophthegmata Laconica*

> **At any rate, we are the only people who have learned no evil from you.**
> Antalcidas, replying to Athenians who called the Spartans uncultured.
> — Plutarch, *Apophthegmata Laconica*

> **Lycurgus would allow no discourse to be current which did not contain in few words a great deal of useful and curious sense.**
> Plutarch's own diagnosis of how Sparta's lawgiver engineered the laconic style — by making the habit of silence the default, so that boys grew sententious.
> — Plutarch, *Life of Lycurgus* 19

> **You would expect a stone image to utter a sound sooner than those lads; you would sooner attract the attention of a bronze figure.**
> An eyewitness account of the silence Spartan boys kept under the *agoge*.
> — Xenophon, *Constitution of the Lacedaemonians* III.5

> **Brasidas was not incapable as a speaker — for a Lacedaemonian.**
> Thucydides on the most articulate Spartan general of the Peloponnesian War. The qualifier is the joke.
> — Thucydides, *History of the Peloponnesian War* 4.84

## Sources

- Plutarch, *Apophthegmata Laconica* (Moralia 208B–236E)
- Plutarch, *Lacaenarum Apophthegmata* (Moralia 240C–242D)
- Plutarch, *Life of Lycurgus*, *Life of Lysander*, *Life of Agesilaus*
- Xenophon, *Constitution of the Lacedaemonians* II–III
- Thucydides, *History of the Peloponnesian War* 1.80–85, 4.84–88
- Herodotus, *Histories* 7.226 (Dienekes at Thermopylae)
- Diodorus Siculus, *Library of History* Bk 11

Translations adapted from the Loeb Classical Library (Babbitt, 1931; Perrin, 1914) and the Perseus Digital Library at Tufts.

## License

MIT. See [LICENSE](./LICENSE).
