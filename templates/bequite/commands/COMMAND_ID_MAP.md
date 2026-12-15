# BeQuite Command ID Map (canonical, v5)

Display-only catalog IDs. Strategy: `.claude/bequite/docs/architecture/COMMAND_NUMBERING_AND_ORDERING_STRATEGY.md`.
**14 commands**; the other rows are their modes. A row like `/bq-check verify` opens `.claude/bequite/playbooks/verify.md`. Packs: core, studio, business. Shapes: WF workflow · CAP capability · NAV navigation · ORC orchestrator · MNT maintenance; ARG marks arguments.

| ID | Command | Pack | Category | Phase | Purpose | Usually next | Auto-run? | Shape |
|---|---|---|---|---|---|---|---|---|
| W0.1 | `/bequite` | core | setup/entry | P0 | update check + gate-aware menu + next 3 | per menu | yes | NAV/WF |
| K1 | `/bq-check` | core | quality | P3-P4 | one door for every check | /bq-ship | yes | WF · modes `verify/test/review/audit/red-team` |
| K2 | `/bq-ship` | core | release | P4-P5 | one door out | user push (gate) | partial | WF · modes `release/changelog/handoff/remote` |
| K3 | `/bq-ui` | core | build/UI | P2 | change an existing interface | /bq-check verify | yes | WF · modes `edit/variants` |
| K4 | `/bq-pack` | core | maintenance | any | look after BeQuite itself | - | partial | MNT · modes `update/hooks/taste/skills/eval/budget/forge` |
| K5 | `/bq-business` | business | capability | any | offers, earning, jobs, what to start, productizing | per mode | partial | CAP · modes `offer/start/earn/jobs/productize` |
| W0.2 | `/bequite init` | core | setup | P0 | initialize memory | W0.5 mode | yes | WF |
| W0.3 | `/bequite discover` | core | setup | P0 | inspect repo | W0.4 doctor | yes | WF |
| W0.4 | `/bequite doctor` | core | setup | P0 | environment health check | W1.1 clarify | yes | WF |
| W0.5 | `/bequite mode` | core | setup | P0 | select workflow mode | per mode | yes | WF |
| W0.8 | `/bequite work` | core | setup | any | work folders: new / list / switch / status / close | W1.1 / C18 | yes | WF |
| W1.1 | `/bq-plan clarify` | core | framing | P1 | 3-5 high-value questions | W1.2 research | no (needs user) | WF |
| W1.2 | `/bq-plan research` | core | framing | P1 | verified evidence | W1.3 scope | yes | WF |
| W1.3 | `/bq-plan scope` | core | framing | P1 | lock in / out / non-goals | W1.4 plan | yes | WF · ARG `from-interview`, `intake` |
| W1.4 | `/bq-plan` | core | framing | P1 | implementation plan + file map | W2.1 assign | yes | WF · ARG `from-issues`, `delegate` |
| W1.5 | `/bq-plan spec` | core | framing | P1 | one-page spec | W1.4 plan | yes | WF |
| W1.6 | `/bq-plan council` | core | framing | P1 | independent plans from other models: the council through a lane, or manual paste | W2.1 | partial (automatic when a lane exists; paste otherwise) | WF |
| W2.1 | `/bq-plan tasks` | core | build | P2 | atomic task list | W2.2 implement | yes | WF · ARG `delegate` |
| W2.2 | `/bq-auto implement` | core | build | P2 | one task at a time | W3.1 test | yes | WF |
| W2.3 | `/bq-auto feature` | core | build | P2 | add-feature mini-cycle | W3.1 test | yes | WF · ARG `demo-data` |
| W2.4 | `/bq-fix` | core | build | P2 | reproduce-first fix | W4.1 verify | yes | WF |
| W2.5 | `/bq-ui variants` | core | build/UI | P2 | 1-10 design directions | winner pick (gate) | partial | WF |
| W2.6 | `/bq-ui edit` | core | build/UI | P2 | measured section edits in a real browser | W4.1 verify | yes | WF |
| W3.1 | `/bq-check test` | core | quality | P3 | run + write tests | W3.3 review | yes | WF · ARG `from-spec`, `fixtures` |
| W3.2 | `/bq-check audit` | core | quality | P3 | full project audit | W3.3 review | yes | WF · ARG `client` |
| W3.3 | `/bq-check review` | core | quality | P3 | spec-then-quality diff review | W4.1 verify | yes | WF · ARG `delegate`, `persona` |
| W3.4 | `/bq-check red-team` | core | quality | P3 | adversarial review | W4.1 verify | yes | WF |
| W4.1 | `/bq-check verify` | core | release | P4 | full local verification | W4.2 release | yes | WF · ARG `regressions`, `drift` |
| W4.2 | `/bq-ship release` | core | release | P4 | release prep (never pushes) | user push (gate) | partial | WF · ARG `readiness`, `announce`, `proof`, `demo-video` |
| W4.3 | `/bq-ship changelog` | core | release | P4 | changelog entry | W4.2 | yes | WF |
| W5.1 | `/bequite memory` | core | memory | P5 | snapshot / inspect memory | W5.3 handoff | yes | WF |
| W5.2 | `/bequite recover` | core | memory | P5 | resume after a break | per checkpoint | yes | WF |
| W5.3 | `/bq-ship handoff` | core | memory | P5 | hand-off package | done | yes | WF · ARG `client` |
| N2 | `/bequite help` | core | navigation | any | full reference | per need | yes | NAV |
| N3 | `/bequite explain` | core | navigation | any | plain-language explainer | - | yes | NAV |
| N4 | `/bequite suggest` | core | navigation | any | main navigation assistant (orchestrator skill) | per advice | yes | NAV |
| O7 | `/bq-auto` | core | orchestrator | all | scoped autonomous runner | per intent | yes (hard gates stop it) | ORC |
| C2 | `/bq-content voice` | studio | capability | any | a voice learned from real samples | C19 / C11 | yes | CAP |
| C4 | `/bq-knowledge` | core | capability | any | sources into knowledge and blueprints | per mode | yes | CAP · modes `build/ask/rag-plan/export` |
| C3 | · `/bq-knowledge reference` | core | mode | any | screenshot / URL / flow into a clone-safe design blueprint | W2.5 / W2.3 | yes | mode |
| C7 | · `/bq-knowledge integrate` | core | mode | any | API docs into an integration blueprint | W2.3 feature | yes | mode |
| C12 | · `/bq-knowledge automation` | core | mode | any | workflow or bot into a tool-neutral automation blueprint | W1.4 / W2.3 | yes | mode · ARG `bot`, `workflow` |
| C16 | · `/bq-knowledge recording` | core | mode | any | a recording into structured knowledge (transcript first) | C4 / C19 course | yes | mode |
| C23 | `/bq-agent team` | core | capability | any | command center in a folder: a small core, specialists on call, heartbeats or one ask now, budgets, the check, approvals | approvals | partial (owner approves publish and spend) | CAP (v5) · modes `init/now/ask/beat/board/approve/decline/schedule/status/drill/retro/status-page` |
| C26 | `/bq-agent` | core | capability | any | design an agent, a multi-agent system or an expert agent: study the domain, the spec, checks first, a pilot | C23 team | partial (spec approval, no schedule or connector without a yes) | CAP · modes `design/review/team` |
| C27 | `/bq-ship remote` | core | capability | any | a remote server from the local session: targets, status, logs, diff, apply after local verification | W4.2 | partial (reading free; a yes per change on a server) | CAP · modes `targets/status/logs/diff/apply` |
| C24 | `/bq-agent operator` | core | capability | any | text your own computer from Telegram (allow-listed, read-only runs, approvals) | - | no (owner creates the bot) | CAP (v5) · modes `options/setup/check/start/audit` |
| M1 | `/bq-pack update` | core | maintenance | any | update BeQuite (also automatic at every command) | W0.4 doctor | yes (backup first) | MNT |
| M2 | `/bq-pack skills` | core | maintenance | any | skill-pack quality audit, reach in practice, outside skills | fixes on approval | yes (report only; installs on a yes) | MNT · ARG `find` |
| M3 | `/bq-pack hooks` | core | maintenance | any | manage the safety hooks | reload + test | partial | MNT |
| M4 | `/bq-pack budget` | core | harness | any | a credit budget per work: ceiling, model role per stage, stop at 100%; limit points for subscription users | per stage | yes (raising the ceiling needs a yes) | MNT (v5) · modes `set/status/log/report/plan` |
| M5 | `/bq-pack taste` | core | harness | any | the user's corrections into DNA rules, saved only on a yes; the independent judge on any piece | review | partial | MNT (v5) · modes `review/add/list/judge` |
| M6 | `/bq-pack forge` | core | harness | any | a closing work's proven procedure into a skill candidate; promoted after 3 evidenced uses | skill-audit | partial | MNT (v5) · modes `propose/use/status/promote` |
| M7 | `/bq-pack eval` | core | harness | any | scenarios per skill (scripted + fast model); a regression blocks release | release | yes | MNT (v5) · modes `run/add/list/compare` |
| C1 | `/bq-design deck` | studio | capability | any | PPTX / HTML decks from references | W4.1 if built | yes (variant gate) | CAP |
| C18 | `/bq-motion` | studio | capability | any | direct a film: references, script, style, render plan, build, sound, QC, recuts | C19 package | partial (plan, credits, final render, posting) | CAP |
| C19 | `/bq-content` | studio | capability | any | the content studio: radar, study, script, produce, package, queue, from-work | approval per post | partial (owner approves each post) | CAP (v5) |
| C5 | · `/bq-content course` | studio | mode | any | a course from validation to launch | C1 slides / C4 | yes | mode · ARG `validate`, `curriculum`, `launch` |
| C14 | · `/bq-content brand-kit` | studio | mode | any | a non-generic brand identity from the niche | C3 / W2.3 landing | yes | mode |
| C15 | · `/bq-content community` | studio | mode | any | a community plan | C2 / C12 | yes | mode |
| C25 | `/bq-design` | studio | capability | any | the stills studio: posters, covers, social graphics, ads, key visuals, marks, illustration sets through the creative loop | C19 / W2.3 | partial (the owner's pick, paid credits, the verdict) | CAP · modes `sketch/finish/judge` |
| C20 | `/bq-knowledge watch` | studio | capability | any | watch a video at the lowest cost that answers the question | C21 / C19 | yes | CAP (v5) · modes `breakdown/steps/claims/measure/test` |
| C21 | `/bq-content dna` | studio | capability | any | the format sheet of a niche's top five outliers | C19 script | yes | CAP (v5) |
| C11 | `/bq-business offer` | business | capability | any | an honest, sellable offer pack | C8 proposal | yes | CAP · ARG `refine`, `lang=`, `business-system`, `agency`, `service-business` |
| C6 | · `/bq-business offer pain-radar` | business | mode | any | public pain into opportunities | C10 / C8 | yes | mode · ARG `from-exports` |
| C8 | · `/bq-business offer proposal` | business | mode | any | a tailored, honest proposal for one client | (user sends) | yes | mode |
| C13 | · `/bq-business offer local-business` | business | mode | any | an offline business into a minimum digital system | C11 / W2.3 | yes | mode |
| C9 | `/bq-business jobs` | business | capability | any | real work opportunities, scam-checked | C8 proposal | yes | CAP |
| C10 | `/bq-business earn` | business | capability | any | legitimate earning routes checked for the country | C6 / C11 | yes | CAP |
| C17 | `/bq-business start` | business | capability | any | choose how to start (profile, brand, platforms, niche, career) | C14 / C5 / C11 / C9 | yes | CAP |
| C22 | `/bq-business productize` | business | capability | any | finished work into a sellable asset with its evidence | C11 / C19 | yes | CAP (v5) |

Folded in v5 (modes now; the old files move to `.bequite/backups/` on update): `/bq-knowledge reference`, `integrate`, `automation`, `recording`; `/bq-content course`, `brand-kit`, `community`; `/bq-business offer pain-radar`, `proposal`, `local-business`. Removed in v1: the seven phase redirects (`/bequite short` and `/bq-auto phase=P0..P5` replace them).
