-- jumpdrive_tweaks/formspec.lua
-- Diegetic, telemetry-driven flight computer interface for Jumpdrive

local has_technic = minetest.get_modpath("technic")
local max_nudge_step = 62000

jumpdrive_tweaks = jumpdrive_tweaks or {}

local function valid_nudge_step(value)
	local step = tonumber(value)
	if step and step >= 1 and step <= max_nudge_step and step == math.floor(step) then
		return step
	end
end

-- Helper to scan tanks for fuel readout (restricted to spacecraft nodes)
local function get_fuel_telemetry(ship_scan)
	if not ship_scan or not ship_scan.nodes then return 0, 0, "None" end

	local total_fuel = 0
	local total_cap = 0
	local fuel_type = "None"
	local tank_positions = ship_scan.fuel_tanks

	if not tank_positions then
		tank_positions = {}
		for _, pos in ipairs(ship_scan.nodes) do
			local node = minetest.get_node(pos)
			if node.name == "jumpdrive_tweaks:fuel_tank" then
				table.insert(tank_positions, pos)
			end
		end
	end

	for _, pos in ipairs(tank_positions) do
		local tmeta = minetest.get_meta(pos)
		local amt = tmeta:get_int("fuel_amount")
		local cap = tmeta:get_int("capacity")
		if cap <= 0 then cap = 5000 end
		local ftype = tmeta:get_string("fuel_type")

		total_fuel = total_fuel + amt
		total_cap = total_cap + cap
		if ftype ~= "" and fuel_type == "None" then
			fuel_type = ftype:gsub("techage:", ""):upper()
		end
	end

	return total_fuel, total_cap, fuel_type
end

