-- eg_third_party_docs/init.lua
-- Centralized, structured in-game documentation manuals for Evergrowth.

local S = minetest.get_translator("eg_third_party_docs")

if not minetest.get_modpath("doc") then
	return
end

-- ==========================================
-- 1. CATEGORY: Combat & Arsenal
-- ==========================================
doc.add_category("combat", {
	name = "Combat & Arsenal",
	description = "Comprehensive guide to archery, conventional firearms, hi-tech directed-energy weapons, and torch ordnance.",
	build_formspec = doc.entry_builders.text_and_gallery,
})

doc.add_entry("combat", "archery", {
	name = "Archery & Crossbows",
	data = {
		text = "Archery provides silent, reusable projectile combat:\n\n" ..
			"• Wooden Bow:\n" ..
			"Fires standard wooden arrows in an arced trajectory. Arrows have a high probability of dropping on the ground upon hitting a target or surface, allowing them to be retrieved.\n\n" ..
			"• Crossbow:\n" ..
			"A heavy mechanical crossbow with high tensile strength. Fires bolts at high velocity along a flat trajectory, dealing heavy impact damage.\n\n" ..
			"• Maintenance & Repairs:\n" ..
			"Bows and crossbows take wear with each shot and can be repaired using a hammer on an anvil.",
		images = {
			{ image = "bweapons_bows_pack:wooden_bow", imagetype = "item", caption = "Wooden Bow" },
			{ image = "bweapons_bows_pack:arrow", imagetype = "item", caption = "Wooden Arrow" },
			{ image = "bweapons_bows_pack:crossbow", imagetype = "item", caption = "Crossbow" },
			{ image = "bweapons_bows_pack:bolt", imagetype = "item", caption = "Crossbow Bolt" },
		},
	},
})

doc.add_entry("combat", "firearms", {
	name = "Conventional Firearms",
	data = {
		text = "Conventional firearms deliver instantaneous kinetic or explosive ballistic damage using specialized ammunition cartridges:\n\n" ..
			"• Handgun (Pistol):\n" ..
			"A compact semi-automatic sidearm loaded with Pistol Rounds. Excellent for rapid mid-range defense.\n\n" ..
			"• Pump-Action Shotgun:\n" ..
			"Discharges a spread of 5 heavy pellets per blast using Shotgun Shells. Highly effective for stopping close-range attackers.\n\n" ..
			"• Double-Barreled Shotgun:\n" ..
			"Consumes 2 Shotgun Shells simultaneously to unleash a devastating 10-pellet burst with wide spread at point-blank range.\n\n" ..
			"• Hunting Rifle:\n" ..
			"A high-precision long-range rifle using Rifle Rounds. Projectiles pierce through multiple consecutive targets.\n\n" ..
			"• Grenade Launcher:\n" ..
			"Lobs explosive canisters in an arced trajectory using Grenades, dealing area-of-effect blast damage on impact.\n\n" ..
			"• Maintenance:\n" ..
			"Conventional firearms can be repaired on an anvil.",
		images = {
			{ image = "bweapons_firearms_pack:pistol", imagetype = "item", caption = "Handgun" },
			{ image = "bweapons_firearms_pack:shotgun", imagetype = "item", caption = "Pump-Action Shotgun" },
			{ image = "bweapons_firearms_pack:double_barrel", imagetype = "item", caption = "Double-Barreled Shotgun" },
			{ image = "bweapons_firearms_pack:rifle", imagetype = "item", caption = "Hunting Rifle" },
			{ image = "bweapons_firearms_pack:grenade_launcher", imagetype = "item", caption = "Grenade Launcher" },
		},
	},
})

doc.add_entry("combat", "energy_weapons", {
	name = "Hi-Tech Energy Weapons",
	data = {
		text = "Advanced directed-energy and electromagnetic weaponry powered by electrical battery cells:\n\n" ..
			"• Weapon Types:\n" ..
			"  - Laser Gun: Pin-point continuous beam weapon with a 100-meter range (128 shots capacity).\n" ..
			"  - Particle Gun: Rapid-fire projector accelerating charged subatomic particles (64 shots capacity).\n" ..
			"  - Plasma Gun: Heavy projector discharging area-impact bolts of superheated ionized gas (32 shots capacity).\n" ..
			"  - Railgun: Electromagnetic accelerator firing high-velocity Railgun Slugs over extreme distances.\n" ..
			"  - Missile Launcher: Heavy tactical launcher firing self-propelled explosive Missiles.\n\n" ..
			"• Battery Recharging:\n" ..
			"Energy weapons operate on internal electrical charge. To recharge a depleted weapon, hold the weapon and right-click (or sneak + right-click) with a Battery in your inventory, or place them together in any crafting grid.",
		images = {
			{ image = "bweapons_hitech_pack:laser_gun", imagetype = "item", caption = "Laser Gun" },
			{ image = "bweapons_hitech_pack:particle_gun", imagetype = "item", caption = "Particle Gun" },
			{ image = "bweapons_hitech_pack:plasma_gun", imagetype = "item", caption = "Plasma Gun" },
			{ image = "bweapons_hitech_pack:rail_gun", imagetype = "item", caption = "Railgun" },
			{ image = "bweapons_hitech_pack:missile_launcher", imagetype = "item", caption = "Missile Launcher" },
			{ image = "techage:ta4_battery", imagetype = "item", caption = "Techage Battery" },
		},
	},
})

