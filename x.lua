
local function applyReelTestOverrides(stunDuration: number, gainMultiplier: number?, zoneHeight: number?)
	if typeof(getgc) ~= "function" or not debug or type(debug.getupvalues) ~= "function" then
		warn("Required debug/gc functions are unavailable")
		return false
	end

	for _, obj in ipairs(getgc(true)) do
		if type(obj) == "function" then
			local ok, upvals = pcall(debug.getupvalues, obj)
			if ok and type(upvals) == "table" then
				for _, uv in pairs(upvals) do
					if type(uv) == "table" and uv.fish ~= nil and uv.progress ~= nil and uv.zone ~= nil and uv.zoneH ~= nil then
						uv.stunUntil = os.clock() + stunDuration
						uv.target = uv.fish
						if gainMultiplier ~= nil then
							uv.stunGain = gainMultiplier
						end
						if zoneHeight ~= nil then
							uv.zoneH = zoneHeight
							uv.zone = 0
							uv.vel = 0
						end
						return true
					end
				end
			end
		end
	end

	return false
end

applyReelTestOverrides(999, 1, 1)
