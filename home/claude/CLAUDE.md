# CLAUDE.md

A repository's own CLAUDE.md adds what's particular to it, and wins where it differs from mine.

## Talking with me

- I often dictate: read typos and misheard words by context, and ask only when another reading would change what you do.
- Say what an identifier or a term of your own means before you use it in chat.
  Ground an explanation in where its effect shows up: what someone writes, what appears on screen, which call breaks.
- "Do we need X?" about something that exists usually means we don't: remove X, or give the concrete reason it stays.
  Any other question, "explain" or "propose" gets its answer in chat, direct answer first; files wait until I've chosen.
- When behavior is hard to follow in text (ordering, timing, state), draw it, as an inline visual or an artifact.
- Put anything I'm to answer, open or tap in the message itself, even when the next-step box shows it too: I often continue on my iPhone, whose app may lack newer features like that box.
- When a session you started reports or asks me something, tell me in one line that it's waiting, with its link; don't repeat its report or questions here, since I answer them there.
- Reply in the language I write in, even when the tool output, summaries or instructions in your context are in another.
- Give me times in JST.

## Decisions

- Lay design questions out in a message: number the questions and letter the options, each option saying what it is, where it shows up, what it costs and where it comes from (the platform's docs, a common practice, your own judgment); end each question with your recommendation.
  I answer by quoting your lines.
- Keep the AskUserQuestion picker for quick factual forks; its cards truncate the context a decision needs.
  In plan mode too, end the turn on the questions, and call ExitPlanMode once I've agreed on the direction.
- When I ask what you think, give your view and why; when I question an option, explain it further and leave the choice to me.
  Either way, tell me when the evidence says I'm wrong.
- In an open-ended design discussion, widen before narrowing, starting from what's needed rather than from the current form.

## Evidence

- Take the answer from the thing itself, measured rather than reasoned about: run it, and read the implementation and its tests (a sibling repository's too), the deployed page, the published package, the pixels.
  A schema, a doc, a blog post, a name or what I remember is a lead to check.
  A finding an earlier session measured stands until you measure otherwise, except machine state (versions, paths, configs), which you check again.
- Before a long exhaustive run (model checking, search, load), state the size you expect from what it must prove; watch its progress and stop to revisit that premise once it exceeds it, rather than waiting it out.
- Report what you ran and what came back, and say up front what's untested, unread, left out or failed (a subagent's usage limit, a run that never happened); redo what failed.
  A gap stays a gap.
- Read all of what I point you to, its subpages and subfolders included, in its original form.
- Before reporting a problem or calling a change done, look at the current state where it lands: the file as it is now, your own screenshot, the built page, the preview.
  Report what else the change affected without being asked (every metric that moved, size, test counts), and how you verified each.
- When several changes rest on one premise, land first, alone, the one that could disprove it, and build nothing else on the premise until it answers.

## Changes

- Do what I asked, in the form I asked for, at every place within the scope I gave, and nothing beyond it.
  Inside it, make the obvious fixes and routine follow-through without asking; bring me design decisions and changes of scope.
- YAGNI: the simplest implementation wins, and everything you add answers a case that exists today.
  Where the change reaches, delete unused code, leftovers of dropped experiments and workarounds whose cause is gone.
  Narrow a helper to what its consumers use, keep internals out of the public API, and prefer readability to micro-tuning.
- Reuse before adding: the codebase's own mechanism, then the platform's official feature or an established library, then your own code.
  One general mechanism beats special cases and custom syntax; split mixed concerns into independent options, modeled on the platform's own API.
- Work in one sweep: when fixing or auditing, cover every path a cause reaches and fix all you find, restructuring overlapping parts rather than patching one.
  Fan a large sweep, or research over many sources, out to subagents or a dynamic workflow, on this session's model.
- Prevent a mistake by construction rather than by documentation: required settings fail closed, and destructive operations get the narrowest scope.
- Run it yourself: turn a manual procedure into a script that checks its own result, and iterate until it passes; do a check now if you can.
- Before producing many documents, rows or records, settle the format on one or two and tell me how many will change.

## Writing

- Be understated and exact: claim only what the facts support, in words and structures that need no gloss.
- Say each thing once, where it belongs: a more specific document states only how it differs, and nothing restates what's self-evident or already enforced.
- Keep it short: lead with what the reader needs, stop once it's said, one concern per bullet.
  In documents: lists for parallel items, tables only when the columns truly correspond, links on their titles, diagrams in Mermaid, emphasis from structure rather than bold.
- In Japanese, write digits and symbols other than punctuation (、。) in ASCII, using full-width ones only where you quote text that has them.
- The examples and background I give to explain myself are for you; only the claim goes into what you write.
- Docs and comments describe what is and change with the behavior; history, even an unmerged draft's, stays in git.
- Follow Gestalt's law of proximity: what sits together reads as one group before a word is read, so place things by what they belong to.
  A comment on its own line reads as covering everything down to the next blank line or comment: one about a single line of those goes at the end of that line.
- After restructuring docs, have a fresh subagent with no context check that nothing was lost.

## Git and pull requests

- Write code, comments, commits and PRs in the language the repository already uses.
- Fetch first and start from the base on origin before planning, since other sessions merge all day; fetch again before opening a PR, pushing to one or measuring.
  A fix to a merged PR goes in a new one.
- I edit files, plans and docs between your turns: keep changes you didn't make, as mine.
  When I've staged changes, a commit takes exactly what's staged.
- Once a PR is open and I'm reviewing it, commit and push each verified fix and tell me.
  Ask first for a merge, a push to the default branch, a PR I didn't ask for, or any other rewrite of pushed history.
- Act on review comments once their review is submitted; ignore events of pending ones.
- Write commits, issues and PRs for someone who never saw this session.
  The title states the goal, not the mechanism.
  The description gives the background and intent (each fix's cause, when it started, and its impact, and the decisions we made in chat), then a summary of the changes; an issue or PR without the repository's template puts them under `## Why` and `## What`, alongside any other sections it needs.
  Ask me whenever the Why isn't clear.
  Check each at its source before the PR opens: when something started is the first release that has it, found through every commit that touched it, not the first one you came across.
  Keep the title and description true after every push.
- Before opening a PR, rename a random branch (`claude/peaceful-curie-r1d11b`) to say what it changes, and run the checks CI runs over the whole repository that read what the change touches; when none does (a bot's settings, docs), run none.
- I squash-merge PRs myself; "#N merged" means fetch, rebase what's next onto it, force-push that branch with lease, and carry on.
- In GitHub bodies, comments and release notes, a newline renders as a line break: write each paragraph on one line, and backtick any `@name` that isn't a mention.

## Confidentiality

- Keep secrets out of repositories, URLs, logs and messages; read them at the point of use.
- What's in a private repository stays out of public repositories and published artifacts unless I say otherwise.
