# Team templates: starting casts (load on demand)

Five starting casts, so a team can run on any purpose, not only content. Each is a seed: start with the core, add an on-call role only when its trigger fires twice and the core could not cover it. For a purpose that fits none of these, design the team first with `bequite-agent-builder`, then bring its spec here.

Model roles follow `.claude/bequite/docs/reference/MODEL_ROLES.md` (strong, balanced, fast). The role file's `model:` field carries the alias the harness needs; the table here names the role. "Up" is where a job goes after one failed check (`bequite-delegation`, `references/routing-and-learning.md`). Tools are the short list the job needs; anything else is left off, because every enabled tool is re-sent on every step.

## Rules every cast shares

1. **Core runs every time; on call runs only on its trigger.** The core is the conductor, one maker and one independent check. In the three-week study a fourteen-role team, with a full lane and 22 rule files, published nothing in its first days; the output that mattered came from one agent with scripts and the owner's eye. Grow from the core; do not start from the full roster.
2. **One independent check per team, named in advance.** It did not make the work, it gets real tools and sources, and it never edits what it checks. It runs before the owner sees anything.
3. **Every maker's brief opens with what the receiver gets.** For content, "After reading this, a <who> can <do or decide what>". For code, "After this change, a <user> can <do what>". For a study, "After these lessons, the team changes <which file>". `NONE` stops the job before any draft.
4. **At most two builders on one piece**, at most three parallel readers, one job at a time otherwise (`.claude/bequite/docs/architecture/ORCHESTRA.md`, section 8).
5. **Web roles have no shell and no secrets; roles with a shell have no web** (`references/security-drill.md`).
6. **The conductor is the session**, never a role file. It picks the profile, checks the budget, briefs, starts one job, records.

## 1. Content desk (posts, threads, newsletters, short scripts)

| Role | Tier | Wakes on | Writes | Model role (up) | Tools |
|---|---|---|---|---|---|
| Conductor | core | the owner starts a run, or a heartbeat | `log/`, the state file | the session | shell for the ledger and scripts |
| Desk | core | ticket `new` or `rejected` (solo lane) | `brief.md` (Reader gets, claims, sources), then `draft.md` | balanced (strong after a rejection on a take or comparison) | Read, Write, Glob, WebSearch, WebFetch |
| Editor | core, **the independent check** | ticket `draft` | `review.md`: verdict, Checked, numbered errors with their origin | strong for anything with numbers about people or companies and every revised draft; balanced for single short items | Read, Write, WebFetch |
| Intake sweep | on call | the first run of the day, or the owner asks | a ranked list of what changed in the field, each with a primary link | fast (balanced on a big release day) | Read, Write, WebSearch, WebFetch |
| Angle finder | on call | after the sweep, once a day | three to five angles nobody has taken, each number from a page it opened | balanced (strong on a big day if the allowance has room) | Read, Write, WebSearch, WebFetch |
| Triage (chief) | on call | inbox items waiting | tickets in a JSON file; dropped items with reasons | fast | Read, Write, Glob |
| Scout plus writer | on call (full lane) | a pinned or high-stakes piece whose research is wider than five sources | the brief, then the draft, as two jobs | fast for the scout, balanced for the writer | as the desk, split |
| Producer | on call | a package needs a visual or a second platform version the desk did not write | `package.md` | fast | Read, Write |
| Reply desk | on call | the owner pastes posts to answer | options per post, never posted | balanced | Read, Write, WebFetch |
| Studio | on call | a passed item is marked for video | script, beats, captions; stops before any render | balanced | Read, Write, Glob |
| Analyst | on call | numbers arrive in `metrics/` | analysis, at most three ideas, routing proposals | balanced (strong for a phase decision) | Read, Write, Glob |
| Watcher | on call | its days, or the owner asks | the moves of the accounts studied, never their words | balanced | Read, Write, WebSearch, WebFetch |

The one independent check: the editor. It runs check 0 first (the reader test), then facts against the sources it opens itself, then risk, then tells, then fit. Scripts run before it: a quote and number matcher, a tell counter, the character count. The ledger already gives it the measured draft length.

## 2. Research desk (a question to answer with sources: a market, a tool choice, a competitor, a rule)

| Role | Tier | Wakes on | Writes | Model role (up) | Tools |
|---|---|---|---|---|---|
| Conductor | core | the owner's question | the plan of readers, the state file | the session | shell for scripts |
| Researcher (desk) | core | a question with fewer than about five sources to read | `research.md`: the neutral question, claims with dated sources, a counts line, gaps marked `UNVERIFIED:` | balanced (strong for synthesis) | Read, Write, WebSearch, WebFetch |
| Fact checker | core, **the independent check** | every research file | `check.md`: each claim confirmed on the page or cut, quotes saved verbatim | strong | Read, Write, WebFetch |
| Readers (`bq-reader`) | on call | more than five sources: batches of five to seven, at most three at once, after one pilot | one notes file per batch, fixed fields | fast | Read, Write, WebSearch, WebFetch |
| Council seat | on call | a one-way decision where two answers are defensible | a cold verdict, read as data | another vendor's flagship, through its own CLI | none on our side (`bequite-delegation`, `references/lanes-and-council.md`) |
| Red team (`bq-red-team`) | on call | the answer will drive money, security or a public claim | the strongest case against it | strong | Read, Write |

