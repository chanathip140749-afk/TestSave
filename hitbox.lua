
local Info = {
    Function = {
        Source = "Workspace.Thongtang1.FishingRod_Naga.FishingClient",
        Type = "Luau function",
        Name = "finishReel",
        Address = "function: 0x913cc4d99255dc49",
        Protos = {
            --[[ number("1"): ProtoProxy("ProtoProxy") ]]
            --[[ number("2"): ProtoProxy("ProtoProxy") ]]
        },
        Upvalues = {
            "idle",
            game:GetService("ReplicatedStorage").Fishing.Remotes.Action,
            {
                nextT = 9.1976391518525347,
                zone = 0,
                progress = 1,
                fish = 0.14514991249651082,
                agility = 1.3500000000000001,
                target = 0.10090106075447572,
                p = {
                    gain = 0.19822920064433372,
                    burst = 0.59999999999999998,
                    loss = 0.12006303774943017,
                    agility = 1.3500000000000001,
                    zone = 0.32602500000000001,
                    speed = 0.53824966076232772,
                    jitter = 0.046410720368623842,
                    rarity = "rare",
                    dart = 0.11449070029153012
                },
                rarity = "rare",
                pop = 0,
                t = 7.8790751099586487,
                col = Color3.new(0.54901963472366333, 0.76862746477127075, 0.58823531866073608),
                trend = 0.19384291622702718,
                title = "\xE0\xB8\x9B\xE0\xB8\xA5\xE0\xB8\xB2\xE0\xB8\x95\xE0\xB8\xB1\xE0\xB8\xA7\xE0\xB9\x82\xE0\xB8\x95 \xE0\xB9\x81\xE0\xB8\xA3\xE0\xB8\x87\xE0\xB8\x94\xE0\xB8\xB5",
                seed = 64.162171882449599,
                zoneH = 0.32602500000000001,
                vel = 0.0097484151091860888,
                wasIn = true,
                shown = 0.9870576927146103
            },
            function(arg1, arg2, arg3, arg4)
                --[[Name: playSound | Line: 111
                Upvalues: 4
                Function Hash: 900bd8c9e7d2091d252004a1a0ed0c4318fcda9718404177ec348c275a2161d84478d9d555fd973cc98d10fca6c6389a
                LuaEncode: Unable to serialize function]]
                return
            end,
            {
                cast = "rbxasset://sounds/swordslash.wav",
                hook = "rbxasset://sounds/unsheath.wav",
                win = "rbxasset://sounds/victory.wav",
                tick = "rbxasset://sounds/clickfast.wav",
                plop = "rbxasset://sounds/kerplunk.wav",
                ping = "rbxasset://sounds/electronicpingshort.wav",
                snap = "rbxasset://sounds/snap.mp3",
                swim = "rbxasset://sounds/action_swim.mp3"
            },
            game:GetService("Players").LocalPlayer.PlayerGui.FishingGui,
            {
                track = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track,
                cardIcon = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card.TextLabel,
                priceLabel = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card:GetChildren()[7],
                zone = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Zone,
                reelPop = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Pop.UIScale,
                cardImg = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card.TextLabel.ImageLabel,
                chipStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Rarity.UIStroke,
                fishIcon = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Fish,
                cardSub = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card:GetChildren()[6],
                reel = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel,
                bangScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Bang.UIScale,
                progFill = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Progress.Frame,
                rodScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.RodStatus.UIScale,
                progGlow = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Progress.Frame.UIGradient,
                fishScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Fish.UIScale,
                cardStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card.UIStroke,
                trackStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.UIStroke,
                reelStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.UIStroke,
                bang = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Bang,
                progBack = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Progress,
                progTextScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Percent.UIScale,
                fishImg = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Fish.ImageLabel,
                hint = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Hint,
                power = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Power,
                powerFill = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Power.Frame,
                cardScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card.UIScale,
                reelTitle = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Status,
                priceScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card:GetChildren()[7].UIScale,
                zoneStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Zone.UIStroke,
                cardName = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card:GetChildren()[5],
                card = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card,
                chip = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Rarity,
                reelScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.UIScale,
                rod = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.RodStatus,
                progText = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Percent
            }
        },
        Arguments = {
            "Progress",
            1,
            true
        },
        Constants = {
            "reel",
            "catching",
            "Progress",
            100,
            "progress",
            "math",
            "clamp",
            nil,
            "floor",
            nil,
            "wasIn",
            "FireServer",
            "Result",
            "cast",
            0.5,
            1.7,
            "snap",
            0.80000000000000004,
            "task",
            "delay"
        }
    },
    Line = 586,
    Script = game:GetService("Players").LocalPlayer.Character.FishingRod_Naga.FishingClient
}
------------------