-- Override jumpdrive.update_formspec with clean, spacious sci-fi layout
jumpdrive.update_formspec = function(meta, pos)
	if not meta then return end

	local current_x = meta:get_int("x")
	local current_y = meta:get_int("y")
	local current_z = meta:get_int("z")
	local radius = meta:get_int("radius")
	if radius < 1 then radius = 5 end

	local powerstorage = meta:get_int("powerstorage")
	local max_powerstorage = meta:get_int("max_powerstorage")
	if max_powerstorage <= 0 then max_powerstorage = 1000000 end

	local power_pct = math.min(100, math.floor((powerstorage / max_powerstorage) * 100))

	-- Dynamic Spacecraft Structure & Telemetry
	local ship_scan = pos and jumpdrive_tweaks.scan_spacecraft(pos) or {
		node_count = 1,
		backbone_count = 1,
		nodes = pos and {pos} or {},
		size = {x = radius * 2 + 1, y = radius * 2 + 1, z = radius * 2 + 1},
		effective_radius = radius,
		min_pos = pos and vector.subtract(pos, {x = radius, y = radius, z = radius}) or {x = 0, y = 0, z = 0},
		max_pos = pos and vector.add(pos, {x = radius, y = radius, z = radius}) or {x = 0, y = 0, z = 0},
	}

	-- Fuel telemetry strictly from ship's tanks
	local fuel_amount, fuel_cap = get_fuel_telemetry(ship_scan)
	local fuel_pct = (fuel_cap > 0) and math.min(100, math.floor((fuel_amount / fuel_cap) * 100)) or 0

	-- Target calculation
	local target_pos = {x = current_x, y = current_y, z = current_z}
	local distance = pos and math.floor(vector.distance(pos, target_pos)) or 0
	local power_req = (pos and jumpdrive_tweaks.calculate_ship_power) and math.floor(jumpdrive_tweaks.calculate_ship_power(ship_scan, distance)) or 0

	-- Area safety check
	local status_text = "STANDBY"
	local status_color = "#38bdf8"
	local status_detail = "Choose a destination to review the route and energy cost."
	local route_guidance = "Vertical below Y=1,000; horizontal travel requires orbit."
	local tank_hydrogen_needed = math.ceil(math.max(0, power_req - powerstorage) / 400)
	local projected_fuel = math.max(0, fuel_amount - tank_hydrogen_needed)
	local tank_fuel_detail
	if tank_hydrogen_needed <= fuel_amount then
		tank_fuel_detail = string.format("H2 draw: %d; left: %d", tank_hydrogen_needed, projected_fuel)
	else
		tank_fuel_detail = string.format("H2 need: %d; have: %d; short %d",
			tank_hydrogen_needed, fuel_amount, tank_hydrogen_needed - fuel_amount)
	end

	if pos then
		local delta_vec = vector.subtract(target_pos, pos)
		local is_empty, empty_msg = jumpdrive_tweaks.is_ship_target_empty(ship_scan, delta_vec)

		if target_pos.y < 1000 and pos.y < 1000 and (pos.x ~= target_pos.x or pos.z ~= target_pos.z) then
			route_guidance = "Surface: vertical only. Set X/Z to the ship or ascend first."
		elseif pos.y < 1000 and target_pos.y >= 1000 then
			route_guidance = "Launch: ascend vertically to Y >= 1,000 before traveling sideways."
		elseif pos.y >= 1000 and target_pos.y < 1000 then
			route_guidance = "Landing: align above the site in orbit, then descend vertically."
		end

		if distance == 0 then
			status_text = "NOT READY - SAME POSITION"
			status_color = "#f59e0b"
			status_detail = "Choose a destination different from the current engine position."
		elseif (pos.y < 1000 or target_pos.y < 1000) and (pos.x ~= target_pos.x or pos.z ~= target_pos.z) then
			if pos.y < 1000 and target_pos.y < 1000 then
				status_text = "BLOCKED - SURFACE ROUTE"
				status_detail = "Set X/Z to the ship position or ascend vertically to orbit first."
			elseif pos.y < 1000 then
				status_text = "BLOCKED - OBLIQUE ASCENT"
				status_detail = "Ascend vertically to Y >= 1,000 before changing X/Z."
			else
				status_text = "BLOCKED - OBLIQUE LANDING"
				status_detail = "Align above the site in orbit before vertical descent."
			end
			status_color = "#f59e0b"
		elseif pos.y < 1000 and target_pos.y >= 1000 and not ship_scan.ship_stand_y then
			status_text = "BLOCKED - LAUNCH STANDS REQUIRED"
			status_detail = "Place Spacecraft Stands beneath the ship's feet before surface launch."
			status_color = "#f59e0b"
		elseif pos.y < 1000 and target_pos.y >= 1000 and ship_scan.ship_stand_error then
			status_text = "BLOCKED - INVALID LAUNCH STANDS"
			status_detail = "Correct stand placement: " .. minetest.formspec_escape(ship_scan.ship_stand_error)
			status_color = "#ef4444"
		elseif not is_empty and empty_msg ~= "uncharted" then
			status_text = "BLOCKED - DESTINATION OCCUPIED"
			status_detail = "Choose an empty destination or clear its target volume."
			status_color = "#ef4444"
		elseif powerstorage < power_req and power_req > max_powerstorage then
			status_text = "BLOCKED - DRIVE CAPACITY TOO LOW"
			status_detail = "Shorten the route, reduce ship mass, or increase drive capacity."
			status_color = "#ef4444"
		elseif tank_hydrogen_needed > fuel_amount then
			status_text = "BLOCKED - INSUFFICIENT TANK PROPELLANT"
			status_detail = "Refill attached tanks or add registered fuel to drive slots."
			status_color = "#ef4444"
		elseif is_empty then
			status_text = "READY - CLEAR FOR TRANSIT"
			status_detail = "Jump checks will run again on the server when you engage the drive."
			status_color = "#10b981"
		elseif empty_msg == "uncharted" then
			status_text = "ROUTE AVAILABLE - UNCHARTED SECTOR"
			status_detail = "The destination area will be generated before transit."
			status_color = "#f59e0b"
		else
			status_text = "BLOCKED - DESTINATION OCCUPIED"
			status_detail = "Choose an empty destination or clear its target volume."
			status_color = "#ef4444"
		end
	end

	local action_state = "STANDBY"
	if status_text:find("^BLOCKED") then
		action_state = "BLOCKED"
	elseif status_text:find("^NOT READY") then
		action_state = "NOT READY"
	elseif status_text:find("^READY") then
		action_state = "READY"
	elseif status_text:find("^ROUTE AVAILABLE") then
		action_state = "ROUTE AVAILABLE"
	end

	-- Build Beacon Dropdown entries (with deterministic sorting and stale-entry pruning)
	local beacon_items = {"Select Navigation Beacon"}
	local valid_beacons = jumpdrive_tweaks.get_valid_sorted_beacons and jumpdrive_tweaks.get_valid_sorted_beacons() or {}

	for _, entry in ipairs(valid_beacons) do
		table.insert(beacon_items, minetest.formspec_escape(entry.label))
	end

	local beacon_dropdown_str = table.concat(beacon_items, ",")

	local nudge_step = meta:get_int("nudge_step")
	if nudge_step < 1 then nudge_step = 500 end

	-- Shared engine and bridge layout; keep inventory lists tied to the engine node.
	local inv_loc = pos and string.format("nodemeta:%d,%d,%d", pos.x, pos.y, pos.z) or "context"
	local upgrade_formspec = ""
	if has_technic then
		upgrade_formspec =
			"label[9.0,8.25;DRIVE UPGRADES - capacity includes installed upgrades]" ..
			"list[" .. inv_loc .. ";upgrade;9.0,8.9;4,1;]" ..
			"label[9.0,9.65;Energy crystals change EU capacity; control logic changes power demand.]"
	end

	local formspec =
		"formspec_version[4]" ..
		"size[17,15.7]" ..
		"bgcolor[#0a0f18;true;#101826]" ..

		"style[jump;bgcolor=#047857;textcolor=#ffffff;font=bold]" ..
		"style[show,reset,save,read_book,write_book;bgcolor=#1e293b;textcolor=#cbd5e1]" ..
		"style[preset_surface,preset_orbit,preset_asteroids,preset_mars,preset_deep,preset_void;bgcolor=#1e293b;textcolor=#38bdf8]" ..
		"style[nudge_x_neg,nudge_x_pos,nudge_y_neg,nudge_y_pos,nudge_z_neg,nudge_z_pos;bgcolor=#1e293b;textcolor=#f59e0b]" ..
		"style[plot_beacon;bgcolor=#0284c7;textcolor=#ffffff]" ..

		"box[0.4,0.3;16.2,2.5;#101826]" ..
		"label[0.7,0.55;FLIGHT COMPUTER]" ..
		"label[0.7,0.95;" .. minetest.colorize(status_color, status_text) .. "]" ..
		"label[0.7,1.35;" .. status_detail .. "]" ..

		"label[0.7,1.85;Jump: " .. minetest.colorize("#38bdf8", string.format("%dm / %d EU (R=%d)", distance, power_req, ship_scan.effective_radius)) .. "]" ..
		"label[0.7,2.3;Stored EU: " .. minetest.colorize("#38bdf8", string.format("%d / %d (%d%%)", powerstorage, max_powerstorage, power_pct)) .. "]" ..

		"label[6.1,1.85;Tank H2: " .. minetest.colorize("#38bdf8", string.format("%d / %d (%d%%)", fuel_amount, fuel_cap, fuel_pct)) .. "]" ..
		"label[6.1,2.3;" .. minetest.colorize(tank_hydrogen_needed > fuel_amount and "#ef4444" or "#38bdf8", tank_fuel_detail) .. "]" ..

		"label[11.6,1.85;Ship size: " .. minetest.colorize("#38bdf8", string.format("%d x %d x %d nodes", ship_scan.size.x, ship_scan.size.y, ship_scan.size.z)) .. "]" ..
		"label[11.6,2.3;" .. minetest.colorize("#f59e0b", string.format("R=%d | %d nodes / %d backbone", ship_scan.effective_radius, ship_scan.node_count, ship_scan.backbone_count)) .. "]" ..

		"box[0.4,3.05;8.0,5.05;#132034]" ..
		"label[0.7,3.35;DESTINATION]" ..
		"field[0.7,3.7;1.45,0.7;x;X;" .. current_x .. "]" ..
		"field[2.3,3.7;1.45,0.7;y;Y;" .. current_y .. "]" ..
		"field[3.9,3.7;1.45,0.7;z;Z;" .. current_z .. "]" ..
		"field[5.6,3.7;2.1,0.7;radius;Jump Radius;" .. radius .. "]" ..
		"label[0.7,4.55;Jump Radius controls the node volume moved, not measured ship dimensions.]" ..
		"label[0.7,4.95;Engine: " .. string.format("%d, %d, %d", pos and pos.x or 0, pos and pos.y or 0, pos and pos.z or 0) ..
			"  Target: " .. string.format("%d, %d, %d", current_x, current_y, current_z) .. "]" ..
		"label[0.7,5.3;Axis change: " ..
			string.format("%+d, %+d, %+d", pos and current_x - pos.x or 0, pos and current_y - pos.y or 0, pos and current_z - pos.z or 0) .. "]" ..
		"label[0.7,5.6;" .. route_guidance .. "]" ..

		"label[0.7,5.95;PRESETS]" ..
		"button[0.7,6.2;3.1,0.55;preset_surface;Surface (Y=20)]" ..
		"button[4.1,6.2;3.5,0.55;preset_orbit;Low Orbit (Y=1,200)]" ..
		"button[0.7,6.85;3.1,0.55;preset_asteroids;Asteroids (Y=5,200)]" ..
		"button[4.1,6.85;3.5,0.55;preset_mars;Mars Orbit (Y=6,200)]" ..
		"button[0.7,7.5;3.1,0.55;preset_deep;Deep Space (Y=10k)]" ..
		"button[4.1,7.5;3.5,0.55;preset_void;Outer Void (Y=20k)]" ..

		"box[8.7,3.05;7.9,5.05;#132034]" ..
		"label[9.0,3.35;ADJUST TARGET]" ..
		"field[9.0,3.75;2.3,0.7;step;Step (nodes);" .. nudge_step .. "]" ..
		"button[12.0,3.75;1.8,0.62;nudge_y_pos;Up (+Y)]" ..
		"button[14.0,3.75;1.8,0.62;nudge_y_neg;Down (-Y)]" ..
		"button[10.8,4.5;1.8,0.62;nudge_z_neg;North (-Z)]" ..
		"button[8.9,5.2;1.8,0.62;nudge_x_neg;West (-X)]" ..
		"button[12.7,5.2;1.8,0.62;nudge_x_pos;East (+X)]" ..
		"button[10.8,5.9;1.8,0.62;nudge_z_pos;South (+Z)]" ..
		"label[9.0,6.65;BEACON]" ..
		"dropdown[9.0,6.9;5.7,0.65;beacon_select;" .. beacon_dropdown_str .. ";1]" ..
		"button[14.9,6.9;1.35,0.65;plot_beacon;Plot]" ..

		"label[0.5,8.25;DRIVE FUEL & BOOKMARK SLOTS]" ..
		"label[0.5,8.6;Registered fuel here charges stored EU. This is separate from spacecraft tank propellant.]" ..
		"list[" .. inv_loc .. ";main;0.5,9.0;8,1;]" ..
		"button[0.5,9.8;2.5,0.65;write_book;Write coordinates]" ..
		"button[3.15,9.8;2.5,0.65;read_book;Read bookmark]" ..

		"label[0.5,10.7;PLAYER INVENTORY]" ..
		"list[current_player;main;0.5,11.0;8,4;]" ..
		"listring[" .. inv_loc .. ";main]" ..
		"listring[current_player;main]" ..

		upgrade_formspec ..

		"label[9.0,10.2;Launch: " .. minetest.colorize(status_color, action_state) .. "]" ..
		"label[13.0,10.2;Cost: " .. minetest.colorize("#38bdf8", string.format("%d EU", power_req)) .. "]" ..
		"button_exit[9.0,10.65;7.2,1.0;jump;ENGAGE JUMP DRIVE]" ..
		"button[9.0,11.9;2.25,0.7;show;Preview bounds]" ..
		"button[11.4,11.9;2.25,0.7;reset;Reset target]" ..
		"button[13.8,11.9;2.4,0.7;save;Save destination]" ..
		"label[9.0,12.85;Bounds preview draws source (green) and destination (red) in-world when vizlib is available.]" ..
		"label[9.0,13.3;Save destination stores these coordinates and Jump Radius on the drive.]" ..

		"label[0.5,15.0;Destination changes are retained by the engine; jump preflight is always checked server-side.]"

	meta:set_string("formspec", formspec)