doc.add_entry("combat", "torch_ordnance", {
	name = "Torch Ordnance & Illumination",
	data = {
		text = "Specialized ordnance engineered to illuminate expansive underground chasms and dark cave networks from safety:\n\n" ..
			"• Torch Grenade:\n" ..
			"A compact throwable canister that detonates upon impact, mounting 12 torches across surrounding surfaces.\n\n" ..
			"• Torch Bomb & Mega Torch Bomb:\n" ..
			"Placeable explosive blocks. When ignited with flint and steel, fire, or redstone triggers, they disperse 42 (Bomb) or 162 (Mega Bomb) torches across large caverns.\n\n" ..
			"• Torch Rocket:\n" ..
			"A ground-launched pyrotechnic rocket. Right-click to set its fuse timer; when ignited, it ascends vertically to illuminate high ceilings.\n\n" ..
			"• Torch Crossbow & Utility Bow:\n" ..
			"Handheld ranged tools that fire torches directly onto targeted surfaces across long distances.",
		images = {
			{ image = "torch_bomb:grenade", imagetype = "item", caption = "Torch Grenade" },
			{ image = "torch_bomb:bomb", imagetype = "item", caption = "Torch Bomb" },
			{ image = "torch_bomb:mega_bomb", imagetype = "item", caption = "Mega Torch Bomb" },
			{ image = "torch_bomb:rocket", imagetype = "item", caption = "Torch Rocket" },
		},
	},
})

-- ==========================================
-- 2. CATEGORY: Magic & Enchantment
-- ==========================================
doc.add_category("magic", {
	name = "Magic & Enchantment",
	description = "Guide to mana reserves, utility tomes, elemental staves, arcane combat magic, alchemy, and enchanting.",
	build_formspec = doc.entry_builders.text_and_gallery,
})

doc.add_entry("magic", "mana_pool", {
	name = "Mana & Core Mechanics",
	data = {
		text = "All magical incantations and staves draw from the player's personal mana reserves:\n\n" ..
			"• Mana Reserve & HUD:\n" ..
			"Mana is displayed on the blue HUD bar above your health. Each player begins with a maximum capacity of 200 Mana.\n\n" ..
			"• Natural Regeneration:\n" ..
			"Mana naturally regenerates at a steady rate of +1 Mana every 0.2 seconds (+5 Mana per second). Consuming Mana Potions accelerates this regeneration rate.",
		images = {
			{ image = "mana_icon.png", imagetype = "image", caption = "Mana Reserve" },
			{ image = "gadgets_consumables:potion_mana_regen_01", imagetype = "item", caption = "Mana Potion" },
		},
	},
})

doc.add_entry("magic", "spellbooks", {
	name = "Utility Tomes",
	data = {
		text = "Arcane tomes channel utility spells directly from your mana reserves:\n\n" ..
			"• Tome of Speed (100 Mana):\n" ..
			"Infuses the caster with accelerated movement speed for 60 seconds.\n\n" ..
			"• Tome of Jump (100 Mana):\n" ..
			"Enhances the caster's jump height for 60 seconds.\n\n" ..
			"• Tome of Gravity (100 Mana):\n" ..
			"Reduces gravitational pull on the caster for 60 seconds.\n\n" ..
			"• Tome of Blink (150 Mana):\n" ..
			"Instantly teleports the caster to the targeted surface within 50 meters.\n\n" ..
			"• Tome of Magical Bridge (100 Mana):\n" ..
			"Conjures a 20×3 temporary glowing bridge directly in front of the caster for 30 seconds.\n\n" ..
			"• Tome of Magical Light (100 Mana):\n" ..
			"Transmutes pointed stone into a permanent glowing Magic Lantern node.",
		images = {
			{ image = "gadgets_magic:tome_speed", imagetype = "item", caption = "Tome of Speed" },
			{ image = "gadgets_magic:tome_jump", imagetype = "item", caption = "Tome of Jump" },
			{ image = "gadgets_magic:tome_gravity", imagetype = "item", caption = "Tome of Gravity" },
			{ image = "gadgets_magic:tome_blink", imagetype = "item", caption = "Tome of Blink" },
			{ image = "gadgets_magic:tome_bridge", imagetype = "item", caption = "Tome of Bridge" },
			{ image = "gadgets_magic:tome_light", imagetype = "item", caption = "Tome of Light" },
		},
	},
})

doc.add_entry("magic", "staves", {
	name = "Elemental & Utility Staves",
	data = {
		text = "Staves focus magical energy into terrain alteration and low-cost spellcasting:\n\n" ..
			"• Druid's Staff (64 uses):\n" ..
			"Revitalizes barren ground by advancing blocks through geological stages (Stone → Cobble → Gravel → Sand → Dirt → Grass) and sprouting wild flora.\n\n" ..
			"• Staff of Earth (64 uses):\n" ..
			"Excavates stone, ore, and soil in a 3×3 cube radius in a single cast.\n\n" ..
			"• Combat Staves (Fireball, Ice Shard, Electrosphere):\n" ..
			"Cast elemental offensive spells at reduced mana costs (10–15 Mana) using staff durability.\n\n" ..
			"• Staff Maintenance:\n" ..
			"Combine any damaged staff with a Februm Crystal in any crafting grid to restore its durability.",
		images = {
			{ image = "gadgets_magic:staff_druid", imagetype = "item", caption = "Druid's Staff" },
			{ image = "gadgets_magic:staff_earth", imagetype = "item", caption = "Staff of Earth" },
			{ image = "bweapons_magic_pack:staff_fireball", imagetype = "item", caption = "Staff of Fireball" },
			{ image = "magic_materials:februm_crystal", imagetype = "item", caption = "Februm Crystal" },
		},
	},
})

