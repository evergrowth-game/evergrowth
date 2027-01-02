-- eg_third_party_docs/item_docs.lua
-- Item Encyclopedia (doc_items) definitions for tools, weapons, magic items, and ordnance.

local item_docs = {
	-- ==========================================
	-- 1. Bows & Crossbows (bweapons_bows_pack)
	-- ==========================================
	["bweapons_bows_pack:wooden_bow"] = {
		longdesc = "A traditional wooden ranged weapon crafted from timber and string. Fires arrows in an arced trajectory.",
		usagehelp = "Requires Wooden Arrows (bweapons_bows_pack:arrow) in your inventory. Left-click to shoot. Can be repaired on an anvil.",
	},
	["bweapons_bows_pack:crossbow"] = {
		longdesc = "A heavy mechanical crossbow with steel reinforcement. Fires high-velocity bolts along a flat trajectory with strong impact force.",
		usagehelp = "Requires Crossbow Bolts (bweapons_bows_pack:bolt) in your inventory. Left-click to fire. Can be repaired on an anvil.",
	},
	["bweapons_bows_pack:arrow"] = {
		longdesc = "Standard wooden arrow with flint tip and fletching, designed as ammunition for wooden bows. Fired arrows have a chance to be retrieved from the ground upon impact.",
	},
	["bweapons_bows_pack:bolt"] = {
		longdesc = "Dense steel-tipped quarrel engineered as ammunition for heavy crossbows. Features high impact velocity and a high recovery rate.",
	},

	-- ==========================================
	-- 2. Firearms & Ordnance (bweapons_firearms_pack)
	-- ==========================================
	["bweapons_firearms_pack:pistol"] = {
		longdesc = "A compact semi-automatic firearm designed for rapid short-to-medium range combat.",
		usagehelp = "Requires Pistol Rounds (bweapons_firearms_pack:pistol_round) in your inventory. Left-click to fire. Can be repaired on an anvil.",
	},
	["bweapons_firearms_pack:shotgun"] = {
		longdesc = "A pump-action shotgun that discharges a spread of 5 heavy pellets per blast. Inflicts high close-range stopping power.",
		usagehelp = "Requires Shotgun Shells (bweapons_firearms_pack:shotgun_shell) in your inventory. Left-click to fire. Can be repaired on an anvil.",
	},
	["bweapons_firearms_pack:double_barrel"] = {
		longdesc = "A break-action double-barreled shotgun. Fires a massive 10-pellet burst consuming 2 shells simultaneously, dealing severe point-blank damage with wide spread.",
		usagehelp = "Requires Shotgun Shells (bweapons_firearms_pack:shotgun_shell) in your inventory (consumes 2 shells per shot). Left-click to fire. Can be repaired on an anvil.",
	},
	["bweapons_firearms_pack:rifle"] = {
		longdesc = "A high-precision long-range hunting rifle capable of penetrating through multiple targets. Deals high damage over long distances.",
		usagehelp = "Requires Rifle Rounds (bweapons_firearms_pack:rifle_round) in your inventory. Left-click to fire. Can be repaired on an anvil.",
	},
	["bweapons_firearms_pack:grenade_launcher"] = {
		longdesc = "A heavy ordnance launcher that lobs explosive canisters in an arced trajectory, detonating on impact with area-of-effect blast damage.",
		usagehelp = "Requires Grenades (bweapons_firearms_pack:grenade) in your inventory. Left-click to launch. Can be repaired on an anvil.",
	},
	["bweapons_firearms_pack:pistol_round"] = {
		longdesc = "Standard brass-cased ammunition cartridge designed for pistols.",
	},
	["bweapons_firearms_pack:shotgun_shell"] = {
		longdesc = "Heavy-gauge shotgun cartridge loaded with lead pellets and gunpowder.",
	},
	["bweapons_firearms_pack:rifle_round"] = {
		longdesc = "High-velocity jacketed rifle round engineered for precision rifles.",
	},
	["bweapons_firearms_pack:grenade"] = {
		longdesc = "Explosive propellant canister designed for grenade launchers.",
	},

	-- ==========================================
	-- 3. Hi-Tech Energy Weapons (bweapons_hitech_pack)
	-- ==========================================
	["bweapons_hitech_pack:laser_gun"] = {
		longdesc = "A directed-energy weapon emitting a focused laser beam with pin-point accuracy over a 100-meter range. Operates on internal electrical charge (128 shots capacity).",
		usagehelp = "Left-click to fire. When discharged, hold the weapon and right-click (or sneak + right-click) with a Battery in your inventory, or combine them in any crafting grid to fully recharge.",
	},
	["bweapons_hitech_pack:particle_gun"] = {
		longdesc = "A rapid-cadence energy projector that accelerates charged subatomic particles into high-speed pulses (64 shots capacity).",
		usagehelp = "Left-click to fire rapid particle bursts. To recharge, right-click with a Battery in inventory or combine in any crafting grid.",
	},
	["bweapons_hitech_pack:plasma_gun"] = {
		longdesc = "A heavy energy projector that discharges bolts of superheated ionized plasma with area impact (32 shots capacity).",
		usagehelp = "Left-click to fire. To recharge, right-click with a Battery in inventory or combine in any crafting grid.",
	},
	["bweapons_hitech_pack:rail_gun"] = {
		longdesc = "An advanced electromagnetic railgun that accelerates magnetic slugs to hyper-velocity over extreme distances. Requires both battery power and physical Railgun Slugs.",
		usagehelp = "Requires Railgun Slugs (bweapons_hitech_pack:rail_slug) in inventory to fire. Left-click to shoot. To recharge electrical power, right-click with a Battery in inventory or combine in any crafting grid.",
	},
	["bweapons_hitech_pack:missile_launcher"] = {
		longdesc = "A heavy tactical missile launcher that fires guided rocket-propelled missiles with a destructive explosion radius.",
		usagehelp = "Requires Missiles (bweapons_hitech_pack:missile) in your inventory. Left-click to launch.",
	},
	["bweapons_hitech_pack:rail_slug"] = {
		longdesc = "Heavy dense alloy slug engineered for electromagnetic railgun acceleration.",
	},
	["bweapons_hitech_pack:missile"] = {
		longdesc = "Self-propelled explosive missile fitted with a warhead and stabilization fins.",
	},

	-- ==========================================
	-- 4. Magic Combat Tomes & Staves (bweapons_magic_pack)
	-- ==========================================
	["bweapons_magic_pack:tome_fireball"] = {
		longdesc = "An arcane spellbook that channels incandescent fireballs that explode and ignite surfaces on impact. Consumes player Mana with zero durability wear.",
		usagehelp = "Consumes 35 Mana per cast. Left-click to cast.",
	},
	["bweapons_magic_pack:tome_iceshard"] = {
		longdesc = "An arcane spellbook that conjures razor-sharp glacial shards that freeze and pierce targets. Consumes player Mana with zero durability wear.",
		usagehelp = "Consumes 25 Mana per cast. Left-click to cast.",
	},
	["bweapons_magic_pack:tome_electrosphere"] = {
		longdesc = "An arcane spellbook that conjures volatile spheres of lightning plasma that shock targets. Consumes player Mana with zero durability wear.",
		usagehelp = "Consumes 40 Mana per cast. Left-click to cast.",
	},
	["bweapons_magic_pack:staff_fireball"] = {
		longdesc = "An enchanted wooden staff that focuses fire magic. Casts explosive fireballs at a low mana cost (10 Mana per cast) while consuming staff durability (32 uses).",
		usagehelp = "Left-click to cast (consumes 10 Mana). To repair, combine with a Februm Crystal (magic_materials:februm_crystal) in any crafting grid.",
	},
	["bweapons_magic_pack:staff_iceshard"] = {
		longdesc = "An enchanted wooden staff that focuses cryomancy. Casts piercing ice shards at a low mana cost (10 Mana per cast) while consuming staff durability (48 uses).",
		usagehelp = "Left-click to cast (consumes 10 Mana). To repair, combine with a Februm Crystal (magic_materials:februm_crystal) in any crafting grid.",
	},
	["bweapons_magic_pack:staff_electrosphere"] = {
		longdesc = "An enchanted wooden staff that focuses lightning magic. Casts electrical spheres at a low mana cost (15 Mana per cast) while consuming staff durability (24 uses).",
		usagehelp = "Left-click to cast (consumes 15 Mana). To repair, combine with a Februm Crystal (magic_materials:februm_crystal) in any crafting grid.",
	},

	-- ==========================================
	-- 5. Utility Gear (bweapons_utility_pack & torch_bomb)
	-- ==========================================
	["bweapons_utility_pack:torch_bow"] = {
		longdesc = "A specialized exploration tool designed for lighting caves and chasms from distance. Fired torches automatically mount onto wall, floor, or ceiling blocks on impact.",
		usagehelp = "Requires Torches (default:torch) in your inventory. Left-click to launch torches across distances.",
	},
	["torch_bomb:grenade"] = {
		longdesc = "A compact throwable canister that detonates on impact, scattering 12 torches across surrounding surfaces to light up dark caverns.",
		usagehelp = "Right-click while holding to throw. Deploys torches upon hitting a solid block.",
	},
	["torch_bomb:bomb"] = {
		longdesc = "A placeable explosive block that detonates to mount 42 torches across surrounding cave walls and ceilings.",
		usagehelp = "Place in the world and ignite with flint and steel, fire, or TNT triggers.",
	},
	["torch_bomb:mega_bomb"] = {
		longdesc = "A heavy placeable explosive block that deploys 162 torches across an expansive radius.",
		usagehelp = "Place in the world and ignite with flint and steel, fire, or TNT triggers.",
	},
	["torch_bomb:rocket"] = {
		longdesc = "A ground-launched pyrotechnic rocket that ascends into the air and disperses torches across high cavern ceilings.",
		usagehelp = "Place on the ground and right-click to adjust the fuse timer, then ignite.",
	},

	-- ==========================================
	-- 6. Utility Tomes & Staves (gadgets_magic)
	-- ==========================================
	["gadgets_magic:tome_speed"] = {
		longdesc = "An arcane tome that temporarily increases the caster's running velocity for 60 seconds.",
		usagehelp = "Consumes 100 Mana. Left-click while holding to activate.",
	},
	["gadgets_magic:tome_jump"] = {
		longdesc = "An arcane tome that temporarily augments the caster's jumping height for 60 seconds.",
		usagehelp = "Consumes 100 Mana. Left-click while holding to activate.",
	},
	["gadgets_magic:tome_gravity"] = {
		longdesc = "An arcane tome that temporarily reduces gravitational pull on the caster for 60 seconds.",
		usagehelp = "Consumes 100 Mana. Left-click while holding to activate.",
	},
	["gadgets_magic:tome_blink"] = {
		longdesc = "An arcane tome of spatial distortion. Instantly teleports the caster to the targeted position within 50 meters.",
		usagehelp = "Consumes 150 Mana. Left-click while pointing at a target surface to teleport.",
	},
	["gadgets_magic:tome_bridge"] = {
		longdesc = "An arcane tome that conjures a temporary 20×3 glowing bridge in front of the caster for 30 seconds.",
		usagehelp = "Consumes 100 Mana. Left-click while holding to create a bridge.",
	},
	["gadgets_magic:tome_light"] = {
		longdesc = "An arcane tome that permanently transmutes pointed stone into a glowing Magic Lantern block.",
		usagehelp = "Consumes 100 Mana. Left-click on a stone node to transmute it into a light block.",
	},
	["gadgets_magic:staff_druid"] = {
		longdesc = "A nature-infused wooden staff capable of revitalizing barren stone into living soil and wild flora. Transmutes Stone → Cobble → Gravel → Sand → Dirt → Grass.",
		usagehelp = "Left-click on stone, dirt, or soil nodes to advance their geological state and sprout wild plants (64 uses). Repaired with a Februm Crystal (magic_materials:februm_crystal).",
	},
	["gadgets_magic:staff_earth"] = {
		longdesc = "A heavy earth-shaping staff that excavates rock and soil in a 3×3 radius in a single cast.",
		usagehelp = "Left-click on minable blocks to excavate a 3×3 area (64 uses). Repaired with a Februm Crystal (magic_materials:februm_crystal).",
	},

	-- ==========================================
	-- 7. Consumables & Reagents
	-- ==========================================
	["gadgets_consumables:potion_mana_regen_01"] = {
		longdesc = "A potion infused with mana-regenerating herbs.",
		usagehelp = "Right-click while holding to drink. Accelerates mana regeneration for 60 seconds.",
	},
	["magic_materials:februm_crystal"] = {
		longdesc = "A dense fire-attuned crystal used as a catalyst in enchanting and for repairing magical staves on a crafting table.",
	},
	["magic_materials:aerum_crystal"] = {
		longdesc = "A light air-attuned elemental crystal used in forging magical accessories and spellbooks.",
	},
	["magic_materials:aquam_crystal"] = {
		longdesc = "A water-attuned elemental crystal used in magical crafting recipes.",
	},
	["magic_materials:terram_crystal"] = {
		longdesc = "An earth-attuned elemental crystal used for geological staves and defensive runes.",
	},
	["magic_materials:ignis_crystal"] = {
		longdesc = "A fiery elemental crystal used for pyromantic tomes and offensive weaponry.",
	},

	-- ==========================================
	-- 8. Survival Tools
	-- ==========================================
	["death_compass:inactive"] = {
		longdesc = "A specialized compass calibrated to point directly toward the coordinates of your last death location.",
		usagehelp = "Hold in hand or keep in inventory to follow the needle toward your lost items.",
	},

	-- ==========================================
	-- 9. Space Exploration & Starship Items
	-- ==========================================
	["spacesuit:helmet"] = {
		longdesc = "A reinforced atmospheric helmet equipped with a sealed visor and life support connectors. Protects against vacuum suffocation when worn with the full spacesuit set.",
		usagehelp = "Equip in the 3D Armor inventory slot.",
	},
	["spacesuit:chestplate"] = {
		longdesc = "A pressurized spacesuit chestpiece integrated with dual air tanks. Supplies oxygen in vacuum environments (Y >= 1,000) and underwater.",
		usagehelp = "Equip in the 3D Armor inventory slot.",
	},
	["spacesuit:pants"] = {
		longdesc = "Pressurized carbon-reinforced spacesuit leggings providing atmospheric insulation.",
		usagehelp = "Equip in the 3D Armor inventory slot.",
	},
	["spacesuit:boots"] = {
		longdesc = "Heavy magnetic boots providing traction and shielding in vacuum and low-gravity environments.",
		usagehelp = "Equip in the 3D Armor inventory slot.",
	},
	["spacesuit_tweaks:eva_thruster"] = {
		longdesc = "A handheld thruster for maneuvering and velocity stabilization in zero-g orbital space.",
		usagehelp = "Works in space (Y >= 1,000). Hold Space to fly up or slow a fall, hold Shift to fly down, and use WASD to glide around. Left-click for a quick boost forward. Consumes internal propellant or inventory Compressed Air (Air Bottles, Air Tanks). Right-click to refuel from inventory, or combine with an Air Bottle or Air Tank in the crafting grid.",
	},
	["jumpdrive_tweaks:beacon"] = {
		longdesc = "A beacon marker that displays a waypoint on your screen so you can find your ship in space.",
		usagehelp = "Place on a ship or base. Right-click to name it and set a channel frequency.",
	},
	["jumpdrive_tweaks:quantum_tether"] = {
		longdesc = "An emergency recall device that teleports you back to a ship beacon.",
		usagehelp = "Right-click to select a beacon channel. Sneak + right-click to teleport back to the ship beacon.",
	},
	["jumpdrive:engine"] = {
		longdesc = "The central jump engine block of a starship. Computes destination coordinates, drains electrical power and jump fuel, and jumps the vessel and passengers across space.",
		usagehelp = "Place inside your starship hull. Right-click to open the navigation console, enter coordinates, and initiate jumps.",
	},
	["jumpdrive:backbone"] = {
		longdesc = "A high-tensile structural backbone block. Forms the structural spine of starships and extends the 3-meter jump envelope to distant hull sections, booms, and wings.",
		usagehelp = "Build in continuous lines connected directly or indirectly to the Jumpdrive Engine. All ship components must remain within 3 meters of a backbone block.",
	},
	["jumpdrive_tweaks:ship_stand"] = {
		longdesc = "A launch-boundary marker installed at the bottom of a spacecraft landing foot. The stand moves with the ship; blocks below its row remain at the launch site.",
		usagehelp = "Place one or more stands at the lowest point of the ship, all at the same height and one node above the launchpad. Disconnect ground-connected fuel pipes and power cables before surface launch.",
	},
	["jumpdrive_tweaks:fuel_tank"] = {
		longdesc = "A heavy-duty cryogenic storage cylinder for hydrogen propellant. Must be installed on a vessel and filled to allow Jumpdrive jumps.",
		usagehelp = "Place within your starship hull. Right-click with fuel canisters/cylinders to refill manually, or connect adjacent to a Starship Fuel Port to fill via a Techage pipe network.",
	},
	["jumpdrive_tweaks:fuel_port"] = {
		longdesc = "A specialized Starship Liquid Fuel Port that interfaces with TechAge pipe networks.",
		usagehelp = "Mount on the starship hull and connect TechAge liquid pipes to transfer fuel into onboard tanks. Disconnect ground-connected pipes before launch.",
	},
	["jumpdrive_tweaks:ice_melter"] = {
		longdesc = "An onboard thermal melting device that processes harvested comet ice into pure liquid water for starship life support and fuel electrolyzers.",
		usagehelp = "Place within the starship and insert comet ice into the upper input slot. Connect a Techage liquid pipe to draw output water into connected storage tanks or electrolyzers.",
	},
	["other_worlds_tweaks:comet_ice"] = {
		longdesc = "Pure frozen volatiles harvested from glacial asteroids in orbital space.",
		usagehelp = "Can be processed in the Starship Thermal Ice Melter or TechAge furnaces into pure liquid water.",
	},
	["jumpdrive_tweaks:bridge_console"] = {
		longdesc = "A dedicated 3D cockpit navigation terminal desk. Proxies coordinate settings, waypoint presets, beacon navigation, and propellant telemetry directly to the vessel's Jumpdrive Core.",
		usagehelp = "Place on the starship bridge connected to the hull or backbone network. Right-click to open navigation flight controls or punch with an empty hand to engage hyperjump.",
	},
	["jumpdrive_tweaks:jump_lever"] = {
		longdesc = "A physical wall/console-mounted toggle lever for instant tactile hyperjump execution without opening graphical interfaces.",
		usagehelp = "Mount on the vessel bridge connected to the hull or backbone. Right-click or punch with an empty hand to engage jump. Automatically resets after jump translation completes or aborts with an audio tone if preflight checks fail.",
	},
	["jumpdrive_tweaks:rangefinder"] = {
		longdesc = "An optical targeting rangefinder with a 1,500m raycast range. Computes collision-free standoff waypoints based on vessel dimensions and locks coordinates directly into the jump engine.",
		usagehelp = "Right-click the Jump Core or Bridge Console to link. Point at a celestial body, asteroid, or vessel and right-click to program standoff jump coordinates. Sneak + right-click to cycle standoff safety margins.",
	},
}

-- Apply doc_items fields on loaded items
minetest.register_on_mods_loaded(function()
	for itemname, doc_data in pairs(item_docs) do
		if minetest.registered_items[itemname] then
			minetest.override_item(itemname, {
				_doc_items_longdesc = doc_data.longdesc,
				_doc_items_usagehelp = doc_data.usagehelp,
			})
		end
	end
end)