end

-- Sync coordinates, Jump Radius, and the optional nudge step from form input
local function sync_coords_from_fields(meta, fields)
	local x = tonumber(fields.x)
	local y = tonumber(fields.y)
	local z = tonumber(fields.z)
	local radius = tonumber(fields.radius)

	if x then meta:set_int("x", jumpdrive.sanitize_coord(x)) end
	if y then meta:set_int("y", jumpdrive.sanitize_coord(y)) end
	if z then meta:set_int("z", jumpdrive.sanitize_coord(z)) end
	if radius and radius >= 1 then
		local max_r = jumpdrive.config and jumpdrive.config.max_radius or 30
		meta:set_int("radius", math.min(radius, max_r))
	end
	local step = valid_nudge_step(fields.step)
	if step then
		meta:set_int("nudge_step", step)
	end
end

-- Unified Flight Field Handler for both Direct Engine interaction and Bridge Console Proxies
function jumpdrive_tweaks.handle_flight_fields(pos, fields, sender, is_bridge, formname)
	local meta = minetest.get_meta(pos)
	local playername = sender and sender:is_player() and sender:get_player_name() or ""

	local function refresh_ui()
		jumpdrive.update_formspec(meta, pos)
		if is_bridge and formname and playername ~= "" and not fields.quit then
			minetest.show_formspec(playername, formname, meta:get_string("formspec"))
		end
	end

	-- Handle Reset Button (aligns destination coords with ship position)
	if fields.reset then
		meta:set_int("x", pos.x)
		meta:set_int("y", pos.y)
		meta:set_int("z", pos.z)
		refresh_ui()
		return
	end

	if fields.write_book then
		sync_coords_from_fields(meta, fields)
		jumpdrive.write_to_book(pos, sender)
		refresh_ui()
		return
	elseif fields.read_book then
		sync_coords_from_fields(meta, fields)
		jumpdrive.read_from_book(pos)
		refresh_ui()
		return
	end

	-- Handle Show / Project Bounds Button
	if fields.show then
		sync_coords_from_fields(meta, fields)
		local ship_scan = jumpdrive_tweaks.scan_spacecraft(pos)
		local target_pos = {x = meta:get_int("x"), y = meta:get_int("y"), z = meta:get_int("z")}
		local delta_vec = vector.subtract(target_pos, pos)
		local target_min = vector.add(ship_scan.min_pos, delta_vec)
		local target_max = vector.add(ship_scan.max_pos, delta_vec)

		local can_draw_bounds = minetest.get_modpath("vizlib") and vizlib and type(vizlib.draw_box) == "function"
		if can_draw_bounds then
			vizlib.draw_box(ship_scan.min_pos, ship_scan.max_pos, { color = "#00ff00", player = sender })
			vizlib.draw_box(target_min, target_max, { color = "#ff0000", player = sender })
		end
		if playername ~= "" then
			if can_draw_bounds then
				minetest.chat_send_player(playername, string.format("Bounds shown: green = source, red = destination. Ship spans [%d,%d,%d] to [%d,%d,%d] (%d x %d x %d; %d nodes, %d backbone).",
					ship_scan.min_pos.x, ship_scan.min_pos.y, ship_scan.min_pos.z,
					ship_scan.max_pos.x, ship_scan.max_pos.y, ship_scan.max_pos.z,
					ship_scan.size.x, ship_scan.size.y, ship_scan.size.z,
					ship_scan.node_count, ship_scan.backbone_count))
			else
				minetest.chat_send_player(playername, string.format("Bounds visualization unavailable (vizlib missing). Ship bounds: [%d,%d,%d] to [%d,%d,%d] (%d x %d x %d).",
					ship_scan.min_pos.x, ship_scan.min_pos.y, ship_scan.min_pos.z,
					ship_scan.max_pos.x, ship_scan.max_pos.y, ship_scan.max_pos.z,
					ship_scan.size.x, ship_scan.size.y, ship_scan.size.z))
			end
		end
		refresh_ui()
		return
	end

	-- Always sync any modified coordinate text fields first
	sync_coords_from_fields(meta, fields)

	-- Handle orbital presets
	if fields.preset_surface then
		meta:set_int("x", pos.x)
		meta:set_int("y", 20)
		meta:set_int("z", pos.z)
		refresh_ui()
		return
	elseif fields.preset_orbit then
		meta:set_int("x", pos.x)
		meta:set_int("y", 1200)
		meta:set_int("z", pos.z)
		refresh_ui()
		return
	elseif fields.preset_asteroids then
		if pos.y < 1000 then
			meta:set_int("x", pos.x)
			meta:set_int("z", pos.z)
		end
		meta:set_int("y", 5200)
		refresh_ui()
		return
	elseif fields.preset_mars then
		if pos.y < 1000 then
			meta:set_int("x", pos.x)
			meta:set_int("z", pos.z)
		end
		meta:set_int("y", 6200)
		refresh_ui()
		return
	elseif fields.preset_deep then
		if pos.y < 1000 then
			meta:set_int("x", pos.x)
			meta:set_int("z", pos.z)
		end
		meta:set_int("y", 10000)
		refresh_ui()
		return
	elseif fields.preset_void then
		if pos.y < 1000 then
			meta:set_int("x", pos.x)
			meta:set_int("z", pos.z)
		end
		meta:set_int("y", 20000)
		refresh_ui()
		return
	end

	-- Handle relative target nudges using the selected positive whole-number step.
	local function get_nudge_step()
		if fields.step ~= nil then
			return valid_nudge_step(fields.step)
		end
		local step = valid_nudge_step(meta:get_int("nudge_step"))
		if step then
			return step
		end
		return 500
	end

	local has_nudge = fields.nudge_x_pos or fields.nudge_x_neg or fields.nudge_y_pos
		or fields.nudge_y_neg or fields.nudge_z_pos or fields.nudge_z_neg
	if has_nudge then
		local step = get_nudge_step()
		if not step then
			if playername ~= "" then
				minetest.chat_send_player(playername, "Step must be a whole number from 1 to 62,000.")
			end
			refresh_ui()
			return
		end
		local offset = fields.nudge_x_pos and {x = step, y = 0, z = 0}
			or fields.nudge_x_neg and {x = -step, y = 0, z = 0}
			or fields.nudge_y_pos and {x = 0, y = step, z = 0}
			or fields.nudge_y_neg and {x = 0, y = -step, z = 0}
			or fields.nudge_z_pos and {x = 0, y = 0, z = step}
			or {x = 0, y = 0, z = -step}
		meta:set_int("x", jumpdrive.sanitize_coord(meta:get_int("x") + offset.x))
		meta:set_int("y", jumpdrive.sanitize_coord(meta:get_int("y") + offset.y))
		meta:set_int("z", jumpdrive.sanitize_coord(meta:get_int("z") + offset.z))
		refresh_ui()
		return
	end

	-- Handle beacon plotting matching dropdown selection with 2-stage guidance
	if fields.plot_beacon and fields.beacon_select then
		local valid_beacons = jumpdrive_tweaks.get_valid_sorted_beacons and jumpdrive_tweaks.get_valid_sorted_beacons() or {}
		local selected_index = tonumber(fields.beacon_select)
		local selected_binfo = nil

		if selected_index and selected_index > 1 then
			local entry = valid_beacons[selected_index - 1]
			if entry then
				selected_binfo = entry.binfo
			end
		else
			for _, entry in ipairs(valid_beacons) do
				local label = entry.label
				local escaped_label = minetest.formspec_escape(label)
				if fields.beacon_select == label or fields.beacon_select == escaped_label then
					selected_binfo = entry.binfo
					break
				end
			end
		end

		if selected_binfo and selected_binfo.pos then
			local binfo = selected_binfo
			local bx = math.floor(binfo.pos.x)
			local by = math.floor(binfo.pos.y)
			local bz = math.floor(binfo.pos.z)
			local bname = binfo.name or "Beacon"

			local function compute_standoff_arrival(target_x, target_y, target_z)
				local beacon_pos = {x = target_x, y = target_y, z = target_z}
				local dist = vector.distance(pos, beacon_pos)
				if dist < 1 then
					return target_x, target_y, target_z, 0
				end

				local ship_scan = jumpdrive_tweaks.scan_spacecraft(pos)
				local effective_radius = ship_scan and ship_scan.effective_radius or 5
				local standoff_margin = 20
				local standoff_distance = effective_radius + standoff_margin

				if dist <= standoff_distance then
					return target_x, target_y, target_z, 0
				end

				local dir = vector.direction(pos, beacon_pos)
				local delta_dist = dist - standoff_distance
				local ax = jumpdrive.sanitize_coord(math.floor(pos.x + dir.x * delta_dist + 0.5))
				local ay = jumpdrive.sanitize_coord(math.floor(pos.y + dir.y * delta_dist + 0.5))
				local az = jumpdrive.sanitize_coord(math.floor(pos.z + dir.z * delta_dist + 0.5))
				return ax, ay, az, standoff_distance
			end

			-- Case A: Ship in orbit/space (Y >= 1000) and target beacon on surface (Y < 1000)
			if pos.y >= 1000 and by < 1000 then
				if pos.x ~= bx or pos.z ~= bz then
					meta:set_int("x", jumpdrive.sanitize_coord(bx))
					meta:set_int("y", 1200)
					meta:set_int("z", jumpdrive.sanitize_coord(bz))
					refresh_ui()
					if playername ~= "" then
						minetest.chat_send_player(playername, string.format("Orbital Guidance: Plotted approach vector above [%s] at (%d, 1200, %d). Once in position, plot vertical touchdown.", bname, bx, bz))
					end
					return
				else
					meta:set_int("x", jumpdrive.sanitize_coord(bx))
					meta:set_int("y", jumpdrive.sanitize_coord(by))
					meta:set_int("z", jumpdrive.sanitize_coord(bz))
					refresh_ui()
					if playername ~= "" then
						minetest.chat_send_player(playername, string.format("Landing Guidance: Ship aligned in orbit. Plotted vertical descent to [%s] at (%d, %d, %d).", bname, bx, by, bz))
					end
					return
				end
			-- Case B: Ship on surface (Y < 1000) and target beacon in space (Y >= 1000)
			elseif pos.y < 1000 and by >= 1000 then
				if pos.x ~= bx or pos.z ~= bz then
					meta:set_int("x", jumpdrive.sanitize_coord(pos.x))
					meta:set_int("y", 1200)
					meta:set_int("z", jumpdrive.sanitize_coord(pos.z))
					refresh_ui()
					if playername ~= "" then
						minetest.chat_send_player(playername, string.format("Atmospheric Guidance: Plotted vertical ascent to orbit (Y=1,200). Once in orbit, navigate to [%s].", bname))
					end
					return
				else
					local ax, ay, az, so = compute_standoff_arrival(bx, by, bz)
					meta:set_int("x", ax)
					meta:set_int("y", ay)
					meta:set_int("z", az)
					refresh_ui()
					if playername ~= "" then
						if so > 0 then
							minetest.chat_send_player(playername, string.format("Launch Guidance: Plotted ascent to [%s] at (%d, %d, %d) [Standoff: %dm].", bname, ax, ay, az, so))
						else
							minetest.chat_send_player(playername, string.format("Launch Guidance: Plotted vertical ascent to [%s] at (%d, %d, %d).", bname, ax, ay, az))
						end
					end
					return
				end
			else
				-- Case C: Direct navigation
				if by >= 1000 then
					local ax, ay, az, so = compute_standoff_arrival(bx, by, bz)
					meta:set_int("x", ax)
					meta:set_int("y", ay)
					meta:set_int("z", az)
					refresh_ui()
					if playername ~= "" then
						if so > 0 then
							minetest.chat_send_player(playername, string.format("Navigation plotted to beacon: [%s] at (%d, %d, %d) [Standoff: %dm]", bname, ax, ay, az, so))
						else
							minetest.chat_send_player(playername, string.format("Navigation plotted to beacon: [%s] at (%d, %d, %d)", bname, ax, ay, az))
						end
					end
				else
					meta:set_int("x", jumpdrive.sanitize_coord(bx))
					meta:set_int("y", jumpdrive.sanitize_coord(by))
					meta:set_int("z", jumpdrive.sanitize_coord(bz))
					refresh_ui()
					if playername ~= "" then
						minetest.chat_send_player(playername, string.format("Navigation plotted to beacon: [%s] at (%d, %d, %d)", bname, bx, by, bz))
					end
				end
				return
			end
		end
	end

	-- Pass-through to standard engine execution if not handled above
	local orig_engine_def = minetest.registered_nodes["jumpdrive:engine"]
	local orig_receive = orig_engine_def and orig_engine_def._orig_on_receive_fields
	if orig_receive then
		orig_receive(pos, formname or "", fields, sender)
		if is_bridge then
			refresh_ui()
		end
	end