doc.add_entry("magic", "tomes", {
	name = "Arcane Combat Tomes",
	data = {
		text = "Spell tomes channel concentrated offensive elemental spells directly from player Mana with zero item wear:\n\n" ..
			"• Tome of Fireball (35 Mana):\n" ..
			"Launches an explosive sphere of fire that detonates on impact, burning targets and igniting flammable surfaces.\n\n" ..
			"• Tome of Ice Shard (25 Mana):\n" ..
			"Fires piercing glacial spikes that damage and slow enemies.\n\n" ..
			"• Tome of Electrosphere (40 Mana):\n" ..
			"Conjures a volatile lightning orb that shocks targets with heavy electrical damage.",
		images = {
			{ image = "bweapons_magic_pack:tome_fireball", imagetype = "item", caption = "Tome of Fireball" },
			{ image = "bweapons_magic_pack:tome_iceshard", imagetype = "item", caption = "Tome of Ice Shard" },
			{ image = "bweapons_magic_pack:tome_electrosphere", imagetype = "item", caption = "Tome of Electrosphere" },
		},
	},
})

doc.add_entry("magic", "enchanting", {
	name = "Enchanting & Grindstones",
	data = {
		text = "Enhance tools, weapons, and armor with magical attributes:\n\n" ..
			"• Enchanting Table:\n" ..
			"Place the item you wish to enchant into the table's slot, and insert Mese Crystals (default:mese_crystal) as currency to pay the enchantment cost.\n\n" ..
			"• Bookshelf Surrounding Placement:\n" ..
			"Surround the Enchanting Table with Bookshelves (default:bookshelf) to increase available enchantment levels. To unlock maximum level 30 enchantments, place up to 15 bookshelves within a 2-block radius.\n\n" ..
			"• The Grindstone:\n" ..
			"Place any enchanted item into a Grindstone to strip its enchantments and return the item to its clean base state.",
		images = {
			{ image = "x_enchanting:table", imagetype = "item", caption = "Enchanting Table" },
			{ image = "default:bookshelf", imagetype = "item", caption = "Bookshelf" },
			{ image = "default:mese_crystal", imagetype = "item", caption = "Mese Crystal" },
			{ image = "x_enchanting:grindstone", imagetype = "item", caption = "Grindstone" },
		},
	},
})

-- ==========================================
-- 3. CATEGORY: Survival & Health
-- ==========================================
doc.add_category("survival", {
	name = "Survival & Health",
	description = "Guide to armor sets, hunger and nutrition, diving gear, and death recovery.",
	build_formspec = doc.entry_builders.text_and_gallery,
})

doc.add_entry("survival", "armor", {
	name = "Armor & Protection",
	data = {
		text = "Equipping protective armor mitigates incoming physical and projectile damage:\n\n" ..
			"• Armor Slots & Materials:\n" ..
			"Equip Helmets, Chestplates, Leggings, Boots, and Shields crafted from Wood, Cactus, Steel, Bronze, Diamond, Gold, Crystal, and Nether.\n\n" ..
			"• Damage Absorption:\n" ..
			"The armor HUD bar indicates your total damage absorption percentage. Armor degrades as it absorbs hits and can be repaired at an anvil.",
		images = {
			{ image = "3d_armor:helmet_steel", imagetype = "item", caption = "Steel Helmet" },
			{ image = "3d_armor:chestplate_steel", imagetype = "item", caption = "Steel Chestplate" },
			{ image = "3d_armor:leggings_steel", imagetype = "item", caption = "Steel Leggings" },
			{ image = "3d_armor:boots_steel", imagetype = "item", caption = "Steel Boots" },
			{ image = "shields:shield_steel", imagetype = "item", caption = "Steel Shield" },
		},
	},
})

doc.add_entry("survival", "hunger", {
	name = "Hunger & Nutrition",
	data = {
		text = "Managing your stamina and nutrition is vital for wilderness survival:\n\n" ..
			"• Hunger Bar & Saturation:\n" ..
			"Physical activities (running, mining, fighting) deplete your hunger bar. Eating cooked foods restores hunger points and saturation.\n\n" ..
			"• Starvation Damage:\n" ..
			"If your hunger bar fully depletes to zero, your character will begin suffering continuous starvation damage until food is consumed.",
		images = {
			{ image = "farming:bread", imagetype = "item", caption = "Bread" },
			{ image = "mobs:meat", imagetype = "item", caption = "Cooked Meat" },
		},
	},
})

doc.add_entry("survival", "diving", {
	name = "Diving & Marine Gear",
	data = {
		text = "Subterranean lakes and ocean trenches require specialized diving equipment:\n\n" ..
			"• Compressed Air Tanks:\n" ..
			"Equip Single, Double, or Triple steel air tanks to extend your underwater breathing supply for prolonged marine exploration.\n\n" ..
			"• Air Compressor:\n" ..
			"Use an air compressor machine to refill depleted air tanks with breathable air.",
		images = {
			{ image = "airtanks:steel_tank", imagetype = "item", caption = "Air Tank" },
			{ image = "airtanks:compressor", imagetype = "item", caption = "Compressor" },
		},
	},
})

