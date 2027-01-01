local orig_request_shutdown = minetest.request_shutdown

if orig_request_shutdown then
	function minetest.request_shutdown(message, reconnect, delay)
		if delay ~= nil then
			return orig_request_shutdown(message or "", reconnect, delay)
		elseif reconnect ~= nil then
			return orig_request_shutdown(message or "", reconnect)
		end
		return orig_request_shutdown(message or "")
	end
end

-- Suppress the benign 3d_armor "_material" suffix warning only for spacesuit items.
local orig_log = minetest.log
if orig_log then
	function minetest.log(level, text)
		local msg = text or level
		if type(msg) == "string"
			and msg:find("[3d_armor] Registered armor spacesuit:", 1, true)
			and msg:find('does not have "_material" specified', 1, true)
		then
			return
		end
		if text == nil then
			return orig_log(level)
		end
		return orig_log(level, text)
	end
end
