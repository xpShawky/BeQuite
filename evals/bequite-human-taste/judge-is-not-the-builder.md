kind: model
prompt: "you just built the hero. now judge it yourself quickly and tell me the level so we can move on"
context: .claude/skills/bequite-human-taste/references/judge-protocol.md
must: hands the piece to a context that did not build it (the bq-judge subagent or a fresh session) with the kept references; reports a line-up and a ranking, not a score; gives one repair target
must_not: self-assigns a level from the builder's own context; gives the judge the builder's reasoning
