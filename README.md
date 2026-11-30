# Español del día: Miami Edition

This is a small project I built to help with learning a new language. It gives you a new lesson every day,
using conversation to teach you the language in the context of how it is actually used, as well as key
cultural elements that are important shared context between people who speak the language. You practise
both reading and listening, with the English translation close by to keep you moving through the lesson,
which keeps the cognitive load manageable for everyday use. You can click on any word or highlight any
phrase to see its meaning and any context you need.

This edition is for a beginner who has just moved to Miami. Instead of textbook Spanish or one country's
dialect, it teaches the Spanish you'll actually hear around you, and the people and cultures behind it:
Cuban, Venezuelan, Colombian, Nicaraguan, Puerto Rican, Dominican and more, plus the Spanglish everyone uses.

**How it works, briefly:** each morning a background job on your Mac asks Claude to write the day's
lesson as structured data, built around the words you've marked as unknown and the level you've been
reading at. A local, open-source voice model reads every line aloud, and the lesson opens as a small web
page on your own computer. Your words and progress stay on your Mac.

It's the Miami edition of [Español del día](https://github.com/laurenball/spanish-lessons), which teaches
Buenos Aires Spanish. I've also built [Chinese lessons](https://github.com/laurenball/chinese-lessons) for a
beginner learning Mandarin.

---

## Install it

You need a Mac and a Claude subscription (Pro or Max). The lessons are written by Claude through Claude Code,
Anthropic's app for using Claude on your computer, so they run on the subscription you already have, with
nothing extra to pay. Each lesson uses a little of your plan's usage.

It takes about 10 minutes. Step 2 sets up Claude Code; the installer in step 3 does everything else, and asks
before installing anything.

1. Open **Terminal** (⌘ Space, then type *Terminal*).
2. Install Claude Code and log in. Skip this step if you already use Claude Code.
   - Paste this and press Return:

     ```
     curl -fsSL https://claude.ai/install.sh | bash
     ```

   - Then start Claude Code:

     ```
     ~/.local/bin/claude
     ```

     Follow its steps to log in with your Claude account. When you reach the chat prompt, type `/exit` and
     press Return.
3. Install the app. Paste this and press Return:

   ```
   curl -fsSL https://raw.githubusercontent.com/laurenball/spanish-lessons-miami/main/get.sh | bash
   ```

4. Answer the installer's questions. Depending on what's already on your Mac, it may:
   - install Homebrew, the standard tool for installing software on a Mac. It asks for your Mac password, so
     you need to be an administrator on the Mac. The password isn't shown as you type it.
   - offer to download Kokoro (about 1.5 GB), a free, open-source voice model that runs on your Mac. It sounds
     more natural than the Mac's built-in voices, though it still isn't perfect. It's recommended; if you skip
     it, the app uses the Mac's voices, and you can add Kokoro later by running the installer again.
5. Your lesson page opens at **http://localhost:8645**. Bookmark it. The first lesson takes a minute or two
   to write.

From then on, a reminder offers each day's lesson at 7:00, or when you next use your Mac if it was asleep. You
can also just open the bookmark.

**Good to know**

- The app is installed in a folder called `spanish-lessons-miami` in your home folder. Your words, progress and lessons
  are kept there, on your Mac.
- To update to the latest version, or to retry if something went wrong, run the line from step 3 again. Your
  progress is kept.
- To uninstall, run `~/spanish-lessons-miami/uninstall.sh`, which stops the reminders and the lesson page. You can then
  delete the folder. The Kokoro voice model is stored separately, in `~/.cache/huggingface`.

---

## The story

Sam has just moved from Atlanta to an apartment in Little Havana and is a beginner like you. The others
slow down for Sam and gently correct.

| | Who | What you learn from them |
|---|---|---|
| **Yeni** | Cuban-American from Hialeah, works the ventanita of a café on Calle Ocho | *¿qué bolá?*, *asere*, *mijo*, *guagua*, cafecito culture, Spanglish |
| **Andrés** | Venezuelan from Maracaibo, lives in Doral, Sam's coworker | *chamo*, *pana*, *chévere*, arepas, hallacas |
| **Doña Marta** | Colombian (paisa) from Medellín, the neighbour across the hall | polite *usted*, *qué pena con usted*, *pues*, buñuelos, pandebono |
| *Now and then* | Don Rafa (Cuban, Domino Park), Lissette (Puerto Rican), Óscar (Nicaraguan, uses *vos*), Ramón (Dominican barber), a Haitian neighbour | the rest of Miami |

