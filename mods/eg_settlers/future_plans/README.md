# Evergrowth Settlers Planning

Start with [Kanban](Kanban.md) for current priorities and work in progress.

## Layout

- [Kanban](Kanban.md) tracks work in plain Markdown. Move cards between headings as work progresses. No Obsidian plugin is required.
- `designs/` contains long-form feature specifications and implementation notes. See [profession notes](designs/job_additions.md), [schedules](designs/npc_schedules_design.md), [navigation](designs/proximity_navigation_design.md) and [death mechanics](designs/settler_death_mechanic.md).
- `archive/` preserves the original [roadmap](archive/master_priority_list.md) and [checklist](archive/TODO.md). Their status marks reflect the historical record and may differ from the current code.

## Working with notes

Open this folder in an Obsidian vault, or open the repository as a vault and navigate here. The notes use relative Markdown links so they also work in Git viewers.

Keep each feature's detailed design in `designs/` and link it from its board card. Keep task checklists in the linked design notes. Move finished cards to Done after verification. Update the board when priorities change. The board is the current source of planning status. Reference notes include the [historical roadmap](archive/master_priority_list.md), [checklist](archive/TODO.md) and [NPC schedule design](designs/npc_schedules_design.md).

## Tag colors

The board stores impact colors in its Kanban plugin settings. Edit them in the board settings under Tag colors. Area tags use neutral styling for filtering and grouping.

The [card title stylesheet](styles/card-titles.css) uses normal text colors for links in Kanban cards. To use it in another vault, copy it to `.obsidian/snippets/` and enable it under Settings → Appearance → CSS snippets.

## Size estimates

Size tags estimate relative AI coding work, including tests and integration. They are provisional.

- `#size/S` covers a small addition using existing patterns.
- `#size/M` covers changes across several components.
- `#size/L` covers broader changes with substantial integration or testing.
