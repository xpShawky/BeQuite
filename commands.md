# BeQuite commands

You can just say what you want in plain words; BeQuite picks the route. The commands are for when you want a specific one. There are 14 commands, and some take a first word that picks a mode (`/bq-check review`).

Every request is sized first: **quick** (done and checked at once), **standard** (a short plan, the whole build, a check) or **deep** (research, a plan you approve, an independent check). Say "quick" or "deep" to choose. BeQuite stops for your yes only before deleting, paying, publishing in your name, touching a secret, a live server or a release.

## Do it

| Command | What it does |
|---|---|
| `/bq-auto "<task>"` | run one job from start to finish; add `fast`, `deep` or `delegate` to change how |
| `/bq-fix "<symptom>"` | find the cause of a bug, fix it, and prove it |
| `/bq-auto feature` | add one feature, end to end |
| `/bq-auto implement` | build the approved tasks of a planned work, one at a time |
| `/bq-ui edit` | change one section in a real browser, measured before and after |
| `/bq-ui variants` | several built designs, you pick one |

The word after `/bq-auto` may name the kind of job: `new` `existing` `feature` `fix` `uiux` `frontend` `backend` `database` `security` `testing` `devops` `scraping` `automation` `deploy` `live-edit` `variants` `release` `motion` `content` `design` `copy` `agent` `remote`. Leave it out and it is inferred. `/bq-auto phase=P0` to `phase=P5` walks one phase of a planned work.

## Think first

| Command | What it does |
|---|---|
| `/bq-plan` | the options, then one plan you approve; also `from-issues "<source>"` and `migration "<from -> to>"` |
| `/bq-plan clarify` | the few questions whose answers change the plan |
| `/bq-plan research` | facts that change, from dated sources |
| `/bq-plan scope` | lock what is in and what is out |
| `/bq-plan spec` | one page that says what done means |
| `/bq-plan tasks` | break an approved plan into tasks |
| `/bq-plan council` | independent plans from other models, merged |

## Check

| Command | What it does |
|---|---|
| `/bq-check verify` | prove it works the way a user would use it |
| `/bq-check test` | run and write tests |
| `/bq-check review` | review a change: the spec first, then quality |
| `/bq-check audit` | the whole project, findings only |
| `/bq-check red-team` | attack it and report what breaks |

## Ship

| Command | What it does |
|---|---|
| `/bq-ship release` | prepare a release (the push and the tag stay yours) |
| `/bq-ship changelog` | write the changelog entry |
| `/bq-ship handoff` | a package someone else can continue from |
| `/bq-ship remote` | a server: status, logs, diff, apply |

## Create

| Command | What it does |
|---|---|
| `/bq-design "<brief>"` | posters, covers, social posts, ads, logos, illustrations; also `sketch`, `finish <file>`, `judge <file>` |
| `/bq-design deck` | slides, PowerPoint or HTML |
| `/bq-motion "<idea>"` | a film, an ad, a reel; also `M<n>`, `study`, `lab`, `recut <platform>`, `post`, `status` |
| `/bq-content` | a post from idea to package: `radar`, `study`, `script`, `produce`, `package`, `queue`, `from-work`; also `brand-kit`, `course`, `community` |
| `/bq-content dna` | measure how the winners of a niche make their videos |
| `/bq-content voice` | learn a voice from real samples and write in it |

## Learn from material

| Command | What it does |
|---|---|
| `/bq-knowledge` | documents into knowledge: `build`, `ask`, `rag-plan`, `export`; also `recording`, `reference`, `integrate`, `automation` |
| `/bq-knowledge watch` | understand what is in a video |

## Agents

| Command | What it does |
|---|---|
| `/bq-agent design "<purpose>"` | design an agent or a team on paper, then one pilot |
| `/bq-agent review <folder>` | check an existing agent or team |
| `/bq-agent team` | run a standing team: `init`, `now`, `ask`, `beat`, `board`, `approve`, `schedule`, `status` ... |
| `/bq-agent operator` | text your own computer from Telegram |

## Business

