-- Run from the game root with luajit mods/eg_companions/tests/navigation.lua
local function vec(x, y, z) return {x=x, y=y, z=z} end
vector = {
    distance = function(a,b)
        return math.sqrt((a.x-b.x)^2 + (a.y-b.y)^2 + (a.z-b.z)^2)
    end,
    direction = function(a,b) return vec(b.x-a.x,b.y-a.y,b.z-a.z) end,
    subtract = function(a,n) return vec(a.x-n,a.y-n,a.z-n) end,
    add = function(a,n) return vec(a.x+n,a.y+n,a.z+n) end,
}
local time = 0.5
local path_available = true
minetest = {
    get_translator = function() return function(s) return s end end,
    get_timeofday = function() return time end,
    get_node = function(p)
        if p.x == 20 and p.y == 0 and p.z == 0 then return {name="beds:bed_bottom", param2=0} end
        if p.x == 0 and p.y == 0 and p.z == 0 then return {name="eg_companions:companion_plaque"} end
        return {name=p.y < 0 and "stone" or "air"}
    end,
    registered_nodes = {air={walkable=false}, stone={walkable=true},
        ["beds:bed_bottom"]={walkable=true},
        ["eg_companions:companion_plaque"]={walkable=true}},
    get_item_group = function(name, group) return name:find("bed") and group == "bed" and 1 or 0 end,
    get_objects_inside_radius = function() return {} end,
    find_nodes_in_area = function() return {} end,
    get_modpath = function() return nil end,
    load_area = function() end,
    find_path = function(a,b) return path_available and {a,b} or nil end,
    facedir_to_dir = function() return vec(0,0,1) end,
    dir_to_yaw = function() return 0 end,
    get_connected_players = function() return {} end,
    registered_entities = {},
}
eg_companions = {}
mobs = {register_mob = function(_, name, def)
    minetest.registered_entities[name] = def
end}
dofile("mods/eg_companions/behavior.lua")
dofile("mods/eg_companions/entities.lua")
local definition = minetest.registered_entities["eg_companions:companion"]
assert(definition.follow == "")
local position = vec(0,0.5,0)
local object = {
    get_pos = function() return position end,
    set_pos = function(_, p) position = p end,
    get_yaw = function() return 0 end,
    get_properties = function() return {} end,
    set_yaw = function() end,
    set_properties = function() end,
    set_rotation = function() end,
    set_velocity = function() end,
    set_acceleration = function() end,
    set_animation = function() end,
}
local velocity
local companion = setmetatable({
    object=object, plaque_pos=vec(0,0,0), bed_pos=vec(20,0,0),
    set_velocity=function(self,v) velocity = self.order == "stand" and 0 or v end,
    set_animation=function() end,
}, {__index=definition})

-- Evening navigation must retain movement without using player follow.
time = 0.85
eg_companions.on_step(companion, 0.1)
assert(companion._nav_waypoints and companion.order == "wander")
companion:follow_teleport()
assert(position.x == 0)
eg_companions.on_step(companion, 0.1)
assert(velocity == 2)

-- Failed pathfinding still permits walking and eventually recovers near the bed.
path_available = false
companion._nav_waypoints = nil
eg_companions.on_step(companion, 0.1)
assert(companion._nav_waypoints and companion.order == "wander")
eg_companions.on_step(companion, 10.1)
assert(not companion._nav_waypoints and position.x == 20)
eg_companions.on_step(companion, 0.1)
assert(companion._sleeping)

-- Morning wakes the companion and navigates back to the plaque.
time = 0.3
eg_companions.on_step(companion, 0.1)
assert(not companion._sleeping)
assert(companion._nav_waypoints and companion.order == "wander")
companion:follow_teleport()
assert(position.x == 20)
eg_companions.on_step(companion, 10.1)
assert(not companion._nav_waypoints and position.x == 0)

-- Entity origin is above the standing node, especially during a jump.
time = 0.85
companion._current_phase = "night"
companion.base_colbox = {-0.35, -1, -0.35, 0.35, 0.8, 0.35}
position = vec(2, 2.4, -1)
companion._nav_waypoints = {vec(2, 1, -1)}
companion._nav_target_phase = "night"
eg_companions.on_step(companion, 0.1)
assert(not companion._nav_waypoints)

position = vec(2, 6, -1)
companion._nav_waypoints = {vec(2, 1, -1)}
companion._nav_target_phase = "night"
eg_companions.on_step(companion, 0.1)
assert(companion._nav_waypoints)
print("Companion navigation regression tests passed")