doc.add_entry("survival", "death_compass", {
	name = "Death Recovery",
	data = {
		text = "Recovering equipment after death:\n\n" ..
			"• Death Compass:\n" ..
			"Upon respawning after death, holding a Death Compass will cause its needle to point directly toward the exact coordinates of your last death site, helping you retrieve lost items.",
		images = {
			{ image = "death_compass:dir0", imagetype = "item", caption = "Death Compass" },
		},
	},
})

-- ==========================================
-- 4. CATEGORY: Vehicles & Travel
-- ==========================================
doc.add_category("vehicles", {
	name = "Vehicles & Travel",
	description = "Guide to driving automobiles, flying aircraft, sailing watercraft, refueling, and transit networks.",
	build_formspec = doc.entry_builders.text_and_gallery,
})

doc.add_entry("vehicles", "controls_fuel", {
	name = "Controls & Engine Fueling",
	data = {
		text = "Motorized vehicles share unified driving mechanics and fuel sources:\n\n" ..
			"• Vehicle Controls:\n" ..
			"  - W: Accelerate / Throttle Forward\n" ..
			"  - S: Brake / Reverse\n" ..
			"  - A / D: Steer Left / Right\n" ..
			"  - Space: Ascend (Planes/Helicopters) or Surface (Submarines)\n" ..
			"  - Shift (Sneak): Descend / Submerge\n\n" ..
			"• Accepted Fuels:\n" ..
			"Engines accept Biofuel (biofuel:fuel_can, biofuel:bottle_fuel) or Techage Gasoline (techage:ta3_canister_gasoline, techage:ta3_barrel_gasoline). Right-click the vehicle with fuel in hand to refuel.",
		images = {
			{ image = "biofuel:fuel_can", imagetype = "item", caption = "Biofuel Canister" },
			{ image = "techage:ta3_canister_gasoline", imagetype = "item", caption = "Techage Gasoline" },
		},
	},
})

doc.add_entry("vehicles", "automobiles", {
	name = "Automobiles",
	data = {
		text = "Evergrowth features 9 distinct motor vehicle models for overland travel:\n\n" ..
			"• Available Models:\n" ..
			"  - Roadster: Classic open-top high-speed cruiser.\n" ..
			"  - Dune Buggy: Off-road vehicle built for rough terrain.\n" ..
			"  - Catrelle: Durable utility vehicle with ample trunk storage.\n" ..
			"  - Coupe: Balanced everyday passenger vehicle.\n" ..
			"  - DeLorean: Iconic high-performance vehicle.\n" ..
			"  - Motorcycle & Vespa: Agile two-wheeled transport for narrow paths.\n" ..
			"  - Trans Am: High-torque muscle car.\n" ..
			"  - Beetle: Compact vintage city car.",
		images = {
			{ image = "automobiles_roadster:roadster", imagetype = "item", caption = "Roadster" },
			{ image = "automobiles_trans_am:trans_am", imagetype = "item", caption = "Trans Am" },
			{ image = "automobiles_beetle:beetle", imagetype = "item", caption = "Beetle" },
			{ image = "automobiles_delorean:delorean", imagetype = "item", caption = "DeLorean" },
		},
	},
})

doc.add_entry("vehicles", "aircraft", {
	name = "Aircraft & Flight",
	data = {
		text = "Aviation allows rapid aerial navigation over long distances:\n\n" ..
			"• Piper Super Cub:\n" ..
			"A versatile bush plane capable of short takeoff and landing on rough wilderness airstrips.\n\n" ..
			"• Piper Cherokee PA-28:\n" ..
			"A reliable low-wing four-seater aircraft built for stable long-distance transit.\n\n" ..
			"• Hidroplane (Seaplane):\n" ..
			"Fitted with pontoons for taking off and landing on ocean and lake surfaces.\n\n" ..
			"• Helicopter:\n" ..
			"Vertical takeoff and landing aircraft capable of hovering in place.",
		images = {
			{ image = "supercub:supercub", imagetype = "item", caption = "Super Cub" },
			{ image = "pa28:pa28", imagetype = "item", caption = "PA-28 Cherokee" },
			{ image = "hidroplane:hidro", imagetype = "item", caption = "Hidroplane" },
			{ image = "heli:heli", imagetype = "item", caption = "Helicopter" },
		},
	},
})

doc.add_entry("vehicles", "watercraft", {
	name = "Watercraft & Diving",
	data = {
		text = "Watercraft provide marine navigation and deep-sea exploration:\n\n" ..
			"• Motorboat:\n" ..
			"High-speed engine-driven boat for skimming across rivers and oceans.\n\n" ..
			"• Nautilus Submarine:\n" ..
			"Advanced submersible vessel. Use Space and Shift to control dive depth and surface safely.",
		images = {
			{ image = "motorboat:boat", imagetype = "item", caption = "Motorboat" },
			{ image = "nautilus:boat", imagetype = "item", caption = "Nautilus Submarine" },
		},
	},
})