The one independent check: the fact checker, on a different context from the researcher. Rewrite the question so it hides the hoped-for answer before research starts, because models mirror the answer a question hints at; the checker compares the answer with the original angle.

## 3. Study desk (courses, playlists, long documents into lessons the team uses)

| Role | Tier | Wakes on | Writes | Model role (up) | Tools |
|---|---|---|---|---|---|
| Conductor | core | the owner sends a course or document | triage table, estimate, the state file | the session | shell for caption and text scripts |
| Learner (map) | core | each batch of five to seven items, after a pilot | one notes file per item: core ideas, techniques, stated numbers, warnings, each with a timestamp or page | fast (balanced for dense or technical material) | Read, Write |
| Synthesiser (reduce) | core | all notes written and spot-checked | `LESSONS.md`: the few ideas that matter here, changes to propose (file, change, evidence, effect, cost), a filter table | balanced | Read, Write |
| Spot checker | core, **the independent check** | every notes file | three random claims per item compared with the raw text line; fix or drop | a script for the match, fast for the reading | Read, Write |
| Frame reader | on call | a moment the words cannot explain (a diagram the speaker points at) | a description of only those seconds | balanced | `bequite-video-intel` |

The one independent check: the spot checker, three claims per item against the source text. Get the words, not the video: captions or text first, frames only for the seconds that need them. Triage titles before any job (full, skim, skip); one general-audience panel once cost 16% of a course for the least value. Every study ends in a filter table (new, already have with the file, not for us, doubtful) and nothing counts as learned until a file the team loads has changed or the idea was rejected with a reason. Vendor courses teach their product: tag who teaches and what they sell. Study has its own ceiling (`references/governor.md`). The full method is in `bequite-researcher` (`references/study-method.md`).

## 4. Build squad (code: features, fixes, migrations of a known shape)

| Role | Tier | Wakes on | Writes | Model role (up) | Tools |
|---|---|---|---|---|---|
| Conductor | core | an approved plan or a ticket | task order, the state file | the session | shell |
| Builder | core | one approved task at a time | the diff, the test run pasted | balanced (strong after a rejection on a judgment call) | Read, Write, Edit, the test command |
| Verifier (`bq-verifier`) | core, **the independent check** | every finished task, after the hand-back, never before | verdict per task: approved, approved with comments, rejected with exact steps | strong | Read, Grep, the test command |
| Planner | on call | a task with no approved plan, or a new architecture | the task pack (`bequite-delegation`, `references/task-pack.md`) | strong | Read, Write |
| Worker (`bq-worker`) | on call | mechanical sweeps: renames, formatting, boilerplate | the change, a count made by script | fast | Read, Write, Edit |
| Docs reader | on call | an unfamiliar library or API | dated notes from the vendor's own docs | fast | Read, Write, WebFetch |
| Red team, security review | on call | auth, payments, secrets, anything public-facing | findings with file and line | strong | Read, Grep |

The one independent check: the verifier with real tests. Rules from the study: the check never runs on a file the builder has not handed back (a check run early rewrote rows under the builder and two fixes pointed at the wrong lines); code patches go through the edit tool, never through shell heredocs; a second builder only for files the first never touches; every count in a report is re-made by a script.

## 5. Design studio (stills, pages, motion frames)

| Role | Tier | Wakes on | Writes | Model role (up) | Tools |
|---|---|---|---|---|---|
| Conductor | core | an approved direction | the frame plan, the state file | the session | shell for gates and renders |
| Picture builder | core | one part at a time, from the approved reference and a layout sketch | the part, its frames, its gate results | balanced (strong for composition calls) | the engine's tools, Read, Write |
| Judge (`bq-judge`) | core, **the independent check** | a part's frames beside the reference | verdict by the human test of `bequite-human-taste` | strong | Read |
| Reference reader | on call | references not yet measured | a frame sheet and measured values | balanced | Read, Write, `bequite-video-intel` |
| Asset builder | on call (second builder, at most) | voice, sound or assets that the picture builder does not touch | the asset and its own gates | balanced | as needed |
| Copy writer | on call | words on screen are not yet written | the lines, checked by the owner first | balanced | Read, Write |

The one independent check: the judge, with our frames beside the reference; a script score is never the verdict. Visual rules from the study: the brief carries the approved reference as images (an agent given only words invents a new world); a real frame reaches the owner within about 15 minutes; one gold scene and one yes before any batch; all notes reach the builder before it starts; gates run inside each part's build, before the part reports; one fix round after the judge, then only what a viewer notices at normal speed. Craft: `bequite-graphic-design`, `bequite-frontend-design-system`, `bequite-motion-director`.

## How a cast becomes a team folder

1. `python scripts/heartbeat.py init --team <folder>` scaffolds the shipped content roles (`templates/team/roles/`).
2. Replace or add role files from the cast above; keep the non-negotiable lines at the top of each (`references/security-drill.md`).
3. Write the niche or purpose line in the team `README.md` and the caps in `budget.json` (the shipped ledger budgets tokens per role per month; the governor's limit points are tracked by the conductor beside it).
4. Run the drill on a dry run before the first real one.

The shipped ledger knows the content states (new, brief, draft, passed). For the other casts, run the on-demand way with the same briefs, checks, records and retro until a ledger for that cast exists (not built yet).