local Event = game:GetService("ReplicatedStorage").Fishing.Remotes.Action
local mtHook; mtHook = hookmetamethod(game, "__namecall", function(...)
	local self = ...

	if rawequal(self, Event) and getnamecallmethod() == "FireServer" then
		local Args = table.pack(...)
		
		local Result = table.pack(
			mtHook(self, table.unpack(Args, 1, Args.n))
		)

		print(`Intercepted (__namecall) {Event.Name}:FireServer()`, ...)

		return table.unpack(Result, 1, Result.n)
	end

	return mtHook(...)
end)

local OldFireServer; OldFireServer = hookfunction(Event.FireServer, function(...)
	local self = ...

	if rawequal(self, Event) then
		local Args = table.pack(...)

		local Result = table.pack(
			OldFireServer(table.unpack(Args, 1, Args.n))
		)

		print(`Intercepted (__index) {Event.Name}:FireServer()`, self, table.unpack(Result, 1, Result.n))

		return table.unpack(Result, 1, Result.n)
	end

	return OldFireServer(self, ...)
end)
	-------------------ตอนbarเต็มตกสำเร็จ

local Event = game:GetService("ReplicatedStorage").Fishing.Remotes.Action
Event:FireServer(
    "Progress",
    1,
    true
)
-------------------ขณะสู้กับปลาจนได้0.95ของfishingbar