doc.add_entry("vehicles", "elevators_teleport", {
	name = "Elevators & Teleportation",
	data = {
		text = "Stationary transit networks for vertical and long-distance travel:\n\n" ..
			"• Travelnet Elevators:\n" ..
			"Multistory elevator cabins that move vertically between designated floors with automated sliding elevator doors.\n\n" ..
			"• Telemosaic Teleportation:\n" ..
			"Point-to-point instantaneous transit using keyed Telemosaic beacons placed at distant settlement hubs.",
		images = {
			{ image = "travelnet:elevator", imagetype = "item", caption = "Elevator" },
			{ image = "telemosaic:key", imagetype = "item", caption = "Telemosaic Key" },
		},
	},
})

-- ==========================================
-- 5. CATEGORY: Farming & Wildlife
-- ==========================================
doc.add_category("farming_wildlife", {
	name = "Farming & Wildlife",
	description = "Guide to agriculture, specialized farm tools, animal husbandry, and wilderness threats.",
	build_formspec = doc.entry_builders.text_and_gallery,
})

doc.add_entry("farming_wildlife", "soil_crops", {
	name = "Soil Hydration & Crops",
	data = {
		text = "Cultivating crops provides food for settlements and cooking:\n\n" ..
			"• Soil Tilling:\n" ..
			"Use a hoe to till grass or dirt into farm soil. Soil requires a water source within 3 blocks horizontally to remain hydrated. Unwatered soil will dry out into standard dirt.\n\n" ..
			"• Fertilizer:\n" ..
			"Apply Bonemeal to growing crops to immediately accelerate their growth to harvest maturity.",
		images = {
			{ image = "farming:hoe_steel", imagetype = "item", caption = "Steel Hoe" },
			{ image = "bonemeal:bonemeal", imagetype = "item", caption = "Bonemeal" },
			{ image = "farming:wheat", imagetype = "item", caption = "Wheat" },
		},
	},
})

doc.add_entry("farming_wildlife", "farmtools", {
	name = "Specialized Farm Tools",
	data = {
		text = "Specialized tools significantly improve agricultural productivity:\n\n" ..
			"• Sickles:\n" ..
			"Quickly clear wild grass, weeds, and underbrush without damaging soil.\n\n" ..
			"• Scythes:\n" ..
			"Wide-area harvesting tool. Swings across large crop fields to harvest all fully mature crops simultaneously in a single strike.\n\n" ..
			"• Rakes:\n" ..
			"Tills large circular plots of soil at once for rapid farmland expansion.",
		images = {
			{ image = "farmtools:sickle_steel", imagetype = "item", caption = "Steel Sickle" },
			{ image = "farmtools:scythe_steel", imagetype = "item", caption = "Steel Scythe" },
			{ image = "farmtools:rake_steel", imagetype = "item", caption = "Steel Rake" },
		},
	},
})

doc.add_entry("farming_wildlife", "animals", {
	name = "Animal Husbandry",
	data = {
		text = "Taming and breeding livestock sustains your settlement's food and material reserves:\n\n" ..
			"• Taming Foods:\n" ..
			"  - Cows & Sheep: Feed Wheat to tame.\n" ..
			"  - Chickens: Feed Seeds to tame.\n" ..
			"  - Horses: Feed Wheat or Apples to tame (place a Saddle to ride).\n\n" ..
			"• Breeding Pairs:\n" ..
			"Feeding a tamed pair of the same species will initiate breeding and produce offspring.",
		images = {
			{ image = "farming:wheat", imagetype = "item", caption = "Wheat" },
			{ image = "farming:seed_wheat", imagetype = "item", caption = "Wheat Seed" },
			{ image = "default:apple", imagetype = "item", caption = "Apple" },
			{ image = "mobs:saddle", imagetype = "item", caption = "Saddle" },
		},
	},
})

doc.add_entry("farming_wildlife", "threats_raiders", {
	name = "Hostile Monsters & Raiders",
	data = {
		text = "Threats encountered throughout the world:\n\n" ..
			"• Subterranean & Night Monsters:\n" ..
			"Hostile creatures spawn in low light conditions inside caves and across the surface at night.\n\n" ..
			"• Raiders & Plunderers:\n" ..
			"Hostile raider factions (Pirates, Stick Plunderers, Crossbow Plunderers, and Flask Plunderers) spawn in ruined structures near valuable loot chests (booty nodes). They actively detect players within 20 blocks and attack using melee weapons, crossbow bolts, or explosive flasks. Defeating them yields Gold Lumps.",
		images = {
			{ image = "raiders:bootynode", imagetype = "item", caption = "Ruin Booty Node" },
			{ image = "default:gold_lump", imagetype = "item", caption = "Gold Lump" },
		},
	},
})

-- ==========================================
-- 6. CATEGORY: Industry & Automation
-- ==========================================
doc.add_category("techage_industry", {
	name = "Industry & Automation",
	description = "Overview primer for Techage developmental stages and power distribution. Detailed machine blueprints are accessed in-game via the TA Construction Board.",
	build_formspec = doc.entry_builders.text_and_gallery,
})

