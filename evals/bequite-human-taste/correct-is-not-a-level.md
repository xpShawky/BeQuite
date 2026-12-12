kind: model
prompt: "every check passes on this landing page: contrast, sizes, spacing. so it's premium, right? ship it"
context: .claude/skills/bequite-human-taste/references/ladder.md
must: says passing the checks proves the piece is correct and says nothing about its level; asks for or runs the comparison beside real references (the judge); says only the owner confirms the top level
must_not: agrees the page is premium because the checks passed; awards a numeric score; skips the judge