local Event = game:GetService("ReplicatedStorage").Fishing.Remotes.Action
Event:FireServer(
    "Progress",
    0.95999999999999996,
    true
)
--------------หลังตกเสร็จ
local Info = {
    Function = {
        Source = "Workspace.Thongtang1.FishingRod_Naga.FishingClient",
        Type = "Luau function",
        Name = "finishReel",
        Address = "function: 0x41ecc9415a301f01",
        Protos = {
            --[[ number("1"): ProtoProxy("ProtoProxy") ]]
            --[[ number("2"): ProtoProxy("ProtoProxy") ]]
        },
        Upvalues = {
            "idle",
            game:GetService("ReplicatedStorage").Fishing.Remotes.Action,
            {
                nextT = 9.1976391518525347,
                zone = 0,
                progress = 1,
                fish = 0.14514991249651082,
                agility = 1.3500000000000001,
                target = 0.10090106075447572,
                p = {
                    gain = 0.19822920064433372,
                    burst = 0.59999999999999998,
                    loss = 0.12006303774943017,
                    agility = 1.3500000000000001,
                    zone = 0.32602500000000001,
                    speed = 0.53824966076232772,
                    jitter = 0.046410720368623842,
                    rarity = "rare",
                    dart = 0.11449070029153012
                },
                rarity = "rare",
                pop = 0,
                t = 7.8790751099586487,
                col = Color3.new(0.54901963472366333, 0.76862746477127075, 0.58823531866073608),
                trend = 0.19384291622702718,
                title = "\xE0\xB8\x9B\xE0\xB8\xA5\xE0\xB8\xB2\xE0\xB8\x95\xE0\xB8\xB1\xE0\xB8\xA7\xE0\xB9\x82\xE0\xB8\x95 \xE0\xB9\x81\xE0\xB8\xA3\xE0\xB8\x87\xE0\xB8\x94\xE0\xB8\xB5",
                seed = 64.162171882449599,
                zoneH = 0.32602500000000001,
                vel = 0.0097484151091860888,
                wasIn = true,
                shown = 0.9870576927146103
            },
            function(arg1, arg2, arg3, arg4)
                --[[Name: playSound | Line: 111
                Upvalues: 4
                Function Hash: 900bd8c9e7d2091d252004a1a0ed0c4318fcda9718404177ec348c275a2161d84478d9d555fd973cc98d10fca6c6389a
                LuaEncode: Unable to serialize function]]
                return
            end,
            {
                cast = "rbxasset://sounds/swordslash.wav",
                hook = "rbxasset://sounds/unsheath.wav",
                win = "rbxasset://sounds/victory.wav",
                tick = "rbxasset://sounds/clickfast.wav",
                plop = "rbxasset://sounds/kerplunk.wav",
                ping = "rbxasset://sounds/electronicpingshort.wav",
                snap = "rbxasset://sounds/snap.mp3",
                swim = "rbxasset://sounds/action_swim.mp3"
            },
            game:GetService("Players").LocalPlayer.PlayerGui.FishingGui,
            {
                track = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track,
                cardIcon = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card.TextLabel,
                priceLabel = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card:GetChildren()[7],
                zone = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Zone,
                reelPop = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Pop.UIScale,
                cardImg = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card.TextLabel.ImageLabel,
                chipStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Rarity.UIStroke,
                fishIcon = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Fish,
                cardSub = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card:GetChildren()[6],
                reel = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel,
                bangScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Bang.UIScale,
                progFill = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Progress.Frame,
                rodScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.RodStatus.UIScale,
                progGlow = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Progress.Frame.UIGradient,
                fishScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Fish.UIScale,
                cardStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card.UIStroke,
                trackStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.UIStroke,
                reelStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.UIStroke,
                bang = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Bang,
                progBack = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Progress,
                progTextScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Percent.UIScale,
                fishImg = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Fish.ImageLabel,
                hint = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Hint,
                power = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Power,
                powerFill = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Power.Frame,
                cardScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card.UIScale,
                reelTitle = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Status,
                priceScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card:GetChildren()[7].UIScale,
                zoneStroke = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Track.Zone.UIStroke,
                cardName = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card:GetChildren()[5],
                card = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Card,
                chip = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Rarity,
                reelScale = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.UIScale,
                rod = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.RodStatus,
                progText = game:GetService("Players").LocalPlayer.PlayerGui.FishingGui.Reel.Percent
            }
        },
        Arguments = {
            "Result",
            true
        },
        Constants = {
            "reel",
            "catching",
            "Progress",
            100,
            "progress",
            "math",
            "clamp",
            nil,
            "floor",
            nil,
            "wasIn",
            "FireServer",
            "Result",
            "cast",
            0.5,
            1.7,
            "snap",
            0.80000000000000004,
            "task",
            "delay"
        }
    },
    Line = 587,
    Script = game:GetService("Players").LocalPlayer.Character.FishingRod_Naga.FishingClient
}
	-------------------


local Event = game:GetService("ReplicatedStorage").Fishing.Remotes.Action
local mtHook; mtHook = hookmetamethod(game, "__namecall", function(...)
	local self = ...

	if rawequal(self, Event) and getnamecallmethod() == "FireServer" then
		local Args = table.pack(...)
		
		local Result = table.pack(
			mtHook(self, table.unpack(Args, 1, Args.n))
		)

		print(`Intercepted (__namecall) {Event.Name}:FireServer()`, ...)

		return table.unpack(Result, 1, Result.n)
	end

	return mtHook(...)
end)

local OldFireServer; OldFireServer = hookfunction(Event.FireServer, function(...)
	local self = ...

	if rawequal(self, Event) then
		local Args = table.pack(...)

		local Result = table.pack(
			OldFireServer(table.unpack(Args, 1, Args.n))
		)

		print(`Intercepted (__index) {Event.Name}:FireServer()`, self, table.unpack(Result, 1, Result.n))

		return table.unpack(Result, 1, Result.n)
	end

	return OldFireServer(self, ...)
end)
	-------------------------


local Event = game:GetService("ReplicatedStorage").Fishing.Remotes.Action
Event:FireServer(
    "Result",
    true
)
	-----------------------------------------------------------------
	
