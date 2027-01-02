-- Dedicated launch-boundary support with a TechPack lattice-inspired shape.

local S = minetest.get_translator("jumpdrive_tweaks")

minetest.register_node("jumpdrive_tweaks:ship_stand", {
	description = S("Spacecraft Stand"),
	drawtype = "nodebox",
	tiles = {"jumpdrive_ship_stand.png"},
	node_box = {
		type = "fixed",
		fixed = {
			{-8/16, -8/16, -8/16, -7/16,  8/16,  8/16},
			{ 7/16, -8/16, -8/16,  8/16,  8/16,  8/16},
			{-8/16, -8/16, -8/16,  8/16, -7/16,  8/16},
			{-8/16,  7/16, -8/16,  8/16,  8/16,  8/16},
			{-8/16, -8/16, -8/16,  8/16,  8/16, -7/16},
			{-8/16, -8/16,  7/16,  8/16,  8/16,  8/16},
		},
	},
	selection_box = {
		type = "fixed",
		fixed = {-8/16, -8/16, -8/16, 8/16, 8/16, 8/16},
	},
	groups = {cracky = 2, jumpdrive_ship_part = 1, jumpdrive_ship_stand = 1},
	paramtype = "light",
	paramtype2 = "facedir",
	use_texture_alpha = "clip",
	sunlight_propagates = true,
	is_ground_content = false,
	sounds = default.node_sound_metal_defaults(),
})

minetest.register_craft({
	output = "jumpdrive_tweaks:ship_stand 4",
	recipe = {
		{"default:steel_ingot", "jumpdrive:backbone", "default:steel_ingot"},
		{"default:steel_ingot", "default:steelblock", "default:steel_ingot"},
		{"", "default:steel_ingot", ""},
	},
})