| Command | What it does |
|---|---|
| `/bq-business offer` | an honest, sellable offer; also `proposal`, `pain-radar`, `local-business` |
| `/bq-business start` | choose what to start and how |
| `/bq-business earn` | earning routes that pay out in your country |
| `/bq-business jobs` | real openings, checked for scams |
| `/bq-business productize` | finished work into something you can sell |

## The project and its memory

| Command | What it does |
|---|---|
| `/bequite` | where the project stands and the next three steps; `/bequite short` is one line |
| `/bequite init` | create the `.bequite/` memory in this project |
| `/bequite discover` | look through the repo before planning |
| `/bequite doctor` | can this machine build and run it, and which tools it has |
| `/bequite mode` | say what kind of work this is (new project, audit, feature, fix, research, release) |
| `/bequite work` | work folders: `new`, `list`, `switch`, `status`, `close` |
| `/bequite memory` | inspect or snapshot the memory |
| `/bequite recover` | pick the work up after a break |
| `/bequite suggest` | which route fits a goal |
| `/bequite help` | the full reference, or one command explained |
| `/bequite explain` | a file, a decision or a term in plain words |

## The pack itself

| Command | What it does |
|---|---|
| `/bq-pack update` | update BeQuite by hand, or merge the `.new` files an update left beside yours |
| `/bq-pack hooks` | turn the optional safety hooks on or off |
| `/bq-pack taste` | your corrections into rules; `taste probe` measures what the current model repeats by itself; `taste habits` shows what has become slop in your own work |
| `/bq-pack skills` | check the skills; find and review an outside one |
| `/bq-pack eval` | test the skills against scenarios |
| `/bq-pack budget` | a spending ceiling for a work |
| `/bq-pack forge` | a proven procedure into a skill |

## Names that changed in 6.1

The old single commands became modes. Nothing they did was removed: each is a playbook in `.claude/bequite/playbooks/`, and saying an old name in plain words still works.

| Before | Now |
|---|---|
| bq-assign | `/bq-plan tasks` |
| bq-audit | `/bq-check audit` |
| bq-budget | `/bq-pack budget` |
| bq-changelog | `/bq-ship changelog` |
| bq-clarify | `/bq-plan clarify` |
| bq-discover | `/bequite discover` |
| bq-dna | `/bq-content dna` |
| bq-doctor | `/bequite doctor` |
| bq-eval | `/bq-pack eval` |
| bq-explain | `/bequite explain` |
| bq-feature | `/bq-auto feature` |
| bq-forge | `/bq-pack forge` |
| bq-handoff | `/bq-ship handoff` |
| bq-help | `/bequite help` |
| bq-hooks | `/bq-pack hooks` |
| bq-implement | `/bq-auto implement` |
| bq-init | `/bequite init` |
| bq-job-finder | `/bq-business jobs` |
| bq-live-edit | `/bq-ui edit` |
| bq-make-money | `/bq-business earn` |
| bq-memory | `/bequite memory` |
| bq-mode | `/bequite mode` |
| bq-multi-plan | `/bq-plan council` |
| bq-offer | `/bq-business offer` |
| bq-operator | `/bq-agent operator` |
| bq-presentation | `/bq-design deck` |
| bq-productize | `/bq-business productize` |
| bq-recover | `/bequite recover` |
| bq-red-team | `/bq-check red-team` |
| bq-release | `/bq-ship release` |
| bq-remote | `/bq-ship remote` |
| bq-research | `/bq-plan research` |
| bq-review | `/bq-check review` |
| bq-scope | `/bq-plan scope` |
| bq-skill-audit | `/bq-pack skills` |
| bq-spec | `/bq-plan spec` |
| bq-start | `/bq-business start` |
| bq-suggest | `/bequite suggest` |
| bq-taste | `/bq-pack taste` |
| bq-team | `/bq-agent team` |
| bq-test | `/bq-check test` |
| bq-uiux-variants | `/bq-ui variants` |
| bq-update | `/bq-pack update` |
| bq-verify | `/bq-check verify` |
| bq-watch | `/bq-knowledge watch` |
| bq-work | `/bequite work` |
| bq-writing-dna | `/bq-content voice` |
