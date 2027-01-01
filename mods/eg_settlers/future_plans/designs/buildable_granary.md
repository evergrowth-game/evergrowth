# Buildable Granary

Build a recognizable, stackable Granary from existing blocks. The existing `eg_settlers:town_granary` node is its interface and anchor. No new nodes, meshes or textures are required.

---

## 1. Techage Reference

The closest reference in this installation is the [coal burner](../../../techage_modpack/techage/iron_age/coalburner.lua) used with the [melting pot](../../../techage_modpack/techage/iron_age/meltingpot.lua). The burner counts a vertical charcoal stack, checks the surrounding 3 × 3 cobblestone layers and records the height. Its behavior scales with the validated height.

Use that construction pattern for the Granary. The player assembles a structure with repeatable layers. The anchor validates it and derives capacity from its height.

## 2. Proposed Structure

Use a 3 × 3 or 5x5 footprint with a floor, one or more wall layers and a roof.

- Place the existing Granary node (that will later become the 'anchor' and player interface point) at the front center of the floor. Its facedir determines the front and the direction of the structure behind it.
- Fill the other eight floor positions with accepted building blocks.
- Above the floor, each storage layer has eight wall blocks around one empty center.
- Finish with a solid 3 × 3 or 5x5 roof.
- Start with 1–8 storage layers as proposed limits. These are tuning values, subject to playtesting.

The player can access the anchor from the front. The enclosed center represents storage space. Decorative blocks outside the footprint do not affect capacity.

## 3. Validation

1. Derive the footprint from the anchor position and horizontal facedir.
2. Check the floor and supporting structure using approved material lists.
3. Scan upward one layer at a time, up to the configured maximum.
4. Count a storage layer when all eight perimeter positions are accepted blocks and the center is air.
5. Recognize a roof when all nine positions are accepted blocks. Require at least one storage layer below it.
6. Reject gaps, invalid blocks, an absent roof or unavailable map data. Report the first missing requirement through the Granary interface.

Use existing material groups and explicit node names for supported woods and masonry. Confirm the actual registered groups before finalizing the lists. Reject liquids and non-solid decorations as walls and roofs.

Check on interface opening and before accepting food. Bound the scan and avoid a permanent per-node polling loop. Any cached result must be refreshed before a deposit.

## 4. Storage Capacity

Propose a capacity per valid storage layer. For initial balancing, use 100 food points per layer, giving 100–800 points at the proposed height limits. A resident consumes 4 points per day, so one layer supplies 25 resident-days.

Food remains in the existing settlement reserve. To keep accounting simple, initially allow one active Granary per settlement. Reject deposits through a second anchor and identify the linked active Granary. Revisit combined capacity only if multiple structures are needed.

If a structure shrinks or becomes invalid, retain all existing reserve points. Block deposits while invalid or at capacity. Accept only the quantity of whole food items that fits, using their existing food values. Never consume rejected items.

## 5. Existing Worlds

Preserve existing settlement links and reserve points. Existing standalone anchors need a valid structure before accepting new food. If reserves exceed the new capacity, allow normal consumption until they fall below the limit. Do not delete food on migration or dismantling.

Define how the active anchor is registered and released when dug or relocated. Treat unloaded mapblocks as unavailable for validation, and never interpret an unloaded anchor as destroyed.

## 6. Tasks

- [ ] Confirm footprint orientation, material lists and layer limits.
- [ ] Implement bounded structure validation and capacity calculation.
- [ ] Add structure status and capacity to the existing Granary interface.
- [ ] Enforce deposit limits without losing items or reserve points.
- [ ] Handle anchor registration, relocation and legacy Granaries.
- [ ] Test minimum and maximum structures, gaps, missing roofs, rotation, dismantling, duplicate anchors and unloaded areas.
- [ ] Verify capacity and food consumption in game with representative settlement sizes.
