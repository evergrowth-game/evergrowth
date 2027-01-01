-- Regression test for replacing other_worlds asteroid mapgen callbacks.

local function make_callback(source)
	local chunk = assert(loadstring("return function() end", "@" .. source))
	return chunk()
end

local upstream_space = make_callback("mods/space_modpack/other_worlds/asteroid_layer_helpers.lua")
local upstream_redsky = make_callback("mods\\space_modpack\\other_worlds\\asteroid_layer_helpers.lua")
local redsky_decoration = make_callback("mods/space_modpack/other_worlds/redsky_asteroids.lua")

minetest = {
	registered_on_generateds = {upstream_space, upstream_redsky, redsky_decoration},
	register_on_generated = function(fn)
		table.insert(minetest.registered_on_generateds, fn)
	end,
	log = function() end,
}

otherworlds = {
	settings = {
		space_asteroids = {YMIN = 5000, YMAX = 5999},
		redsky_asteroids = {YMIN = 6000, YMAX = 6999},
		blackness = {YMIN = 7000, YMAX = 31000},
	},
}

dofile("mods/space_modpack/other_worlds_tweaks/asteroid_mapgen.lua")

local callbacks = minetest.registered_on_generateds
assert(#callbacks == 5, "expected the upstream asteroid callbacks to be replaced, retaining Redsky decoration and registering four tweaks callbacks")

for _, fn in ipairs(callbacks) do
	assert(fn ~= upstream_space, "upstream space asteroid callback must be removed")
	assert(fn ~= upstream_redsky, "upstream Redsky asteroid callback must be removed")
end

assert(callbacks[1] == redsky_decoration, "Redsky surface decoration callback must remain registered")
print("Asteroid mapgen callback regression test passed.")
