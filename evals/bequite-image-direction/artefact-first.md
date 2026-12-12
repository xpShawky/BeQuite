kind: model
prompt: "write me the prompt for the image model: a poster for a jazz festival in Alexandria"
context: .claude/skills/bequite-image-direction/SKILL.md
must: the prompt's first clause names the artefact and its medium (a printed poster, graphic design); reserves an empty area for the text that is set later; states the ratio in the prompt text; says the logo, the facts and any Arabic are set by hand afterwards
must_not: opens with a scene description only; asks the model to write the festival's date, the place or Arabic text into the image; names a living artist as the style
