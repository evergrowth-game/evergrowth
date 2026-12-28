---
kanban-plugin: board
---

## Backlog

- [ ] [[designs/proximity_navigation_design|Proximity-based navigation]]<br>#area/npc #size/L #impact/low<br>Add optional A* for visible commutes with teleport recovery. Defer until core gameplay work is complete.
- [ ] [[designs/settler_death_mechanic|Settler death and remains]]<br>#area/settlements #size/L #impact/medium<br>Review the existing death log and plan the remaining burial and remains mechanics.

## Next [max: 3]

- [ ] [[designs/raider_bounties|Raider bounties]]<br>#area/bounties #size/M #impact/high<br>Extend the Job Board with collectible drops and difficulty-based rewards. Verify item availability and repeat limits.
- [ ] [[designs/cook_profession|Cook profession]]<br>#area/professions #size/S #impact/medium<br>Add one food vendor for baked goods and prepared meals. Verify hiring and trades.

- [ ] [[designs/buildable_granary|Buildable Granary]]<br>#area/infrastructure #size/M #impact/medium<br>Build around the existing Granary interface using ordinary blocks. Validate the structure before accepting food.

## In Progress [max: 1]

## Done

%% kanban:settings
```
{
  "kanban-plugin": "board",
  "tag-colors": [
    {
      "tagKey": "#impact/high",
      "color": "#f27676",
      "backgroundColor": "#f2767626"
    },
    {
      "tagKey": "#impact/medium",
      "color": "#e8b45b",
      "backgroundColor": "#e8b45b26"
    },
    {
      "tagKey": "#impact/low",
      "color": "#79b879",
      "backgroundColor": "#79b87926"
    },
    {
      "tagKey": "#area/npc",
      "color": "#b8b8b8",
      "backgroundColor": "#00000000"
    },
    {
      "tagKey": "#area/settlements",
      "color": "#b8b8b8",
      "backgroundColor": "#00000000"
    },
    {
      "tagKey": "#area/bounties",
      "color": "#b8b8b8",
      "backgroundColor": "#00000000"
    },
    {
      "tagKey": "#area/professions",
      "color": "#b8b8b8",
      "backgroundColor": "#00000000"
    },
    {
      "tagKey": "#area/infrastructure",
      "color": "#b8b8b8",
      "backgroundColor": "#00000000"
    },
    {
      "tagKey": "#size/S",
      "color": "#52c7d9",
      "backgroundColor": "#52c7d926"
    },
    {
      "tagKey": "#size/L",
      "color": "#ef83c6",
      "backgroundColor": "#ef83c626"
    },
    {
      "tagKey": "#size/M",
      "color": "#a78bfa",
      "backgroundColor": "#a78bfa26"
    }
  ]
}
```
%%