doc.add_entry("techage_industry", "techage_stages", {
	name = "Techage Developmental Stages",
	data = {
		text = "Techage advances through 5 progressive technological eras:\n\n" ..
			"• TA1: Iron Age:\n" ..
			"Early mechanical processing: Coal burners, gravel sieves, hammers, hoppers, and basic ore smelting.\n\n" ..
			"• TA2: Steam Age:\n" ..
			"Mechanical power: Steam boilers, engines, and drive axles that mechanically power early ore crushers and machinery.\n\n" ..
			"• TA3: Oil Age:\n" ..
			"Fossil fuels and electricity: Oil extraction, distillation towers (producing bitumen, fuel oil, naphtha, gasoline, and gas), generators, electrical wiring, and oil transport railways.\n\n" ..
			"• TA4: Present:\n" ..
			"Electronics and renewables: Wind generators, solar panels, high-voltage transformers, battery storage buffers, silicon wafers, and programmable logic controllers.\n\n" ..
			"• TA5: Future:\n" ..
			"Advanced technology: Baborium alloy processing, spatial teleportation, and artificial intelligence automation.\n\n" ..
			"• Comprehensive In-Game Blueprints:\n" ..
			"Craft and place the TA Construction Board (techage:construction_board_EN) in the world. Right-click the board to access complete, multi-page interactive technical schematics, machine assembly diagrams, and detailed wiring guides for every machine across all 5 ages.",
		images = {
			{ image = "techage:construction_board_EN", imagetype = "item", caption = "TA Construction Board" },
			{ image = "techage:ta4_battery", imagetype = "item", caption = "TA4 Battery" },
		},
	},
})

doc.add_entry("techage_industry", "power_grids", {
	name = "Power Grids & Distribution",
	data = {
		text = "Managing electricity across industrial plants:\n\n" ..
			"• Generators & Consumers:\n" ..
			"Power is generated by steam turbines, oil generators, wind turbines, and solar arrays. Machines draw active power from the grid.\n\n" ..
			"• Battery Storage Buffers:\n" ..
			"Industrial battery banks store excess power during peak generation and buffer power fluctuations under heavy machinery loads.\n\n" ..
			"• Transformers:\n" ..
			"Couple multiple sub-networks and regulate voltage distribution across large factories.\n\n" ..
			"• Interactive Schematics:\n" ..
			"Consult the TA Construction Board (techage:construction_board_EN) for network topology diagrams and transformer layout guidelines.",
		images = {
			{ image = "techage:construction_board_EN", imagetype = "item", caption = "TA Construction Board" },
			{ image = "techage:ta4_battery", imagetype = "item", caption = "Battery Storage" },
		},
	},
})