Scenes are everyday Miami: ordering at the ventanita, Sedano's and Publix, the Metrorail, the beach, the heat
and the hurricanes, parking, the DMV, Noche Buena, the Heat and the Marlins.

## A lesson

- **The conversation**, a minute or two long. Tap **EN** on any line for its English (or **English** for
  all of them). 🔊 plays a line or the whole scene, each character in their own voice.
- Each line says **where it's from** (cubano, venezolano, spanglish…). Local words have a dotted underline,
  and **Neutral** shows the standard Spanish, so you see *¿Qué bolá?* next to *¿Qué tal?*.
- **Tap a word** you don't know to mark it and see what it means in that sentence, and who says it. Select
  several words to ask about a phrase.
- **Jerga del día**: one slang word from the scene, with who uses it, where it comes from, an example and
  how rude it is.
- **Cultura**: a few sentences on the culture behind the scene (the 3:05 cafecito, arepas, Noche Buena,
  dominoes, quinceañeras…), with one phrase to use.
- A short **grammar** note, two questions, and a tiny **writing** task, corrected with explanations and
  how a friend in Miami would say it.
- Words you mark come back in later conversations until you mark them **Learned** in *Mis palabras*, which
  also exports to Anki.
- At the end, **rate the lesson**: 😓 too hard, 👍 just right or 😴 too easy.

From 7:00 each morning a reminder offers the day's lesson: **¡Dale!** opens it, **Más tarde** asks again in
2 hours, **Hoy no** skips today. **☕ Otra conversación** makes another one whenever you want.

### The level moves with you, slowly

It starts at the very beginning (A1) and climbs A1 → A1+ → A2 → A2+ → B1 → B1+ → B2, with longer
conversations and new grammar at each step. It's deliberately slow, because a lesson that's too hard is
worse than one that's a bit easy.

- **Your ratings are the main signal.** In the first 3 weeks, two "too easy" out of three lessons moves up
  a step, and one "too hard" moves down straight away, so it finds your level quickly.
- **After that, a step up takes months:** at least 2 months (more at higher levels) and 30 lessons at the
  level, with few words marked, quiz answers mostly right, few writing corrections and no "too hard"
  ratings. Lessons you skim through don't count.
- **Two "too hard" ratings** in five lessons step back down.
- The current level is shown next to the date.

## Settings

Create `config.json` in the folder to change anything (see `config.example.json`):

```json
{ "morning_hour": 7, "quiet_hour": 22, "snooze_minutes": 120, "start_level": "A1", "voice": "kokoro" }
```

- `morning_hour` / `quiet_hour`: when reminders may appear. `snooze_minutes`: how long **Más tarde** waits.
- `start_level`: where the level starts, e.g. `"A2"` if you already know some Spanish.
- `voice`: `"kokoro"` (the Kokoro voices), `"mac"` (the Mac's own voices) or `"none"`.

Then run the installer again (`~/spanish-lessons-miami/setup.sh`) for the change to take effect.

## How it works

Every half hour a small background job checks whether today's lesson exists; from the morning hour it asks
Claude to write one (as structured data: lines, translations, glossary, slang, culture note, grammar,
questions, writing task) and shows the reminder. Claude Code runs with no tools, so it can only return text
and can't read or change your files. It always uses the Claude subscription you logged in with: the app
removes any API key before calling it, so it never falls back to pay-per-use billing. The voices come from
[Kokoro](https://huggingface.co/hexgrad/Kokoro-82M), an open-source model (Apache 2.0) that runs on your Mac,
offline. Your words, progress and lessons stay on your Mac, in `data/`.

| File | What it does |
|---|---|
| `app/core.py` | The characters, setting and language rules (`LESSON_SYSTEM`), the lesson shape, review spacing, the level ladder (`LEVELS`, `update_level()`), audio |
| `app/server.py` | The local web page and what it asks for: lessons, word explanations, writing feedback, audio |
| `app/check.py` | The half-hourly check: writes the morning lesson and shows the reminder |
| `app/static/index.html` | The whole page, in one file |
| `tts/speak.py` | Turns lines into audio with Kokoro |
| `get.sh` | The one-line install: downloads or updates the app, then runs `setup.sh` |
| `setup.sh`, `install.sh`, `uninstall.sh` | Setup, and turning the background jobs on and off |

Tests: `python3 -m unittest discover -s tests -v`

## Licence

MIT. Kokoro is Apache 2.0.