end

-- Hook engine on_receive_fields
local engine_def = minetest.registered_nodes["jumpdrive:engine"]
if engine_def then
	local orig_on_receive = engine_def.on_receive_fields
	minetest.override_item("jumpdrive:engine", {
		_orig_on_receive_fields = orig_on_receive,
		on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
			if not clicker or not clicker:is_player() then return itemstack end
			if itemstack and itemstack:get_name() == "jumpdrive_tweaks:rangefinder" then
				if jumpdrive_tweaks.link_rangefinder then
					return jumpdrive_tweaks.link_rangefinder(itemstack, clicker, pos)
				end
			end
			local meta = minetest.get_meta(pos)
			jumpdrive.update_formspec(meta, pos)
			return itemstack
		end,

		on_punch = function(pos, node, puncher, pointed_thing)
			if not puncher or not puncher:is_player() then return end
			local wielded = puncher:get_wielded_item()
			if wielded and not wielded:is_empty() then return end
			local name = puncher:get_player_name()
			if minetest.is_protected(pos, name) then
				minetest.chat_send_player(name, "Jump engine is protected!")
				return
			end
			local ok, res = jumpdrive.execute_jump(pos, puncher)
			local is_emerging = not ok and type(res) == "string" and res:find("emergence initiated")
			if is_emerging then
				minetest.chat_send_player(name, "[Navigation] " .. tostring(res))
			elseif not ok and res then
				minetest.chat_send_player(name, "Jump aborted: " .. tostring(res))
			end
		end,

		on_receive_fields = function(pos, formname, fields, sender)
			jumpdrive_tweaks.handle_flight_fields(pos, fields, sender, false, formname)
		end
	})
end

-- Global handler for Bridge Console formspec submissions
if minetest.register_on_player_receive_fields then
	minetest.register_on_player_receive_fields(function(player, formname, fields)
		if not player or not player:is_player() then return end
		if formname:find("^jumpdrive_tweaks:bridge_console_") then
			local pos_str = formname:gsub("^jumpdrive_tweaks:bridge_console_", "")
			local engine_pos = minetest.string_to_pos(pos_str)
			if engine_pos then
				local playername = player:get_player_name()
				if minetest.is_protected(engine_pos, playername) then
					minetest.chat_send_player(playername, "Jump Core is protected!")
					return true
				end
				jumpdrive_tweaks.handle_flight_fields(engine_pos, fields, player, true, formname)
				return true
			end
		end
	end)
end