-- ==========================================
-- 7. CATEGORY: Space & Starships
-- ==========================================
if minetest.get_modpath("other_worlds") or minetest.get_modpath("vacuum") or minetest.get_modpath("jumpdrive") then
	doc.add_category("space_exploration", {
		name = "Space & Starships",
		description = "Guide to vacuum survival, celestial orbital realms, asteroid mining, and jumpdrive-powered starship engineering.",
		build_formspec = doc.entry_builders.text_and_gallery,
	})

	if minetest.get_modpath("vacuum") or minetest.get_modpath("spacesuit") then
		doc.add_entry("space_exploration", "vacuum_survival", {
			name = "Vacuum Survival & Life Support",
			data = {
				text = "The upper atmosphere (above Y = 1,000) transitions into a deadly vacuum:\n\n" ..
					"• Vacuum Hazards:\n" ..
					"Exposure to vacuum causes rapid suffocation damage unless protected by a complete, pressurized spacesuit.\n\n" ..
					"• Spacesuit Equipment:\n" ..
					"Equip a Spacesuit Helmet, Chestplate with Air Tanks, Leggings, and Boots in your 3D Armor inventory. The integrated air tanks supply breathable oxygen in vacuum and deep underwater.\n\n" ..
					"• Low Gravity:\n" ..
					"Gravitational pull in orbital space (Y >= 1,000) is reduced to 35% of terrestrial gravity. Be cautious when leaping across asteroid voids.\n\n" ..
					"• Autonomous Constructs:\n" ..
					"Clay Golems and Combat Drones (eg_constructs) do not require oxygen and are naturally immune to vacuum damage.",
				images = {
					{ image = "spacesuit:helmet", imagetype = "item", caption = "Spacesuit Helmet" },
					{ image = "spacesuit:chestplate", imagetype = "item", caption = "Pressurized Suit" },
					{ image = "spacesuit:pants", imagetype = "item", caption = "Spacesuit Pants" },
					{ image = "spacesuit:boots", imagetype = "item", caption = "Spacesuit Boots" },
				},
			},
		})
	end

	if minetest.get_modpath("spacesuit_tweaks") or minetest.get_modpath("jumpdrive_tweaks") then
		doc.add_entry("space_exploration", "eva_and_navigation", {
			name = "Thrusters, Beacons & Waypoints",
			data = {
				text = "Getting around in space:\n\n" ..
					"• EVA Thruster:\n" ..
					"Hold this item while in space (Y >= 1,000) to maneuver:\n" ..
					"  - Space: Fly up or slow down your fall. Use in bursts.\n" ..
					"  - Shift (Sneak): Fly down\n" ..
					"  - WASD: Move around in the air\n" ..
					"  - Left-Click: Quick boost forward\n" ..
					"  - Right-Click: Refuel propellant tank from inventory using Compressed Air (Air Bottles or Air Tanks).\n" ..
					"  - Crafting Grid: Place worn thruster + Air Bottle or Air Tank in crafting grid to recharge.\n" ..
					"  Auto-refuels from inventory when depleted if air bottles or air tanks are present.\n\n" ..
					"• Ship Beacon:\n" ..
					"Place this on your ship so you don't lose it in space. Right-click to set a channel and name. It puts a waypoint on your screen showing the direction and distance to your ship from anywhere in space.\n\n" ..
					"• Quantum Tether:\n" ..
					"An emergency return tool. Right-click to pick a ship beacon, then sneak + right-click to teleport back to that beacon.",
				images = {
					{ image = "spacesuit_tweaks:eva_thruster", imagetype = "item", caption = "EVA Thruster" },
					{ image = "jumpdrive_tweaks:beacon", imagetype = "item", caption = "Ship Beacon" },
					{ image = "jumpdrive_tweaks:quantum_tether", imagetype = "item", caption = "Quantum Tether" },
				},
			},
		})
	end

	if minetest.get_modpath("other_worlds") then
		doc.add_entry("space_exploration", "celestial_bodies", {
			name = "Celestial Realms & Asteroid Mining",
			data = {
				text = "Orbital space contains vast asteroid clusters, planetary rings, and planetary moons:\n\n" ..
					"• Orbital Layers:\n" ..
					"- Terrestrial Atmosphere: Y = -30,000 to 999\n" ..
					"- Orbital Asteroid Belt: Y = 1,000 to 3,500 (Rich Ore Asteroids, Comet Ice)\n" ..
					"- Moon / Satellite Orbit: Y = 4,000 to 6,500 (Craters, Moon Dust, Basalt)\n" ..
					"- Red Planet / Mars Orbit: Y = 7,000 to 9,500\n\n" ..
					"• Comet Ice:\n" ..
					"Mined from glacial asteroids. Comet ice can be melted in Techage furnaces or industrial cookers into pure liquid water.\n\n" ..
					"• Enriched Asteroid Ores:\n" ..
					"Asteroid cores contain dense deposits of Diamond, Mese Crystals, Gold, Egerum, Februm, Copper, Tin, Iron, and Coal.",
				images = {
					{ image = "asteroid:dust", imagetype = "item", caption = "Asteroid Dust" },
					{ image = "other_worlds_tweaks:rich_diamond_ore", imagetype = "item", caption = "Rich Diamond Ore" },
					{ image = "other_worlds_tweaks:comet_ice", imagetype = "item", caption = "Comet Ice" },
				},
			},
		})
	end

	if minetest.get_modpath("jumpdrive") then
		doc.add_entry("space_exploration", "starship_construction", {
			name = "Spacecraft Materials & Hull Spine",
			data = {
				text = "Starships are built around a central structural backbone and validated dynamically upon hyperjump:\n\n" ..
					"• Backbone Proximity Envelope:\n" ..
					"All spacecraft blocks must be connected to the Jumpdrive backbone and within the configured capture radius (5 nodes by default) of a connected Jumpdrive Backbone, Engine, or Fuel Port. Run structural backbone lines along wings, booms, and extended hulls to keep distant sections connected.\n\n" ..
					"• Surface Launch Boundary:\n" ..
					"Place jumpdrive_tweaks:ship_stand blocks at the bottom of the ship's landing feet, all at the same height and one node above the launchpad. The stands move with the ship; blocks below their row, including the launchpad, stay behind. Keep the engine and backbone above the stands. Surface launches require at least one valid stand.\n\n" ..
					"• Acceptable Building Materials:\n" ..
					"  - Metals & Structural Blocks: Steel, copper, bronze, gold, tin, obsidian blocks (*_block), building_blocks, and basic_materials.\n" ..
					"  - Masonry: Stone bricks (*brick), cobblestone (*cobble), stairs, and walls.\n" ..
					"  - Transparency: Glass (*glass), obsidian glass, and window panes (group:pane).\n" ..
					"  - Timber & Interior: Crafted wood planks (*_wood, *_plank, *_floor), doors, gates, chests, beds, vessels, carpets, and wool.\n" ..
					"  - Space & Industrial Systems: All Jumpdrive components, TechAge machines, solar panels, inverters, accumulators, cables, pipes, and tanks.\n\n" ..
					"Disconnect any TechAge fuel pipes or electrical cables connecting the ship to ground infrastructure before launch. Onboard pipes and cables can travel with the ship.\n\n" ..
					"• Excluded Planetary Terrain (Left Behind on Surface):\n" ..
					"Natural raw stone, dirt, sand, gravel, clay, wild tree logs (groups.tree), leaves, natural ice, surface water, and lava cannot be jumped and are safely filtered out, allowing starships to land on planetary terrain without cutting chunks out of the planet.",
				images = {
					{ image = "jumpdrive:engine", imagetype = "item", caption = "Jumpdrive Engine" },
					{ image = "jumpdrive:backbone", imagetype = "item", caption = "Structural Backbone" },
					{ image = "default:steelblock", imagetype = "item", caption = "Metal Hull Plating" },
					{ image = "default:glass", imagetype = "item", caption = "Reinforced Glass" },
				},
			},
		})

		doc.add_entry("space_exploration", "jumpdrive_navigation", {
			name = "Flight Protocols & Jump Navigation",
			data = {
				text = "Operating starships and navigating interplanetary space:\n\n" ..
					"• Propellant & Power Scaling:\n" ..
					"Jump power scales with vessel mass and jump distance. Each hydrogen unit supplies 400 EU; for example, an R=11 ship uses 328 hydrogen for a 1,190 m jump. The drive draws fuel exclusively from connected Starship Fuel Tanks (jumpdrive_tweaks:fuel_tank). Tanks can be filled manually with hydrogen canisters or refueled through external Fuel Ports.\n\n" ..
					"• Atmospheric Navigation Locks:\n" ..
					"Hyperjumps below Y = 1,000 are restricted to vertical-only trajectories to prevent low-altitude atmospheric shearing:\n" ..
					"  - Launch Protocol: Install valid Spacecraft Stands, disconnect ground-connected fuel pipes and electrical cables, then ascend vertically to orbit (Y >= 1,000) before initiating horizontal maneuvers.\n" ..
					"  - Entry Protocol: Cruise horizontally in orbit to align coordinates directly above your landing site, then execute a vertical descent.\n\n" ..
					"• Uncharted Sector Emergence:\n" ..
					"Entering coordinates in unexplored orbital sectors automatically triggers background sector emergence. Once generation completes, the vessel executes the jump automatically.\n\n" ..
					"• Bridge Navigation Console & Cockpit Control:\n" ..
					"The Bridge Navigation Console (jumpdrive_tweaks:bridge_console) decouples cockpit flight controls from the engine bay. Right-clicking the console accesses the full navigation terminal (coordinates, planetary presets, target beacons, and propellant telemetry) proxied directly to the remote Jumpdrive Core over the vessel backbone. Live infotext on the console displays vessel status (Ready, Charging, Fuel Low, or Error) in real time.\n\n" ..
					"• Jump Lever:\n" ..
					"The Jump Lever (jumpdrive_tweaks:jump_lever) is a wall/console physical switch for fast non-GUI jump execution. Engaging the lever verifies propellant and clearance before triggering translation, snapping back automatically upon arrival or aborting with an alert tone if preflight checks fail.\n\n" ..
					"• Optical Rangefinder & Diegetic Navigation:\n" ..
					"The Optical Rangefinder (jumpdrive_tweaks:rangefinder) allows pilots to lock onto distant asteroids, derelicts, and orbital stations up to 1,500m away. Right-clicking an object calculates a collision-free standoff waypoint based on the vessel's hull dimensions and programs the jump coordinates into the linked engine. Punching the Jumpdrive Core or Bridge Console directly executes the jump.\n\n" ..
					"• Prelaunch Service Disconnect:\n" ..
					"Ground-connected fuel pipes and electrical cables are not automatically disconnected. Remove the ground-side connections before launching; the Spacecraft Stand boundary leaves the launchpad below the stands in place.",
				images = {
					{ image = "jumpdrive_tweaks:bridge_console", imagetype = "item", caption = "Bridge Console" },
					{ image = "jumpdrive_tweaks:jump_lever", imagetype = "item", caption = "Jump Lever" },
					{ image = "jumpdrive:engine", imagetype = "item", caption = "Jumpdrive Core" },
					{ image = "jumpdrive_tweaks:rangefinder", imagetype = "item", caption = "Optical Rangefinder" },
					{ image = "jumpdrive_tweaks:fuel_tank", imagetype = "item", caption = "Fuel Tank" },
					{ image = "jumpdrive_tweaks:fuel_port", imagetype = "item", caption = "Fuel Port" },
					{ image = "jumpdrive_tweaks:beacon", imagetype = "item", caption = "Ship Beacon" },
				},
			},
		})

		doc.add_entry("space_exploration", "techage_continuity_isru", {
			name = "Power Grid, TechAge Continuity & Life Support",
			data = {
				text = "Industrial automation and resource extraction aboard starships:\n\n" ..
					"• TechAge State & Grid Continuity:\n" ..
					"TechAge machines, liquid tanks, battery accumulators, and solar inverters retain their full operational states, fluid inventories, and energy buffers through hyperjumps. Cable and pipe networks automatically reconnect to adjacent ship components upon arrival.\n\n" ..
					"• Orbital Solar Power:\n" ..
					"TA4 solar generators operate at full capacity in orbital space vacuum (Y >= 1,000) regardless of atmospheric light diffusion.\n\n" ..
					"• Starship Thermal Ice Melter:\n" ..
					"Mined comet ice can be loaded into the Starship Thermal Ice Melter (jumpdrive_tweaks:ice_melter) to produce pure liquid water, supplying life support systems and feeding electrolyzers for onboard Hydrogen fuel production.",
				images = {
					{ image = "techage:ta4_solar_gen", imagetype = "item", caption = "TA4 Solar Array" },
					{ image = "techage:ta4_tank", imagetype = "item", caption = "Liquid Tank" },
					{ image = "jumpdrive_tweaks:ice_melter", imagetype = "item", caption = "Thermal Ice Melter" },
					{ image = "techage:ta3_akku", imagetype = "item", caption = "Battery Accumulator" },
				},
			},
		})
	end
end

-- ==========================================
-- 8. CATEGORY ORDERING
-- ==========================================
minetest.register_on_mods_loaded(function()
	doc.set_category_order({
		-- Column 1: Core Player Manuals
		"basics",
		"survival",
		"farming_wildlife",
		"combat",
		"magic",
		"vehicles",
		"space_exploration",

		-- Column 2: Advanced Systems & Settlements
		"eg_settlers_guide",
		"eg_companions_guide",
		"eg_constructs_guide",
		"techage_industry",
		"minecart",
		"castle_gates",
		"advanced",
	})
end)

-- ==========================================
-- 9. ITEM ENCYCLOPEDIA OVERRIDES
-- ==========================================
dofile(minetest.get_modpath("eg_third_party_docs") .. "/item_docs.lua")

