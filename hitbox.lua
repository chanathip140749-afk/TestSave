local v1020, v1024, v1094, v1100, v1190, v1203, v1204, v1208, v1212, v1215, v1281, v1306, v1307, v1310, v1319, v1323, v1340, v1399, v1435, v1436, v1437, v1459, v1473, v1475, v1484, v1486, v1500, v1502, v1553, v1565, v1566, v1567, v1572, v1609, v1615, v1616, v1621, v1732, v1749, v1766, v1771, v1775, v1811, v1871, v1872, v1901, v1902, v1907, v1921, v1944, v420, v423, v446, v521, v586, v684, v685, v688, v715, v733, v751, v769, v790, v971, v976, v977, _
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local AdminMenu = ReplicatedStorage:WaitForChild("AdminMenu")
local AdminConfig_m = require(AdminMenu:WaitForChild("AdminConfig"))
local Request = AdminMenu:WaitForChild("Request")
local Push = AdminMenu:WaitForChild("Push")
local ItemDB_m = require(ReplicatedStorage:WaitForChild("ThaiBag"):WaitForChild("ItemDB"))
local ThaiUI_m = require(ReplicatedStorage:WaitForChild("ThaiUI"))
local SpellDB_m = require(ReplicatedStorage:WaitForChild("MagicSpells"):WaitForChild("SpellDB"))
local HorseConfig_m = require(
    ReplicatedStorage:WaitForChild("HorseMarket"):WaitForChild("HorseConfig")
)
local MysteryConfig_m = require(
    ReplicatedStorage:WaitForChild("MysteryMeditation"):WaitForChild("MysteryConfig")
)
local Color = ThaiUI_m.Color
local v7 = ThaiUI_m.Font
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local t = setmetatable({}, { __mode = "k" })

local function mk(arg1, arg2, arg3) -- line: 28
    -- upvalues:
    --  [1] t (copy)

    local v8 = Instance.new(arg1)

    for key, val in pairs(arg2) do
        v8[key] = val
    end

    if arg3 then
        if v8:IsA("GuiObject") and arg2.LayoutOrder == nil then
            local v9 = (t[arg3] or 0) + 1
            t[arg3] = v9
            v8.LayoutOrder = v9
        end

        v8.Parent = arg3
    end

    return v8
end

local function corner(arg4, arg5) -- line: 41
    -- upvalues:
    --  [1] mk (copy)

    return (mk("UICorner", { CornerRadius = UDim.new(0, arg5 or 6) }, arg4))
end

local function stroke(arg6, arg7, arg8) -- line: 42
    -- upvalues:
    --  [1] mk (copy)
    --  [2] Color (copy)

    local t_2 = { Color = nil, Thickness = nil, ApplyStrokeMode = nil }
    local v12 = mk
    local v11 = arg7 or Color.GoldDim
    t_2.Color = v11
    t_2.Thickness = arg8 or 1
    t_2.ApplyStrokeMode, v11 = Enum.ApplyStrokeMode.Border, arg6

    return (v12("UIStroke", t_2, v11))
end

local _ = function(arg9) --[[ esc ]] -- line: 45
    return (tostring(arg9):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end

local t_3 = {}

for key_1, val_1 in pairs(ItemDB_m.Items) do
    if type(val_1) == "table" and val_1.cat == "use" then
        t_3[key_1] = table.clone(val_1.fx)
    end
end

local function applyFoodJson() -- line: 52
    -- upvalues:
    --  [1] AdminMenu (copy)
    --  [2] HttpService (copy)
    --  [3] t_3 (copy)
    --  [4] ItemDB_m (copy)

    local v13 = {}
    local FoodJSON = AdminMenu:GetAttribute("FoodJSON")

    if type(FoodJSON) == "string" then
        local Success, Result = pcall(function() -- line: 56
            -- upvalues:
            --  [1] HttpService (ref)
            --  [2] FoodJSON (copy)

            return HttpService:JSONDecode(FoodJSON)
        end)

        if Success and type(Result) == "table" then
            v13 = Result
        end
    end

    for key_2, val_2 in pairs(t_3) do
        local v14 = v13[key_2]
        local v15 = ItemDB_m.Items[key_2]
        local table_clone = table.clone
        local v16 = type(v14) == "table" and v14 or val_2
        v15.fx = table_clone(v16)
    end
end

applyFoodJson()
AdminMenu:GetAttributeChangedSignal("FoodJSON"):Connect(applyFoodJson)
local v17 = mk(
    "ScreenGui",
    { Name = "AdminAnnounce", ResetOnSpawn = false, DisplayOrder = 60 },
    PlayerGui
)
local v19 = mk(
    "Frame",
    {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, -120),
        Size = UDim2.new(0.9, 0, 0, 84),
        BackgroundColor3 = Color.OxbloodDeep,
        BorderSizePixel = 0,
        Visible = false
    },
    v17
)
mk("UISizeConstraint", { MaxSize = Vector2.new(540, 84) }, v19)
mk("UICorner", { CornerRadius = UDim.new(0, 10) }, v19)
local t_7 = { Color = nil, Thickness = 2, ApplyStrokeMode = nil }
local v24 = Color.Gold or Color.GoldDim
t_7.Color = v24
t_7.ApplyStrokeMode, v24 = Enum.ApplyStrokeMode.Border, v19
mk("UIStroke", t_7, v24)
local t_8 = {
    Position = nil,
    Size = nil,
    BackgroundTransparency = 1,
    FontFace = nil,
    TextColor3 = nil,
    TextSize = 14,
    TextXAlignment = nil
}
local FromOffset = UDim2.fromOffset(12, 6)
t_8.Position = FromOffset
local New = UDim2.new(1, -24, 0, 20)
t_8.Size = New
t_8.FontFace = v7.Heading
local GoldBright = Color.GoldBright
t_8.TextColor3 = GoldBright
t_8.TextXAlignment, GoldBright = Enum.TextXAlignment.Left, v19
local v26 = mk("TextLabel", t_8, GoldBright)
local t_9 = {
    Position = nil,
    Size = nil,
    BackgroundTransparency = 1,
    FontFace = nil,
    TextColor3 = nil,
    TextSize = 16,
    TextWrapped = true,
    TextXAlignment = nil,
    TextYAlignment = nil
}
local FromOffset_1 = UDim2.fromOffset(12, 28)
t_9.Position = FromOffset_1
local New_1 = UDim2.new(1, -24, 1, -34)
t_9.Size = New_1
t_9.FontFace = v7.BodyBold
t_9.TextColor3 = Color.Ivory
local TextXAlignment_Left = Enum.TextXAlignment.Left
t_9.TextXAlignment = TextXAlignment_Left
t_9.TextYAlignment, TextXAlignment_Left = Enum.TextYAlignment.Top, v19
local v28 = mk("TextLabel", t_9, TextXAlignment_Left)
local v29 = 0
Push.OnClientEvent:Connect(function(arg10, arg11, arg12) -- line: 82
    -- upvalues:
    --  [1] v29 (ref)
    --  [2] v26 (copy)
    --  [3] v28 (copy)
    --  [4] v19 (copy)
    --  [5] TweenService (copy)

    if arg10 ~= "Announce" then
        return
    end

    v29 += 1
    local v30 = v29
    v26.Text = "\240\159\147\162 \224\184\155\224\184\163\224\184\176\224\184\129\224\184\178\224\184\168\224\184\136\224\184\178\224\184\129 " .. tostring(
        arg12
    )
    v28.Text = tostring(arg11)
    v19.Position = UDim2.new(0.5, 0, 0, -120)
    v19.Visible = true
    TweenService:Create(
        v19,
        TweenInfo.new(0.35, Enum.EasingStyle.Back),
        { Position = UDim2.new(0.5, 0, 0, 14) }
    ):Play()
    task.delay(8, function() -- line: 91
        -- upvalues:
        --  [1] v29 (ref)
        --  [2] v30 (copy)
        --  [3] TweenService (ref)
        --  [4] v19 (ref)

        if v29 ~= v30 then
            return
        end

        TweenService:Create(v19, TweenInfo.new(0.3), { Position = UDim2.new(0.5, 0, 0, -120) }):Play()
        task.delay(0.35, function() -- line: 94
            -- upvalues:
            --  [1] v29 (ref)
            --  [2] v30 (ref)
            --  [3] v19 (ref)

            if v29 == v30 then
                v19.Visible = false
            end
        end)
    end)
end)
local v38 = 0
local BindableEvent = Instance.new("BindableEvent")

local _ = function(arg13) --[[ setLevel ]] -- line: 103
    -- upvalues:
    --  [1] v38 (ref)
    --  [2] BindableEvent (copy)

    arg13 = tonumber(arg13) or 0

    if arg13 == v38 then
        return
    end

    v38 = arg13
    BindableEvent:Fire()
end

local _ = function() --[[ level ]] -- line: 109
    -- upvalues:
    --  [1] v38 (ref)

    return v38
end

Push.OnClientEvent:Connect(function(arg14, arg15) -- line: 110
    -- upvalues:
    --  [1] v38 (ref)
    --  [2] BindableEvent (copy)

    if arg14 == "Level" then
        local v41 = tonumber(arg15) or 0

        if v41 == v38 then
            return
        end

        v38 = v41
        BindableEvent:Fire()
    end
end)
task.spawn(function() -- line: 113
    -- upvalues:
    --  [1] Request (copy)
    --  [2] v38 (ref)
    --  [3] BindableEvent (copy)

    local Success_1, Result_1 = pcall(function() -- line: 114
        -- upvalues:
        --  [1] Request (ref)

        return Request:InvokeServer("MyLevel")
    end)

    if Success_1 and type(Result_1) == "table" and Result_1.ok and type(Result_1.data) == "table" then
        local v42 = tonumber(Result_1.data.level) or 0

        if v42 == v38 then
            return
        end

        v38 = v42
        BindableEvent:Fire()
    end
end)
local v43 = false

local function build() -- line: 119
    -- upvalues:
    --  [1] Request (copy)
    --  [2] v43 (ref)
    --  [3] mk (copy)
    --  [4] PlayerGui (copy)
    --  [5] Color (copy)
    --  [6] ThaiUI_m (copy)
    --  [7] v7 (copy)
    --  [8] AdminConfig_m (copy)
    --  [9] ItemDB_m (copy)
    --  [10] SpellDB_m (copy)
    --  [11] MysteryConfig_m (copy)
    --  [12] HorseConfig_m (copy)
    --  [13] ReplicatedStorage (copy)
    --  [14] corner (copy)
    --  [15] stroke (copy)
    --  [16] AdminMenu (copy)
    --  [17] LocalPlayer (copy)
    --  [18] Players (copy)
    --  [19] RunService (copy)
    --  [20] UserInputService (copy)
    --  [21] BindableEvent (copy)
    --  [22] v38 (ref)

    local v303

    local function rawCall(arg16, arg17) -- line: 120
        -- upvalues:
        --  [1] Request (ref)

        local Success_2, Result_2 = pcall(function() -- line: 121
            -- upvalues:
            --  [1] Request (ref)
            --  [2] arg16 (copy)
            --  [3] arg17 (copy)

            return Request:InvokeServer(arg16, arg17)
        end)

        if Success_2 and type(Result_2) == "table" then
            return Result_2
        end

        return {
            ok = false,
            err = "\224\185\128\224\184\138\224\184\183\224\185\136\224\184\173\224\184\161\224\184\149\224\185\136\224\184\173\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137"
        }
    end

    local v44 = rawCall("Init")

    if not v44.ok then
        v43 = false

        return
    end

    local Data = v44.data.perms
    local Data_1 = v44.data.level
    local Data_2 = v44.data.fx
    local Data_3 = v44.data.rates
    local Data_4 = v44.data.server
    local v46 = mk(
        "ScreenGui",
        { Name = "AdminMenu", ResetOnSpawn = false, DisplayOrder = 30, Enabled = false },
        PlayerGui
    )
    local v48 = mk(
        "Frame",
        {
            Name = "Window",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.84),
            BackgroundColor3 = Color.WoodDeep,
            BorderSizePixel = 0,
            Active = true
        },
        v46
    )
    mk(
        "UISizeConstraint",
        { MinSize = Vector2.new(540, 340), MaxSize = Vector2.new(920, 620) },
        v48
    )
    mk("UICorner", { CornerRadius = UDim.new(0, 10) }, v48)
    local t_15 = { Color = nil, Thickness = 2, ApplyStrokeMode = nil }
    local v54 = Color.Gold or Color.GoldDim
    t_15.Color = v54
    t_15.ApplyStrokeMode, v54 = Enum.ApplyStrokeMode.Border, v48
    mk("UIStroke", t_15, v54)
    pcall(function() -- line: 141
        -- upvalues:
        --  [1] ThaiUI_m (ref)
        --  [2] v48 (copy)

        ThaiUI_m.decorate(v48, { CornerSize = 30, Inset = 3 })
    end)
    local t_16 = {
        Position = UDim2.fromOffset(14, 6),
        Size = UDim2.new(1, -60, 0, 26),
        BackgroundTransparency = 1,
        FontFace = v7.Heading,
        Text = "\224\185\143 \224\184\168\224\184\185\224\184\153\224\184\162\224\185\140\224\184\132\224\184\167\224\184\154\224\184\132\224\184\184\224\184\161\224\184\156\224\184\185\224\185\137\224\184\148\224\184\185\224\185\129\224\184\165",
        TextColor3 = Color.GoldBright,
        TextSize = 17,
        TextXAlignment = nil
    }
    local v55 = mk
    t_16.TextXAlignment, t_15 = Enum.TextXAlignment.Left, v48
    local v56 = v55("TextLabel", t_16, t_15)
    t_15 = {
        Position = UDim2.new(0, 10, 1, -28),
        Size = UDim2.new(1, -20, 0, 22),
        BackgroundTransparency = 1,
        FontFace = v7.Body,
        Text = "",
        TextColor3 = Color.IvoryDim,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = nil
    }
    t_16 = mk
    t_15.TextTruncate, v54 = Enum.TextTruncate.AtEnd, v48
    local v58 = t_16("TextLabel", t_15, v54)

    local function setStatus(arg18, arg19) -- line: 148
        -- upvalues:
        --  [1] v58 (copy)
        --  [2] Color (ref)

        v58.Text = tostring(arg18)
        local v60 = v58
        v60.TextColor3 = arg19 and Color.JadeBright or Color.DangerSoft
    end

    local t_18 = {
        normal = { Color.Wood, Color.Ivory },
        primary = { Color.Gold, Color.Ink },
        danger = { Color.Oxblood, Color.Ivory }
    }

    local function btn(
        arg20,
        arg21,
        arg22,
        arg23,
        arg24
    ) -- line: 154
        -- upvalues:
        --  [1] t_18 (copy)
        --  [2] mk (ref)
        --  [3] v7 (ref)
        --  [4] Color (ref)

        local v62 = t_18[arg23 or "normal"]
        local t_22 = {
            Size = UDim2.fromOffset(arg22, 28),
            BackgroundColor3 = v62[1],
            BorderSizePixel = 0,
            AutoButtonColor = true,
            FontFace = nil,
            Text = nil,
            TextColor3 = nil,
            TextSize = 13,
            TextWrapped = true
        }
        local v63 = mk
        t_22.FontFace, t_22.Text = v7.Heading, arg21
        t_22.TextColor3 = v62[2]
        local v64 = v63("TextButton", t_22, arg20)
        mk("UICorner", { CornerRadius = UDim.new(0, 6) }, v64)
        local t_24 = { Color = nil, Thickness = 1, ApplyStrokeMode = nil }
        local v67 = Color.GoldDim or Color.GoldDim
        t_24.Color = v67
        t_24.ApplyStrokeMode, v67 = Enum.ApplyStrokeMode.Border, v64
        mk("UIStroke", t_24, v67)

        if arg24 then
            v64.MouseButton1Click:Connect(arg24)
        end

        return v64
    end

    local function lbl(
        arg25,
        arg26,
        arg27,
        arg28,
        arg29
    ) -- line: 162
        -- upvalues:
        --  [1] mk (ref)
        --  [2] v7 (ref)
        --  [3] Color (ref)

        local t_25 = {
            Size = UDim2.fromOffset(arg27, arg28 or 24),
            BackgroundTransparency = 1,
            FontFace = nil,
            Text = nil,
            TextColor3 = nil,
            TextSize = 14,
            TextXAlignment = nil,
            TextWrapped = true
        }
        local v69 = mk
        t_25.FontFace, t_25.Text = v7.Body, arg26
        t_25.TextColor3 = Color.Ivory
        t_25.TextXAlignment = Enum.TextXAlignment.Left
        local v70 = v69("TextLabel", t_25, arg25)

        if arg29 then
            for key_3, val_3 in pairs(arg29) do
                v70[key_3] = val_3
            end
        end

        return v70
    end

    local function field(arg30, arg31, arg32, arg33) -- line: 168
        -- upvalues:
        --  [1] mk (ref)
        --  [2] Color (ref)
        --  [3] v7 (ref)

        local v72 = mk(
            "TextBox",
            {
                Size = UDim2.fromOffset(arg31, 28),
                BackgroundColor3 = Color.WoodBlack,
                BorderSizePixel = 0,
                FontFace = v7.Body,
                Text = arg33 or "",
                PlaceholderText = arg32 or "",
                PlaceholderColor3 = Color.IvoryMute,
                TextColor3 = Color.Ivory,
                TextSize = 14,
                ClearTextOnFocus = false,
                TextXAlignment = Enum.TextXAlignment.Left
            },
            arg30
        )
        mk("UICorner", { CornerRadius = UDim.new(0, 6) }, v72)
        local t_28 = { Color = nil, Thickness = 1, ApplyStrokeMode = nil }
        local v75 = Color.WoodLine or Color.GoldDim
        t_28.Color = v75
        t_28.ApplyStrokeMode, v75 = Enum.ApplyStrokeMode.Border, v72
        mk("UIStroke", t_28, v75)
        mk("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }, v72)

        if arg31 == 0 then
            v72.Size = UDim2.new(1, -6, 0, 28)
        end

        return v72
    end

    local function header(arg34, arg35) -- line: 177
        -- upvalues:
        --  [1] mk (ref)
        --  [2] v7 (ref)
        --  [3] Color (ref)

        local v79 = mk(
            "Frame",
            { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1 },
            arg34
        )
        local t_31 = {
            Size = UDim2.new(1, 0, 1, -4),
            BackgroundTransparency = 1,
            FontFace = v7.Heading,
            Text = "\224\185\143 " .. arg35,
            TextColor3 = Color.GoldBright,
            TextSize = 14,
            TextXAlignment = nil
        }
        local v80 = mk
        local v81
        t_31.TextXAlignment, v81 = Enum.TextXAlignment.Left, v79
        v80("TextLabel", t_31, v81)
        local t_32 = {
            Size = UDim2.new(1, -6, 0, 1),
            Position = UDim2.new(0, 0, 1, -1),
            BackgroundColor3 = nil,
            BorderSizePixel = 0
        }
        local v82 = mk
        local v83
        t_32.BackgroundColor3, v83 = Color.GoldDim, v79
        v82("Frame", t_32, v83)

        return v79
    end

    local function row(arg36, arg37) -- line: 184
        -- upvalues:
        --  [1] mk (ref)

        local v85 = mk(
            "Frame",
            { Size = UDim2.new(1, 0, 0, arg37 or 28), BackgroundTransparency = 1 },
            arg36
        )
        local t_34 = {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = nil
        }
        local v86 = mk
        local v87
        t_34.SortOrder, v87 = Enum.SortOrder.LayoutOrder, v85
        v86("UIListLayout", t_34, v87)

        return v85
    end

    local function grid(arg38, arg39, arg40) -- line: 190
        -- upvalues:
        --  [1] mk (ref)

        local v89 = mk(
            "Frame",
            {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1
            },
            arg38
        )
        local t_36 = {
            CellSize = UDim2.fromOffset(arg39, arg40 or 28),
            CellPadding = UDim2.fromOffset(6, 6),
            SortOrder = nil
        }
        local v90 = mk
        local v91
        t_36.SortOrder, v91 = Enum.SortOrder.LayoutOrder, v89
        v90("UIGridLayout", t_36, v91)

        return v89
    end

    local t_37 = {}

    local function gate(arg41, arg42) -- line: 198
        -- upvalues:
        --  [1] t_37 (copy)

        table.insert(t_37, { inst = arg41, perm = arg42 })

        return arg41
    end

    local function call(arg43, arg44, arg45) -- line: 200
        -- upvalues:
        --  [1] rawCall (copy)
        --  [2] v58 (copy)
        --  [3] Color (ref)

        local v92 = rawCall(arg43, arg44)

        if not arg45 then
            if v92.ok then
                v58.Text = tostring(
                    v92.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                local v94 = Color.JadeBright
                local v95 = v58

                if not v94 then
                    v94 = Color.DangerSoft
                end

                v95.TextColor3 = v94

                return v92
            end

            v58.Text = tostring(
                v92.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
            )
            v58.TextColor3 = Color.DangerSoft
        end

        return v92
    end

    t_15 = {
        Position = nil,
        Size = nil,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = nil,
        AutomaticCanvasSize = nil,
        CanvasSize = nil
    }
    v54 = mk
    t_15.Position = UDim2.fromOffset(8, 40)
    t_15.Size = UDim2.new(0, 108, 1, -74)
    t_15.ScrollBarImageColor3 = Color.GoldDim
    t_15.AutomaticCanvasSize = Enum.AutomaticSize.Y
    t_15.CanvasSize = UDim2.new()
    local v101 = v54("ScrollingFrame", t_15, v48)
    t_15 = { Padding = nil, SortOrder = nil }
    v54 = UDim.new
    t_16 = mk
    v54 = v54(0, 6)
    t_15.Padding = v54
    t_15.SortOrder, v54 = Enum.SortOrder.LayoutOrder, v101
    t_16("UIListLayout", t_15, v54)
    t_15 = { Position = nil, Size = nil, BackgroundTransparency = 1, ClipsDescendants = true }
    v54 = UDim2.fromOffset
    t_16 = mk
    v54 = v54(120, 40)
    t_15.Position = v54
    v54 = UDim2.new(1, -128, 1, -74)
    t_15.Size = v54
    local v106 = t_16("Frame", t_15, v48)
    local t_42 = {}
    local t_43 = {}
    local v107 = "players"
    local t_44 = {
        {
            id = "players",
            label = "\240\159\145\165 \224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153",
            perm = "Players"
        },
        {
            id = "food",
            label = "\240\159\141\178 \224\184\173\224\184\178\224\184\171\224\184\178\224\184\163",
            perm = "FoodSet"
        },
        {
            id = "hunger",
            label = "\240\159\141\154 \224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167",
            perm = "RatesSet"
        },
        {
            id = "ranks",
            label = "\240\159\142\150 \224\184\162\224\184\168 / \224\184\155\224\185\137\224\184\178\224\184\162\224\184\171\224\184\177\224\184\167",
            perm = "Rank"
        },
        {
            id = "byname",
            label = "\240\159\148\142 \224\184\149\224\184\178\224\184\161\224\184\138\224\184\183\224\185\136\224\184\173",
            perm = "Follow"
        },
        {
            id = "server",
            label = "\240\159\155\160 \224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140",
            perm = "Time"
        },
        {
            id = "logs",
            label = "\240\159\147\156 \224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129",
            perm = "Logs"
        },
        {
            id = "anticheat",
            label = "\240\159\155\161 \224\184\129\224\184\177\224\184\153\224\185\130\224\184\155\224\184\163",
            perm = "AntiCheat"
        },
        {
            id = "titles",
            label = "\240\159\143\133 \224\184\137\224\184\178\224\184\162\224\184\178",
            perm = "TitleSysGet"
        },
        {
            id = "datamon",
            label = "\240\159\147\138 \224\184\130\224\185\137\224\184\173\224\184\161\224\184\185\224\184\165/\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159",
            perm = "DataStatus"
        }
    }

    local function scrollPage(arg46) -- line: 229
        -- upvalues:
        --  [1] mk (ref)
        --  [2] Color (ref)
        --  [3] v106 (copy)
        --  [4] t_42 (copy)

        local v109 = mk(
            "ScrollingFrame",
            {
                Name = arg46,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 5,
                ScrollBarImageColor3 = Color.GoldDim,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(),
                Visible = false
            },
            v106
        )
        local t_48 = { Padding = UDim.new(0, 8), SortOrder = nil }
        local v110 = mk
        local v111
        t_48.SortOrder, v111 = Enum.SortOrder.LayoutOrder, v109
        v110("UIListLayout", t_48, v111)
        mk("UIPadding", { PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, v109)
        t_42[arg46] = v109

        return v109
    end

    local function splitPage(arg47, arg48) -- line: 237
        -- upvalues:
        --  [1] mk (ref)
        --  [2] v106 (copy)
        --  [3] Color (ref)
        --  [4] t_42 (copy)

        local v114 = mk(
            "Frame",
            {
                Name = arg47,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Visible = false
            },
            v106
        )
        local v116 = mk(
            "ScrollingFrame",
            {
                Size = UDim2.new(0, arg48, 1, 0),
                BackgroundColor3 = Color.WoodBlack,
                BackgroundTransparency = 0.3,
                BorderSizePixel = 0,
                ScrollBarThickness = 4,
                ScrollBarImageColor3 = Color.GoldDim,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new()
            },
            v114
        )
        mk("UICorner", { CornerRadius = UDim.new(0, 8) }, v116)
        mk(
            "UIListLayout",
            { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder },
            v116
        )
        mk(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, 4),
                PaddingRight = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, 4)
            },
            v116
        )
        local v122 = mk(
            "ScrollingFrame",
            {
                Position = UDim2.new(0, arg48 + 8, 0, 0),
                Size = UDim2.new(1, -(arg48 + 8), 1, 0),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 5,
                ScrollBarImageColor3 = Color.GoldDim,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new()
            },
            v114
        )
        local t_56 = { Padding = UDim.new(0, 6), SortOrder = nil }
        local v123 = mk
        local v124
        t_56.SortOrder, v124 = Enum.SortOrder.LayoutOrder, v122
        v123("UIListLayout", t_56, v124)
        mk("UIPadding", { PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, v122)
        t_42[arg47] = v114

        return v114, v116, v122
    end

    t_15 = {
        Size = nil,
        BackgroundColor3 = nil,
        BackgroundTransparency = 0.4,
        Visible = false,
        ZIndex = 50,
        Active = true,
        BorderSizePixel = 0
    }
    v54 = UDim2.fromScale
    t_16 = mk
    v54 = v54(1, 1)
    t_15.Size = v54
    v54 = Color3.new(0, 0, 0)
    t_15.BackgroundColor3 = v54
    local v128 = t_16("Frame", t_15, v48)
    mk("UICorner", { CornerRadius = UDim.new(0, 10) }, v128)
    t_15 = mk(
        "Frame",
        {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(330, 140),
            BackgroundColor3 = Color.WoodDeep,
            ZIndex = 51,
            BorderSizePixel = 0
        },
        v128
    )
    mk("UICorner", { CornerRadius = UDim.new(0, 10) }, t_15)
    v54 = { Color = nil, Thickness = 2, ApplyStrokeMode = nil }
    t_16 = Color.Gold or Color.GoldDim
    v54.Color = t_16
    v54.ApplyStrokeMode, t_16 = Enum.ApplyStrokeMode.Border, t_15
    mk("UIStroke", v54, t_16)
    t_16 = {
        Position = UDim2.fromOffset(14, 12),
        Size = UDim2.new(1, -28, 0, 72),
        BackgroundTransparency = 1,
        FontFace = v7.BodyBold,
        TextColor3 = nil,
        TextSize = 16,
        TextWrapped = true,
        ZIndex = 52
    }
    v55 = mk
    t_16.TextColor3, v54 = Color.Ivory, t_15
    local v141 = v55("TextLabel", t_16, v54)
    local v142 = nil
    t_16 = btn(
        t_15,
        "\224\184\162\224\184\183\224\184\153\224\184\162\224\184\177\224\184\153",
        130,
        "danger",
        function() -- line: 262
            -- upvalues:
            --  [1] v128 (copy)
            --  [2] v142 (ref)

            v128.Visible = false
            local v143 = v142
            v142 = nil

            if v143 then
                v143()
            end
        end
    )
    t_16.Position = UDim2.new(0, 14, 1, -42)
    t_16.ZIndex, t_16, v54 = 52, btn, t_15
    t_15 = t_16(
        v54,
        "\224\184\162\224\184\129\224\185\128\224\184\165\224\184\180\224\184\129",
        130,
        "normal",
        function() -- line: 269
            -- upvalues:
            --  [1] v128 (copy)
            --  [2] v142 (ref)

            v128.Visible = false
            v142 = nil
        end
    )
    t_15.Position = UDim2.new(1, -144, 1, -42)
    t_15.ZIndex = 52

    local function confirm(arg49, arg50) -- line: 271
        -- upvalues:
        --  [1] v141 (copy)
        --  [2] v142 (ref)
        --  [3] v128 (copy)

        v141.Text = arg49
        v142 = arg50
        v128.Visible = true
    end

    local v146 = mk(
        "ScreenGui",
        { Name = "AdminPicker", ResetOnSpawn = false, DisplayOrder = 33, Enabled = false },
        PlayerGui
    )
    t_15 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = nil,
        BackgroundTransparency = 0.45,
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0
    }
    v54 = mk
    t_15.BackgroundColor3 = Color3.new(0, 0, 0)
    t_16 = v54("TextButton", t_15, v146)
    t_15 = {
        AnchorPoint = nil,
        Position = nil,
        Size = nil,
        BackgroundColor3 = nil,
        BorderSizePixel = 0,
        Active = true
    }
    v54 = mk
    t_15.AnchorPoint = Vector2.new(0.5, 0.5)
    t_15.Position = UDim2.fromScale(0.5, 0.5)
    t_15.Size = UDim2.fromScale(0.62, 0.78)
    t_15.BackgroundColor3 = Color.WoodDeep
    v55 = v54("Frame", t_15, v146)
    t_15 = { MinSize = nil, MaxSize = nil }
    v54 = mk
    t_15.MinSize = Vector2.new(360, 300)
    t_15.MaxSize = Vector2.new(760, 600)
    v54("UISizeConstraint", t_15, v55)
    t_15 = { CornerRadius = nil }
    v54 = mk
    t_15.CornerRadius = UDim.new(0, 10)
    v54("UICorner", t_15, v55)
    t_15 = { Color = nil, Thickness = 2, ApplyStrokeMode = nil }
    v54 = Color.Gold or Color.GoldDim
    t_15.Color = v54
    t_15.ApplyStrokeMode, v54 = Enum.ApplyStrokeMode.Border, v55
    mk("UIStroke", t_15, v54)
    v54 = {
        Position = nil,
        Size = nil,
        BackgroundTransparency = 1,
        FontFace = nil,
        TextColor3 = nil,
        TextSize = 16,
        TextXAlignment = nil
    }
    local v168 = mk
    v54.Position = UDim2.fromOffset(14, 8)
    v54.Size = UDim2.new(1, -60, 0, 24)
    v54.FontFace = v7.Heading
    v54.TextColor3 = Color.GoldBright
    v54.TextXAlignment, t_15 = Enum.TextXAlignment.Left, v55
    local v173 = v168("TextLabel", v54, t_15)
    t_15 = {
        Position = nil,
        Size = nil,
        BackgroundColor3 = nil,
        BorderSizePixel = 0,
        FontFace = nil,
        Text = "\195\151",
        TextColor3 = nil,
        TextSize = 18
    }
    v54 = UDim2.new
    v168 = mk
    v54 = v54(1, -40, 0, 8)
    t_15.Position = v54
    v54 = UDim2.fromOffset(30, 26)
    t_15.Size = v54
    v54 = Color.Wood
    t_15.BackgroundColor3 = v54
    v54 = v7.Heading
    t_15.FontFace = v54
    t_15.TextColor3, v54 = Color.Ivory, v55
    local v183 = v168("TextButton", t_15, v54)
    t_15 = { CornerRadius = nil }
    v54 = UDim.new
    v168 = mk
    v54 = v54(0, 6)
    t_15.CornerRadius = v54
    v168("UICorner", t_15, v183)
    t_15 = {
        Position = nil,
        Size = nil,
        BackgroundColor3 = nil,
        BorderSizePixel = 0,
        FontFace = nil,
        Text = "",
        PlaceholderText = "\240\159\148\141 \224\184\158\224\184\180\224\184\161\224\184\158\224\185\140\224\184\132\224\185\137\224\184\153\224\184\171\224\184\178...",
        PlaceholderColor3 = nil,
        TextColor3 = nil,
        TextSize = 14,
        ClearTextOnFocus = false,
        TextXAlignment = nil
    }
    v54 = UDim2.fromOffset
    v168 = mk
    v54 = v54(12, 40)
    t_15.Position = v54
    v54 = UDim2.new(1, -24, 0, 30)
    t_15.Size = v54
    v54 = Color.WoodBlack
    t_15.BackgroundColor3 = v54
    v54 = v7.Body
    t_15.FontFace = v54
    v54 = Color.IvoryMute
    t_15.PlaceholderColor3 = v54
    v54 = Color.Ivory
    t_15.TextColor3 = v54
    t_15.TextXAlignment, v54 = Enum.TextXAlignment.Left, v55
    local v200 = v168("TextBox", t_15, v54)
    t_15 = { CornerRadius = nil }
    v54 = UDim.new
    v168 = mk
    v54 = v54(0, 6)
    t_15.CornerRadius = v54
    v168("UICorner", t_15, v200)
    t_15 = { Color = nil, Thickness = 1, ApplyStrokeMode = nil }
    v54 = Color.WoodLine or Color.GoldDim
    t_15.Color = v54
    t_15.ApplyStrokeMode, v54 = Enum.ApplyStrokeMode.Border, v200
    mk("UIStroke", t_15, v54)
    t_15 = { PaddingLeft = nil }
    v54 = UDim.new
    v168 = mk
    v54 = v54(0, 8)
    t_15.PaddingLeft = v54
    v168("UIPadding", t_15, v200)
    t_15 = {
        Position = nil,
        Size = nil,
        BackgroundTransparency = 1,
        FontFace = nil,
        TextColor3 = nil,
        TextSize = 12,
        TextXAlignment = nil
    }
    v54 = UDim2.new
    v168 = mk
    v54 = v54(0, 14, 1, -26)
    t_15.Position = v54
    v54 = UDim2.new(1, -28, 0, 20)
    t_15.Size = v54
    v54 = v7.Body
    t_15.FontFace = v54
    v54 = Color.IvoryMute
    t_15.TextColor3 = v54
    t_15.TextXAlignment, v54 = Enum.TextXAlignment.Left, v55
    local v226 = v168("TextLabel", t_15, v54)
    t_15 = {
        Position = nil,
        Size = nil,
        BackgroundColor3 = nil,
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        ScrollBarThickness = 6,
        ScrollBarImageColor3 = nil,
        AutomaticCanvasSize = nil,
        CanvasSize = nil
    }
    v54 = UDim2.fromOffset(12, 78)
    t_15.Position = v54
    v54 = UDim2.new(1, -24, 1, -110)
    t_15.Size = v54
    v54 = Color.WoodBlack
    t_15.BackgroundColor3 = v54
    v54 = Color.GoldDim
    t_15.ScrollBarImageColor3 = v54
    t_15.AutomaticCanvasSize = Enum.AutomaticSize.Y
    v54 = UDim2.new()
    t_15.CanvasSize = v54
    local v227 = mk("ScrollingFrame", t_15, v55)
    t_15 = { CornerRadius = nil }
    v54 = UDim.new(0, 8)
    t_15.CornerRadius = v54
    mk("UICorner", t_15, v227)
    t_15 = mk
    v54 = { CellSize = nil, CellPadding = nil, SortOrder = nil }
    v55 = UDim2.new(0.5, -6, 0, 38)
    v54.CellSize = v55
    v55 = UDim2.fromOffset(6, 6)
    v54.CellPadding = v55
    v54.SortOrder, v55 = Enum.SortOrder.LayoutOrder, v227
    t_15("UIGridLayout", v54, v55)
    t_15 = mk
    v54 = { PaddingTop = nil, PaddingLeft = nil, PaddingRight = nil, PaddingBottom = nil }
    v55 = UDim.new(0, 6)
    v54.PaddingTop = v55
    v55 = UDim.new(0, 6)
    v54.PaddingLeft = v55
    v55 = UDim.new(0, 8)
    v54.PaddingRight = v55
    v55 = UDim.new(0, 6)
    v54.PaddingBottom = v55
    t_15("UIPadding", v54, v227)
    local t_81 = {}
    local v261 = nil
    local v262 = nil

    function t_15() --[[ closePicker ]] -- line: 305
        -- upvalues:
        --  [1] v146 (copy)
        --  [2] v261 (ref)

        v146.Enabled = false
        v261 = nil
    end

    local function renderPicker() -- line: 306
        -- upvalues:
        --  [1] v227 (copy)
        --  [2] v200 (copy)
        --  [3] t_81 (ref)
        --  [4] mk (ref)
        --  [5] v262 (ref)
        --  [6] Color (ref)
        --  [7] v7 (ref)
        --  [8] v261 (ref)
        --  [9] v146 (copy)
        --  [10] v226 (copy)

        for _, child in ipairs(v227:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local lowerText = string.lower(v200.Text or "")
        local v264 = 0
        local v276

        for key_5, val_4 in ipairs(t_81) do
            local lowerText_1 = string.lower(
                (val_4.label or "") .. " " .. (val_4.sub or "") .. " " .. tostring(val_4.key or "")
            )

            if lowerText == "" or string.find(lowerText_1, lowerText, 1, true) then
                v264 += 1
                local t_82 = {
                    BackgroundColor3 = nil,
                    BorderSizePixel = 0,
                    AutoButtonColor = true,
                    Text = "",
                    LayoutOrder = nil
                }
                local v270 = if key_5 ~= v262 then Color.Wood else Color.Oxblood or Color.Wood
                t_82.BackgroundColor3 = v270
                t_82.LayoutOrder = key_5
                local v269 = mk("TextButton", t_82, v227)
                mk("UICorner", { CornerRadius = UDim.new(0, 6) }, v269)
                local t_84 = { Color = nil, Thickness = 1, ApplyStrokeMode = nil }
                local v273 = Color.GoldDim or Color.GoldDim
                t_84.Color = v273
                t_84.ApplyStrokeMode, v273 = Enum.ApplyStrokeMode.Border, v269
                mk("UIStroke", t_84, v273)

                if val_4.color then
                    local t_85 = {
                        Position = UDim2.new(0, 6, 0.5, -11),
                        Size = UDim2.fromOffset(22, 22),
                        BackgroundColor3 = nil,
                        BorderSizePixel = 0
                    }
                    local v275 = mk
                    t_85.BackgroundColor3, t_84 = val_4.color, v269
                    v276 = v275("Frame", t_85, t_84)
                    mk("UICorner", { CornerRadius = UDim.new(0, 11) }, v276)
                end

                v276 = if not val_4.color then 8 else 34
                local t_87 = {
                    Position = UDim2.fromOffset(v276, 2),
                    Size = nil,
                    BackgroundTransparency = 1,
                    FontFace = nil,
                    Text = nil,
                    TextColor3 = nil,
                    TextSize = 14,
                    TextXAlignment = nil,
                    TextTruncate = nil
                }
                local v280 = mk
                local New_20 = UDim2.new
                local v281 = if not val_4.sub then 34 else 20
                t_87.Size = New_20(1, -v276 - 6, 0, v281)
                t_87.FontFace = v7.BodyBold
                t_87.Text = val_4.label
                local v282 = val_4.textColor or Color.Ivory
                t_87.TextColor3 = v282
                t_87.TextXAlignment = Enum.TextXAlignment.Left
                t_87.TextTruncate, v282 = Enum.TextTruncate.AtEnd, v269
                v280("TextLabel", t_87, v282)

                if val_4.sub then
                    local t_88 = {
                        Position = UDim2.fromOffset(v276, 20),
                        Size = UDim2.new(1, -v276 - 6, 0, 16),
                        BackgroundTransparency = 1,
                        FontFace = v7.Body,
                        Text = val_4.sub,
                        TextColor3 = Color.IvoryMute,
                        TextSize = 11,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = nil
                    }
                    local v283 = mk
                    t_88.TextTruncate, v282 = Enum.TextTruncate.AtEnd, v269
                    v283("TextLabel", t_88, v282)
                end

                v269.MouseButton1Click:Connect(function() -- line: 332
                    -- upvalues:
                    --  [1] v261 (ref)
                    --  [2] v146 (ref)
                    --  [3] key_5 (copy)
                    --  [4] val_4 (copy)

                    local v284 = v261
                    v146.Enabled = false
                    v261 = nil

                    if v284 then
                        v284(key_5, val_4)
                    end
                end)
            end
        end

        v226.Text = ("\224\185\129\224\184\170\224\184\148\224\184\135 %d / %d \224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163 \194\183 \224\185\128\224\184\165\224\184\183\224\185\136\224\184\173\224\184\153\224\184\148\224\184\185\224\185\132\224\184\148\224\185\137 \194\183 \224\184\129\224\184\148\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129"):format(
            v264,
            #t_81
        )
    end

    v200:GetPropertyChangedSignal("Text"):Connect(function() -- line: 341
        -- upvalues:
        --  [1] v146 (copy)
        --  [2] renderPicker (copy)

        if v146.Enabled then
            renderPicker()
        end
    end)
    v183.MouseButton1Click:Connect(t_15)
    t_16.MouseButton1Click:Connect(t_15)

    local function openPicker(arg51, arg52, arg53, arg54) -- line: 345
        -- upvalues:
        --  [1] v173 (copy)
        --  [2] t_81 (ref)
        --  [3] v262 (ref)
        --  [4] v261 (ref)
        --  [5] v200 (copy)
        --  [6] v227 (copy)
        --  [7] renderPicker (copy)
        --  [8] v146 (copy)

        v173.Text = "\240\159\147\139 " .. arg51
        t_81 = arg52
        v262 = arg53
        v261 = arg54
        v200.Text = ""
        v227.CanvasPosition = Vector2.zero
        renderPicker()
        v146.Enabled = true
    end

    local _ = function(arg55) --[[ roleName ]] -- line: 355
        -- upvalues:
        --  [1] AdminConfig_m (ref)

        local v291 = AdminConfig_m.RankById[arg55]

        return v291 and v291.nameTh or tostring(arg55)
    end

    local v293 = 3
    local t_89 = {}

    local function nextBanIdx() -- line: 361
        -- upvalues:
        --  [1] AdminConfig_m (ref)
        --  [2] v293 (ref)
        --  [3] Data (ref)

        for _ = 1, #AdminConfig_m.BanDurations do
            v293 = v293 % #AdminConfig_m.BanDurations + 1

            if AdminConfig_m.BanDurations[v293].sec ~= -1 or Data.BanPermanent then
                return
            end
        end
    end

    local function updateBanBtns() -- line: 368
        -- upvalues:
        --  [1] t_89 (copy)
        --  [2] AdminConfig_m (ref)
        --  [3] v293 (ref)

        for _, val_5 in ipairs(t_89) do
            val_5.Text = "\226\143\177 " .. AdminConfig_m.BanDurations[v293].label
        end
    end

    local function newBanDurBtn(arg56, arg57) -- line: 371
        -- upvalues:
        --  [1] btn (copy)
        --  [2] nextBanIdx (copy)
        --  [3] t_89 (copy)
        --  [4] AdminConfig_m (ref)
        --  [5] v293 (ref)

        local v294 = btn(
            arg56,
            "",
            arg57,
            "normal",
            function() -- line: 372
                -- upvalues:
                --  [1] nextBanIdx (ref)
                --  [2] t_89 (ref)
                --  [3] AdminConfig_m (ref)
                --  [4] v293 (ref)

                nextBanIdx()

                for _, val_6 in ipairs(t_89) do
                    val_6.Text = "\226\143\177 " .. AdminConfig_m.BanDurations[v293].label
                end
            end
        )
        table.insert(t_89, v294)

        return v294
    end

    local t_90 = {}

    for key_8, val_7 in pairs(ItemDB_m.Items) do
        local g_type = type(val_7)
        local Tool = val_7.tool

        if g_type == "table" and not Tool then
            table.insert(t_90, key_8)
        end
    end

    table.sort(t_90, function(arg58, arg59) -- line: 382
        -- upvalues:
        --  [1] ItemDB_m (ref)

        local v298 = ItemDB_m.Items[arg58]
        local v299 = ItemDB_m.Items[arg59]
        local v300 = ItemDB_m.CategoryOrder[v298.cat] or 9
        local v301 = ItemDB_m.CategoryOrder[v299.cat] or 9

        return if v300 == v301 then v298.name < v299.name else v300 < v301
    end)
    local v304
    local _
    _, v303, v304 = splitPage("players", 150)
    local t_91 = {}
    local t_92 = {}
    local v305 = nil
    local v306 = nil
    local v307 = nil
    local v308 = nil
    local v309 = nil
    local v310 = lbl(
        v304,
        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\136\224\184\178\224\184\129\224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163\224\184\148\224\185\137\224\184\178\224\184\153\224\184\139\224\185\137\224\184\178\224\184\162",
        0,
        58,
        { RichText = true, TextYAlignment = Enum.TextYAlignment.Top }
    )
    v310.Size = UDim2.new(1, -6, 0, 124)

    local _ = function() --[[ cur ]] -- line: 398
        -- upvalues:
        --  [1] v305 (ref)
        --  [2] t_92 (ref)
        --  [3] v58 (copy)
        --  [4] Color (ref)

        local v311 = v305

        if v311 then
            v311 = t_92[v305]
        end

        if not v311 then
            v58.Text = tostring(
                "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
            )
            v58.TextColor3 = Color.DangerSoft
        end

        return v311
    end

    local function act(arg60, arg61) -- line: 403
        -- upvalues:
        --  [1] v305 (ref)
        --  [2] t_92 (ref)
        --  [3] v58 (copy)
        --  [4] Color (ref)
        --  [5] rawCall (copy)
        --  [6] v307 (ref)

        local v313 = v305

        if v313 then
            v313 = t_92[v305]
        end

        if not v313 then
            v58.Text = tostring(
                "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
            )
            v58.TextColor3 = Color.DangerSoft
        end

        if not v313 then
            return
        end

        local v315 = arg61 or {}
        v315.userId = v313.userId
        v313 = rawCall(arg60, v315)

        if v313.ok then
            v58.Text = tostring(
                v313.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
            )
            local v317 = Color.JadeBright
            local v318 = v58

            if not v317 then
                v317 = Color.DangerSoft
            end

            v318.TextColor3 = v317
        else
            v58.Text = tostring(
                v313.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
            )
            v58.TextColor3 = Color.DangerSoft
        end

        task.defer(v307)

        return v313
    end

    local t_94 = {}

    _ = function(arg62, arg63, arg64) --[[ statPair ]] -- line: 414
        -- upvalues:
        --  [1] mk (ref)
        --  [2] v7 (ref)
        --  [3] Color (ref)
        --  [4] t_94 (copy)
        --  [5] field (copy)

        local t_95 = {
            Size = UDim2.fromOffset(62, 28),
            BackgroundTransparency = 1,
            FontFace = nil,
            Text = nil,
            TextColor3 = nil,
            TextSize = 14,
            TextXAlignment = nil,
            TextWrapped = true
        }
        local v320 = mk
        t_95.FontFace, t_95.Text = v7.Body, arg64
        t_95.TextColor3 = Color.Ivory
        local v321
        t_95.TextXAlignment, v321 = Enum.TextXAlignment.Left, arg62
        v320("TextLabel", t_95, v321)
        t_94[arg63] = field(arg62, 56, "0")
    end

    header(
        v304,
        "\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176 \226\128\148 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 / \224\184\161\224\184\178\224\184\153\224\184\178 (\224\184\173\224\184\180\224\185\136\224\184\161/\224\184\161\224\184\178\224\184\153\224\184\178 100 = \224\185\128\224\184\149\224\185\135\224\184\161)"
    )
    local v326 = row(v304, 28)
    local t_96 = {
        Size = nil,
        BackgroundTransparency = 1,
        FontFace = nil,
        Text = "\226\157\164 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\148",
        TextColor3 = nil,
        TextSize = 14,
        TextXAlignment = nil,
        TextWrapped = true
    }
    do
        local v329 = mk
        t_96.Size = UDim2.fromOffset(62, 28)
        t_96.FontFace = v7.Body
        t_96.TextColor3 = Color.Ivory
        t_96.TextXAlignment = Enum.TextXAlignment.Left
        v329("TextLabel", t_96, v326)
        t_94.hp = field(v326, 56, "0")
        t_96 = {
            Size = nil,
            BackgroundTransparency = 1,
            FontFace = nil,
            Text = "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148",
            TextColor3 = nil,
            TextSize = 14,
            TextXAlignment = nil,
            TextWrapped = true
        }
        v329 = mk
        t_96.Size = UDim2.fromOffset(62, 28)
        t_96.FontFace = v7.Body
        t_96.TextColor3 = Color.Ivory
        t_96.TextXAlignment = Enum.TextXAlignment.Left
        v329("TextLabel", t_96, v326)
        t_94.maxHp = field(v326, 56, "0")
        v326 = row(v304, 28)
        t_96 = {
            Size = nil,
            BackgroundTransparency = 1,
            FontFace = nil,
            Text = "\240\159\148\174 \224\184\161\224\184\178\224\184\153\224\184\178",
            TextColor3 = nil,
            TextSize = 14,
            TextXAlignment = nil,
            TextWrapped = true
        }
        v329 = mk
        t_96.Size = UDim2.fromOffset(62, 28)
        t_96.FontFace = v7.Body
        t_96.TextColor3 = Color.Ivory
        t_96.TextXAlignment = Enum.TextXAlignment.Left
        v329("TextLabel", t_96, v326)
        t_94.energy = field(v326, 56, "0")
        t_96 = {
            Size = nil,
            BackgroundTransparency = 1,
            FontFace = nil,
            Text = "\224\184\173\224\184\180\224\185\136\224\184\161\224\184\130\224\185\137\224\184\178\224\184\167",
            TextColor3 = nil,
            TextSize = 14,
            TextXAlignment = nil,
            TextWrapped = true
        }
        v329 = mk
        t_96.Size = UDim2.fromOffset(62, 28)
        t_96.FontFace = v7.Body
        t_96.TextColor3 = Color.Ivory
        t_96.TextXAlignment = Enum.TextXAlignment.Left
        v329("TextLabel", t_96, v326)
        t_94.hunger = field(v326, 56, "0")
        v326 = row(v304, 28)
        t_96 = {
            Size = nil,
            BackgroundTransparency = 1,
            FontFace = nil,
            Text = "\224\184\173\224\184\180\224\185\136\224\184\161\224\184\153\224\185\137\224\184\179",
            TextColor3 = nil,
            TextSize = 14,
            TextXAlignment = nil,
            TextWrapped = true
        }
        v329 = mk
        t_96.Size = UDim2.fromOffset(62, 28)
        t_96.FontFace = v7.Body
        t_96.TextColor3 = Color.Ivory
        t_96.TextXAlignment = Enum.TextXAlignment.Left
        v329("TextLabel", t_96, v326)
        t_94.thirst = field(v326, 56, "0")
        v326 = row(v304, 28)
        t_96 = { inst = v326, perm = "SetStats" }
        table.insert(t_37, t_96)
        btn(
            v326,
            "\240\159\148\174 \224\184\161\224\184\178\224\184\153\224\184\178\224\185\128\224\184\149\224\185\135\224\184\161",
            100,
            "normal",
            function() -- line: 423
                -- upvalues:
                --  [1] act (copy)

                act("SetStats", { energy = 100 })
            end
        )
        btn(
            v326,
            "\226\157\164 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\148\224\185\128\224\184\149\224\185\135\224\184\161",
            100,
            "normal",
            function() -- line: 424
                -- upvalues:
                --  [1] v305 (ref)
                --  [2] t_92 (ref)
                --  [3] v58 (copy)
                --  [4] Color (ref)
                --  [5] act (copy)

                local v369 = v305

                if v369 then
                    v369 = t_92[v305]
                end

                if not v369 then
                    v58.Text = tostring(
                        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v369 then
                    act("SetStats", { hp = v369.maxHp })
                end
            end
        )
        btn(
            v326,
            "\240\159\146\190 \224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\184\132\224\185\136\224\184\178",
            120,
            "primary",
            function() -- line: 428
                -- upvalues:
                --  [1] t_94 (copy)
                --  [2] act (copy)
                --  [3] v308 (ref)

                local t_103 = {}

                for key_9, val_8 in pairs(t_94) do
                    local num = tonumber(val_8.Text)

                    if num then
                        t_103[key_9] = num
                    end
                end

                act("SetStats", t_103)
                v308(true)
            end
        )
        header(v304, "\224\184\136\224\184\177\224\184\148\224\184\129\224\184\178\224\184\163")
        v326 = grid(v304, 124, 28)

        function t_96() -- line: 440
            -- upvalues:
            --  [1] act (copy)

            act("Heal")
        end

        v329 = {
            inst = btn(
                v326,
                "\226\157\164 \224\185\128\224\184\149\224\184\180\224\184\161\224\185\128\224\184\149\224\185\135\224\184\161",
                124,
                "normal",
                t_96
            ),
            perm = "Heal"
        }
        table.insert(t_37, v329)

        function t_96() -- line: 441
            -- upvalues:
            --  [1] act (copy)

            act("Tp", { mode = "goto" })
        end

        v329 = {
            inst = btn(
                v326,
                "\226\158\161 \224\184\167\224\184\178\224\184\163\224\185\140\224\184\155\224\185\132\224\184\155\224\184\171\224\184\178",
                124,
                "normal",
                t_96
            ),
            perm = "Tp"
        }
        table.insert(t_37, v329)

        function t_96() -- line: 442
            -- upvalues:
            --  [1] act (copy)

            act("Tp", { mode = "bring" })
        end

        v329 = {
            inst = btn(
                v326,
                "\226\172\133 \224\184\148\224\184\182\224\184\135\224\184\161\224\184\178\224\184\171\224\184\178",
                124,
                "normal",
                t_96
            ),
            perm = "Tp"
        }
        table.insert(t_37, v329)
    end
    local v397 = btn(
        v326,
        "\226\157\132 \224\184\165\224\185\135\224\184\173\224\184\129\224\184\149\224\184\177\224\184\167",
        124,
        "normal",
        function() -- line: 443
            -- upvalues:
            --  [1] v305 (ref)
            --  [2] t_92 (ref)
            --  [3] v58 (copy)
            --  [4] Color (ref)
            --  [5] act (copy)

            local v394 = v305

            if v394 then
                v394 = t_92[v305]
            end

            if not v394 then
                v58.Text = tostring(
                    "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft
            end

            if v394 then
                act("Freeze", { on = not v394.frozen })
            end
        end
    )
    t_96 = { inst = v397, perm = "Freeze" }
    table.insert(t_37, t_96)
    local v404 = btn(
        v326,
        "\240\159\141\154 \224\185\132\224\184\161\224\185\136\224\184\171\224\184\180\224\184\167",
        124,
        "normal",
        function() -- line: 447
            -- upvalues:
            --  [1] v305 (ref)
            --  [2] t_92 (ref)
            --  [3] v58 (copy)
            --  [4] Color (ref)
            --  [5] act (copy)

            local v401 = v305

            if v401 then
                v401 = t_92[v305]
            end

            if not v401 then
                v58.Text = tostring(
                    "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft
            end

            if v401 then
                act("NoHunger", { on = not v401.noHunger })
            end
        end
    )
    table.insert(t_37, { inst = v404, perm = "NoHunger" })
    t_96 = btn(
        v326,
        "\240\159\142\150 \224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\184\162\224\184\168",
        124,
        "normal",
        function() -- line: 451
            -- upvalues:
            --  [1] v305 (ref)
            --  [2] t_92 (ref)
            --  [3] v58 (copy)
            --  [4] Color (ref)
            --  [5] v309 (ref)
            --  [6] v306 (ref)

            local v409 = v305

            if v409 then
                v409 = t_92[v305]
            end

            if not v409 then
                v58.Text = tostring(
                    "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft
            end

            if v409 then
                v309(v409.name)
                v306("ranks")
            end
        end
    )
    table.insert(t_37, { inst = t_96, perm = "Rank" })
    t_96 = btn(
        v326,
        "\240\159\146\128 \224\184\170\224\184\177\224\185\136\224\184\135\224\184\149\224\184\178\224\184\162",
        124,
        "danger",
        function() -- line: 455
            -- upvalues:
            --  [1] v305 (ref)
            --  [2] t_92 (ref)
            --  [3] v58 (copy)
            --  [4] Color (ref)
            --  [5] act (copy)
            --  [6] v141 (copy)
            --  [7] v142 (ref)
            --  [8] v128 (copy)

            local v415 = v305

            if v415 then
                v415 = t_92[v305]
            end

            if not v415 then
                v58.Text = tostring(
                    "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft
            end

            if v415 then
                v141.Text = "\224\184\170\224\184\177\224\185\136\224\184\135\224\185\131\224\184\171\224\185\137 " .. v415.name .. " \224\184\149\224\184\178\224\184\162?"

                function v142() -- line: 457
                    -- upvalues:
                    --  [1] act (ref)

                    act("Kill")
                end

                v128.Visible = true
            end
        end
    )
    table.insert(t_37, { inst = t_96, perm = "Kill" })
    v326 = header(v304, "\224\184\159\224\185\137\224\184\178\224\184\156\224\185\136\224\184\178")
    table.insert(t_37, { inst = v326, perm = "Strike" })
    do
        local v420 = true
        v326 = row(v304, 28)
        table.insert(t_37, { inst = v326, perm = "Strike" })
        local v423 = nil

        _ = function() --[[ updateStrikeMode ]] -- line: 464
            -- upvalues:
            --  [1] v423 (ref)
            --  [2] v420 (ref)
            --  [3] Color (ref)

            local v424 = v423
            v424.Text = if not v420 then "\226\156\168 \224\185\128\224\184\173\224\184\159\224\185\128\224\184\159\224\184\129\224\184\149\224\185\140\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167" else "\226\157\164 \224\185\128\224\184\170\224\184\181\224\184\162\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148"
            local v426 = v423
            v426.BackgroundColor3 = v420 and Color.Oxblood or Color.Wood
        end

        v423 = btn(
            v326,
            "",
            140,
            "normal",
            function() -- line: 468
                -- upvalues:
                --  [1] v420 (ref)
                --  [2] v423 (ref)
                --  [3] Color (ref)

                v420 = not v420
                local v430 = v423
                v430.Text = if not v420 then "\226\156\168 \224\185\128\224\184\173\224\184\159\224\185\128\224\184\159\224\184\129\224\184\149\224\185\140\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167" else "\226\157\164 \224\185\128\224\184\170\224\184\181\224\184\162\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148"
                local v432 = v423
                v432.BackgroundColor3 = v420 and Color.Oxblood or Color.Wood
            end
        )
        btn(
            v326,
            "\226\154\161 \224\184\159\224\185\137\224\184\178\224\184\156\224\185\136\224\184\178\224\184\132\224\184\153\224\184\153\224\184\181\224\185\137",
            130,
            "danger",
            function() -- line: 469
                -- upvalues:
                --  [1] v305 (ref)
                --  [2] t_92 (ref)
                --  [3] v58 (copy)
                --  [4] Color (ref)
                --  [5] v420 (ref)
                --  [6] act (copy)
                --  [7] v141 (copy)
                --  [8] v142 (ref)
                --  [9] v128 (copy)

                local v437 = v305

                if v437 then
                    v437 = t_92[v305]
                end

                if not v437 then
                    v58.Text = tostring(
                        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if not v437 then
                    return
                end

                if v420 then
                    v141.Text = ("\224\185\131\224\184\171\224\185\137\224\184\159\224\185\137\224\184\178\224\184\156\224\185\136\224\184\178 %s (\224\185\128\224\184\170\224\184\181\224\184\162\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148)?"):format(
                        v437.name
                    )

                    function v142() -- line: 473
                        -- upvalues:
                        --  [1] act (ref)

                        act("Strike", { damage = true })
                    end

                    v128.Visible = true

                    return
                end

                act("Strike", { damage = false })
            end
        )
        v423.Text = if v420 then "\226\157\164 \224\185\128\224\184\170\224\184\181\224\184\162\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148" else "\226\156\168 \224\185\128\224\184\173\224\184\159\224\185\128\224\184\159\224\184\129\224\184\149\224\185\140\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167"
        v423.BackgroundColor3 = v420 and Color.Oxblood or Color.Wood
    end
    header(v304, "\224\184\165\224\184\135\224\185\130\224\184\151\224\184\169")
    do
        local v446 = field(
            v304,
            0,
            "\224\185\128\224\184\171\224\184\149\224\184\184\224\184\156\224\184\165 (\224\185\132\224\184\161\224\185\136\224\184\154\224\184\177\224\184\135\224\184\132\224\184\177\224\184\154)"
        )
        v326 = row(v304, 28)
        table.insert(t_37, { inst = v326, perm = "Kick" })
        btn(
            v326,
            "\240\159\145\162 \224\185\128\224\184\149\224\184\176\224\184\173\224\184\173\224\184\129",
            110,
            "danger",
            function() -- line: 483
                -- upvalues:
                --  [1] v305 (ref)
                --  [2] t_92 (ref)
                --  [3] v58 (copy)
                --  [4] Color (ref)
                --  [5] act (copy)
                --  [6] v446 (copy)
                --  [7] v141 (copy)
                --  [8] v142 (ref)
                --  [9] v128 (copy)

                local v455 = v305

                if v455 then
                    v455 = t_92[v305]
                end

                if not v455 then
                    v58.Text = tostring(
                        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v455 then
                    v141.Text = "\224\185\128\224\184\149\224\184\176 " .. v455.name .. " \224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\185\128\224\184\129\224\184\161?"

                    function v142() -- line: 485
                        -- upvalues:
                        --  [1] act (ref)
                        --  [2] v446 (ref)

                        act("Kick", { reason = v446.Text })
                    end

                    v128.Visible = true
                end
            end
        )
        v326 = row(v304, 28)
        table.insert(t_37, { inst = v326, perm = "Ban" })
        t_96 = btn(
            v326,
            "",
            108,
            "normal",
            function() -- line: 372
                -- upvalues:
                --  [1] nextBanIdx (copy)
                --  [2] t_89 (copy)
                --  [3] AdminConfig_m (ref)
                --  [4] v293 (ref)

                nextBanIdx()

                for _, val_9 in ipairs(t_89) do
                    val_9.Text = "\226\143\177 " .. AdminConfig_m.BanDurations[v293].label
                end
            end
        )
        table.insert(t_89, t_96)
        btn(
            v326,
            "\226\155\148 \224\185\129\224\184\154\224\184\153",
            80,
            "danger",
            function() -- line: 489
                -- upvalues:
                --  [1] v305 (ref)
                --  [2] t_92 (ref)
                --  [3] v58 (copy)
                --  [4] Color (ref)
                --  [5] AdminConfig_m (ref)
                --  [6] v293 (ref)
                --  [7] act (copy)
                --  [8] v446 (copy)
                --  [9] v141 (copy)
                --  [10] v142 (ref)
                --  [11] v128 (copy)

                local v470 = v305

                if v470 then
                    v470 = t_92[v305]
                end

                if not v470 then
                    v58.Text = tostring(
                        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v470 then
                    v141.Text = ("\224\185\129\224\184\154\224\184\153 %s \224\184\153\224\184\178\224\184\153 %s?"):format(
                        v470.name,
                        AdminConfig_m.BanDurations[v293].label
                    )

                    function v142() -- line: 492
                        -- upvalues:
                        --  [1] act (ref)
                        --  [2] v293 (ref)
                        --  [3] v446 (ref)

                        act("Ban", { durationIndex = v293, reason = v446.Text })
                    end

                    v128.Visible = true
                end
            end
        )
    end
    v326 = header(
        v304,
        "\224\185\131\224\184\171\224\185\137\224\185\132\224\184\173\224\185\128\224\184\151\224\184\161"
    )
    table.insert(t_37, { inst = v326, perm = "Give" })
    local v475 = 1
    local v478 = row(v304, 28)
    table.insert(t_37, { inst = v478, perm = "Give" })
    local v479 = nil

    _ = function() --[[ updateItem ]] -- line: 502
        -- upvalues:
        --  [1] ItemDB_m (ref)
        --  [2] t_90 (copy)
        --  [3] v475 (ref)
        --  [4] v479 (ref)

        local v480 = ItemDB_m.Items[t_90[v475]]
        local v481 = v479
        v481.Text = v480 and (v480.icon or "") .. " " .. v480.name or "-"
    end

    local t_121 = {}
    do
        local v483 = ipairs

        for _, val_10 in v483(t_90) do
            local v485 = ItemDB_m.Items[val_10]
            local v486 = ItemDB_m.Rarity and v485.rarity and ItemDB_m.Rarity[v485.rarity]
            local t_122 = {
                label = (v485.icon or "") .. " " .. v485.name,
                sub = nil,
                key = nil,
                textColor = nil
            }
            local v489 = tostring(v485.cat or "") .. " \194\183 " .. val_10
            t_122.sub = v489
            t_122.key = val_10
            v489 = v486 and v486.color or nil
            t_122.textColor = v489
            table.insert(t_121, t_122)
        end
    end
    btn(
        v478,
        "\226\151\128",
        30,
        "normal",
        function() -- line: 514
            -- upvalues:
            --  [1] v475 (ref)
            --  [2] t_90 (copy)
            --  [3] ItemDB_m (ref)
            --  [4] v479 (ref)

            v475 = (v475 - 2) % #t_90 + 1
            local v494 = ItemDB_m.Items[t_90[v475]]
            local v495 = v479
            v495.Text = v494 and (v494.icon or "") .. " " .. v494.name or "-"
        end
    )
    v479 = lbl(
        v478,
        "",
        150,
        28,
        { TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }
    )
    btn(
        v478,
        "\226\150\182",
        30,
        "normal",
        function() -- line: 516
            -- upvalues:
            --  [1] v475 (ref)
            --  [2] t_90 (copy)
            --  [3] ItemDB_m (ref)
            --  [4] v479 (ref)

            v475 = v475 % #t_90 + 1
            local v503 = ItemDB_m.Items[t_90[v475]]
            local v504 = v479
            v504.Text = v503 and (v503.icon or "") .. " " .. v503.name or "-"
        end
    )
    btn(
        v478,
        "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129",
        70,
        "primary",
        function() -- line: 517
            -- upvalues:
            --  [1] t_121 (copy)
            --  [2] v475 (ref)
            --  [3] ItemDB_m (ref)
            --  [4] t_90 (copy)
            --  [5] v479 (ref)
            --  [6] v173 (copy)
            --  [7] t_81 (ref)
            --  [8] v262 (ref)
            --  [9] v261 (ref)
            --  [10] v200 (copy)
            --  [11] v227 (copy)
            --  [12] renderPicker (copy)
            --  [13] v146 (copy)

            local v512 = t_121
            local v513 = v475
            v173.Text = "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\132\224\184\173\224\185\128\224\184\151\224\184\161"
            t_81 = v512
            v262 = v513

            function v261(arg65) -- line: 518
                -- upvalues:
                --  [1] v475 (ref)
                --  [2] ItemDB_m (ref)
                --  [3] t_90 (ref)
                --  [4] v479 (ref)

                v475 = arg65
                local v509 = ItemDB_m.Items[t_90[v475]]
                local v510 = v479
                v510.Text = v509 and (v509.icon or "") .. " " .. v509.name or "-"
            end

            v200.Text = ""
            v227.CanvasPosition = Vector2.zero
            renderPicker()
            v146.Enabled = true
        end
    )
    do
        local v514 = ItemDB_m.Items
        local v515 = v514[t_90[v475]]
        v514 = v515 and (v515.icon or "") .. " " .. v515.name or "-"
        v479.Text = v514
        v514 = row(v304, 28)
        table.insert(t_37, { inst = v514, perm = "Give" })
        local v521 = field(
            v514,
            64,
            "\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153",
            "1"
        )
        btn(
            v514,
            "\240\159\142\129 \224\185\131\224\184\171\224\185\137\224\184\130\224\184\173\224\184\135",
            110,
            "primary",
            function() -- line: 523
                -- upvalues:
                --  [1] act (copy)
                --  [2] t_90 (copy)
                --  [3] v475 (ref)
                --  [4] v521 (copy)

                act("Give", { itemId = t_90[v475], qty = tonumber(v521.Text) })
            end
        )
        v514 = header(
            v304,
            "\224\184\173\224\184\178\224\184\132\224\184\161 / \224\184\170\224\184\129\224\184\180\224\184\165"
        )
        table.insert(t_37, { inst = v514, perm = "Spell" })
    end
    local t_127 = {}
    do
        local v530 = pairs

        for key_12, val_11 in v530(SpellDB_m.Spells) do
            table.insert(t_127, { id = key_12, def = val_11 })
        end
    end
    table.sort(t_127, function(arg66, arg67) -- line: 531
        return arg66.def.name < arg67.def.name
    end)
    local v534 = 1
    local v536 = row(v304, 28)
    table.insert(t_37, { inst = v536, perm = "Spell" })
    local v537 = nil

    local _ = function() --[[ updateSpell ]] -- line: 535
        -- upvalues:
        --  [1] t_127 (copy)
        --  [2] v534 (ref)
        --  [3] v537 (ref)

        local v538 = t_127[v534]
        local v539 = v537
        v539.Text = v538 and (v538.def.icon or "\240\159\147\156") .. " " .. v538.def.name or "-"
    end

    btn(
        v536,
        "\226\151\128",
        30,
        "normal",
        function() -- line: 539
            -- upvalues:
            --  [1] v534 (ref)
            --  [2] t_127 (copy)
            --  [3] v537 (ref)

            v534 = (v534 - 2) % math.max(1, #t_127) + 1
            local v545 = t_127[v534]
            local v546 = v537
            v546.Text = v545 and (v545.def.icon or "\240\159\147\156") .. " " .. v545.def.name or "-"
        end
    )
    v537 = lbl(
        v536,
        "",
        170,
        28,
        { TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }
    )
    btn(
        v536,
        "\226\150\182",
        30,
        "normal",
        function() -- line: 541
            -- upvalues:
            --  [1] v534 (ref)
            --  [2] t_127 (copy)
            --  [3] v537 (ref)

            v534 = v534 % math.max(1, #t_127) + 1
            local v557 = t_127[v534]
            local v558 = v537
            v558.Text = v557 and (v557.def.icon or "\240\159\147\156") .. " " .. v557.def.name or "-"
        end
    )
    local t_131 = {}
    do
        local v560 = ipairs
        local v561 = t_127

        for _, val_12 in v560(v561) do
            local t_132 = { label = nil, sub = nil, key = nil }
            local v562 = val_12.def.icon or "\240\159\147\156"
            local Def = val_12.def.name
            t_132.label = v562 .. " " .. Def
            local Def_1 = val_12.def.ownerOnly
            t_132.sub = val_12.id .. (if Def_1 then " \194\183 \224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\128\224\184\136\224\185\137\224\184\178\224\184\130\224\184\173\224\184\135" else "")
            t_132.key = val_12.id
            table.insert(t_131, t_132)
        end
    end
    btn(
        v536,
        "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129",
        70,
        "primary",
        function() -- line: 546
            -- upvalues:
            --  [1] t_131 (copy)
            --  [2] v534 (ref)
            --  [3] t_127 (copy)
            --  [4] v537 (ref)
            --  [5] v173 (copy)
            --  [6] t_81 (ref)
            --  [7] v262 (ref)
            --  [8] v261 (ref)
            --  [9] v200 (copy)
            --  [10] v227 (copy)
            --  [11] renderPicker (copy)
            --  [12] v146 (copy)

            local v573 = t_131
            local v574 = v534
            v173.Text = "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\173\224\184\178\224\184\132\224\184\161"
            t_81 = v573
            v262 = v574

            function v261(arg68) -- line: 547
                -- upvalues:
                --  [1] v534 (ref)
                --  [2] t_127 (ref)
                --  [3] v537 (ref)

                v534 = arg68
                local v570 = t_127[v534]
                local v571 = v537
                v571.Text = v570 and (v570.def.icon or "\240\159\147\156") .. " " .. v570.def.name or "-"
            end

            v200.Text = ""
            v227.CanvasPosition = Vector2.zero
            renderPicker()
            v146.Enabled = true
        end
    )
    do
        local v577 = row(v304, 28)
        table.insert(t_37, { inst = v577, perm = "Spell" })
        btn(
            v577,
            "\240\159\147\156 \224\185\128\224\184\170\224\184\129\224\184\173\224\184\178\224\184\132\224\184\161\224\184\153\224\184\181\224\185\137",
            120,
            "primary",
            function() -- line: 550
                -- upvalues:
                --  [1] t_127 (copy)
                --  [2] v534 (ref)
                --  [3] act (copy)

                local v582 = t_127[v534]

                if v582 then
                    act("Spell", { spellId = v582.id, mode = "add" })
                end
            end
        )
        local v583 = btn
        v583(
            v577,
            "\226\158\150 \224\184\162\224\184\182\224\184\148\224\184\132\224\184\183\224\184\153",
            90,
            "danger",
            function() -- line: 554
                -- upvalues:
                --  [1] t_127 (copy)
                --  [2] v534 (ref)
                --  [3] v305 (ref)
                --  [4] t_92 (ref)
                --  [5] v58 (copy)
                --  [6] Color (ref)
                --  [7] act (copy)
                --  [8] v141 (copy)
                --  [9] v142 (ref)
                --  [10] v128 (copy)

                local v586 = t_127[v534]
                local v587 = v305

                if v587 then
                    v587 = t_92[v305]
                end

                if not v587 then
                    v58.Text = tostring(
                        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v586 and v587 then
                    v141.Text = ("\224\184\162\224\184\182\224\184\148 %s \224\184\136\224\184\178\224\184\129 %s?"):format(
                        v586.def.name,
                        v587.name
                    )

                    function v142() -- line: 557
                        -- upvalues:
                        --  [1] act (ref)
                        --  [2] v586 (copy)

                        act("Spell", { spellId = v586.id, mode = "remove" })
                    end

                    v128.Visible = true
                end
            end
        )
        local v590 = t_127[v534]

        if v590 then
            v583 = (v590.def.icon or "\240\159\147\156") .. " " .. v590.def.name or "-"
        else
            v583 = "-"
        end

        v537.Text = v583
        v583 = header(
            v304,
            "\224\184\170\224\184\177\224\184\129\224\184\162\224\184\177\224\184\153 / \224\184\163\224\184\173\224\184\162\224\184\170\224\184\177\224\184\129"
        )
        local t_136 = { inst = v583, perm = "Tattoo" }
        table.insert(t_37, t_136)
    end
    local t_137 = {}
    do
        local v592 = pairs

        for key_14, val_13 in v592(ItemDB_m.Items) do
            local g_type_1 = type(val_13)
            local Slot = val_13.slot

            if g_type_1 == "table" and Slot == "tattoo" then
                local t_138 = { id = key_14, it = val_13 }
                table.insert(t_137, t_138)
            end
        end
    end
    table.sort(t_137, function(arg69, arg70) -- line: 568
        return arg69.it.name < arg70.it.name
    end)
    local v595 = 1
    local v597 = row(v304, 28)
    table.insert(t_37, { inst = v597, perm = "Tattoo" })
    local v598 = nil

    local _ = function() --[[ updateTattoo ]] -- line: 572
        -- upvalues:
        --  [1] t_137 (copy)
        --  [2] v595 (ref)
        --  [3] v598 (ref)

        local v599 = t_137[v595]
        local v600 = v598
        v600.Text = v599 and (v599.it.icon or "\240\159\148\177") .. " " .. v599.it.name or "(\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\163\224\184\173\224\184\162\224\184\170\224\184\177\224\184\129\224\185\131\224\184\153 ItemDB)"
    end

    btn(
        v597,
        "\226\151\128",
        30,
        "normal",
        function() -- line: 576
            -- upvalues:
            --  [1] v595 (ref)
            --  [2] t_137 (copy)
            --  [3] v598 (ref)

            v595 = (v595 - 2) % math.max(1, #t_137) + 1
            local v605 = t_137[v595]
            local v606 = v598
            v606.Text = v605 and (v605.it.icon or "\240\159\148\177") .. " " .. v605.it.name or "(\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\163\224\184\173\224\184\162\224\184\170\224\184\177\224\184\129\224\185\131\224\184\153 ItemDB)"
        end
    )
    v598 = lbl(
        v597,
        "",
        170,
        28,
        { TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }
    )
    btn(
        v597,
        "\226\150\182",
        30,
        "normal",
        function() -- line: 578
            -- upvalues:
            --  [1] v595 (ref)
            --  [2] t_137 (copy)
            --  [3] v598 (ref)

            v595 = v595 % math.max(1, #t_137) + 1
            local v613 = t_137[v595]
            local v614 = v598
            v614.Text = v613 and (v613.it.icon or "\240\159\148\177") .. " " .. v613.it.name or "(\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\163\224\184\173\224\184\162\224\184\170\224\184\177\224\184\129\224\185\131\224\184\153 ItemDB)"
        end
    )
    btn(
        v597,
        "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129",
        70,
        "primary",
        function() -- line: 579
            -- upvalues:
            --  [1] t_137 (copy)
            --  [2] v595 (ref)
            --  [3] v598 (ref)
            --  [4] v173 (copy)
            --  [5] t_81 (ref)
            --  [6] v262 (ref)
            --  [7] v261 (ref)
            --  [8] v200 (copy)
            --  [9] v227 (copy)
            --  [10] renderPicker (copy)
            --  [11] v146 (copy)

            local t_141 = {}

            for _, val_14 in ipairs(t_137) do
                table.insert(
                    t_141,
                    {
                        label = (val_14.it.icon or "\240\159\148\177") .. " " .. val_14.it.name,
                        sub = val_14.id,
                        key = val_14.id
                    }
                )
            end

            local v621 = v595
            v173.Text = "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\163\224\184\173\224\184\162\224\184\170\224\184\177\224\184\129"
            t_81 = t_141
            v262 = v621

            function v261(arg71) -- line: 582
                -- upvalues:
                --  [1] v595 (ref)
                --  [2] t_137 (ref)
                --  [3] v598 (ref)

                v595 = arg71
                local v618 = t_137[v595]
                local v619 = v598
                v619.Text = v618 and (v618.it.icon or "\240\159\148\177") .. " " .. v618.it.name or "(\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\163\224\184\173\224\184\162\224\184\170\224\184\177\224\184\129\224\185\131\224\184\153 ItemDB)"
            end

            v200.Text = ""
            v227.CanvasPosition = Vector2.zero
            renderPicker()
            v146.Enabled = true
        end
    )
    v597 = row(v304, 28)
    table.insert(t_37, { inst = v597, perm = "Tattoo" })
    btn(
        v597,
        "\240\159\148\177 \224\185\128\224\184\170\224\184\129+\224\184\170\224\184\167\224\184\161",
        100,
        "primary",
        function() -- line: 585
            -- upvalues:
            --  [1] t_137 (copy)
            --  [2] v595 (ref)
            --  [3] act (copy)

            local v627 = t_137[v595]

            if v627 then
                act("Tattoo", { itemId = v627.id, mode = "add", equip = true })
            end
        end
    )
    btn(
        v597,
        "\240\159\142\146 \224\185\128\224\184\170\224\184\129\224\185\128\224\184\130\224\185\137\224\184\178\224\184\162\224\185\136\224\184\178\224\184\161",
        100,
        "normal",
        function() -- line: 589
            -- upvalues:
            --  [1] t_137 (copy)
            --  [2] v595 (ref)
            --  [3] act (copy)

            local v630 = t_137[v595]

            if v630 then
                act("Tattoo", { itemId = v630.id, mode = "add", equip = false })
            end
        end
    )
    btn(
        v597,
        "\226\158\150 \224\184\162\224\184\182\224\184\148\224\184\132\224\184\183\224\184\153",
        80,
        "danger",
        function() -- line: 593
            -- upvalues:
            --  [1] t_137 (copy)
            --  [2] v595 (ref)
            --  [3] v305 (ref)
            --  [4] t_92 (ref)
            --  [5] v58 (copy)
            --  [6] Color (ref)
            --  [7] act (copy)
            --  [8] v141 (copy)
            --  [9] v142 (ref)
            --  [10] v128 (copy)

            local v633 = t_137[v595]
            local v634 = v305

            if v634 then
                v634 = t_92[v305]
            end

            if not v634 then
                v58.Text = tostring(
                    "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft
            end

            if v633 and v634 then
                v141.Text = ("\224\184\162\224\184\182\224\184\148 %s \224\184\136\224\184\178\224\184\129 %s?"):format(
                    v633.it.name,
                    v634.name
                )

                function v142() -- line: 596
                    -- upvalues:
                    --  [1] act (ref)
                    --  [2] v633 (copy)

                    act("Tattoo", { itemId = v633.id, mode = "remove" })
                end

                v128.Visible = true
            end
        end
    )
    do
        local v637 = t_137[v595]
        local v639

        if v637 then
            v639 = (v637.it.icon or "\240\159\148\177") .. " " .. v637.it.name or "(\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\163\224\184\173\224\184\162\224\184\170\224\184\177\224\184\129\224\185\131\224\184\153 ItemDB)"
        else
            v639 = "(\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\163\224\184\173\224\184\162\224\184\170\224\184\177\224\184\129\224\185\131\224\184\153 ItemDB)"
        end

        v598.Text = v639
    end
    local t_147 = {
        inst = header(
            v304,
            "\224\184\130\224\184\177\224\185\137\224\184\153\224\184\153\224\184\177\224\185\136\224\184\135\224\184\170\224\184\161\224\184\178\224\184\152\224\184\180 (Mystery)"
        ),
        perm = "Meditation"
    }
    table.insert(t_37, t_147)
    local v641 = #MysteryConfig_m.RANKS
    local v642 = v641
    t_147 = row(v304, 28)
    table.insert(t_37, { inst = t_147, perm = "Meditation" })
    local v645 = nil

    local _ = function() --[[ updateMed ]] -- line: 607
        -- upvalues:
        --  [1] MysteryConfig_m (ref)
        --  [2] v642 (ref)
        --  [3] v645 (ref)

        local v646 = MysteryConfig_m.RANKS[v642]
        local v647 = v645
        v647.Text = v646 and ("\240\159\167\152 \224\184\130\224\184\177\224\185\137\224\184\153 %d \194\183 %s"):format(
            v642,
            v646.name
        ) or "\240\159\167\152 \224\184\130\224\184\177\224\185\137\224\184\153 0 \194\183 \224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\130\224\184\177\224\185\137\224\184\153"
    end

    btn(
        t_147,
        "\226\151\128",
        30,
        "normal",
        function() -- line: 611
            -- upvalues:
            --  [1] v642 (ref)
            --  [2] v641 (copy)
            --  [3] MysteryConfig_m (ref)
            --  [4] v645 (ref)

            v642 = (v642 - 1) % (v641 + 1)
            local v652 = MysteryConfig_m.RANKS[v642]
            local v653 = v645
            v653.Text = v652 and ("\240\159\167\152 \224\184\130\224\184\177\224\185\137\224\184\153 %d \194\183 %s"):format(
                v642,
                v652.name
            ) or "\240\159\167\152 \224\184\130\224\184\177\224\185\137\224\184\153 0 \194\183 \224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\130\224\184\177\224\185\137\224\184\153"
        end
    )
    v645 = lbl(
        t_147,
        "",
        170,
        28,
        { TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }
    )
    btn(
        t_147,
        "\226\150\182",
        30,
        "normal",
        function() -- line: 613
            -- upvalues:
            --  [1] v642 (ref)
            --  [2] v641 (copy)
            --  [3] MysteryConfig_m (ref)
            --  [4] v645 (ref)

            v642 = (v642 + 1) % (v641 + 1)
            local v661 = MysteryConfig_m.RANKS[v642]
            local v662 = v645
            v662.Text = v661 and ("\240\159\167\152 \224\184\130\224\184\177\224\185\137\224\184\153 %d \194\183 %s"):format(
                v642,
                v661.name
            ) or "\240\159\167\152 \224\184\130\224\184\177\224\185\137\224\184\153 0 \194\183 \224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\130\224\184\177\224\185\137\224\184\153"
        end
    )
    t_147 = row(v304, 28)
    local t_150 = { inst = t_147, perm = "Meditation" }
    table.insert(t_37, t_150)
    btn(
        t_147,
        "\240\159\167\152 \224\184\149\224\184\177\224\185\137\224\184\135\224\184\130\224\184\177\224\185\137\224\184\153\224\184\153\224\184\181\224\185\137",
        110,
        "primary",
        function() -- line: 615
            -- upvalues:
            --  [1] v305 (ref)
            --  [2] t_92 (ref)
            --  [3] v58 (copy)
            --  [4] Color (ref)
            --  [5] v642 (ref)
            --  [6] act (copy)
            --  [7] v141 (copy)
            --  [8] v142 (ref)
            --  [9] v128 (copy)

            local v671 = v305

            if v671 then
                v671 = t_92[v305]
            end

            if not v671 then
                v58.Text = tostring(
                    "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft
            end

            if not v671 then
                return
            end

            local v673 = v671.mysteryTier or 0

            if v673 > v642 then
                v141.Text = ("\224\184\165\224\184\148\224\184\130\224\184\177\224\185\137\224\184\153\224\184\153\224\184\177\224\185\136\224\184\135\224\184\170\224\184\161\224\184\178\224\184\152\224\184\180\224\184\130\224\184\173\224\184\135 %s \224\184\136\224\184\178\224\184\129\224\184\130\224\184\177\224\185\137\224\184\153 %d \224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\130\224\184\177\224\185\137\224\184\153 %d?"):format(
                    v671.name,
                    v673,
                    v642
                )

                function v142() -- line: 620
                    -- upvalues:
                    --  [1] act (ref)
                    --  [2] v642 (ref)

                    act("Meditation", { tier = v642 })
                end

                v128.Visible = true

                return
            end

            act("Meditation", { tier = v642 })
        end
    )
    btn(
        t_147,
        "\226\173\144 \224\184\130\224\184\177\224\185\137\224\184\153\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148",
        100,
        "normal",
        function() -- line: 627
            -- upvalues:
            --  [1] act (copy)
            --  [2] v641 (copy)

            act("Meditation", { tier = v641 })
        end
    )
    t_147 = MysteryConfig_m.RANKS[v642]
    v645.Text = t_147 and ("\240\159\167\152 \224\184\130\224\184\177\224\185\137\224\184\153 %d \194\183 %s"):format(
        v642,
        t_147.name
    ) or "\240\159\167\152 \224\184\130\224\184\177\224\185\137\224\184\153 0 \194\183 \224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\130\224\184\177\224\185\137\224\184\153"
    t_147 = { inst = header(v304, "\224\184\161\224\185\137\224\184\178"), perm = "Horse" }
    table.insert(t_37, t_147)
    do
        local Tiers = HorseConfig_m.Tiers
        local v684 = 1
        local v685 = true
        t_147 = row(v304, 28)
        t_150 = { inst = t_147, perm = "Horse" }
        table.insert(t_37, t_150)
        local v688 = nil

        _ = function() --[[ updateHorse ]] -- line: 637
            -- upvalues:
            --  [1] Tiers (copy)
            --  [2] v684 (ref)
            --  [3] v688 (ref)

            local v689 = Tiers[v684]
            local v690 = v688
            v690.Text = v689 and "\240\159\144\142 " .. v689.nameTh or "-"
        end

        btn(
            t_147,
            "\226\151\128",
            30,
            "normal",
            function() -- line: 641
                -- upvalues:
                --  [1] v684 (ref)
                --  [2] Tiers (copy)
                --  [3] v688 (ref)

                v684 = (v684 - 2) % math.max(1, #Tiers) + 1
                local v695 = Tiers[v684]
                local v696 = v688
                v696.Text = v695 and "\240\159\144\142 " .. v695.nameTh or "-"
            end
        )
        v688 = lbl(
            t_147,
            "",
            170,
            28,
            { TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }
        )
        btn(
            t_147,
            "\226\150\182",
            30,
            "normal",
            function() -- line: 643
                -- upvalues:
                --  [1] v684 (ref)
                --  [2] Tiers (copy)
                --  [3] v688 (ref)

                v684 = v684 % math.max(1, #Tiers) + 1
                local v703 = Tiers[v684]
                local v704 = v688
                v704.Text = v703 and "\240\159\144\142 " .. v703.nameTh or "-"
            end
        )
        btn(
            t_147,
            "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129",
            70,
            "primary",
            function() -- line: 644
                -- upvalues:
                --  [1] Tiers (copy)
                --  [2] v684 (ref)
                --  [3] v688 (ref)
                --  [4] v173 (copy)
                --  [5] t_81 (ref)
                --  [6] v262 (ref)
                --  [7] v261 (ref)
                --  [8] v200 (copy)
                --  [9] v227 (copy)
                --  [10] renderPicker (copy)
                --  [11] v146 (copy)

                local t_157 = {}

                for _, val_15 in ipairs(Tiers) do
                    table.insert(
                        t_157,
                        {
                            label = "\240\159\144\142 " .. val_15.nameTh,
                            sub = val_15.id,
                            key = val_15.id
                        }
                    )
                end

                local v711 = v684
                v173.Text = "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\161\224\185\137\224\184\178"
                t_81 = t_157
                v262 = v711

                function v261(arg72) -- line: 647
                    -- upvalues:
                    --  [1] v684 (ref)
                    --  [2] Tiers (ref)
                    --  [3] v688 (ref)

                    v684 = arg72
                    local v708 = Tiers[v684]
                    local v709 = v688
                    v709.Text = v708 and "\240\159\144\142 " .. v708.nameTh or "-"
                end

                v200.Text = ""
                v227.CanvasPosition = Vector2.zero
                renderPicker()
                v146.Enabled = true
            end
        )
        t_147 = row(v304, 28)
        table.insert(t_37, { inst = t_147, perm = "Horse" })
        local v715 = nil

        _ = function() --[[ updateSummon ]] -- line: 651
            -- upvalues:
            --  [1] v715 (ref)
            --  [2] v685 (ref)
            --  [3] Color (ref)

            local v716 = v715
            v716.Text = if not v685 then "\226\156\150 \224\185\131\224\184\170\224\185\136\224\184\132\224\184\173\224\184\129\224\185\128\224\184\137\224\184\162\224\185\134" else "\226\156\148 \224\185\128\224\184\163\224\184\181\224\184\162\224\184\129\224\184\173\224\184\173\224\184\129\224\184\161\224\184\178\224\185\128\224\184\165\224\184\162"
            local v718 = v715
            v718.BackgroundColor3 = v685 and Color.Oxblood or Color.Wood
        end

        v715 = btn(
            t_147,
            "",
            150,
            "normal",
            function() -- line: 655
                -- upvalues:
                --  [1] v685 (ref)
                --  [2] v715 (ref)
                --  [3] Color (ref)

                v685 = not v685
                local v721 = v715
                v721.Text = if not v685 then "\226\156\150 \224\185\131\224\184\170\224\185\136\224\184\132\224\184\173\224\184\129\224\185\128\224\184\137\224\184\162\224\185\134" else "\226\156\148 \224\185\128\224\184\163\224\184\181\224\184\162\224\184\129\224\184\173\224\184\173\224\184\129\224\184\161\224\184\178\224\185\128\224\184\165\224\184\162"
                local v723 = v715
                v723.BackgroundColor3 = v685 and Color.Oxblood or Color.Wood
            end
        )
        btn(
            t_147,
            "\240\159\144\142 \224\185\128\224\184\170\224\184\129\224\184\161\224\185\137\224\184\178\224\184\153\224\184\181\224\185\137",
            110,
            "primary",
            function() -- line: 656
                -- upvalues:
                --  [1] Tiers (copy)
                --  [2] v684 (ref)
                --  [3] act (copy)
                --  [4] v685 (ref)

                local v727 = Tiers[v684]

                if v727 then
                    act("Horse", { tierId = v727.id, mode = "add", summon = v685 })
                end
            end
        )
        t_147 = row(v304, 28)
        table.insert(t_37, { inst = t_147, perm = "Horse" })
        btn(
            t_147,
            "\226\158\150 \224\184\162\224\184\182\224\184\148\224\184\161\224\185\137\224\184\178\224\184\153\224\184\181\224\185\137",
            100,
            "danger",
            function() -- line: 661
                -- upvalues:
                --  [1] Tiers (copy)
                --  [2] v684 (ref)
                --  [3] v305 (ref)
                --  [4] t_92 (ref)
                --  [5] v58 (copy)
                --  [6] Color (ref)
                --  [7] act (copy)
                --  [8] v141 (copy)
                --  [9] v142 (ref)
                --  [10] v128 (copy)

                local v733 = Tiers[v684]
                local v734 = v305

                if v734 then
                    v734 = t_92[v305]
                end

                if not v734 then
                    v58.Text = tostring(
                        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v733 and v734 then
                    v141.Text = ("\224\184\162\224\184\182\224\184\148%s \224\184\136\224\184\178\224\184\129 %s?"):format(
                        v733.nameTh,
                        v734.name
                    )

                    function v142() -- line: 664
                        -- upvalues:
                        --  [1] act (ref)
                        --  [2] v733 (copy)

                        act("Horse", { tierId = v733.id, mode = "remove" })
                    end

                    v128.Visible = true
                end
            end
        )
        btn(
            t_147,
            "\240\159\144\142 \224\185\128\224\184\170\224\184\129\224\184\132\224\184\163\224\184\154\224\184\151\224\184\184\224\184\129\224\184\149\224\184\177\224\184\167",
            120,
            "primary",
            function() -- line: 667
                -- upvalues:
                --  [1] act (copy)

                act("Horse", { mode = "addAll" })
            end
        )
        t_150 = btn
        t_150(
            t_147,
            "\240\159\167\185 \224\184\162\224\184\182\224\184\148\224\184\161\224\185\137\224\184\178\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148",
            120,
            "danger",
            function() -- line: 668
                -- upvalues:
                --  [1] v305 (ref)
                --  [2] t_92 (ref)
                --  [3] v58 (copy)
                --  [4] Color (ref)
                --  [5] act (copy)
                --  [6] v141 (copy)
                --  [7] v142 (ref)
                --  [8] v128 (copy)

                local v743 = v305

                if v743 then
                    v743 = t_92[v305]
                end

                if not v743 then
                    v58.Text = tostring(
                        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v743 then
                    v141.Text = ("\224\184\162\224\184\182\224\184\148\224\184\161\224\185\137\224\184\178\224\184\151\224\184\184\224\184\129\224\184\149\224\184\177\224\184\167\224\184\130\224\184\173\224\184\135 %s?"):format(
                        v743.name
                    )

                    function v142() -- line: 670
                        -- upvalues:
                        --  [1] act (ref)

                        act("Horse", { mode = "removeAll" })
                    end

                    v128.Visible = true
                end
            end
        )
        t_147 = Tiers[v684]
        t_150 = t_147 and "\240\159\144\142 " .. t_147.nameTh or "-"
        v688.Text = t_150
        t_150 = if not v685 then "\226\156\150 \224\185\131\224\184\170\224\185\136\224\184\132\224\184\173\224\184\129\224\185\128\224\184\137\224\184\162\224\185\134" else "\226\156\148 \224\185\128\224\184\163\224\184\181\224\184\162\224\184\129\224\184\173\224\184\173\224\184\129\224\184\161\224\184\178\224\185\128\224\184\165\224\184\162"
        v715.Text = t_150
        t_150 = v685 and Color.Oxblood or Color.Wood
        v715.BackgroundColor3 = t_150
    end
    t_150 = header(v304, "\224\184\132\224\185\136\224\184\178\224\184\171\224\184\177\224\184\167")
    table.insert(t_37, { inst = t_150, perm = "Bounty" })
    t_147 = row(v304, 28)
    table.insert(t_37, { inst = t_147, perm = "Bounty" })
    do
        local v751 = field(
            t_147,
            96,
            "\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153",
            "200"
        )
        btn(
            t_147,
            "\240\159\152\136 \224\184\171\224\184\177\224\184\167\224\184\163\224\185\137\224\184\178\224\184\162",
            84,
            "danger",
            function() -- line: 679
                -- upvalues:
                --  [1] act (copy)
                --  [2] v751 (copy)

                act("Bounty", { amount = tonumber(v751.Text), mode = "Evil" })
            end
        )
    end
    t_147 = row(v304, 28)
    table.insert(t_37, { inst = t_147, perm = "Bounty" })
    btn(
        t_147,
        "\240\159\167\185 \224\184\165\224\185\137\224\184\178\224\184\135\224\184\132\224\185\136\224\184\178\224\184\171\224\184\177\224\184\167\224\185\128\224\184\155\224\185\135\224\184\153 0",
        160,
        "normal",
        function() -- line: 681
            -- upvalues:
            --  [1] v305 (ref)
            --  [2] t_92 (ref)
            --  [3] v58 (copy)
            --  [4] Color (ref)
            --  [5] act (copy)
            --  [6] v141 (copy)
            --  [7] v142 (ref)
            --  [8] v128 (copy)

            local v761 = v305

            if v761 then
                v761 = t_92[v305]
            end

            if not v761 then
                v58.Text = tostring(
                    "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft
            end

            if v761 then
                v141.Text = "\224\184\165\224\185\137\224\184\178\224\184\135\224\184\132\224\185\136\224\184\178\224\184\171\224\184\177\224\184\167\224\184\130\224\184\173\224\184\135 " .. v761.name .. " \224\185\128\224\184\155\224\185\135\224\184\153 0?"

                function v142() -- line: 683
                    -- upvalues:
                    --  [1] act (ref)

                    act("Bounty", { mode = "Clear" })
                end

                v128.Visible = true
            end
        end
    )
    t_147 = {
        inst = header(
            v304,
            "\224\185\128\224\184\135\224\184\180\224\184\153 (\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\128\224\184\136\224\185\137\224\184\178\224\184\130\224\184\173\224\184\135)"
        ),
        perm = "Money"
    }
    table.insert(t_37, t_147)
    t_147 = row(v304, 28)
    table.insert(t_37, { inst = t_147, perm = "Money" })
    do
        local v769 = field(
            t_147,
            96,
            "\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\185\128\224\184\135\224\184\180\224\184\153"
        )
        btn(
            t_147,
            "\226\158\149 \224\185\128\224\184\170\224\184\129",
            66,
            "primary",
            function() -- line: 689
                -- upvalues:
                --  [1] act (copy)
                --  [2] v769 (copy)

                act("Money", { amount = tonumber(v769.Text), mode = "add" })
            end
        )
        btn(
            t_147,
            "\226\158\150 \224\184\162\224\184\182\224\184\148",
            66,
            "danger",
            function() -- line: 690
                -- upvalues:
                --  [1] act (copy)
                --  [2] v769 (copy)

                act("Money", { amount = tonumber(v769.Text), mode = "remove" })
            end
        )
    end
    t_147 = {
        inst = header(
            v304,
            "\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\184\170\224\184\184\224\185\136\224\184\161\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163 (Reroll)"
        ),
        perm = "Reroll"
    }
    table.insert(t_37, t_147)
    t_147 = row(v304, 28)
    table.insert(t_37, { inst = t_147, perm = "Reroll" })
    do
        local v790 = field(
            t_147,
            96,
            "\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135",
            "10"
        )
        btn(
            t_147,
            "\226\158\149 \224\185\128\224\184\170\224\184\129",
            66,
            "primary",
            function() -- line: 695
                -- upvalues:
                --  [1] act (copy)
                --  [2] v790 (copy)

                act("Reroll", { amount = tonumber(v790.Text), mode = "add" })
            end
        )
        btn(
            t_147,
            "\226\158\150 \224\184\162\224\184\182\224\184\148",
            66,
            "danger",
            function() -- line: 696
                -- upvalues:
                --  [1] act (copy)
                --  [2] v790 (copy)

                act("Reroll", { amount = tonumber(v790.Text), mode = "remove" })
            end
        )
    end
    t_147 = header(
        v304,
        "\224\184\163\224\184\185\224\184\155\224\184\165\224\184\177\224\184\129\224\184\169\224\184\147\224\185\140\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163"
    )
    table.insert(t_37, { inst = t_147, perm = "Look" })
    local t_176 = {}
    t_147 = row(v304, 28)
    table.insert(t_37, { inst = t_147, perm = "Look" })
    t_150 = field(t_147, 80, "\224\184\170\224\184\185\224\184\135 cm")
    t_176.height = t_150
    t_150 = field(t_147, 80, "\224\184\171\224\184\153\224\184\177\224\184\129 kg")
    t_176.weight = t_150
    btn(
        t_147,
        "\240\159\147\143 \224\184\149\224\184\177\224\185\137\224\184\135\224\184\163\224\184\185\224\184\155\224\184\163\224\185\136\224\184\178\224\184\135",
        110,
        "primary",
        function() -- line: 704
            -- upvalues:
            --  [1] t_176 (copy)
            --  [2] v58 (copy)
            --  [3] Color (ref)
            --  [4] act (copy)

            local t_178 = {
                height = tonumber(t_176.height.Text),
                weight = tonumber(t_176.weight.Text)
            }

            if not t_178.height and not t_178.weight then
                v58.Text = tostring(
                    "\224\185\131\224\184\170\224\185\136\224\184\170\224\185\136\224\184\167\224\184\153\224\184\170\224\184\185\224\184\135\224\184\171\224\184\163\224\184\183\224\184\173\224\184\153\224\185\137\224\184\179\224\184\171\224\184\153\224\184\177\224\184\129\224\185\128\224\184\155\224\185\135\224\184\153\224\184\149\224\184\177\224\184\167\224\185\128\224\184\165\224\184\130"
                )
                v58.TextColor3 = Color.DangerSoft

                return
            end

            act("Look", t_178)
        end
    )
    t_147 = row(v304, 28)
    table.insert(t_37, { inst = t_147, perm = "Look" })
    t_150 = field(
        t_147,
        130,
        "ID \224\184\156\224\184\161 (\224\185\129\224\184\132\224\184\149\224\184\149\224\184\178\224\184\165\224\185\135\224\184\173\224\184\129)"
    )
    t_176.hair = t_150
    btn(
        t_147,
        "\240\159\146\135 \224\185\131\224\184\170\224\185\136\224\184\156\224\184\161",
        76,
        "primary",
        function() -- line: 714
            -- upvalues:
            --  [1] t_176 (copy)
            --  [2] v58 (copy)
            --  [3] Color (ref)
            --  [4] act (copy)

            local num_1 = tonumber(t_176.hair.Text)

            if not num_1 or num_1 < 1 then
                v58.Text = tostring(
                    "\224\185\131\224\184\170\224\185\136 ID \224\184\156\224\184\161\224\185\128\224\184\155\224\185\135\224\184\153\224\184\149\224\184\177\224\184\167\224\185\128\224\184\165\224\184\130"
                )
                v58.TextColor3 = Color.DangerSoft

                return
            end

            v58.Text = tostring(
                "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\130\224\184\171\224\184\165\224\184\148\224\184\156\224\184\161..."
            )
            local v832 = Color.JadeBright
            local v833 = v58

            if not v832 then
                v832 = Color.DangerSoft
            end

            v833.TextColor3 = v832
            act("Look", { hairId = num_1 })
        end
    )
    btn(
        t_147,
        "\226\134\186 \224\184\156\224\184\161\224\184\151\224\184\181\224\185\136\224\184\170\224\184\184\224\185\136\224\184\161",
        80,
        "normal",
        function() -- line: 720
            -- upvalues:
            --  [1] act (copy)

            act("Look", { hairId = 0 })
        end
    )
    t_147 = row(v304, 28)
    table.insert(t_37, { inst = t_147, perm = "Look" })
    t_150 = field(
        t_147,
        130,
        "ID \224\184\171\224\184\153\224\185\137\224\184\178 (Face/Decal/Image)"
    )
    t_176.face = t_150
    btn(
        t_147,
        "\240\159\153\130 \224\185\131\224\184\170\224\185\136\224\184\171\224\184\153\224\185\137\224\184\178",
        76,
        "primary",
        function() -- line: 723
            -- upvalues:
            --  [1] t_176 (copy)
            --  [2] v58 (copy)
            --  [3] Color (ref)
            --  [4] act (copy)

            local num_2 = tonumber(t_176.face.Text)

            if not num_2 or num_2 < 1 then
                v58.Text = tostring(
                    "\224\185\131\224\184\170\224\185\136 ID \224\184\171\224\184\153\224\185\137\224\184\178\224\185\128\224\184\155\224\185\135\224\184\153\224\184\149\224\184\177\224\184\167\224\185\128\224\184\165\224\184\130"
                )
                v58.TextColor3 = Color.DangerSoft

                return
            end

            v58.Text = tostring(
                "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\130\224\184\171\224\184\165\224\184\148\224\184\171\224\184\153\224\185\137\224\184\178..."
            )
            local v851 = Color.JadeBright
            local v852 = v58

            if not v851 then
                v851 = Color.DangerSoft
            end

            v852.TextColor3 = v851
            act("Look", { faceId = num_2 })
        end
    )
    btn(
        t_147,
        "\226\134\186 \224\184\171\224\184\153\224\185\137\224\184\178\224\184\151\224\184\181\224\185\136\224\184\170\224\184\184\224\185\136\224\184\161",
        80,
        "normal",
        function() -- line: 729
            -- upvalues:
            --  [1] act (copy)

            act("Look", { faceId = 0 })
        end
    )
    local g_require_6 = require(
        ReplicatedStorage:WaitForChild("CharacterCreator"):WaitForChild("Config")
    )
    local t_183 = {}
    do
        local v859 = ipairs
        local t_184 = { "Male", "Female" }

        for _, val_16 in v859(t_184) do
            local v861 = ipairs
            local HAIR = g_require_6.HAIR

            for _, val_17 in v861(HAIR[val_16].Styles) do
                local t_185 = { id = val_17.Id, label = val_17.Name }
                table.insert(t_183, t_185)
            end
        end
    end
    local v863 = 1
    local v865 = row(v304, 28)
    table.insert(t_37, { inst = v865, perm = "Look" })
    local v866 = nil

    local _ = function() --[[ updateStyle ]] -- line: 742
        -- upvalues:
        --  [1] t_183 (copy)
        --  [2] v863 (ref)
        --  [3] v866 (ref)

        local v867 = t_183[v863]
        local v868 = v866
        v868.Text = v867 and v867.label or "-"
    end

    btn(
        v865,
        "\226\151\128",
        30,
        "normal",
        function() -- line: 746
            -- upvalues:
            --  [1] v863 (ref)
            --  [2] t_183 (copy)
            --  [3] v866 (ref)

            v863 = (v863 - 2) % math.max(1, #t_183) + 1
            local v875 = t_183[v863]
            local v876 = v866
            v876.Text = v875 and v875.label or "-"
        end
    )
    v866 = lbl(
        v865,
        "",
        120,
        28,
        { TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }
    )
    btn(
        v865,
        "\226\150\182",
        30,
        "normal",
        function() -- line: 748
            -- upvalues:
            --  [1] v863 (ref)
            --  [2] t_183 (copy)
            --  [3] v866 (ref)

            v863 = v863 % math.max(1, #t_183) + 1
            local v887 = t_183[v863]
            local v888 = v866
            v888.Text = v887 and v887.label or "-"
        end
    )
    btn(
        v865,
        "\240\159\147\139",
        34,
        "primary",
        function() -- line: 749
            -- upvalues:
            --  [1] t_183 (copy)
            --  [2] v863 (ref)
            --  [3] v866 (ref)
            --  [4] v173 (copy)
            --  [5] t_81 (ref)
            --  [6] v262 (ref)
            --  [7] v261 (ref)
            --  [8] v200 (copy)
            --  [9] v227 (copy)
            --  [10] renderPicker (copy)
            --  [11] v146 (copy)

            local t_188 = {}

            for _, val_18 in ipairs(t_183) do
                table.insert(
                    t_188,
                    { label = val_18.label, sub = tostring(val_18.id), key = val_18.id }
                )
            end

            local v897 = v863
            v173.Text = "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\151\224\184\163\224\184\135\224\184\156\224\184\161"
            t_81 = t_188
            v262 = v897

            function v261(arg73) -- line: 752
                -- upvalues:
                --  [1] v863 (ref)
                --  [2] t_183 (ref)
                --  [3] v866 (ref)

                v863 = arg73
                local v894 = t_183[v863]
                local v895 = v866
                v895.Text = v894 and v894.label or "-"
            end

            v200.Text = ""
            v227.CanvasPosition = Vector2.zero
            renderPicker()
            v146.Enabled = true
        end
    )
    local v898 = btn
    v898(
        v865,
        "\240\159\146\135 \224\185\131\224\184\170\224\185\136\224\184\151\224\184\163\224\184\135\224\184\153\224\184\181\224\185\137",
        96,
        "primary",
        function() -- line: 754
            -- upvalues:
            --  [1] t_183 (copy)
            --  [2] v863 (ref)
            --  [3] act (copy)

            local v902 = t_183[v863]

            if v902 then
                act("Look", { hairStyle = v902.id })
            end
        end
    )
    v865 = t_183[v863]
    v898 = v865 and v865.label or "-"
    v866.Text = v898
    v898 = {}
    do
        local v904 = ipairs
        local t_191 = { "Male", "Female" }
        local Color_1

        for _, val_19 in v904(t_191) do
            local List = g_require_6.FACES[val_19].List

            for _, val_20 in ipairs(List) do
                local v907 = g_require_6.FACE_TIERS[val_20.Tier]
                local t_192 = { id = val_20.Id, label = nil, texture = nil, color = nil }
                local v908 = if val_19 ~= "Male" then "\224\184\171\224\184\141\224\184\180\224\184\135 " else "\224\184\138\224\184\178\224\184\162 "
                t_192.label = v908 .. val_20.Name
                local v909
                t_192.texture, v909 = val_20.Texture, v907

                if v909 then
                    Color_1 = v907.Color
                end

                t_192.color = Color_1
                table.insert(v898, t_192)
            end
        end
    end
    local v911 = 1
    local v914 = row(v304, 40)
    table.insert(t_37, { inst = v914, perm = "Look" })
    local v916 = nil
    local v917 = nil

    local _ = function() --[[ updateFace ]] -- line: 771
        -- upvalues:
        --  [1] v898 (copy)
        --  [2] v911 (ref)
        --  [3] v916 (ref)
        --  [4] Color (ref)
        --  [5] v917 (ref)

        local v918 = v898[v911]
        local v919 = v916
        v919.Text = v918 and v918.label or "-"
        local v921 = v916
        v921.TextColor3 = v918 and v918.color or Color.Ivory
        local v922 = v917
        v922.Image = v918 and v918.texture or ""
    end

    btn(
        v914,
        "\226\151\128",
        30,
        "normal",
        function() -- line: 777
            -- upvalues:
            --  [1] v911 (ref)
            --  [2] v898 (copy)
            --  [3] v916 (ref)
            --  [4] Color (ref)
            --  [5] v917 (ref)

            v911 = (v911 - 2) % math.max(1, #v898) + 1
            local v927 = v898[v911]
            local v928 = v916
            v928.Text = v927 and v927.label or "-"
            local v930 = v916
            v930.TextColor3 = v927 and v927.color or Color.Ivory
            local v931 = v917
            v931.Image = v927 and v927.texture or ""
        end
    )
    do
        local t_194 = { Size = nil, BackgroundColor3 = nil, BorderSizePixel = 0, ScaleType = nil }
        local FromOffset_7 = UDim2.fromOffset
        local v934 = mk
        FromOffset_7 = FromOffset_7(36, 36)
        t_194.Size = FromOffset_7
        FromOffset_7 = Color3.fromRGB(228, 186, 148)
        t_194.BackgroundColor3 = FromOffset_7
        t_194.ScaleType, FromOffset_7 = Enum.ScaleType.Fit, v914
        v917 = v934("ImageLabel", t_194, FromOffset_7)
        t_194 = { CornerRadius = nil }
        FromOffset_7 = UDim.new(0, 6)
        t_194.CornerRadius = FromOffset_7
        mk("UICorner", t_194, v917)
        t_194 = Color.GoldDim
        local t_196 = { Color = nil, Thickness = 1, ApplyStrokeMode = nil }
        local v940 = t_194
        local v941 = mk

        if not v940 then
            v940 = Color.GoldDim
        end

        t_196.Color = v940
        t_196.ApplyStrokeMode, v940 = Enum.ApplyStrokeMode.Border, v917
        v941("UIStroke", t_196, v940)
    end
    v916 = lbl(
        v914,
        "",
        112,
        28,
        {
            TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextSize = 13
        }
    )
    btn(
        v914,
        "\226\150\182",
        30,
        "normal",
        function() -- line: 781
            -- upvalues:
            --  [1] v911 (ref)
            --  [2] v898 (copy)
            --  [3] v916 (ref)
            --  [4] Color (ref)
            --  [5] v917 (ref)

            v911 = v911 % math.max(1, #v898) + 1
            local v950 = v898[v911]
            local v951 = v916
            v951.Text = v950 and v950.label or "-"
            local v953 = v916
            v953.TextColor3 = v950 and v950.color or Color.Ivory
            local v954 = v917
            v954.Image = v950 and v950.texture or ""
        end
    )
    btn(
        v914,
        "\240\159\147\139",
        34,
        "primary",
        function() -- line: 782
            -- upvalues:
            --  [1] v898 (copy)
            --  [2] v911 (ref)
            --  [3] v916 (ref)
            --  [4] Color (ref)
            --  [5] v917 (ref)
            --  [6] v173 (copy)
            --  [7] t_81 (ref)
            --  [8] v262 (ref)
            --  [9] v261 (ref)
            --  [10] v200 (copy)
            --  [11] v227 (copy)
            --  [12] renderPicker (copy)
            --  [13] v146 (copy)

            local t_198 = {}

            for _, val_21 in ipairs(v898) do
                table.insert(
                    t_198,
                    { label = val_21.label, textColor = val_21.color, key = val_21.id }
                )
            end

            local v963 = v911
            v173.Text = "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\171\224\184\153\224\185\137\224\184\178"
            t_81 = t_198
            v262 = v963

            function v261(arg74) -- line: 785
                -- upvalues:
                --  [1] v911 (ref)
                --  [2] v898 (ref)
                --  [3] v916 (ref)
                --  [4] Color (ref)
                --  [5] v917 (ref)

                v911 = arg74
                local v958 = v898[v911]
                local v959 = v916
                v959.Text = v958 and v958.label or "-"
                local v961 = v916
                v961.TextColor3 = v958 and v958.color or Color.Ivory
                local v962 = v917
                v962.Image = v958 and v958.texture or ""
            end

            v200.Text = ""
            v227.CanvasPosition = Vector2.zero
            renderPicker()
            v146.Enabled = true
        end
    )
    btn(
        v914,
        "\240\159\152\128 \224\185\131\224\184\170\224\185\136\224\184\171\224\184\153\224\185\137\224\184\178\224\184\153\224\184\181\224\185\137",
        96,
        "primary",
        function() -- line: 787
            -- upvalues:
            --  [1] v898 (copy)
            --  [2] v911 (ref)
            --  [3] act (copy)

            local v967 = v898[v911]

            if v967 then
                act("Look", { face = v967.id })
            end
        end
    )
    do
        local v968 = v898[v911]
        v916.Text = v968 and v968.label or "-"
        v916.TextColor3 = v968 and v968.color or Color.Ivory
        v917.Image = v968 and v968.texture or ""
        local HAIRCOLORLIST = g_require_6.HAIR_COLOR_LIST
        local v971 = 1
        v968 = row(v304, 28)
        table.insert(t_37, { inst = v968, perm = "Look" })
        local v976 = nil
        local v977 = nil

        local _ = function() --[[ updateColor ]] -- line: 797
            -- upvalues:
            --  [1] HAIRCOLORLIST (copy)
            --  [2] v971 (ref)
            --  [3] v976 (ref)
            --  [4] v977 (ref)

            local v978 = HAIRCOLORLIST[v971]
            local v979 = v976
            v979.Text = v978 and v978.Name or "-"
            local v981 = v977
            v981.BackgroundColor3 = v978 and v978.Color or Color3.new()
        end

        btn(
            v968,
            "\226\151\128",
            30,
            "normal",
            function() -- line: 802
                -- upvalues:
                --  [1] v971 (ref)
                --  [2] HAIRCOLORLIST (copy)
                --  [3] v976 (ref)
                --  [4] v977 (ref)

                v971 = (v971 - 2) % #HAIRCOLORLIST + 1
                local v983 = HAIRCOLORLIST[v971]
                local v984 = v976
                v984.Text = v983 and v983.Name or "-"
                local v986 = v977
                v986.BackgroundColor3 = v983 and v983.Color or Color3.new()
            end
        )
        local t_202 = { Size = nil, BorderSizePixel = 0 }
        local FromOffset_8 = UDim2.fromOffset
        local v987 = mk
        FromOffset_8 = FromOffset_8(22, 22)
        t_202.Size = FromOffset_8
        v977 = v987("Frame", t_202, v968)
        t_202 = { CornerRadius = nil }
        FromOffset_8 = mk
        t_202.CornerRadius = UDim.new(0, 11)
        FromOffset_8("UICorner", t_202, v977)
        t_202 = { Color = nil, Thickness = 1, ApplyStrokeMode = nil }
        FromOffset_8 = Color.GoldDim or Color.GoldDim
        t_202.Color = FromOffset_8
        t_202.ApplyStrokeMode, FromOffset_8 = Enum.ApplyStrokeMode.Border, v977
        mk("UIStroke", t_202, FromOffset_8)
        v976 = lbl(
            v968,
            "",
            92,
            28,
            { TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }
        )
        btn(
            v968,
            "\226\150\182",
            30,
            "normal",
            function() -- line: 806
                -- upvalues:
                --  [1] v971 (ref)
                --  [2] HAIRCOLORLIST (copy)
                --  [3] v976 (ref)
                --  [4] v977 (ref)

                v971 = v971 % #HAIRCOLORLIST + 1
                local v1000 = HAIRCOLORLIST[v971]
                local v1001 = v976
                v1001.Text = v1000 and v1000.Name or "-"
                local v1003 = v977
                v1003.BackgroundColor3 = v1000 and v1000.Color or Color3.new()
            end
        )
        btn(
            v968,
            "\240\159\147\139",
            34,
            "primary",
            function() -- line: 807
                -- upvalues:
                --  [1] HAIRCOLORLIST (copy)
                --  [2] v971 (ref)
                --  [3] v976 (ref)
                --  [4] v977 (ref)
                --  [5] v173 (copy)
                --  [6] t_81 (ref)
                --  [7] v262 (ref)
                --  [8] v261 (ref)
                --  [9] v200 (copy)
                --  [10] v227 (copy)
                --  [11] renderPicker (copy)
                --  [12] v146 (copy)

                local t_206 = {}

                for _, val_22 in ipairs(HAIRCOLORLIST) do
                    table.insert(
                        t_206,
                        { label = val_22.Name, color = val_22.Color, key = val_22.Id }
                    )
                end

                local v1010 = v971
                v173.Text = "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\170\224\184\181\224\184\156\224\184\161"
                t_81 = t_206
                v262 = v1010

                function v261(arg75) -- line: 810
                    -- upvalues:
                    --  [1] v971 (ref)
                    --  [2] HAIRCOLORLIST (ref)
                    --  [3] v976 (ref)
                    --  [4] v977 (ref)

                    v971 = arg75
                    local v1006 = HAIRCOLORLIST[v971]
                    local v1007 = v976
                    v1007.Text = v1006 and v1006.Name or "-"
                    local v1009 = v977
                    v1009.BackgroundColor3 = v1006 and v1006.Color or Color3.new()
                end

                v200.Text = ""
                v227.CanvasPosition = Vector2.zero
                renderPicker()
                v146.Enabled = true
            end
        )
        btn(
            v968,
            "\240\159\142\168 \224\185\131\224\184\170\224\185\136\224\184\170\224\184\181\224\184\153\224\184\181\224\185\137",
            96,
            "primary",
            function() -- line: 812
                -- upvalues:
                --  [1] HAIRCOLORLIST (copy)
                --  [2] v971 (ref)
                --  [3] act (copy)

                local v1013 = HAIRCOLORLIST[v971]

                if v1013 then
                    act("Look", { hairColor = v1013.Id })
                end
            end
        )
        v968 = HAIRCOLORLIST[v971]
        local v1015 = v968 and v968.Name or "-"
        v976.Text = v1015
        v1015 = v968 and v968.Color or Color3.new()
        v977.BackgroundColor3 = v1015
        v1015 = row(v304, 28)
        table.insert(t_37, { inst = v1015, perm = "Look" })
        local v1020 = field(
            v1015,
            110,
            "\224\184\170\224\184\181\224\184\173\224\184\176\224\185\132\224\184\163\224\184\129\224\185\135\224\185\132\224\184\148\224\185\137 #FF66CC"
        )
        v968 = { Size = nil, BorderSizePixel = 0, BackgroundColor3 = nil }
        FromOffset_8 = mk
        v968.Size = UDim2.fromOffset(22, 22)
        v968.BackgroundColor3, t_202 = Color.WoodBlack, v1015
        local v1024 = FromOffset_8("Frame", v968, t_202)
        mk("UICorner", { CornerRadius = UDim.new(0, 11) }, v1024)
        v968 = Color.GoldDim
        local v1030 = mk
        local t_212 = { Color = nil, Thickness = 1, ApplyStrokeMode = nil }
        local v1027 = v968

        if not v1027 then
            v1027 = Color.GoldDim
        end

        t_212.Color = v1027
        t_212.ApplyStrokeMode, v1027 = Enum.ApplyStrokeMode.Border, v1024
        v1030 = v1030("UIStroke", t_212, v1027)
        v1020:GetPropertyChangedSignal("Text"):Connect(function() -- line: 822
            -- upvalues:
            --  [1] g_require_6 (copy)
            --  [2] v1020 (copy)
            --  [3] v1024 (copy)

            local v1032 = g_require_6.cleanHex(v1020.Text)

            if v1032 then
                v1024.BackgroundColor3 = Color3.fromHex(v1032)
            end
        end)
        btn(
            v1015,
            "\240\159\142\168 \224\185\131\224\184\170\224\185\136\224\184\170\224\184\181 HEX",
            96,
            "primary",
            function() -- line: 826
                -- upvalues:
                --  [1] g_require_6 (copy)
                --  [2] v1020 (copy)
                --  [3] v58 (copy)
                --  [4] Color (ref)
                --  [5] act (copy)

                local v1037 = g_require_6.cleanHex(v1020.Text)

                if not v1037 then
                    v58.Text = tostring(
                        "\224\185\131\224\184\170\224\185\136\224\184\163\224\184\171\224\184\177\224\184\170\224\184\170\224\184\181\224\185\129\224\184\154\224\184\154 #RRGGBB \224\185\128\224\184\138\224\185\136\224\184\153 #FF66CC"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                act("Look", { hairColor = "#" .. v1037 })
            end
        )
        local UserId_2 = nil

        function v308(arg76) --[[ fillDetail ]] -- line: 833
            -- upvalues:
            --  [1] v305 (ref)
            --  [2] t_92 (ref)
            --  [3] v310 (copy)
            --  [4] AdminConfig_m (ref)
            --  [5] MysteryConfig_m (ref)
            --  [6] SpellDB_m (ref)
            --  [7] UserId_2 (ref)
            --  [8] t_176 (copy)
            --  [9] t_94 (copy)
            --  [10] v397 (copy)
            --  [11] v404 (copy)

            local v1041 = v305

            if v1041 then
                v1041 = t_92[v305]
            end

            if not v1041 then
                v310.Text = "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\136\224\184\178\224\184\129\224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163\224\184\148\224\185\137\224\184\178\224\184\153\224\184\139\224\185\137\224\184\178\224\184\162"

                return
            end

            local v1043 = v1041.fullName or v1041.display
            local v1044 = tostring(v1043):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
            v1043 = tostring(v1041.name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
            local UserId = v1041.userId
            local Role = v1041.role
            local v1045 = AdminConfig_m.RankById[Role]
            local v1046 = v1045 and v1045.nameTh or tostring(Role)
            local v1048 = ("<b>%s</b>  (@%s)\nUserId %d \194\183 \224\184\162\224\184\168 %s \194\183 Lv.%d"):format(
                v1044,
                v1043,
                UserId,
                tostring(v1046):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"),
                v1041.level
            )
            local v1042 = v1048 .. ("\n<font color=\"#FF7A7A\">\226\157\164 %d/%d</font>  \194\183  <font color=\"#8FB8FF\">\240\159\148\174 \224\184\161\224\184\178\224\184\153\224\184\178 %s/100</font>"):format(
                v1041.hp or 0,
                v1041.maxHp or 0,
                (tostring(v1041.energy or "-"))
            )

            if v1041.money then
                v1042 = v1042 .. ("\n\224\185\128\224\184\135\224\184\180\224\184\153: %s"):format(
                    (tostring(v1041.money))
                )
            end

            if v1041.rerolls then
                v1042 ..= ("\n\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\184\170\224\184\184\224\185\136\224\184\161: %d"):format(
                    v1041.rerolls
                )
            end

            if v1041.mysteryTier then
                v1042 = v1042 .. ("\n\224\184\130\224\184\177\224\185\137\224\184\153\224\184\153\224\184\177\224\185\136\224\184\135\224\184\170\224\184\161\224\184\178\224\184\152\224\184\180: %d/%d"):format(
                    v1041.mysteryTier,
                    #MysteryConfig_m.RANKS
                )
            end

            if v1041.bounty then
                v1042 = v1042 .. ("\n\224\184\132\224\185\136\224\184\178\224\184\171\224\184\177\224\184\167: %d \194\183 %s%s"):format(
                    v1041.bounty,
                    tostring(v1041.alignment or "GRAY"),
                    if v1041.inPrison then " \194\183 \224\184\149\224\184\180\224\184\148\224\184\132\224\184\184\224\184\129" else ""
                )
            end

            if v1041.spells then
                local t_214 = {}

                for key_24, _ in pairs(v1041.spells) do
                    local v1058 = SpellDB_m.Spells[key_24]

                    if v1058 then
                        table.insert(t_214, v1058.name)
                    end
                end

                table.sort(t_214)
                local v1062 = #t_214 > 0 and tostring((table.concat(t_214, ", "))):gsub(
                    "&",
                    "&amp;"
                ):gsub("<", "&lt;"):gsub(">", "&gt;") or "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181"
                v1042 = v1042 .. "\n\224\184\173\224\184\178\224\184\132\224\184\161: " .. v1062
            end

            if v1041.heightCm then
                v1042 = v1042 .. ("\n\224\184\170\224\184\185\224\184\135 %d cm \194\183 \224\184\171\224\184\153\224\184\177\224\184\129 %s kg"):format(
                    v1041.heightCm,
                    (tostring(v1041.weightKg or "-"))
                )

                if v1041.hairId then
                    v1042 ..= " \194\183 \224\184\156\224\184\161 #" .. v1041.hairId
                end

                if v1041.faceId then
                    v1042 ..= " \194\183 \224\184\171\224\184\153\224\185\137\224\184\178 #" .. v1041.faceId
                end
            end

            local v1067

            if arg76 or UserId_2 ~= v1041.userId then
                UserId_2 = v1041.userId

                if not t_176.height:IsFocused() then
                    local Height = t_176.height
                    Height.Text = v1041.heightCm and tostring(v1041.heightCm) or ""
                end

                if not t_176.weight:IsFocused() then
                    local Weight = t_176.weight
                    v1067 = v1041.weightKg and tostring(v1041.weightKg) or ""
                    Weight.Text = v1067
                end

                local Hair = t_176.hair
                v1067 = v1041.hairId and tostring(v1041.hairId) or ""
                Hair.Text = v1067
                local Face = t_176.face
                v1067 = v1041.faceId and tostring(v1041.faceId) or ""
                Face.Text = v1067
            end

            v310.Text = v1042

            for key_25, val_24 in pairs(t_94) do
                if arg76 or not val_24:IsFocused() then
                    val_24.Text = tostring(v1041[key_25] or "")
                end
            end

            local v1068 = v397
            v1067 = if not v1041.frozen then "\226\157\132 \224\184\165\224\185\135\224\184\173\224\184\129\224\184\149\224\184\177\224\184\167" else "\240\159\148\147 \224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129"
            v1068.Text = v1067
            local v1069 = v404
            v1067 = if not v1041.noHunger then "\240\159\141\154 \224\185\132\224\184\161\224\185\136\224\184\171\224\184\180\224\184\167: \224\184\155\224\184\180\224\184\148" else "\240\159\141\154 \224\185\132\224\184\161\224\185\136\224\184\171\224\184\180\224\184\167: \224\185\128\224\184\155\224\184\180\224\184\148"
            v1069.Text = v1067
        end

        local function selectPlayer(arg77) -- line: 876
            -- upvalues:
            --  [1] v305 (ref)
            --  [2] t_91 (copy)
            --  [3] Color (ref)
            --  [4] v308 (ref)

            v305 = arg77

            for key_26, val_25 in pairs(t_91) do
                local v1070 = if key_26 ~= arg77 then Color.Wood else Color.Oxblood or Color.Wood
                val_25.BackgroundColor3 = v1070
            end

            v308(true)
        end

        function v307() --[[ refreshPlayers ]] -- line: 882
            -- upvalues:
            --  [1] rawCall (copy)
            --  [2] t_92 (ref)
            --  [3] t_91 (copy)
            --  [4] mk (ref)
            --  [5] Color (ref)
            --  [6] v303 (copy)
            --  [7] v7 (ref)
            --  [8] selectPlayer (copy)
            --  [9] v305 (ref)
            --  [10] AdminConfig_m (ref)
            --  [11] v308 (ref)

            local v1071 = rawCall("Players", nil)

            if not v1071.ok then
                return
            end

            t_92 = {}
            local t_215 = {}

            for key_27, val_26 in ipairs(v1071.data) do
                t_92[val_26.userId] = val_26
                t_215[val_26.userId] = true
                local v1072 = t_91[val_26.userId]

                if not v1072 then
                    v1072 = mk(
                        "TextButton",
                        {
                            Size = UDim2.new(1, -6, 0, 38),
                            BackgroundColor3 = Color.Wood,
                            BorderSizePixel = 0,
                            AutoButtonColor = true,
                            Text = ""
                        },
                        v303
                    )
                    local t_217 = { CornerRadius = UDim.new(0, 6) }
                    mk("UICorner", t_217, v1072)
                    local t_218 = { Color = nil, Thickness = 1, ApplyStrokeMode = nil }
                    local v1076 = Color.GoldDim or Color.GoldDim
                    t_218.Color = v1076
                    t_218.ApplyStrokeMode, v1076 = Enum.ApplyStrokeMode.Border, v1072
                    mk("UIStroke", t_218, v1076)
                    local t_219 = {
                        Name = "N",
                        Position = UDim2.fromOffset(8, 2),
                        Size = UDim2.new(1, -12, 0, 18),
                        BackgroundTransparency = 1,
                        FontFace = v7.BodyBold,
                        TextColor3 = Color.Ivory,
                        TextSize = 14,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = nil
                    }
                    local v1078 = mk
                    t_219.TextTruncate, t_217 = Enum.TextTruncate.AtEnd, v1072
                    v1078("TextLabel", t_219, t_217)
                    local t_220 = {
                        Name = "S",
                        Position = UDim2.fromOffset(8, 19),
                        Size = UDim2.new(1, -12, 0, 16),
                        BackgroundTransparency = 1,
                        FontFace = v7.Body,
                        TextColor3 = Color.IvoryDim,
                        TextSize = 12,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = nil
                    }
                    local v1079 = mk
                    t_220.TextTruncate, t_217 = Enum.TextTruncate.AtEnd, v1072
                    v1079("TextLabel", t_220, t_217)
                    local UserId_1 = val_26.userId
                    v1072.MouseButton1Click:Connect(function() -- line: 899
                        -- upvalues:
                        --  [1] selectPlayer (ref)
                        --  [2] UserId_1 (copy)

                        selectPlayer(UserId_1)
                    end)
                    t_91[val_26.userId] = v1072

                    if v305 == val_26.userId then
                        v1072.BackgroundColor3 = Color.Oxblood
                    end
                end

                v1072.LayoutOrder = key_27
                v1072.N.Text = val_26.name
                local v1081 = val_26.role
                local v1082 = AdminConfig_m.RankById[v1081]
                local S = v1072.S
                local v1083 = v1082 and v1082.nameTh or tostring(v1081)
                v1081 = val_26.level > 0 and "  Lv." .. val_26.level or ""
                S.Text = v1083 .. v1081
            end

            for key_28, val_27 in pairs(t_91) do
                if not t_215[key_28] then
                    val_27:Destroy()
                    t_91[key_28] = nil

                    if v305 == key_28 then
                        v305 = nil
                    end
                end
            end

            v308(false)
        end

        local v1084 = splitPage
        local v1085, v1086
        v1084, v1085, v1086 = v1084("food", 150)
        local t_221 = {}
        local v1087 = pairs
        local v1088 = Data_2

        for key_29, _ in v1087(v1088) do
            table.insert(t_221, key_29)
        end

        table.sort(t_221, function(arg78, arg79) -- line: 921
            -- upvalues:
            --  [1] ItemDB_m (ref)

            return ItemDB_m.Items[arg78].name < ItemDB_m.Items[arg79].name
        end)
        local v1094 = nil
        local t_222 = {}
        local t_223 = {}
        local t_224 = {}

        local function fxChanged(arg80) -- line: 925
            -- upvalues:
            --  [1] Data_2 (ref)
            --  [2] AdminConfig_m (ref)

            local v1095 = Data_2[arg80]

            if not v1095 then
                return false
            end

            for _, val_29 in ipairs(AdminConfig_m.FoodFields) do
                if (v1095.cur[val_29.key] or 0) ~= (v1095.def[val_29.key] or 0) then
                    return true
                end
            end

            return false
        end

        local function refreshFoodList() -- line: 933
            -- upvalues:
            --  [1] t_222 (copy)
            --  [2] ItemDB_m (ref)
            --  [3] fxChanged (copy)
            --  [4] v1094 (ref)
            --  [5] Color (ref)

            for key_31, val_30 in pairs(t_222) do
                local v1096 = ItemDB_m.Items[key_31]
                local v1097 = v1096.icon or ""
                local Name_2 = v1096.name
                local v1098 = if not fxChanged(key_31) then "" else " \226\156\143"
                val_30.Text = v1097 .. " " .. Name_2 .. v1098
                local v1099 = key_31 == v1094 and Color.Oxblood or Color.Wood
                val_30.BackgroundColor3 = v1099
            end
        end

        local v1100 = lbl(
            v1086,
            "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\173\224\184\178\224\184\171\224\184\178\224\184\163\224\184\136\224\184\178\224\184\129\224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163\224\184\148\224\185\137\224\184\178\224\184\153\224\184\139\224\185\137\224\184\178\224\184\162",
            0,
            46,
            { RichText = true, TextYAlignment = Enum.TextYAlignment.Top }
        )
        local New_22 = UDim2.new(1, -6, 0, 46)
        v1100.Size = New_22
        header(
            v1086,
            "\224\184\132\224\185\136\224\184\178\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\129\224\184\180\224\184\153/\224\185\131\224\184\138\224\185\137 1 \224\184\138\224\184\180\224\185\137\224\184\153"
        )
        local v1112 = ipairs
        local FoodFields = AdminConfig_m.FoodFields

        for _, val_31 in v1112(FoodFields) do
            local v1115 = row(v1086, 28)
            lbl(v1115, val_31.label, 52, 28)
            local Key = val_31.key
            local v1117 = field(v1115, 64, "0")
            t_223[Key] = v1117
            local t_226 = { TextColor3 = Color.IvoryMute, TextSize = 12 }
            local Key_1 = val_31.key
            local v1119 = lbl(
                v1115,
                "",
                110,
                28,
                t_226
            )
            t_224[Key_1] = v1119
        end

        local v1121 = lbl
        v1121(
            v1086,
            "\224\184\171\224\184\161\224\184\178\224\184\162\224\185\128\224\184\171\224\184\149\224\184\184: \224\184\173\224\184\180\224\185\136\224\184\161\224\184\130\224\185\137\224\184\178\224\184\167/\224\184\173\224\184\180\224\185\136\224\184\161\224\184\153\224\185\137\224\184\179\224\185\128\224\184\149\224\185\135\224\184\161 100 (\224\184\132\224\185\136\224\184\178 \226\128\156\224\184\173\224\184\178\224\184\171\224\184\178\224\184\163\226\128\157 35 = \224\185\128\224\184\149\224\184\180\224\184\161\224\184\132\224\184\167\224\184\178\224\184\161\224\184\173\224\184\180\224\185\136\224\184\161 35) \224\185\131\224\184\170\224\185\136 0 = \224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\156\224\184\165\224\184\153\224\184\177\224\185\137\224\184\153",
            0,
            54,
            {
                TextColor3 = Color.IvoryMute,
                TextSize = 12,
                TextYAlignment = Enum.TextYAlignment.Top,
                Size = UDim2.new(1, -6, 0, 54)
            }
        )

        local function fillFood() -- line: 952
            -- upvalues:
            --  [1] v1094 (ref)
            --  [2] Data_2 (ref)
            --  [3] ItemDB_m (ref)
            --  [4] v1100 (copy)
            --  [5] fxChanged (copy)
            --  [6] AdminConfig_m (ref)
            --  [7] t_223 (copy)
            --  [8] t_224 (copy)
            --  [9] refreshFoodList (copy)

            local v1129 = v1094 and Data_2[v1094]
            local v1130 = v1094 and ItemDB_m.Items[v1094]

            if not v1129 or not v1130 then
                v1100.Text = "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\173\224\184\178\224\184\171\224\184\178\224\184\163\224\184\136\224\184\178\224\184\129\224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163\224\184\148\224\185\137\224\184\178\224\184\153\224\184\139\224\185\137\224\184\178\224\184\162"

                return
            end

            local v1131 = v1100
            local v1133 = tostring(v1130.icon or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(
                ">",
                "&gt;"
            )
            v1131.Text = ("<b>%s %s</b>\n%s"):format(
                v1133,
                tostring(v1130.name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"),
                if fxChanged(v1094) then "\226\156\143 \224\185\129\224\184\129\224\185\137\224\184\132\224\185\136\224\184\178\224\184\136\224\184\178\224\184\129\224\184\132\224\185\136\224\184\178\224\185\128\224\184\148\224\184\180\224\184\161\224\184\173\224\184\162\224\184\185\224\185\136" else "\224\185\131\224\184\138\224\185\137\224\184\132\224\185\136\224\184\178\224\185\128\224\184\148\224\184\180\224\184\161"
            )

            for _, val_32 in ipairs(AdminConfig_m.FoodFields) do
                t_223[val_32.key].Text = tostring(v1129.cur[val_32.key] or 0)
                t_224[val_32.key].Text = "\224\185\128\224\184\148\224\184\180\224\184\161: " .. tostring(
                    v1129.def[val_32.key] or 0
                )
            end

            refreshFoodList()
        end

        local v1138 = ipairs
        local v1139 = t_221

        for _, val_33 in v1138(v1139) do
            local v1143 = mk(
                "TextButton",
                {
                    Size = UDim2.new(1, -6, 0, 32),
                    BackgroundColor3 = Color.Wood,
                    BorderSizePixel = 0,
                    AutoButtonColor = true,
                    FontFace = v7.BodyBold,
                    TextColor3 = Color.Ivory,
                    TextSize = 13,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = ""
                },
                v1085
            )
            corner(v1143, 6)
            stroke(v1143, Color.GoldDim, 1)
            mk("UIPadding", { PaddingLeft = UDim.new(0, 8) }, v1143)
            v1143.MouseButton1Click:Connect(function() -- line: 971
                -- upvalues:
                --  [1] v1094 (ref)
                --  [2] val_33 (copy)
                --  [3] fillFood (copy)

                v1094 = val_33
                fillFood()
            end)
            t_222[val_33] = v1143
        end

        refreshFoodList()
        local v1154 = row(v1086, 28)
        btn(
            v1154,
            "\240\159\146\190 \224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129",
            100,
            "primary",
            function() -- line: 977
                -- upvalues:
                --  [1] v1094 (ref)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] AdminConfig_m (ref)
                --  [5] t_223 (copy)
                --  [6] rawCall (copy)
                --  [7] Data_2 (ref)
                --  [8] fillFood (copy)

                if not v1094 then
                    v58.Text = tostring(
                        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\173\224\184\178\224\184\171\224\184\178\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                local t_229 = {}

                for _, val_34 in ipairs(AdminConfig_m.FoodFields) do
                    t_229[val_34.key] = tonumber(t_223[val_34.key].Text) or 0
                end

                local t_230 = { itemId = nil, fx = nil }
                t_230.itemId, t_230.fx = v1094, t_229
                local v1160 = rawCall("FoodSet", t_230)

                if v1160.ok then
                    v58.Text = tostring(
                        v1160.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1162 = Color.JadeBright
                    local v1163 = v58

                    if not v1162 then
                        v1162 = Color.DangerSoft
                    end

                    v1163.TextColor3 = v1162
                else
                    v58.Text = tostring(
                        v1160.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1160.ok then
                    Data_2[v1094] = v1160.data
                    fillFood()
                end
            end
        )
        btn(
            v1154,
            "\226\134\186 \224\184\132\224\185\136\224\184\178\224\185\128\224\184\148\224\184\180\224\184\161",
            100,
            "normal",
            function() -- line: 984
                -- upvalues:
                --  [1] v1094 (ref)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] rawCall (copy)
                --  [5] Data_2 (ref)
                --  [6] fillFood (copy)

                if not v1094 then
                    v58.Text = tostring(
                        "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\173\224\184\178\224\184\171\224\184\178\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                local v1170 = rawCall("FoodReset", { itemId = v1094 })

                if v1170.ok then
                    v58.Text = tostring(
                        v1170.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1172 = Color.JadeBright
                    local v1173 = v58

                    if not v1172 then
                        v1172 = Color.DangerSoft
                    end

                    v1173.TextColor3 = v1172
                else
                    v58.Text = tostring(
                        v1170.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1170.ok then
                    Data_2 = v1170.data
                    fillFood()
                end
            end
        )
        v1154 = row(v1086, 28)
        btn(
            v1154,
            "\226\134\186 \224\184\132\224\184\183\224\184\153\224\184\132\224\185\136\224\184\178\224\185\128\224\184\148\224\184\180\224\184\161\224\184\173\224\184\178\224\184\171\224\184\178\224\184\163\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148",
            208,
            "danger",
            function() -- line: 990
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] Data_2 (ref)
                --  [5] fillFood (copy)
                --  [6] v141 (copy)
                --  [7] v142 (ref)
                --  [8] v128 (copy)

                v141.Text = "\224\184\132\224\184\183\224\184\153\224\184\132\224\185\136\224\184\178\224\184\173\224\184\178\224\184\171\224\184\178\224\184\163\224\184\151\224\184\184\224\184\129\224\184\138\224\184\153\224\184\180\224\184\148\224\184\129\224\184\165\224\184\177\224\184\154\224\184\132\224\185\136\224\184\178\224\185\128\224\184\148\224\184\180\224\184\161?"

                function v142() -- line: 991
                    -- upvalues:
                    --  [1] rawCall (ref)
                    --  [2] v58 (ref)
                    --  [3] Color (ref)
                    --  [4] Data_2 (ref)
                    --  [5] fillFood (ref)

                    local v1183 = rawCall("FoodReset", {})

                    if v1183.ok then
                        v58.Text = tostring(
                            v1183.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1185 = Color.JadeBright
                        local v1186 = v58

                        if not v1185 then
                            v1185 = Color.DangerSoft
                        end

                        v1186.TextColor3 = v1185
                    else
                        v58.Text = tostring(
                            v1183.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        v58.TextColor3 = Color.DangerSoft
                    end

                    if v1183.ok then
                        Data_2 = v1183.data
                        fillFood()
                    end
                end

                v128.Visible = true
            end
        )
        local v1190 = scrollPage("hunger")
        header(
            v1190,
            "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167 (\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\185\131\224\184\153\224\185\128\224\184\129\224\184\161)"
        )

        function v1154(arg81, arg82) --[[ rateRow ]] -- line: 1000
            -- upvalues:
            --  [1] row (copy)
            --  [2] v1190 (copy)
            --  [3] mk (ref)
            --  [4] v7 (ref)
            --  [5] Color (ref)
            --  [6] field (copy)
            --  [7] lbl (copy)

            local v1194 = row(v1190, 28)
            local t_233 = {
                Size = UDim2.fromOffset(210, 28),
                BackgroundTransparency = 1,
                FontFace = nil,
                Text = nil,
                TextColor3 = nil,
                TextSize = 14,
                TextXAlignment = nil,
                TextWrapped = true
            }
            local v1195 = mk
            t_233.FontFace, t_233.Text = v7.Body, arg81
            t_233.TextColor3 = Color.Ivory
            local v1196
            t_233.TextXAlignment, v1196 = Enum.TextXAlignment.Left, v1194
            v1195("TextLabel", t_233, v1196)
            local v1198 = field(v1194, 80, "0")
            lbl(
                v1194,
                arg82,
                110,
                28,
                { TextColor3 = Color.IvoryMute, TextSize = 12 }
            )

            return v1198
        end

        local v1203 = v1154(
            "\224\184\173\224\184\180\224\185\136\224\184\161\224\184\130\224\185\137\224\184\178\224\184\167: \224\185\128\224\184\149\224\185\135\224\184\161 \226\134\146 \224\184\171\224\184\161\224\184\148 (\224\184\153\224\184\178\224\184\151\224\184\181)",
            "1-600 (\224\185\128\224\184\148\224\184\180\224\184\161 " .. AdminConfig_m.DefaultRates.hungerMinutes .. ")"
        )
        local v1204 = v1154(
            "\224\184\173\224\184\180\224\185\136\224\184\161\224\184\153\224\185\137\224\184\179: \224\185\128\224\184\149\224\185\135\224\184\161 \226\134\146 \224\184\171\224\184\161\224\184\148 (\224\184\153\224\184\178\224\184\151\224\184\181)",
            "1-600 (\224\185\128\224\184\148\224\184\180\224\184\161 " .. AdminConfig_m.DefaultRates.thirstMinutes .. ")"
        )
        local v1208 = v1154(
            "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148\224\184\151\224\184\181\224\185\136\224\185\128\224\184\170\224\184\181\224\184\162\224\184\149\224\185\136\224\184\173\224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181\224\184\149\224\184\173\224\184\153\224\184\171\224\184\180\224\184\167\224\184\136\224\184\177\224\184\148",
            "0-50 (\224\185\128\224\184\148\224\184\180\224\184\161 " .. AdminConfig_m.DefaultRates.starveDamage .. ")"
        )
        local v1212 = false
        v1154 = row(v1190, 28)
        local v1215 = nil

        local _ = function() --[[ updatePause ]] -- line: 1013
            -- upvalues:
            --  [1] v1215 (ref)
            --  [2] v1212 (ref)
            --  [3] Color (ref)

            local v1216 = v1215
            v1216.Text = if not v1212 then "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
            local v1218 = v1215
            v1218.BackgroundColor3 = v1212 and Color.Oxblood or Color.Wood
        end

        v1215 = btn(
            v1154,
            "",
            300,
            "normal",
            function() -- line: 1014
                -- upvalues:
                --  [1] v1212 (ref)
                --  [2] v1215 (ref)
                --  [3] Color (ref)

                v1212 = not v1212
                local v1221 = v1215
                v1221.Text = if not v1212 then "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
                local v1223 = v1215
                v1223.BackgroundColor3 = v1212 and Color.Oxblood or Color.Wood
            end
        )

        _ = function() --[[ fillRates ]] -- line: 1015
            -- upvalues:
            --  [1] v1203 (copy)
            --  [2] Data_3 (ref)
            --  [3] v1204 (copy)
            --  [4] v1208 (copy)
            --  [5] v1212 (ref)
            --  [6] v1215 (ref)
            --  [7] Color (ref)

            v1203.Text = tostring(Data_3.hungerMinutes)
            v1204.Text = tostring(Data_3.thirstMinutes)
            v1208.Text = tostring(Data_3.starveDamage)
            v1212 = if Data_3.paused ~= true then false else true
            local v1227 = v1215
            v1227.Text = if not v1212 then "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
            local v1229 = v1215
            v1229.BackgroundColor3 = v1212 and Color.Oxblood or Color.Wood
        end

        v1154 = row(v1190, 28)
        btn(
            v1154,
            "\240\159\146\190 \224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\184\132\224\185\136\224\184\178\224\184\171\224\184\180\224\184\167",
            130,
            "primary",
            function() -- line: 1023
                -- upvalues:
                --  [1] v1203 (copy)
                --  [2] v1204 (copy)
                --  [3] v1208 (copy)
                --  [4] v1212 (ref)
                --  [5] rawCall (copy)
                --  [6] v58 (copy)
                --  [7] Color (ref)
                --  [8] Data_3 (ref)
                --  [9] v1215 (ref)

                local v1235 = rawCall(
                    "RatesSet",
                    {
                        hungerMinutes = tonumber(v1203.Text),
                        thirstMinutes = tonumber(v1204.Text),
                        starveDamage = tonumber(v1208.Text),
                        paused = v1212
                    }
                )

                if v1235.ok then
                    v58.Text = tostring(
                        v1235.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1237 = Color.JadeBright
                    local v1238 = v58

                    if not v1237 then
                        v1237 = Color.DangerSoft
                    end

                    v1238.TextColor3 = v1237
                else
                    v58.Text = tostring(
                        v1235.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1235.ok then
                    Data_3 = v1235.data
                    v1203.Text = tostring(Data_3.hungerMinutes)
                    v1204.Text = tostring(Data_3.thirstMinutes)
                    v1208.Text = tostring(Data_3.starveDamage)
                    v1212 = if Data_3.paused ~= true then false else true
                    local v1243 = v1215
                    v1243.Text = if not v1212 then "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
                    local v1245 = v1215
                    v1245.BackgroundColor3 = v1212 and Color.Oxblood or Color.Wood
                end
            end
        )
        btn(
            v1154,
            "\226\134\186 \224\184\132\224\185\136\224\184\178\224\185\128\224\184\148\224\184\180\224\184\161",
            100,
            "normal",
            function() -- line: 1028
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] Data_3 (ref)
                --  [5] v1203 (copy)
                --  [6] v1204 (copy)
                --  [7] v1208 (copy)
                --  [8] v1212 (ref)
                --  [9] v1215 (ref)

                local v1248 = rawCall("RatesReset", nil)

                if v1248.ok then
                    v58.Text = tostring(
                        v1248.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1250 = Color.JadeBright
                    local v1251 = v58

                    if not v1250 then
                        v1250 = Color.DangerSoft
                    end

                    v1251.TextColor3 = v1250
                else
                    v58.Text = tostring(
                        v1248.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1248.ok then
                    Data_3 = v1248.data
                    v1203.Text = tostring(Data_3.hungerMinutes)
                    v1204.Text = tostring(Data_3.thirstMinutes)
                    v1208.Text = tostring(Data_3.starveDamage)
                    v1212 = if Data_3.paused ~= true then false else true
                    local v1256 = v1215
                    v1256.Text = if not v1212 then "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
                    local v1258 = v1215
                    v1258.BackgroundColor3 = v1212 and Color.Oxblood or Color.Wood
                end
            end
        )
        v1154 = lbl
        local v1260 = v1190
        v1154(
            v1260,
            "\224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\184\150\224\184\178\224\184\167\224\184\163 \224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\224\185\131\224\184\171\224\184\161\224\185\136\224\184\136\224\184\176\224\185\131\224\184\138\224\185\137\224\184\132\224\185\136\224\184\178\224\184\153\224\184\181\224\185\137 \194\183 \224\184\173\224\184\162\224\184\178\224\184\129\224\185\131\224\184\171\224\185\137\224\184\154\224\184\178\224\184\135\224\184\132\224\184\153\224\185\132\224\184\161\224\185\136\224\184\171\224\184\180\224\184\167 \224\185\131\224\184\171\224\185\137\224\185\132\224\184\155\224\184\155\224\184\184\224\185\136\224\184\161 \226\128\156\224\185\132\224\184\161\224\185\136\224\184\171\224\184\180\224\184\167\226\128\157 \224\185\131\224\184\153\224\185\129\224\184\151\224\185\135\224\184\154\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153",
            0,
            36,
            {
                TextColor3 = Color.IvoryMute,
                TextSize = 12,
                TextYAlignment = Enum.TextYAlignment.Top,
                Size = UDim2.new(1, -6, 0, 36)
            }
        )
        header(
            v1190,
            "\224\185\129\224\184\136\224\184\129\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\185\131\224\184\153\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140 (\224\184\136\224\184\177\224\184\148\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140)"
        )
        local v1266 = grid(v1190, 150, 28)
        local v1267 = ipairs
        local t_237 = {
            {
                "feed",
                "\240\159\141\154 \224\185\128\224\184\149\224\184\180\224\184\161\224\184\173\224\184\180\224\185\136\224\184\161\224\184\130\224\185\137\224\184\178\224\184\167+\224\184\153\224\185\137\224\184\179"
            },
            {
                "energy",
                "\226\154\161 \224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135"
            },
            {
                "heal",
                "\226\157\164 \224\184\159\224\184\183\224\185\137\224\184\153\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148"
            },
            {
                "all",
                "\226\156\168 \224\185\128\224\184\149\224\184\180\224\184\161\224\185\128\224\184\149\224\185\135\224\184\161\224\184\151\224\184\184\224\184\129\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135"
            }
        }

        for _, val_35 in v1267(t_237) do
            btn(
                v1266,
                val_35[2],
                150,
                "normal",
                function() -- line: 1041
                    -- upvalues:
                    --  [1] val_35 (copy)
                    --  [2] rawCall (copy)
                    --  [3] v58 (copy)
                    --  [4] Color (ref)

                    local v1269 = rawCall("Mass", { what = val_35[1] })

                    if v1269.ok then
                        v58.Text = tostring(
                            v1269.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1271 = Color.JadeBright
                        local v1272 = v58

                        if not v1271 then
                            v1271 = Color.DangerSoft
                        end

                        v1272.TextColor3 = v1271

                        return
                    end

                    v58.Text = tostring(
                        v1269.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end
            )
        end

        local v1276 = scrollPage("ranks")
        header(
            v1276,
            "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\184\151\224\184\181\224\185\136\224\184\136\224\184\176\224\185\131\224\184\171\224\185\137\224\184\162\224\184\168"
        )
        local v1279 = row(v1276, 28)
        local v1281 = field(
            v1279,
            190,
            "\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\131\224\184\138\224\185\137 \224\184\171\224\184\163\224\184\183\224\184\173 UserId (\224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140\224\184\129\224\185\135\224\185\132\224\184\148\224\185\137)"
        )
        btn(
            v1279,
            "\224\185\131\224\184\138\224\185\137\224\184\132\224\184\153\224\184\151\224\184\181\224\185\136\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129",
            120,
            "normal",
            function() -- line: 1049
                -- upvalues:
                --  [1] v305 (ref)
                --  [2] t_92 (ref)
                --  [3] v1281 (copy)
                --  [4] v58 (copy)
                --  [5] Color (ref)

                local v1282 = v305

                if v1282 then
                    v1282 = t_92[v305]
                end

                if v1282 then
                    v1281.Text = v1282.name

                    return
                end

                v58.Text = tostring(
                    "\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\185\131\224\184\153\224\185\129\224\184\151\224\185\135\224\184\154\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )

        function v309(arg83) --[[ setRankTarget ]] -- line: 1053
            -- upvalues:
            --  [1] v1281 (copy)

            v1281.Text = arg83
        end

        header(
            v1276,
            "\224\184\162\224\184\168\224\184\151\224\184\181\224\185\136\224\185\131\224\184\171\224\185\137\224\185\132\224\184\148\224\185\137"
        )
        local t_243 = {}
        local v1284 = grid(v1276, 190, 34)

        for _, val_36 in ipairs(AdminConfig_m.Ranks) do
            local v1286 = ("%s  (Lv.%d)"):format(val_36.nameTh, val_36.level)
            local v1297 = btn(
                v1284,
                v1286,
                190,
                "normal",
                function() -- line: 1058
                    -- upvalues:
                    --  [1] val_36 (copy)
                    --  [2] Data_1 (ref)
                    --  [3] v58 (copy)
                    --  [4] Color (ref)
                    --  [5] v1281 (copy)
                    --  [6] rawCall (copy)
                    --  [7] v307 (ref)
                    --  [8] v141 (copy)
                    --  [9] v142 (ref)
                    --  [10] v128 (copy)

                    if val_36.level >= Data_1 then
                        v58.Text = tostring(
                            "\224\185\131\224\184\171\224\185\137\224\184\162\224\184\168\224\184\153\224\184\181\224\185\137\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137 \224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\184\170\224\184\185\224\184\135\224\184\129\224\184\167\224\185\136\224\184\178\224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\151\224\185\136\224\184\178\224\184\129\224\184\177\224\184\154\224\184\130\224\184\173\224\184\135\224\184\132\224\184\184\224\184\147"
                        )
                        v58.TextColor3 = Color.DangerSoft

                        return
                    end

                    if v1281.Text == "" then
                        v58.Text = tostring(
                            "\224\185\131\224\184\170\224\185\136\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\131\224\184\138\224\185\137\224\184\129\224\185\136\224\184\173\224\184\153"
                        )
                        v58.TextColor3 = Color.DangerSoft

                        return
                    end

                    v141.Text = ("\224\185\131\224\184\171\224\185\137\224\184\162\224\184\168 \226\128\156%s\226\128\157 \224\185\129\224\184\129\224\185\136 %s?"):format(
                        val_36.nameTh,
                        v1281.Text
                    )

                    function v142() -- line: 1061
                        -- upvalues:
                        --  [1] v1281 (ref)
                        --  [2] val_36 (ref)
                        --  [3] rawCall (ref)
                        --  [4] v58 (ref)
                        --  [5] Color (ref)
                        --  [6] v307 (ref)

                        local v1291 = rawCall("Rank", { target = v1281.Text, rankId = val_36.id })

                        if v1291.ok then
                            v58.Text = tostring(
                                v1291.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                            )
                            local v1293 = Color.JadeBright
                            local v1294 = v58

                            if not v1293 then
                                v1293 = Color.DangerSoft
                            end

                            v1294.TextColor3 = v1293
                        else
                            v58.Text = tostring(
                                v1291.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                            )
                            v58.TextColor3 = Color.DangerSoft
                        end

                        task.defer(v307)
                    end

                    v128.Visible = true
                end
            )
            v1297.TextColor3 = val_36.color
            local t_245 = { btn = v1297, level = val_36.level }
            t_243[val_36.id] = t_245
        end

        btn(
            row(v1276, 28),
            "\226\134\186 \224\184\150\224\184\173\224\184\148\224\184\162\224\184\168 (\224\184\129\224\184\165\224\184\177\224\184\154\224\185\128\224\184\155\224\185\135\224\184\153\224\184\138\224\184\178\224\184\167\224\184\154\224\185\137\224\184\178\224\184\153)",
            230,
            "danger",
            function() -- line: 1070
                -- upvalues:
                --  [1] v1281 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] rawCall (copy)
                --  [5] v307 (ref)
                --  [6] v141 (copy)
                --  [7] v142 (ref)
                --  [8] v128 (copy)

                if v1281.Text == "" then
                    v58.Text = tostring(
                        "\224\185\131\224\184\170\224\185\136\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\131\224\184\138\224\185\137\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                v141.Text = "\224\184\150\224\184\173\224\184\148\224\184\162\224\184\168\224\184\130\224\184\173\224\184\135 " .. v1281.Text .. "?"

                function v142() -- line: 1072
                    -- upvalues:
                    --  [1] v1281 (ref)
                    --  [2] rawCall (ref)
                    --  [3] v58 (ref)
                    --  [4] Color (ref)
                    --  [5] v307 (ref)

                    local v1300 = rawCall("Rank", { target = v1281.Text, rankId = "" })

                    if v1300.ok then
                        v58.Text = tostring(
                            v1300.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1302 = Color.JadeBright
                        local v1303 = v58

                        if not v1302 then
                            v1302 = Color.DangerSoft
                        end

                        v1303.TextColor3 = v1302
                    else
                        v58.Text = tostring(
                            v1300.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        v58.TextColor3 = Color.DangerSoft
                    end

                    task.defer(v307)
                end

                v128.Visible = true
            end
        )
        gate(
            header(
                v1276,
                "\224\184\155\224\185\137\224\184\178\224\184\162\224\184\162\224\184\168\224\184\154\224\184\153\224\184\171\224\184\177\224\184\167 (\224\185\128\224\184\130\224\184\181\224\184\162\224\184\153\224\185\128\224\184\173\224\184\135 + \224\184\149\224\184\177\224\185\137\224\184\135\224\184\170\224\184\181) \224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140\224\185\132\224\184\148\224\185\137 / \224\184\130\224\184\182\224\185\137\224\184\153\224\184\151\224\184\177\224\184\153\224\184\151\224\184\181"
            ),
            "Title"
        )
        local v1305 = gate(row(v1276, 28), "Title")
        local v1306 = field(
            v1305,
            200,
            "\224\184\130\224\185\137\224\184\173\224\184\132\224\184\167\224\184\178\224\184\161\224\184\162\224\184\168 \224\185\128\224\184\138\224\185\136\224\184\153 \224\185\128\224\184\136\224\185\137\224\184\178\224\184\158\224\185\136\224\184\173\224\185\129\224\184\171\224\185\136\224\184\135\224\184\170\224\184\184\224\184\167\224\184\163\224\184\163\224\184\147 (\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 24)"
        )
        local v1307 = field(v1305, 96, "#FFE296", "#FFE296")
        local t_247 = { Size = nil, BorderSizePixel = 0, BackgroundColor3 = nil }
        local v1309 = mk
        t_247.Size = UDim2.fromOffset(24, 24)
        t_247.BackgroundColor3 = Color3.fromHex("FFE296")
        local v1310 = v1309("Frame", t_247, v1305)
        corner(v1310, 12)
        stroke(v1310, Color.GoldDim, 1)
        v1305 = gate(row(v1276, 30), "Title")
        t_247 = { TextColor3 = nil, TextSize = 12 }
        v1309 = Color.IvoryMute
        t_247.TextColor3 = v1309
        lbl(
            v1305,
            "\224\184\149\224\184\177\224\184\167\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135:",
            60,
            28,
            t_247
        )
        t_247 = {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = nil,
            BackgroundColor3 = nil,
            FontFace = nil,
            Text = "VILLAGER",
            TextColor3 = nil,
            TextSize = 14
        }
        v1309 = mk
        t_247.Size = UDim2.fromOffset(0, 24)
        t_247.BackgroundColor3 = Color3.fromRGB(34, 6, 12)
        t_247.FontFace = v7.Heading
        t_247.TextColor3 = Color3.fromHex("FFE296")
        local v1319 = v1309("TextLabel", t_247, v1305)
        corner(v1319, 12)
        local v1323 = stroke(v1319, Color3.fromHex("FFE296"), 1)
        v1305 = { PaddingLeft = nil, PaddingRight = nil }
        t_247 = UDim.new
        v1309 = mk
        t_247 = t_247(0, 12)
        v1305.PaddingLeft = t_247
        t_247 = UDim.new(0, 12)
        v1305.PaddingRight = t_247
        v1309("UIPadding", v1305, v1319)

        local _ = function() --[[ titleColor ]] -- line: 1092
            -- upvalues:
            --  [1] v1307 (copy)

            local v1328 = (v1307.Text or ""):gsub("#", "")

            if #v1328 == 6 and v1328:match("^%x+$") then
                return Color3.fromHex(v1328), v1328:upper()
            end

            return nil
        end

        function v1305() --[[ updateTitlePreview ]] -- line: 1097
            -- upvalues:
            --  [1] v1307 (copy)
            --  [2] v1310 (copy)
            --  [3] v1319 (copy)
            --  [4] v1323 (copy)
            --  [5] v1306 (copy)

            local v1329 = (v1307.Text or ""):gsub("#", "")
            local v1330

            if #v1329 == 6 and v1329:match("^%x+$") then
                v1330 = Color3.fromHex(v1329)
                v1329:upper()
            else
                v1330 = nil
            end

            if not v1330 then
                v1330 = Color3.fromHex("FFE296")
            end

            v1310.BackgroundColor3 = v1330
            v1319.TextColor3 = v1330
            v1323.Color = v1330
            local v1332 = v1319
            v1332.Text = if v1306.Text == "" then "(\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\162\224\184\168\224\185\128\224\184\130\224\184\181\224\184\162\224\184\153\224\185\128\224\184\173\224\184\135)" else v1306.Text or "(\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\162\224\184\168\224\185\128\224\184\130\224\184\181\224\184\162\224\184\153\224\185\128\224\184\173\224\184\135)"
        end

        v1306:GetPropertyChangedSignal("Text"):Connect(v1305)
        v1307:GetPropertyChangedSignal("Text"):Connect(v1305)
        t_247 = { "\224\185\129\224\184\148\224\184\135", "FF5A5A" }
        v1309 = {
            "\224\185\129\224\184\148\224\184\135\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148\224\184\153\224\184\129",
            "B3203A"
        }
        local t_256 = { "\224\184\138\224\184\161\224\184\158\224\184\185", "FF8FC8" }
        local v1340 = "FFE14A"
        local t_263 = {
            "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135",
            v1340
        }
        v1340 = "\224\184\130\224\184\178\224\184\167"
        local t_264 = { v1340, "FFFFFF" }
        v1340 = { "\224\185\128\224\184\135\224\184\180\224\184\153", "C8D0DC" }
        local t_265 = { "\224\184\148\224\184\179", "3A3A3A" }
        local t_251 = {
            { "\224\184\151\224\184\173\224\184\135", "FFE296" },
            {
                "\224\184\151\224\184\173\224\184\135\224\185\128\224\184\130\224\185\137\224\184\161",
                "E8BD62"
            },
            t_247,
            v1309,
            t_256,
            { "\224\184\161\224\185\136\224\184\167\224\184\135", "B98CFF" },
            {
                "\224\184\153\224\185\137\224\184\179\224\185\128\224\184\135\224\184\180\224\184\153",
                "6FA8FF"
            },
            { "\224\184\159\224\185\137\224\184\178", "7FE0FF" },
            { "\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167", "6FE08A" },
            {
                "\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\184\171\224\184\162\224\184\129",
                "3FBF9A"
            },
            { "\224\184\170\224\185\137\224\184\161", "FFA24A" },
            t_263,
            t_264,
            v1340,
            t_265
        }
        t_247 = gate(row(v1276, 28), "Title")
        btn(
            t_247,
            "\240\159\142\168 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\170\224\184\181",
            100,
            "normal",
            function() -- line: 1112
                -- upvalues:
                --  [1] t_251 (copy)
                --  [2] v1307 (copy)
                --  [3] v173 (copy)
                --  [4] t_81 (ref)
                --  [5] v262 (ref)
                --  [6] v261 (ref)
                --  [7] v200 (copy)
                --  [8] v227 (copy)
                --  [9] renderPicker (copy)
                --  [10] v146 (copy)

                local t_266 = {}

                for _, val_37 in ipairs(t_251) do
                    table.insert(
                        t_266,
                        {
                            label = val_37[1],
                            sub = "#" .. val_37[2],
                            color = Color3.fromHex(val_37[2]),
                            textColor = Color3.fromHex(val_37[2])
                        }
                    )
                end

                v173.Text = "\240\159\147\139 \224\184\170\224\184\181\224\184\162\224\184\168\224\184\154\224\184\153\224\184\171\224\184\177\224\184\167"
                t_81, v262, v261 = t_266, nil, function(arg84) -- line: 1115
                    -- upvalues:
                    --  [1] v1307 (ref)
                    --  [2] t_251 (ref)

                    v1307.Text = "#" .. t_251[arg84][2]
                end
                v200.Text = ""
                v227.CanvasPosition = Vector2.zero
                renderPicker()
                v146.Enabled = true
            end
        )
        btn(
            t_247,
            "\240\159\143\183 \224\184\149\224\184\177\224\185\137\224\184\135\224\184\162\224\184\168\224\184\154\224\184\153\224\184\171\224\184\177\224\184\167",
            130,
            "primary",
            function() -- line: 1117
                -- upvalues:
                --  [1] v1281 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] v1306 (copy)
                --  [5] v1307 (copy)
                --  [6] rawCall (copy)

                if v1281.Text == "" then
                    v58.Text = tostring(
                        "\224\185\131\224\184\170\224\185\136\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\131\224\184\138\224\185\137\224\184\148\224\185\137\224\184\178\224\184\153\224\184\154\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                if v1306.Text == "" then
                    v58.Text = tostring(
                        "\224\184\158\224\184\180\224\184\161\224\184\158\224\185\140\224\184\130\224\185\137\224\184\173\224\184\132\224\184\167\224\184\178\224\184\161\224\184\162\224\184\168\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                local v1357 = (v1307.Text or ""):gsub("#", "")
                local v1358

                if #v1357 == 6 and v1357:match("^%x+$") then
                    Color3.fromHex(v1357)
                    v1358 = v1357:upper()
                else
                    v1358 = nil
                end

                if not v1358 then
                    v58.Text = tostring(
                        "\224\184\170\224\184\181\224\184\149\224\185\137\224\184\173\224\184\135\224\185\128\224\184\155\224\185\135\224\184\153 #RRGGBB \224\185\128\224\184\138\224\185\136\224\184\153 #FF66CC"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                local t_268 = { target = v1281.Text, text = nil, color = nil }
                t_268.text, t_268.color = v1306.Text, v1358
                local v1360 = rawCall("Title", t_268)

                if v1360.ok then
                    v58.Text = tostring(
                        v1360.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1362 = Color.JadeBright
                    local v1363 = v58

                    if not v1362 then
                        v1362 = Color.DangerSoft
                    end

                    v1363.TextColor3 = v1362

                    return
                end

                v58.Text = tostring(
                    v1360.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        btn(
            t_247,
            "\240\159\148\141 \224\184\148\224\184\185\224\184\162\224\184\168\224\184\155\224\184\177\224\184\136\224\184\136\224\184\184\224\184\154\224\184\177\224\184\153",
            120,
            "normal",
            function() -- line: 1124
                -- upvalues:
                --  [1] v1281 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] rawCall (copy)
                --  [5] v1306 (copy)
                --  [6] v1307 (copy)

                if v1281.Text == "" then
                    v58.Text = tostring(
                        "\224\185\131\224\184\170\224\185\136\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\131\224\184\138\224\185\137\224\184\148\224\185\137\224\184\178\224\184\153\224\184\154\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                local v1369 = rawCall("TitleGet", { target = v1281.Text })

                if v1369.ok then
                    v58.Text = tostring(
                        v1369.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1371 = Color.JadeBright
                    local v1372 = v58

                    if not v1371 then
                        v1371 = Color.DangerSoft
                    end

                    v1372.TextColor3 = v1371
                else
                    v58.Text = tostring(
                        v1369.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1369.ok and v1369.data then
                    v1306.Text = v1369.data.text or ""

                    if v1369.data.color then
                        v1307.Text = "#" .. v1369.data.color
                    end
                end
            end
        )
        btn(
            t_247,
            "\240\159\151\145 \224\184\165\224\184\154\224\184\162\224\184\168\224\184\154\224\184\153\224\184\171\224\184\177\224\184\167",
            110,
            "danger",
            function() -- line: 1132
                -- upvalues:
                --  [1] v1281 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] rawCall (copy)
                --  [5] v141 (copy)
                --  [6] v142 (ref)
                --  [7] v128 (copy)

                if v1281.Text == "" then
                    v58.Text = tostring(
                        "\224\185\131\224\184\170\224\185\136\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\131\224\184\138\224\185\137\224\184\148\224\185\137\224\184\178\224\184\153\224\184\154\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                v141.Text = "\224\184\165\224\184\154\224\184\162\224\184\168\224\184\154\224\184\153\224\184\171\224\184\177\224\184\167\224\184\151\224\184\181\224\185\136\224\185\128\224\184\130\224\184\181\224\184\162\224\184\153\224\185\128\224\184\173\224\184\135\224\184\130\224\184\173\224\184\135 " .. v1281.Text .. "?"

                function v142() -- line: 1134
                    -- upvalues:
                    --  [1] v1281 (ref)
                    --  [2] rawCall (ref)
                    --  [3] v58 (ref)
                    --  [4] Color (ref)

                    local v1378 = rawCall("Title", { target = v1281.Text, text = "" })

                    if v1378.ok then
                        v58.Text = tostring(
                            v1378.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1380 = Color.JadeBright
                        local v1381 = v58

                        if not v1380 then
                            v1380 = Color.DangerSoft
                        end

                        v1381.TextColor3 = v1380

                        return
                    end

                    v58.Text = tostring(
                        v1378.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                v128.Visible = true
            end
        )
        v1305()
        gate(
            lbl(
                v1276,
                "\224\184\155\224\185\137\224\184\178\224\184\162\224\184\153\224\184\181\224\185\137\224\185\129\224\184\170\224\184\148\224\184\135\224\185\129\224\184\151\224\184\153 OWNER / VILLAGER \224\184\154\224\184\153\224\184\171\224\184\177\224\184\167 \194\183 \224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\184\150\224\184\178\224\184\167\224\184\163 \194\183 \224\184\173\224\184\173\224\184\153\224\185\132\224\184\165\224\184\153\224\185\140\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\132\224\184\171\224\184\153\224\184\129\224\185\135\224\184\130\224\184\182\224\185\137\224\184\153\224\184\151\224\184\177\224\184\153\224\184\151\224\184\181 \224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140\224\184\130\224\184\182\224\185\137\224\184\153\224\184\149\224\184\173\224\184\153\224\185\128\224\184\130\224\185\137\224\184\178\224\185\128\224\184\129\224\184\161 \194\183 \224\184\130\224\185\137\224\184\173\224\184\132\224\184\167\224\184\178\224\184\161\224\184\156\224\185\136\224\184\178\224\184\153\224\184\149\224\184\177\224\184\167\224\184\129\224\184\163\224\184\173\224\184\135\224\184\130\224\184\173\224\184\135 Roblox",
                0,
                36,
                {
                    TextColor3 = Color.IvoryMute,
                    TextSize = 12,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Size = UDim2.new(1, -6, 0, 36)
                }
            ),
            "Title"
        )
        lbl(
            v1276,
            "\224\184\162\224\184\168 Lv.0 = \224\184\155\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\184\138\224\184\183\224\185\136\224\184\173\224\185\128\224\184\151\224\185\136\224\184\178\224\184\153\224\184\177\224\185\137\224\184\153 \194\183 Lv.1 \224\184\156\224\184\185\224\185\137\224\184\138\224\185\136\224\184\167\224\184\162\224\184\148\224\184\185\224\185\129\224\184\165 (\224\185\128\224\184\149\224\184\176/\224\184\167\224\184\178\224\184\163\224\185\140\224\184\155/\224\184\165\224\185\135\224\184\173\224\184\129\224\184\149\224\184\177\224\184\167\224\185\132\224\184\148\224\185\137) \194\183 Lv.2 \224\184\156\224\184\185\224\185\137\224\184\148\224\184\185\224\185\129\224\184\165 (\224\185\131\224\184\138\224\185\137\224\185\128\224\184\161\224\184\153\224\184\185\224\185\132\224\184\148\224\185\137\224\185\128\224\184\129\224\184\183\224\184\173\224\184\154\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148) \194\183 \224\185\131\224\184\171\224\185\137\224\184\162\224\184\168\224\185\132\224\184\148\224\185\137\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\162\224\184\168\224\184\151\224\184\181\224\185\136\224\184\149\224\185\136\224\184\179\224\184\129\224\184\167\224\185\136\224\184\178\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\184\130\224\184\173\224\184\135\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 \194\183 \224\184\162\224\184\168\224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\184\150\224\184\178\224\184\167\224\184\163\224\185\129\224\184\165\224\184\176\224\185\131\224\184\138\224\185\137\224\185\132\224\184\148\224\185\137\224\185\129\224\184\161\224\185\137\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140",
            0,
            70,
            {
                TextColor3 = Color.IvoryMute,
                TextSize = 12,
                TextYAlignment = Enum.TextYAlignment.Top,
                Size = UDim2.new(1, -6, 0, 70)
            }
        )
        v1305 = scrollPage("byname")
        header(
            v1305,
            "\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162 (\224\184\158\224\184\180\224\184\161\224\184\158\224\185\140\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\131\224\184\138\224\185\137 \224\184\171\224\184\163\224\184\183\224\184\173 UserId \226\128\148 \224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140/\224\184\173\224\184\162\224\184\185\224\185\136\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\184\173\224\184\183\224\185\136\224\184\153\224\184\129\224\185\135\224\185\132\224\184\148\224\185\137)"
        )
        t_247 = row(v1305, 28)
        local v1399 = field(
            t_247,
            200,
            "\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\131\224\184\138\224\185\137 \224\184\171\224\184\163\224\184\183\224\184\173 UserId"
        )
        btn(
            t_247,
            "\224\185\131\224\184\138\224\185\137\224\184\132\224\184\153\224\184\151\224\184\181\224\185\136\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129",
            120,
            "normal",
            function() -- line: 1150
                -- upvalues:
                --  [1] v305 (ref)
                --  [2] t_92 (ref)
                --  [3] v1399 (copy)
                --  [4] v58 (copy)
                --  [5] Color (ref)

                local v1403 = v305

                if v1403 then
                    v1403 = t_92[v305]
                end

                if v1403 then
                    v1399.Text = v1403.name

                    return
                end

                v58.Text = tostring(
                    "\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\185\131\224\184\153\224\185\129\224\184\151\224\185\135\224\184\154\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )

        _ = function() --[[ needName ]] -- line: 1154
            -- upvalues:
            --  [1] v1399 (copy)
            --  [2] v58 (copy)
            --  [3] Color (ref)

            if v1399.Text == "" then
                v58.Text = tostring(
                    "\224\184\158\224\184\180\224\184\161\224\184\158\224\185\140\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                )
                v58.TextColor3 = Color.DangerSoft

                return nil
            end

            return v1399.Text
        end

        gate(
            header(
                v1305,
                "\240\159\140\144 \224\184\162\224\185\137\224\184\178\224\184\162\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\184\149\224\184\178\224\184\161\224\184\132\224\184\153\224\184\153\224\184\181\224\185\137"
            ),
            "Follow"
        )
        t_247 = row(v1305, 28)
        btn(
            gate(t_247, "Follow"),
            "\240\159\140\144 \224\184\149\224\184\178\224\184\161\224\185\132\224\184\155\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\184\130\224\184\173\224\184\135\224\185\128\224\184\130\224\184\178",
            190,
            "primary",
            function() -- line: 1161
                -- upvalues:
                --  [1] v1399 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] rawCall (copy)

                local v1418

                if v1399.Text == "" then
                    v58.Text = tostring(
                        "\224\184\158\224\184\180\224\184\161\224\184\158\224\185\140\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                    v1418 = nil
                else
                    v1418 = v1399.Text
                end

                if v1418 then
                    v58.Text = tostring(
                        "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\132\224\185\137\224\184\153\224\184\171\224\184\178\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\184\130\224\184\173\224\184\135 " .. v1418 .. " ..."
                    )
                    local v1420 = Color.JadeBright
                    local v1421 = v58

                    if not v1420 then
                        v1420 = Color.DangerSoft
                    end

                    v1421.TextColor3 = v1420
                    local v1422 = rawCall("Follow", { target = v1418 })

                    if v1422.ok then
                        v58.Text = tostring(
                            v1422.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1424 = Color.JadeBright
                        local v1425 = v58

                        if not v1424 then
                            v1424 = Color.DangerSoft
                        end

                        v1425.TextColor3 = v1424

                        return
                    end

                    v58.Text = tostring(
                        v1422.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end
            end
        )
        t_247 = { TextColor3 = Color.IvoryMute, TextSize = 12, Size = nil }
        v1340 = 20
        t_247.Size = UDim2.new(1, -6, 0, v1340)
        gate(
            lbl(
                v1305,
                "\224\184\150\224\185\137\224\184\178\224\185\128\224\184\130\224\184\178\224\184\173\224\184\162\224\184\185\224\185\136\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167\224\184\129\224\184\177\224\184\153\224\184\136\224\184\176\224\184\167\224\184\178\224\184\163\224\185\140\224\184\155\224\185\132\224\184\155\224\184\171\224\184\178\224\185\128\224\184\165\224\184\162 \194\183 \224\185\131\224\184\138\224\185\137\224\185\132\224\184\148\224\185\137\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\128\224\184\129\224\184\161\224\184\151\224\184\181\224\185\136\224\185\128\224\184\156\224\184\162\224\185\129\224\184\158\224\184\163\224\185\136\224\185\129\224\184\165\224\185\137\224\184\167 (\224\185\131\224\184\153 Studio \224\184\162\224\185\137\224\184\178\224\184\162\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137)",
                0,
                20,
                t_247
            ),
            "Follow"
        )
        gate(
            header(
                v1305,
                "\240\159\142\129 \224\185\131\224\184\171\224\185\137 / \224\184\162\224\184\182\224\184\148 \224\184\130\224\184\173\224\184\135\224\185\129\224\184\165\224\184\176\224\184\173\224\184\178\224\184\132\224\184\161 (\224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140\224\185\132\224\184\148\224\185\137)"
            ),
            "GrantByName"
        )
        local v1435 = "spell"
        local t_275 = { spell = 1, item = 1 }
        local v1436 = nil
        local v1437 = nil

        _ = function() --[[ gList ]] -- line: 1175
            -- upvalues:
            --  [1] v1435 (ref)
            --  [2] t_131 (copy)
            --  [3] t_121 (copy)

            return if v1435 ~= "spell" then t_121 else t_131 or t_121
        end

        _ = function() --[[ gCurrent ]] -- line: 1176
            -- upvalues:
            --  [1] v1435 (ref)
            --  [2] t_131 (copy)
            --  [3] t_121 (copy)
            --  [4] t_275 (copy)

            return (if v1435 ~= "spell" then t_121 else t_131 or t_121)[t_275[v1435]]
        end

        function t_247() --[[ updateGrant ]] -- line: 1177
            -- upvalues:
            --  [1] v1436 (ref)
            --  [2] v1435 (ref)
            --  [3] t_131 (copy)
            --  [4] t_121 (copy)
            --  [5] t_275 (copy)
            --  [6] v1437 (ref)

            local v1440 = v1436
            local v1441 = if v1435 ~= "spell" then "\240\159\142\146 \224\185\132\224\184\173\224\185\128\224\184\151\224\184\161" else "\240\159\147\156 \224\184\173\224\184\178\224\184\132\224\184\161"
            v1440.Text = v1441
            v1441 = if v1435 ~= "spell" then t_121 else t_131 or t_121
            local v1442 = v1441[t_275[v1435]]
            v1441 = v1437
            v1441.Text = v1442 and v1442.label or "-"
        end

        v1309 = gate(row(v1305, 28), "GrantByName")
        v1340 = "normal"
        v1436 = btn(
            v1309,
            "",
            90,
            v1340,
            function() -- line: 1183
                -- upvalues:
                --  [1] v1435 (ref)
                --  [2] v1436 (ref)
                --  [3] t_131 (copy)
                --  [4] t_121 (copy)
                --  [5] t_275 (copy)
                --  [6] v1437 (ref)

                local v1445 = if v1435 ~= "spell" then "spell" else "item"
                v1435 = v1445
                v1445 = v1436
                local v1446 = if v1435 ~= "spell" then "\240\159\142\146 \224\185\132\224\184\173\224\185\128\224\184\151\224\184\161" else "\240\159\147\156 \224\184\173\224\184\178\224\184\132\224\184\161"
                v1445.Text = v1446
                v1446 = if v1435 ~= "spell" then t_121 else t_131 or t_121
                local v1447 = v1446[t_275[v1435]]
                v1446 = v1437
                v1446.Text = v1447 and v1447.label or "-"
            end
        )
        v1340 = 28
        v1437 = lbl(
            v1309,
            "",
            190,
            v1340,
            { TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }
        )
        v1340 = "primary"
        btn(
            v1309,
            "\240\159\147\139 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129",
            80,
            v1340,
            function() -- line: 1185
                -- upvalues:
                --  [1] v1435 (ref)
                --  [2] t_131 (copy)
                --  [3] t_121 (copy)
                --  [4] t_275 (copy)
                --  [5] v1436 (ref)
                --  [6] v1437 (ref)
                --  [7] v173 (copy)
                --  [8] t_81 (ref)
                --  [9] v262 (ref)
                --  [10] v261 (ref)
                --  [11] v200 (copy)
                --  [12] v227 (copy)
                --  [13] renderPicker (copy)
                --  [14] v146 (copy)

                local v1450 = if v1435 ~= "spell" then "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\132\224\184\173\224\185\128\224\184\151\224\184\161" else "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\173\224\184\178\224\184\132\224\184\161"
                local v1451 = if v1435 ~= "spell" then t_121 else t_131 or t_121
                local v1456 = t_275[v1435]
                v173.Text = "\240\159\147\139 " .. v1450
                t_81 = v1451
                v262 = v1456

                function v261(arg85) -- line: 1186
                    -- upvalues:
                    --  [1] t_275 (ref)
                    --  [2] v1435 (ref)
                    --  [3] v1436 (ref)
                    --  [4] t_131 (ref)
                    --  [5] t_121 (ref)
                    --  [6] v1437 (ref)

                    t_275[v1435] = arg85
                    local v1452 = v1436
                    local v1453 = if v1435 ~= "spell" then "\240\159\142\146 \224\185\132\224\184\173\224\185\128\224\184\151\224\184\161" else "\240\159\147\156 \224\184\173\224\184\178\224\184\132\224\184\161"
                    v1452.Text = v1453
                    v1453 = if v1435 ~= "spell" then t_121 else t_131 or t_121
                    local v1454 = v1453[t_275[v1435]]
                    v1453 = v1437
                    v1453.Text = v1454 and v1454.label or "-"
                end

                v200.Text = ""
                v227.CanvasPosition = Vector2.zero
                renderPicker()
                v146.Enabled = true
            end
        )
        v1309 = gate(row(v1305, 28), "GrantByName")
        v1340 = "1"
        local v1459 = field(
            v1309,
            64,
            "\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153",
            v1340
        )
        v1340 = 80
        btn(
            v1309,
            "\226\158\149 \224\185\131\224\184\171\224\185\137",
            v1340,
            "primary",
            function() -- line: 1190
                -- upvalues:
                --  [1] v1399 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] v1435 (ref)
                --  [5] t_131 (copy)
                --  [6] t_121 (copy)
                --  [7] t_275 (copy)
                --  [8] v1459 (copy)
                --  [9] rawCall (copy)

                local v1462

                if v1399.Text == "" then
                    v58.Text = tostring(
                        "\224\184\158\224\184\180\224\184\161\224\184\158\224\185\140\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                    v1462 = nil
                else
                    v1462 = v1399.Text
                end

                local v1464 = (if v1435 ~= "spell" then t_121 else t_131 or t_121)[t_275[v1435]]

                if v1462 and v1464 then
                    local v1465 = rawCall(
                        "GrantByName",
                        {
                            target = v1462,
                            kind = v1435,
                            id = v1464.key,
                            qty = tonumber(v1459.Text) or 1,
                            mode = "add"
                        }
                    )

                    if v1465.ok then
                        v58.Text = tostring(
                            v1465.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1467 = Color.JadeBright
                        local v1468 = v58

                        if not v1467 then
                            v1467 = Color.DangerSoft
                        end

                        v1468.TextColor3 = v1467

                        return
                    end

                    v58.Text = tostring(
                        v1465.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end
            end
        )
        v1340 = 80
        btn(
            v1309,
            "\226\158\150 \224\184\162\224\184\182\224\184\148",
            v1340,
            "danger",
            function() -- line: 1194
                -- upvalues:
                --  [1] v1399 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] v1435 (ref)
                --  [5] t_131 (copy)
                --  [6] t_121 (copy)
                --  [7] t_275 (copy)
                --  [8] v1459 (copy)
                --  [9] rawCall (copy)
                --  [10] v141 (copy)
                --  [11] v142 (ref)
                --  [12] v128 (copy)

                local v1473

                if v1399.Text == "" then
                    v58.Text = tostring(
                        "\224\184\158\224\184\180\224\184\161\224\184\158\224\185\140\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                    v1473 = nil
                else
                    v1473 = v1399.Text
                end

                local v1475 = (if v1435 ~= "spell" then t_121 else t_131 or t_121)[t_275[v1435]]

                if v1473 and v1475 then
                    v141.Text = ("\224\184\162\224\184\182\224\184\148 %s \224\184\136\224\184\178\224\184\129 %s?"):format(
                        v1475.label,
                        v1473
                    )

                    function v142() -- line: 1197
                        -- upvalues:
                        --  [1] v1473 (copy)
                        --  [2] v1435 (ref)
                        --  [3] v1475 (copy)
                        --  [4] v1459 (ref)
                        --  [5] rawCall (ref)
                        --  [6] v58 (ref)
                        --  [7] Color (ref)

                        local v1476 = rawCall(
                            "GrantByName",
                            {
                                target = v1473,
                                kind = v1435,
                                id = v1475.key,
                                qty = tonumber(v1459.Text) or 1,
                                mode = "remove"
                            }
                        )

                        if v1476.ok then
                            v58.Text = tostring(
                                v1476.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                            )
                            local v1478 = Color.JadeBright
                            local v1479 = v58

                            if not v1478 then
                                v1478 = Color.DangerSoft
                            end

                            v1479.TextColor3 = v1478

                            return
                        end

                        v58.Text = tostring(
                            v1476.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        v58.TextColor3 = Color.DangerSoft
                    end

                    v128.Visible = true
                end
            end
        )
        v1340 = 110
        btn(
            v1309,
            "\240\159\167\185 \224\184\162\224\184\182\224\184\148\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148",
            v1340,
            "danger",
            function() -- line: 1202
                -- upvalues:
                --  [1] v1399 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] v1435 (ref)
                --  [5] t_131 (copy)
                --  [6] t_121 (copy)
                --  [7] t_275 (copy)
                --  [8] rawCall (copy)
                --  [9] v141 (copy)
                --  [10] v142 (ref)
                --  [11] v128 (copy)

                local v1484

                if v1399.Text == "" then
                    v58.Text = tostring(
                        "\224\184\158\224\184\180\224\184\161\224\184\158\224\185\140\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft
                    v1484 = nil
                else
                    v1484 = v1399.Text
                end

                local v1486 = (if v1435 ~= "spell" then t_121 else t_131 or t_121)[t_275[v1435]]

                if v1484 and v1486 then
                    v141.Text = ("\224\184\162\224\184\182\224\184\148 %s \224\184\151\224\184\184\224\184\129\224\184\138\224\184\180\224\185\137\224\184\153\224\184\136\224\184\178\224\184\129 %s (\224\184\163\224\184\167\224\184\161\224\184\151\224\184\181\224\185\136\224\184\170\224\184\167\224\184\161/\224\184\149\224\184\180\224\184\148\224\184\149\224\184\177\224\185\137\224\184\135\224\184\173\224\184\162\224\184\185\224\185\136)?"):format(
                        v1486.label,
                        v1484
                    )

                    function v142() -- line: 1205
                        -- upvalues:
                        --  [1] v1484 (copy)
                        --  [2] v1435 (ref)
                        --  [3] v1486 (copy)
                        --  [4] rawCall (ref)
                        --  [5] v58 (ref)
                        --  [6] Color (ref)

                        local v1487 = rawCall(
                            "GrantByName",
                            {
                                target = v1484,
                                kind = v1435,
                                id = v1486.key,
                                qty = 1,
                                mode = "remove",
                                all = true
                            }
                        )

                        if v1487.ok then
                            v58.Text = tostring(
                                v1487.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                            )
                            local v1489 = Color.JadeBright
                            local v1490 = v58

                            if not v1489 then
                                v1489 = Color.DangerSoft
                            end

                            v1490.TextColor3 = v1489

                            return
                        end

                        v58.Text = tostring(
                            v1487.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        v58.TextColor3 = Color.DangerSoft
                    end

                    v128.Visible = true
                end
            end
        )
        t_247()
        v1340 = "\224\184\173\224\184\162\224\184\185\224\185\136\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\184\153\224\184\181\224\185\137 = \224\184\161\224\184\181\224\184\156\224\184\165\224\184\151\224\184\177\224\184\153\224\184\151\224\184\181 \194\183 \224\184\173\224\184\162\224\184\185\224\185\136\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\184\173\224\184\183\224\185\136\224\184\153 = \224\184\170\224\185\136\224\184\135\224\184\132\224\184\179\224\184\170\224\184\177\224\185\136\224\184\135\224\185\132\224\184\155\224\184\161\224\184\181\224\184\156\224\184\165\224\184\151\224\184\177\224\184\153\224\184\151\224\184\181 \194\183 \224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140 = \224\184\132\224\185\137\224\184\178\224\184\135\224\185\132\224\184\167\224\185\137\224\185\129\224\184\165\224\185\137\224\184\167\224\184\161\224\184\181\224\184\156\224\184\165\224\184\149\224\184\173\224\184\153\224\185\128\224\184\130\224\184\178\224\185\128\224\184\130\224\185\137\224\184\178\224\185\128\224\184\129\224\184\161 \194\183 \224\184\162\224\184\182\224\184\148\224\184\173\224\184\178\224\184\132\224\184\161\224\185\132\224\184\148\224\185\137\224\185\129\224\184\161\224\185\137\224\184\149\224\184\180\224\184\148\224\184\149\224\184\177\224\185\137\224\184\135\224\184\173\224\184\162\224\184\185\224\185\136\224\185\131\224\184\153\224\184\138\224\185\136\224\184\173\224\184\135"
        gate(
            lbl(
                v1305,
                v1340,
                0,
                36,
                {
                    TextColor3 = Color.IvoryMute,
                    TextSize = 12,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Size = UDim2.new(1, -6, 0, 36)
                }
            ),
            "GrantByName"
        )
        local v1497 = scrollPage("server")
        v1340 = 0
        local v1500 = lbl(
            v1497,
            "",
            v1340,
            36,
            { TextColor3 = Color.IvoryDim, TextSize = 12, Size = UDim2.new(1, -6, 0, 36) }
        )
        v1340 = "\224\184\155\224\184\163\224\184\176\224\184\129\224\184\178\224\184\168\224\184\150\224\184\182\224\184\135\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153"
        gate(header(v1497, v1340), "Announce")
        v1340 = 0
        local v1502 = gate(
            field(
                v1497,
                v1340,
                "\224\184\158\224\184\180\224\184\161\224\184\158\224\185\140\224\184\130\224\185\137\224\184\173\224\184\132\224\184\167\224\184\178\224\184\161\224\184\155\224\184\163\224\184\176\224\184\129\224\184\178\224\184\168 (\224\185\132\224\184\161\224\185\136\224\185\128\224\184\129\224\184\180\224\184\153 140 \224\184\149\224\184\177\224\184\167\224\184\173\224\184\177\224\184\129\224\184\169\224\184\163)"
            ),
            "Announce"
        )
        v1340 = v1497
        v1305 = row(v1340, 28)
        v1340 = "Announce"
        t_247 = gate(v1305, v1340)
        v1340 = t_247
        btn(
            v1340,
            "\240\159\147\162 \224\184\170\224\185\136\224\184\135\224\184\155\224\184\163\224\184\176\224\184\129\224\184\178\224\184\168",
            130,
            "primary",
            function() -- line: 1221
                -- upvalues:
                --  [1] v1502 (copy)
                --  [2] rawCall (copy)
                --  [3] v58 (copy)
                --  [4] Color (ref)

                local v1508 = rawCall("Announce", { text = v1502.Text })

                if v1508.ok then
                    v58.Text = tostring(
                        v1508.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1510 = Color.JadeBright
                    local v1511 = v58

                    if not v1510 then
                        v1510 = Color.DangerSoft
                    end

                    v1511.TextColor3 = v1510
                else
                    v58.Text = tostring(
                        v1508.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1508.ok then
                    v1502.Text = ""
                end
            end
        )
        v1340 = t_247
        btn(
            v1340,
            "\240\159\140\144 \224\184\155\224\184\163\224\184\176\224\184\129\224\184\178\224\184\168\224\184\151\224\184\184\224\184\129\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159",
            170,
            "primary",
            function() -- line: 1225
                -- upvalues:
                --  [1] v1502 (copy)
                --  [2] rawCall (copy)
                --  [3] v58 (copy)
                --  [4] Color (ref)

                local v1515 = rawCall("Announce", { text = v1502.Text, global = true })

                if v1515.ok then
                    v58.Text = tostring(
                        v1515.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1517 = Color.JadeBright
                    local v1518 = v58

                    if not v1517 then
                        v1517 = Color.DangerSoft
                    end

                    v1518.TextColor3 = v1517
                else
                    v58.Text = tostring(
                        v1515.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1515.ok then
                    v1502.Text = ""
                end
            end
        )
        v1340 = header(
            v1497,
            "\224\185\128\224\184\167\224\184\165\224\184\178\224\185\131\224\184\153\224\185\128\224\184\129\224\184\161"
        )
        gate(v1340, "Time")
        v1340 = v1497
        v1305 = grid(v1340, 90, 28)
        v1340 = "Time"
        local v1526 = gate(v1305, v1340)
        v1340 = AdminConfig_m.TimePresets

        for _, val_38 in ipairs(v1340) do
            btn(
                v1526,
                val_38.label,
                90,
                "normal",
                function() -- line: 1233
                    -- upvalues:
                    --  [1] val_38 (copy)
                    --  [2] rawCall (copy)
                    --  [3] v58 (copy)
                    --  [4] Color (ref)

                    local v1530 = rawCall("Time", { clock = val_38.clock })

                    if v1530.ok then
                        v58.Text = tostring(
                            v1530.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1532 = Color.JadeBright
                        local v1533 = v58

                        if not v1532 then
                            v1532 = Color.DangerSoft
                        end

                        v1533.TextColor3 = v1532

                        return
                    end

                    v58.Text = tostring(
                        v1530.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end
            )
        end

        v1340 = v1497
        local v1537 = grid(v1340, 90, 28)
        v1340 = "Time"
        local v1538 = gate(v1537, v1340)
        v1340 = AdminConfig_m.TimeSpeeds

        for key_40, val_39 in ipairs(v1340) do
            btn(
                v1538,
                "\226\143\169 " .. val_39.label,
                90,
                "normal",
                function() -- line: 1237
                    -- upvalues:
                    --  [1] key_40 (copy)
                    --  [2] rawCall (copy)
                    --  [3] v58 (copy)
                    --  [4] Color (ref)

                    local v1543 = rawCall("Time", { speedIndex = key_40 })

                    if v1543.ok then
                        v58.Text = tostring(
                            v1543.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1545 = Color.JadeBright
                        local v1546 = v58

                        if not v1545 then
                            v1545 = Color.DangerSoft
                        end

                        v1546.TextColor3 = v1545

                        return
                    end

                    v58.Text = tostring(
                        v1543.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end
            )
        end

        v1340 = v1497
        local v1549 = row(v1340, 28)
        v1340 = "Time"
        local v1550 = gate(v1549, v1340)
        v1340 = v1550
        local v1553 = field(v1340, 90, "\224\184\138\224\184\161. 0-24")
        v1340 = btn
        v1340(
            v1550,
            "\224\184\149\224\184\177\224\185\137\224\184\135\224\185\128\224\184\167\224\184\165\224\184\178",
            90,
            "normal",
            function() -- line: 1241
                -- upvalues:
                --  [1] v1553 (copy)
                --  [2] rawCall (copy)
                --  [3] v58 (copy)
                --  [4] Color (ref)

                local v1556 = rawCall("Time", { clock = tonumber(v1553.Text) })

                if v1556.ok then
                    v58.Text = tostring(
                        v1556.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1558 = Color.JadeBright
                    local v1559 = v58

                    if not v1558 then
                        v1558 = Color.DangerSoft
                    end

                    v1559.TextColor3 = v1558

                    return
                end

                v58.Text = tostring(
                    v1556.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        v1340 = gate
        v1549 = header(
            v1497,
            "\224\184\157\224\184\153 / \224\184\170\224\184\160\224\184\178\224\184\158\224\184\173\224\184\178\224\184\129\224\184\178\224\184\168"
        )
        v1340(v1549, "Weather")
        v1340 = ReplicatedStorage:FindFirstChild("WeatherSystem")
        local v1565 = v1340
        v1340 = v44.data.weather or {}
        local v1566 = 1
        local v1567 = nil
        local v1572 = gate(
            lbl(
                v1497,
                "",
                0,
                36,
                { TextColor3 = Color.IvoryDim, TextSize = 13, Size = UDim2.new(1, -6, 0, 36) }
            ),
            "Weather"
        )

        local function updateWeather() -- line: 1250
            -- upvalues:
            --  [1] v1340 (ref)
            --  [2] v1565 (copy)
            --  [3] AdminConfig_m (ref)
            --  [4] v1572 (copy)
            --  [5] v1567 (ref)
            --  [6] v1566 (ref)

            local v1573 = v1340 or {}
            local v1574 = v1565 and v1565:GetAttribute("Weather") or v1573.state
            local v1575 = v1565 and v1565:GetAttribute("Intensity") or v1573.intensity or 0
            local v1576 = AdminConfig_m.WeatherById[v1574]
            local v1577 = v1572
            local v1578 = v1576 and v1576.icon or ""
            local v1579 = v1576 and v1576.nameTh or tostring(v1574 or "-")
            v1577.Text = ("\224\184\149\224\184\173\224\184\153\224\184\153\224\184\181\224\185\137: %s %s \194\183 \224\184\132\224\184\167\224\184\178\224\184\161\224\185\129\224\184\163\224\184\135 %d%%\n%s"):format(
                v1578,
                v1579,
                math.floor((v1575 or 0) * 100 + 0.5),
                if v1573.locked then "\240\159\148\146 \224\184\132\224\185\137\224\184\178\224\184\135\224\184\170\224\184\160\224\184\178\224\184\158\224\184\173\224\184\178\224\184\129\224\184\178\224\184\168\224\185\132\224\184\167\224\185\137 (\224\185\132\224\184\161\224\185\136\224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\185\128\224\184\173\224\184\135)" else "\240\159\142\178 \224\184\163\224\184\176\224\184\154\224\184\154\224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\184\170\224\184\160\224\184\178\224\184\158\224\184\173\224\184\178\224\184\129\224\184\178\224\184\168\224\185\128\224\184\173\224\184\135"
            )

            if v1567 then
                v1567.Text = "\226\143\177 \224\184\173\224\184\162\224\184\185\224\185\136\224\184\153\224\184\178\224\184\153: " .. AdminConfig_m.WeatherDurations[v1566].label
            end
        end

        local _ = function(arg86, arg87) --[[ setWeather ]] -- line: 1260
            -- upvalues:
            --  [1] v1566 (ref)
            --  [2] rawCall (copy)
            --  [3] v58 (copy)
            --  [4] Color (ref)
            --  [5] v1340 (ref)
            --  [6] updateWeather (copy)

            local v1581 = rawCall(
                "Weather",
                { state = arg86, intensity = arg87, durationIndex = v1566 }
            )

            if v1581.ok then
                v58.Text = tostring(
                    v1581.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                local v1583 = Color.JadeBright
                local v1584 = v58

                if not v1583 then
                    v1583 = Color.DangerSoft
                end

                v1584.TextColor3 = v1583
            else
                v58.Text = tostring(
                    v1581.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end

            if v1581.ok then
                v1340 = v1581.data
                updateWeather()
            end
        end

        if v1565 then
            local v1587 = updateWeather
            v1565:GetAttributeChangedSignal("Weather"):Connect(v1587)
            local v1589 = updateWeather
            v1565:GetAttributeChangedSignal("Intensity"):Connect(v1589)
        end

        local v1593 = gate(grid(v1497, 150, 28), "Weather")
        local v1594 = ipairs
        local WeatherPresets = AdminConfig_m.WeatherPresets

        for _, val_40 in v1594(WeatherPresets) do
            local function v1603() -- line: 1271
                -- upvalues:
                --  [1] val_40 (copy)
                --  [2] v1566 (ref)
                --  [3] rawCall (copy)
                --  [4] v58 (copy)
                --  [5] Color (ref)
                --  [6] v1340 (ref)
                --  [7] updateWeather (copy)

                local v1598 = rawCall(
                    "Weather",
                    { state = val_40.state, intensity = val_40.intensity, durationIndex = v1566 }
                )

                if v1598.ok then
                    v58.Text = tostring(
                        v1598.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1600 = Color.JadeBright
                    local v1601 = v58

                    if not v1600 then
                        v1600 = Color.DangerSoft
                    end

                    v1601.TextColor3 = v1600
                else
                    v58.Text = tostring(
                        v1598.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1598.ok then
                    v1340 = v1598.data
                    updateWeather()
                end
            end

            btn(
                v1593,
                val_40.label,
                150,
                "normal",
                v1603
            )
        end

        local v1608 = gate(row(v1497, 28), "Weather")
        local v1609 = "normal"
        v1567 = btn(
            v1608,
            "",
            240,
            v1609,
            function() -- line: 1275
                -- upvalues:
                --  [1] v1566 (ref)
                --  [2] AdminConfig_m (ref)
                --  [3] updateWeather (copy)

                v1566 = v1566 % #AdminConfig_m.WeatherDurations + 1
                updateWeather()
            end
        )
        v1608 = gate(row(v1497, 28), "Weather")
        local v1615 = 3
        local v1616 = nil

        local function updateTypeBtn() -- line: 1283
            -- upvalues:
            --  [1] AdminConfig_m (ref)
            --  [2] v1615 (ref)
            --  [3] v1616 (ref)

            local v1617 = AdminConfig_m.WeatherStates[v1615]
            v1616.Text = v1617.icon .. " " .. v1617.nameTh
        end

        v1609 = v1608
        v1616 = btn(
            v1609,
            "",
            140,
            "normal",
            function() -- line: 1287
                -- upvalues:
                --  [1] v1615 (ref)
                --  [2] AdminConfig_m (ref)
                --  [3] v1616 (ref)

                v1615 = v1615 % #AdminConfig_m.WeatherStates + 1
                local v1619 = AdminConfig_m.WeatherStates[v1615]
                v1616.Text = v1619.icon .. " " .. v1619.nameTh
            end
        )
        v1609 = v1608
        local v1621 = field(v1609, 70, "\224\185\129\224\184\163\224\184\135 %", "60")
        v1609 = btn
        v1609(
            v1608,
            "\226\156\133 \224\185\131\224\184\138\224\185\137\224\184\132\224\185\136\224\184\178\224\184\153\224\184\181\224\185\137",
            100,
            "primary",
            function() -- line: 1292
                -- upvalues:
                --  [1] v1621 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] AdminConfig_m (ref)
                --  [5] v1615 (ref)
                --  [6] v1566 (ref)
                --  [7] rawCall (copy)
                --  [8] v1340 (ref)
                --  [9] updateWeather (copy)

                local num_3 = tonumber(v1621.Text)

                if not num_3 or num_3 < 0 or num_3 > 100 then
                    v58.Text = tostring(
                        "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\129\224\184\163\224\184\135\224\184\149\224\185\137\224\184\173\224\184\135\224\185\128\224\184\155\224\185\135\224\184\153\224\184\149\224\184\177\224\184\167\224\185\128\224\184\165\224\184\130 0-100"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                local v1624 = rawCall(
                    "Weather",
                    {
                        state = AdminConfig_m.WeatherStates[v1615].id,
                        intensity = num_3 / 100,
                        durationIndex = v1566
                    }
                )

                if v1624.ok then
                    v58.Text = tostring(
                        v1624.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1626 = Color.JadeBright
                    local v1627 = v58

                    if not v1626 then
                        v1626 = Color.DangerSoft
                    end

                    v1627.TextColor3 = v1626
                else
                    v58.Text = tostring(
                        v1624.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1624.ok then
                    v1340 = v1624.data
                    updateWeather()
                end
            end
        )
        v1609 = updateTypeBtn
        v1609()
        v1609 = gate(row(v1497, 28), "Weather")
        v1608 = v1609
        v1609 = btn
        v1609(
            v1608,
            "\226\154\161 \224\184\159\224\185\137\224\184\178\224\184\156\224\185\136\224\184\178\224\184\170\224\184\184\224\185\136\224\184\161 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135",
            170,
            "normal",
            function() -- line: 1300
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)

                local v1632 = rawCall("Strike", { random = true })

                if v1632.ok then
                    v58.Text = tostring(
                        v1632.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1634 = Color.JadeBright
                    local v1635 = v58

                    if not v1634 then
                        v1634 = Color.DangerSoft
                    end

                    v1635.TextColor3 = v1634

                    return
                end

                v58.Text = tostring(
                    v1632.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        v1609 = gate
        v1608 = header(
            v1497,
            "\224\184\154\224\184\173\224\184\170\224\184\156\224\184\181\224\185\128\224\184\155\224\184\163\224\184\149"
        )
        v1609(v1608, "SpawnPreta")
        v1609 = gate(row(v1497, 28), "SpawnPreta")
        v1608 = v1609
        v1609 = btn
        v1609(
            v1608,
            "Spawn Preta \224\185\128\224\184\163\224\184\181\224\184\162\224\184\129\224\184\156\224\184\181\224\185\128\224\184\155\224\184\163\224\184\149",
            230,
            "danger",
            function() -- line: 1305
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] v141 (copy)
                --  [5] v142 (ref)
                --  [6] v128 (copy)

                v141.Text = "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\129\224\184\156\224\184\181\224\185\128\224\184\155\224\184\163\224\184\149\224\184\173\224\184\173\224\184\129\224\184\161\224\184\178\224\184\151\224\184\177\224\184\153\224\184\151\224\184\181? (\224\184\155\224\184\163\224\184\176\224\184\129\224\184\178\224\184\168\224\185\128\224\184\149\224\184\183\224\184\173\224\184\153\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140)"

                function v142() -- line: 1306
                    -- upvalues:
                    --  [1] rawCall (ref)
                    --  [2] v58 (ref)
                    --  [3] Color (ref)

                    local v1641 = rawCall("SpawnPreta", nil)

                    if v1641.ok then
                        v58.Text = tostring(
                            v1641.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1643 = Color.JadeBright
                        local v1644 = v58

                        if not v1643 then
                            v1643 = Color.DangerSoft
                        end

                        v1644.TextColor3 = v1643

                        return
                    end

                    v58.Text = tostring(
                        v1641.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                v128.Visible = true
            end
        )
        v1609 = gate
        v1608 = { TextColor3 = nil, TextSize = 12, Size = nil }
        updateTypeBtn = Color.IvoryMute
        v1608.TextColor3 = updateTypeBtn
        updateTypeBtn = UDim2.new(1, -6, 0, 20)
        v1608.Size = updateTypeBtn
        updateTypeBtn = lbl(
            v1497,
            "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\129\224\185\132\224\184\148\224\185\137\224\184\151\224\184\184\224\184\129\224\185\128\224\184\167\224\184\165\224\184\178 \194\183 \224\184\170\224\184\184\224\185\136\224\184\161\224\184\149\224\184\179\224\185\129\224\184\171\224\184\153\224\185\136\224\184\135\224\184\151\224\184\177\224\185\136\224\184\167\224\185\129\224\184\156\224\184\153\224\184\151\224\184\181\224\185\136 \194\183 \224\184\161\224\184\181\224\185\132\224\184\148\224\185\137\224\184\151\224\184\181\224\184\165\224\184\176\224\184\149\224\184\177\224\184\167 \194\183 \224\184\151\224\184\179\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\128\224\184\129\224\184\180\224\184\153 500 \224\185\132\224\184\148\224\185\137 10,000",
            0,
            20,
            v1608
        )
        v1609(updateTypeBtn, "SpawnPreta")
        v1609 = gate
        v1608 = header(
            v1497,
            "\224\184\154\224\184\173\224\184\170\224\184\136\224\184\163\224\184\176\224\185\128\224\184\130\224\185\137\224\185\130\224\184\154\224\184\163\224\184\178\224\184\147"
        )
        v1609(v1608, "SpawnJaradee")
        v1609 = gate(row(v1497, 28), "SpawnJaradee")
        v1608 = v1609
        v1609 = btn
        v1609(
            v1608,
            "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\129\224\184\136\224\184\163\224\184\176\224\185\128\224\184\130\224\185\137\224\185\130\224\184\154\224\184\163\224\184\178\224\184\147",
            230,
            "danger",
            function() -- line: 1314
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] v141 (copy)
                --  [5] v142 (ref)
                --  [6] v128 (copy)

                v141.Text = "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\129\224\184\136\224\184\163\224\184\176\224\185\128\224\184\130\224\185\137\224\185\130\224\184\154\224\184\163\224\184\178\224\184\147\224\184\173\224\184\173\224\184\129\224\184\161\224\184\178\224\184\151\224\184\177\224\184\153\224\184\151\224\184\181? (\224\184\155\224\184\163\224\184\176\224\184\129\224\184\178\224\184\168\224\185\128\224\184\149\224\184\183\224\184\173\224\184\153\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140)"

                function v142() -- line: 1315
                    -- upvalues:
                    --  [1] rawCall (ref)
                    --  [2] v58 (ref)
                    --  [3] Color (ref)

                    local v1653 = rawCall("SpawnJaradee", nil)

                    if v1653.ok then
                        v58.Text = tostring(
                            v1653.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1655 = Color.JadeBright
                        local v1656 = v58

                        if not v1655 then
                            v1655 = Color.DangerSoft
                        end

                        v1656.TextColor3 = v1655

                        return
                    end

                    v58.Text = tostring(
                        v1653.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                v128.Visible = true
            end
        )
        v1609 = gate
        v1608 = { TextColor3 = nil, TextSize = 12, Size = nil }
        updateTypeBtn = Color.IvoryMute
        v1608.TextColor3 = updateTypeBtn
        updateTypeBtn = UDim2.new(1, -6, 0, 20)
        v1608.Size = updateTypeBtn
        updateTypeBtn = lbl(
            v1497,
            "\224\185\128\224\184\129\224\184\180\224\184\148\224\185\131\224\184\153\224\184\154\224\184\182\224\184\135\224\184\154\224\185\137\224\184\178\224\184\153\224\184\163\224\184\180\224\184\161\224\184\154\224\184\182\224\184\135 \194\183 \224\184\130\224\185\137\224\184\178\224\184\161\224\185\128\224\184\167\224\184\165\224\184\178\224\184\163\224\184\173 3 \224\184\138\224\184\161. \194\183 \224\184\161\224\184\181\224\185\132\224\184\148\224\185\137\224\184\151\224\184\181\224\184\165\224\184\176\224\184\149\224\184\177\224\184\167 \194\183 HP 7,000 \194\183 \224\184\151\224\184\179\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\128\224\184\129\224\184\180\224\184\153 700 \224\185\132\224\184\148\224\185\137 15,000",
            0,
            20,
            v1608
        )
        v1609(updateTypeBtn, "SpawnJaradee")
        v1609 = gate(row(v1497, 28), "Weather")
        v1608 = v1609
        v1609 = btn
        v1609(
            v1608,
            "\240\159\142\178 \224\185\131\224\184\171\224\185\137\224\184\163\224\184\176\224\184\154\224\184\154\224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\173\224\184\135",
            150,
            "normal",
            function() -- line: 1321
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] v1340 (ref)
                --  [5] updateWeather (copy)

                local v1664 = rawCall("Weather", { locked = false })

                if v1664.ok then
                    v58.Text = tostring(
                        v1664.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1666 = Color.JadeBright
                    local v1667 = v58

                    if not v1666 then
                        v1666 = Color.DangerSoft
                    end

                    v1667.TextColor3 = v1666
                else
                    v58.Text = tostring(
                        v1664.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1664.ok then
                    v1340 = v1664.data
                    updateWeather()
                end
            end
        )
        v1609 = btn
        v1609(
            v1608,
            "\240\159\148\146 \224\184\132\224\185\137\224\184\178\224\184\135\224\184\173\224\184\178\224\184\129\224\184\178\224\184\168\224\184\153\224\184\181\224\185\137",
            150,
            "normal",
            function() -- line: 1325
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] v1340 (ref)
                --  [5] updateWeather (copy)

                local v1670 = rawCall("Weather", { locked = true })

                if v1670.ok then
                    v58.Text = tostring(
                        v1670.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1672 = Color.JadeBright
                    local v1673 = v58

                    if not v1672 then
                        v1672 = Color.DangerSoft
                    end

                    v1673.TextColor3 = v1672
                else
                    v58.Text = tostring(
                        v1670.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1670.ok then
                    v1340 = v1670.data
                    updateWeather()
                end
            end
        )
        v1609 = gate
        v1608 = { TextColor3 = nil, TextSize = 12, TextYAlignment = nil, Size = nil }
        updateTypeBtn = Color.IvoryMute
        v1608.TextColor3 = updateTypeBtn
        v1608.TextYAlignment = Enum.TextYAlignment.Top
        updateTypeBtn = UDim2.new(1, -6, 0, 36)
        v1608.Size = updateTypeBtn
        updateTypeBtn = lbl(
            v1497,
            "\224\184\157\224\184\153\224\184\155\224\184\163\224\184\173\224\184\162/\224\184\155\224\184\178\224\184\153\224\184\129\224\184\165\224\184\178\224\184\135/\224\184\171\224\184\153\224\184\177\224\184\129 \224\184\132\224\184\183\224\184\173 \226\128\156\224\184\157\224\184\153\224\184\149\224\184\129\226\128\157 \224\184\151\224\184\181\224\185\136\224\184\132\224\184\167\224\184\178\224\184\161\224\185\129\224\184\163\224\184\135\224\184\149\224\185\136\224\184\178\224\184\135\224\184\129\224\184\177\224\184\153 \194\183 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129 \226\128\156\224\184\173\224\184\162\224\184\185\224\185\136\224\184\153\224\184\178\224\184\153\226\128\157 \224\184\129\224\185\136\224\184\173\224\184\153\224\184\129\224\184\148\224\184\155\224\184\184\224\185\136\224\184\161\224\184\170\224\184\160\224\184\178\224\184\158\224\184\173\224\184\178\224\184\129\224\184\178\224\184\168 \194\183 \224\185\131\224\184\138\224\185\137\224\185\132\224\184\148\224\185\137\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\224\184\153\224\184\181\224\185\137 (\224\185\132\224\184\161\224\185\136\224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\184\150\224\184\178\224\184\167\224\184\163)",
            0,
            36,
            v1608
        )
        v1609(updateTypeBtn, "Weather")
        v1609 = updateWeather
        v1609()
        v1609 = gate
        v1608 = header(
            v1497,
            "\224\185\128\224\184\170\224\184\183\224\184\173\224\184\155\224\185\136\224\184\178"
        )
        v1609(v1608, "SpawnTiger")
        v1609 = gate(row(v1497, 28), "SpawnTiger")
        v1608 = v1609
        v1609 = btn
        v1609(
            v1608,
            "Spawn Tiger",
            230,
            "danger",
            function() -- line: 1336
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)

                local v1682 = rawCall("SpawnTiger", nil)

                if v1682.ok then
                    v58.Text = tostring(
                        v1682.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1684 = Color.JadeBright
                    local v1685 = v58

                    if not v1684 then
                        v1684 = Color.DangerSoft
                    end

                    v1685.TextColor3 = v1684

                    return
                end

                v58.Text = tostring(
                    v1682.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        v1609 = gate
        v1608 = header(
            v1497,
            "\224\184\148\224\184\178\224\184\154\224\185\128\224\184\170\224\184\183\224\184\173\224\184\162\224\184\168"
        )
        v1609(v1608, "TigerSword")
        v1609 = gate(row(v1497, 28), "TigerSword")
        v1608 = v1609
        v1609 = btn
        v1609(
            v1608,
            "\240\159\151\161\239\184\143 \224\185\128\224\184\170\224\184\129\224\184\148\224\184\178\224\184\154\224\185\128\224\184\170\224\184\183\224\184\173\224\184\162\224\184\168",
            230,
            "primary",
            function() -- line: 1341
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)

                local v1691 = rawCall("TigerSword", nil)

                if v1691.ok then
                    v58.Text = tostring(
                        v1691.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1693 = Color.JadeBright
                    local v1694 = v58

                    if not v1693 then
                        v1693 = Color.DangerSoft
                    end

                    v1694.TextColor3 = v1693

                    return
                end

                v58.Text = tostring(
                    v1691.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        v1609 = gate
        v1608 = header(
            v1497,
            "\224\185\129\224\184\155\224\184\165\224\184\135\224\184\163\224\185\136\224\184\178\224\184\135\224\185\128\224\184\155\224\185\135\224\184\153\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140 (\224\184\139\224\185\136\224\184\173\224\184\153\224\184\138\224\184\183\224\185\136\224\184\173)"
        )
        v1609(v1608, "Morph")
        v1609 = gate(row(v1497, 28), "Morph")
        v1608 = v1609
        v1609 = btn
        v1609(
            v1608,
            "\240\159\144\138 \224\184\136\224\184\163\224\184\176\224\185\128\224\184\130\224\185\137",
            110,
            "normal",
            function() -- line: 1346
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)

                local v1700 = rawCall("Morph", { animal = "Croc" })

                if v1700.ok then
                    v58.Text = tostring(
                        v1700.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1702 = Color.JadeBright
                    local v1703 = v58

                    if not v1702 then
                        v1702 = Color.DangerSoft
                    end

                    v1703.TextColor3 = v1702

                    return
                end

                v58.Text = tostring(
                    v1700.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        v1609 = btn
        v1609(
            v1608,
            "\240\159\144\133 \224\185\128\224\184\170\224\184\183\224\184\173",
            110,
            "normal",
            function() -- line: 1347
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)

                local v1706 = rawCall("Morph", { animal = "Tiger" })

                if v1706.ok then
                    v58.Text = tostring(
                        v1706.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1708 = Color.JadeBright
                    local v1709 = v58

                    if not v1708 then
                        v1708 = Color.DangerSoft
                    end

                    v1709.TextColor3 = v1708

                    return
                end

                v58.Text = tostring(
                    v1706.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        v1609 = btn
        v1609(
            v1608,
            "\240\159\144\151 \224\184\171\224\184\161\224\184\185\224\184\155\224\185\136\224\184\178",
            110,
            "normal",
            function() -- line: 1348
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)

                local v1712 = rawCall("Morph", { animal = "Boar" })

                if v1712.ok then
                    v58.Text = tostring(
                        v1712.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1714 = Color.JadeBright
                    local v1715 = v58

                    if not v1714 then
                        v1714 = Color.DangerSoft
                    end

                    v1715.TextColor3 = v1714

                    return
                end

                v58.Text = tostring(
                    v1712.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        v1609 = btn
        v1609(
            v1608,
            "\240\159\166\140 \224\184\129\224\184\167\224\184\178\224\184\135",
            110,
            "normal",
            function() -- line: 1349
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)

                local v1718 = rawCall("Morph", { animal = "Deer" })

                if v1718.ok then
                    v58.Text = tostring(
                        v1718.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1720 = Color.JadeBright
                    local v1721 = v58

                    if not v1720 then
                        v1720 = Color.DangerSoft
                    end

                    v1721.TextColor3 = v1720

                    return
                end

                v58.Text = tostring(
                    v1718.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        v1609 = btn
        v1609(
            v1608,
            "\240\159\167\141 \224\184\129\224\184\165\224\184\177\224\184\154\224\184\163\224\185\136\224\184\178\224\184\135\224\184\132\224\184\153",
            130,
            "primary",
            function() -- line: 1350
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)

                local v1724 = rawCall("Morph", {})

                if v1724.ok then
                    v58.Text = tostring(
                        v1724.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1726 = Color.JadeBright
                    local v1727 = v58

                    if not v1726 then
                        v1726 = Color.DangerSoft
                    end

                    v1727.TextColor3 = v1726

                    return
                end

                v58.Text = tostring(
                    v1724.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        v1609 = gate
        v1608 = header(
            v1497,
            "\224\184\132\224\184\167\224\184\154\224\184\132\224\184\184\224\184\161\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140 (\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\128\224\184\136\224\185\137\224\184\178\224\184\130\224\184\173\224\184\135)"
        )
        v1609(v1608, "Lock")
        v1609 = Data_4.locked == true
        v1608 = gate(row(v1497, 28), "Lock")
        local v1732 = nil

        function updateTypeBtn() --[[ updateLock ]] -- line: 1356
            -- upvalues:
            --  [1] v1732 (ref)
            --  [2] v1609 (ref)
            --  [3] Color (ref)

            local v1733 = v1732
            v1733.Text = if not v1609 then "\240\159\148\147 \224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\240\159\148\146 \224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
            local v1735 = v1732
            v1735.BackgroundColor3 = v1609 and Color.Oxblood or Color.Wood
        end

        v1732 = btn(
            v1608,
            "",
            240,
            "normal",
            function() -- line: 1357
                -- upvalues:
                --  [1] v1609 (ref)
                --  [2] rawCall (copy)
                --  [3] v58 (copy)
                --  [4] Color (ref)
                --  [5] v1732 (ref)

                local v1739 = rawCall("Lock", { on = not v1609 })

                if v1739.ok then
                    v58.Text = tostring(
                        v1739.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1741 = Color.JadeBright
                    local v1742 = v58

                    if not v1741 then
                        v1741 = Color.DangerSoft
                    end

                    v1742.TextColor3 = v1741
                else
                    v58.Text = tostring(
                        v1739.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                if v1739.ok then
                    v1609 = v1739.data.locked
                    local v1744 = v1732
                    v1744.Text = if not v1609 then "\240\159\148\147 \224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\240\159\148\146 \224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
                    local v1746 = v1732
                    v1746.BackgroundColor3 = v1609 and Color.Oxblood or Color.Wood
                end
            end
        )
        updateTypeBtn()
        local v1749 = gate(
            field(
                v1497,
                0,
                "\224\185\128\224\184\171\224\184\149\224\184\184\224\184\156\224\184\165\224\184\155\224\184\180\224\184\148\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140 (\224\185\132\224\184\161\224\185\136\224\184\154\224\184\177\224\184\135\224\184\132\224\184\177\224\184\154)"
            ),
            "Shutdown"
        )
        v1608 = gate(row(v1497, 28), "Shutdown")
        btn(
            v1608,
            "\226\143\187 \224\184\155\224\184\180\224\184\148\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\224\184\153\224\184\181\224\185\137",
            170,
            "danger",
            function() -- line: 1364
                -- upvalues:
                --  [1] v1749 (copy)
                --  [2] rawCall (copy)
                --  [3] v58 (copy)
                --  [4] Color (ref)
                --  [5] v141 (copy)
                --  [6] v142 (ref)
                --  [7] v128 (copy)

                v141.Text = "\224\184\155\224\184\180\224\184\148\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\224\184\153\224\184\181\224\185\137\224\185\129\224\184\165\224\184\176\224\185\128\224\184\149\224\184\176\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\184\173\224\184\173\224\184\129\224\185\131\224\184\153 5 \224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181?"

                function v142() -- line: 1365
                    -- upvalues:
                    --  [1] v1749 (ref)
                    --  [2] rawCall (ref)
                    --  [3] v58 (ref)
                    --  [4] Color (ref)

                    local v1754 = rawCall("Shutdown", { reason = v1749.Text })

                    if v1754.ok then
                        v58.Text = tostring(
                            v1754.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1756 = Color.JadeBright
                        local v1757 = v58

                        if not v1756 then
                            v1756 = Color.DangerSoft
                        end

                        v1757.TextColor3 = v1756

                        return
                    end

                    v58.Text = tostring(
                        v1754.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                v128.Visible = true
            end
        )
        gate(
            header(
                v1497,
                "Roblox Ban API \194\183 \224\185\129\224\184\154\224\184\153 / \224\184\155\224\184\165\224\184\148\224\185\129\224\184\154\224\184\153 (\224\184\163\224\184\167\224\184\161\224\184\163\224\184\171\224\184\177\224\184\170\224\184\170\224\184\179\224\184\163\224\184\173\224\184\135 Alt)"
            ),
            "Ban"
        )
        v1608 = { TextColor3 = nil, TextSize = 12, Size = nil }
        updateTypeBtn = Color.IvoryMute
        v1608.TextColor3 = updateTypeBtn
        updateTypeBtn = UDim2.new
        local v1766 = 0
        updateTypeBtn = updateTypeBtn(1, -6, v1766, 20)
        v1608.Size = updateTypeBtn
        gate(
            lbl(
                v1497,
                "\224\185\131\224\184\138\224\185\137 Players:BanAsync / UnbanAsync \194\183 \224\185\131\224\184\170\224\185\136\224\184\138\224\184\183\224\185\136\224\184\173\224\184\171\224\184\163\224\184\183\224\184\173 UserId (\224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140\224\184\129\224\185\135\224\185\132\224\184\148\224\185\137) \194\183 \224\184\161\224\184\181\224\184\156\224\184\165\224\184\151\224\184\184\224\184\129\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140",
                0,
                20,
                v1608
            ),
            "Ban"
        )
        local v1771 = gate(
            field(
                v1497,
                0,
                "\224\184\138\224\184\183\224\185\136\224\184\173\224\184\156\224\184\185\224\185\137\224\185\131\224\184\138\224\185\137 \224\184\171\224\184\163\224\184\183\224\184\173 UserId"
            ),
            "Ban"
        )
        local v1775 = gate(
            field(
                v1497,
                0,
                "\224\185\128\224\184\171\224\184\149\224\184\184\224\184\156\224\184\165 (\224\185\132\224\184\161\224\185\136\224\184\154\224\184\177\224\184\135\224\184\132\224\184\177\224\184\154)"
            ),
            "Ban"
        )
        v1608 = gate(row(v1497, 28), "Ban")
        newBanDurBtn(v1608, 108)
        btn(
            v1608,
            "\226\155\148 \224\185\129\224\184\154\224\184\153",
            80,
            "danger",
            function() -- line: 1375
                -- upvalues:
                --  [1] v1771 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] AdminConfig_m (ref)
                --  [5] v293 (ref)
                --  [6] v1775 (copy)
                --  [7] rawCall (copy)
                --  [8] v141 (copy)
                --  [9] v142 (ref)
                --  [10] v128 (copy)

                if v1771.Text == "" then
                    v58.Text = tostring(
                        "\224\185\131\224\184\170\224\185\136\224\184\138\224\184\183\224\185\136\224\184\173\224\184\171\224\184\163\224\184\183\224\184\173 UserId \224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                v141.Text = ("\224\185\129\224\184\154\224\184\153 %s \224\184\153\224\184\178\224\184\153 %s?"):format(
                    v1771.Text,
                    AdminConfig_m.BanDurations[v293].label
                )

                function v142() -- line: 1377
                    -- upvalues:
                    --  [1] v1771 (ref)
                    --  [2] v293 (ref)
                    --  [3] v1775 (ref)
                    --  [4] rawCall (ref)
                    --  [5] v58 (ref)
                    --  [6] Color (ref)

                    local v1786 = rawCall(
                        "Ban",
                        { target = v1771.Text, durationIndex = v293, reason = v1775.Text }
                    )

                    if v1786.ok then
                        v58.Text = tostring(
                            v1786.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                        )
                        local v1788 = Color.JadeBright
                        local v1789 = v58

                        if not v1788 then
                            v1788 = Color.DangerSoft
                        end

                        v1789.TextColor3 = v1788

                        return
                    end

                    v58.Text = tostring(
                        v1786.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    v58.TextColor3 = Color.DangerSoft
                end

                v128.Visible = true
            end
        )
        btn(
            v1608,
            "\226\156\133 \224\184\155\224\184\165\224\184\148\224\185\129\224\184\154\224\184\153",
            90,
            "primary",
            function() -- line: 1381
                -- upvalues:
                --  [1] v1771 (copy)
                --  [2] v58 (copy)
                --  [3] Color (ref)
                --  [4] rawCall (copy)

                if v1771.Text == "" then
                    v58.Text = tostring(
                        "\224\185\131\224\184\170\224\185\136\224\184\138\224\184\183\224\185\136\224\184\173\224\184\171\224\184\163\224\184\183\224\184\173 UserId \224\184\129\224\185\136\224\184\173\224\184\153"
                    )
                    v58.TextColor3 = Color.DangerSoft

                    return
                end

                local v1795 = rawCall("Unban", { target = v1771.Text })

                if v1795.ok then
                    v58.Text = tostring(
                        v1795.msg or "\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                    )
                    local v1797 = Color.JadeBright
                    local v1798 = v58

                    if not v1797 then
                        v1797 = Color.DangerSoft
                    end

                    v1798.TextColor3 = v1797

                    return
                end

                v58.Text = tostring(
                    v1795.err or "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136"
                )
                v58.TextColor3 = Color.DangerSoft
            end
        )
        updateBanBtns()
        v1608 = scrollPage("logs")
        updateTypeBtn = row(v1608, 28)
        local v1811 = mk(
            "Frame",
            {
                Size = UDim2.new(1, -6, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1
            },
            v1608
        )
        v1608 = mk
        v1608(
            "UIListLayout",
            { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder },
            v1811
        )

        local function refreshLogs() -- line: 1392
            -- upvalues:
            --  [1] rawCall (copy)
            --  [2] v1811 (copy)
            --  [3] mk (ref)
            --  [4] v7 (ref)
            --  [5] Color (ref)

            local v1815 = rawCall("Logs", nil)

            if not v1815.ok then
                return
            end

            for _, val_41 in ipairs(v1811:GetChildren()) do
                if val_41:IsA("GuiObject") then
                    val_41:Destroy()
                end
            end

            for key_43, val_42 in ipairs(v1815.data) do
                local t_308 = {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    FontFace = v7.Body,
                    Text = nil,
                    TextColor3 = nil,
                    TextSize = 13,
                    TextWrapped = true,
                    TextXAlignment = nil,
                    LayoutOrder = nil
                }
                local v1817 = mk
                t_308.Text = ("[%s] %s: %s"):format(
                    os.date("%H:%M:%S", val_42.t),
                    val_42.who,
                    val_42.text
                )
                local v1818 = key_43 % 2 == 1 and Color.Ivory or Color.IvoryDim
                t_308.TextColor3 = v1818
                t_308.TextXAlignment, t_308.LayoutOrder = Enum.TextXAlignment.Left, key_43
                v1817("TextLabel", t_308, v1811)
            end

            if #v1815.data == 0 then
                mk(
                    "TextLabel",
                    {
                        Size = UDim2.new(1, 0, 0, 24),
                        BackgroundTransparency = 1,
                        FontFace = v7.Body,
                        Text = "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\185\131\224\184\153\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\224\184\153\224\184\181\224\185\137",
                        TextColor3 = Color.IvoryMute,
                        TextSize = 13
                    },
                    v1811
                )
            end
        end

        btn(
            updateTypeBtn,
            "\240\159\148\132 \224\184\163\224\184\181\224\185\128\224\184\159\224\184\163\224\184\138",
            100,
            "normal",
            refreshLogs
        )
        v1608 = lbl
        local t_309 = { TextColor3 = nil, TextSize = 12 }
        local IvoryMute_6 = Color.IvoryMute
        t_309.TextColor3 = IvoryMute_6
        v1608(
            updateTypeBtn,
            "\224\184\165\224\185\136\224\184\178\224\184\170\224\184\184\224\184\148\224\184\173\224\184\162\224\184\185\224\185\136\224\184\154\224\184\153 (\224\185\128\224\184\129\224\185\135\224\184\154 100 \224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163\224\184\154\224\184\153\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\224\184\153\224\184\181\224\185\137)",
            220,
            28,
            t_309
        )
        v1608 = require(AdminMenu:WaitForChild("SecurityPage"))
        updateTypeBtn = {
            mk = nil,
            btn = nil,
            lbl = nil,
            field = nil,
            row = nil,
            grid = nil,
            header = nil,
            scrollPage = nil,
            confirm = nil,
            call = nil,
            gui = nil,
            TC = nil,
            FONT = nil
        }
        updateTypeBtn.mk, updateTypeBtn.btn, updateTypeBtn.lbl, updateTypeBtn.field, updateTypeBtn.row, updateTypeBtn.grid, updateTypeBtn.header, updateTypeBtn.scrollPage = mk, btn, lbl, field, row, grid, header, scrollPage
        updateTypeBtn.confirm = confirm
        updateTypeBtn.call = call
        updateTypeBtn.gui = v46
        updateTypeBtn.TC = Color
        updateTypeBtn.FONT = v7
        v1608 = v1608(updateTypeBtn)
        t_44.refreshAntiCheat = v1608
        v1608 = require(AdminMenu:WaitForChild("TitleSysPage"))
        updateTypeBtn = {
            mk = nil,
            btn = nil,
            lbl = nil,
            field = nil,
            row = nil,
            grid = nil,
            header = nil,
            scrollPage = nil,
            confirm = nil,
            call = nil,
            gui = nil,
            TC = nil,
            FONT = nil,
            setStatus = nil,
            openPicker = nil,
            selectedName = nil
        }
        updateTypeBtn.mk, updateTypeBtn.btn, updateTypeBtn.lbl, updateTypeBtn.field, updateTypeBtn.row, updateTypeBtn.grid, updateTypeBtn.header, updateTypeBtn.scrollPage = mk, btn, lbl, field, row, grid, header, scrollPage
        updateTypeBtn.confirm = confirm
        updateTypeBtn.call = call
        updateTypeBtn.gui = v46
        updateTypeBtn.TC = Color
        updateTypeBtn.FONT, updateTypeBtn.setStatus, updateTypeBtn.openPicker = v7, setStatus, openPicker

        function updateTypeBtn.selectedName() -- line: 1421
            -- upvalues:
            --  [1] v305 (ref)
            --  [2] t_92 (ref)
            --  [3] v58 (copy)
            --  [4] Color (ref)

            local v1829 = v305

            if v1829 then
                v1829 = t_92[v305]
            end

            if v1829 then
                return v1829.name
            end

            v58.Text = tostring(
                "\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\185\131\224\184\153\224\185\129\224\184\151\224\185\135\224\184\154\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153"
            )
            v58.TextColor3 = Color.DangerSoft

            return nil
        end

        v1608(updateTypeBtn)
        v1608 = require(AdminMenu:WaitForChild("DataMonitorPage"))
        updateTypeBtn = {
            mk = nil,
            btn = nil,
            lbl = nil,
            field = nil,
            row = nil,
            header = nil,
            scrollPage = nil,
            call = nil,
            TC = nil,
            FONT = nil
        }
        updateTypeBtn.mk, updateTypeBtn.btn, updateTypeBtn.lbl, updateTypeBtn.field, updateTypeBtn.row, updateTypeBtn.header, updateTypeBtn.scrollPage, updateTypeBtn.call = mk, btn, lbl, field, row, header, scrollPage, call
        updateTypeBtn.TC = Color
        updateTypeBtn.FONT = v7
        v1608 = v1608(updateTypeBtn)
        t_44.refreshDataMon = v1608

        local _ = function() --[[ updateInfo ]] -- line: 1435
            -- upvalues:
            --  [1] v1500 (copy)
            --  [2] Data_4 (ref)

            local v1832 = v1500
            local v1833 = if Data_4.studio then "(Studio)" else "#" .. string.sub(
                Data_4.jobId or "",
                1,
                8
            )
            local v1834 = Data_4.players or 0
            local v1835 = Data_4.maxPlayers or 0
            local v1836 = Data_4.clock or 0
            local v1837 = Data_4.speed or 0
            local v1838 = if not Data_4.locked then "" else " \194\183 \240\159\148\146 \224\184\165\224\185\135\224\184\173\224\184\129\224\184\173\224\184\162\224\184\185\224\185\136"
            v1832.Text = ("\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140 %s \194\183 \224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153 %d/%d \194\183 \224\185\128\224\184\167\224\184\165\224\184\178\224\185\131\224\184\153\224\185\128\224\184\129\224\184\161 %.1f \224\184\153. \194\183 \224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\128\224\184\167\224\184\165\224\184\178 %g%s"):format(
                v1833,
                v1834,
                v1835,
                v1836,
                v1837,
                v1838
            )
        end

        function v306(arg88) --[[ selectTab ]] -- line: 1441
            -- upvalues:
            --  [1] v107 (ref)
            --  [2] t_42 (copy)
            --  [3] t_43 (copy)
            --  [4] Color (ref)
            --  [5] v307 (ref)
            --  [6] refreshLogs (copy)
            --  [7] t_44 (copy)
            --  [8] fillFood (copy)
            --  [9] v1203 (copy)
            --  [10] Data_3 (ref)
            --  [11] v1204 (copy)
            --  [12] v1208 (copy)
            --  [13] v1212 (ref)
            --  [14] v1215 (ref)
            --  [15] v1500 (copy)
            --  [16] Data_4 (ref)
            --  [17] updateWeather (copy)

            v107 = arg88
            local v1839

            for key_44, val_43 in pairs(t_42) do
                v1839 = key_44 == arg88
                val_43.Visible = v1839
            end

            for key_45, val_44 in pairs(t_43) do
                v1839 = if key_45 ~= arg88 then Color.Wood else Color.Oxblood or Color.Wood
                val_44.BackgroundColor3 = v1839
                v1839 = if key_45 ~= arg88 then Color.Ivory else Color.GoldBright or Color.Ivory
                val_44.TextColor3 = v1839
            end

            if arg88 == "players" then
                v307()

                return
            end

            if arg88 == "logs" then
                refreshLogs()

                return
            end

            if arg88 == "anticheat" then
                t_44.refreshAntiCheat()

                return
            end

            if arg88 == "datamon" then
                t_44.refreshDataMon()

                return
            end

            if arg88 == "food" then
                fillFood()

                return
            end

            if arg88 == "hunger" then
                v1203.Text = tostring(Data_3.hungerMinutes)
                v1204.Text = tostring(Data_3.thirstMinutes)
                v1208.Text = tostring(Data_3.starveDamage)
                v1212 = if Data_3.paused ~= true then false else true
                local v1843 = v1215
                v1843.Text = if not v1212 then "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
                local v1845 = v1215
                v1845.BackgroundColor3 = v1212 and Color.Oxblood or Color.Wood

                return
            end

            if arg88 == "server" then
                local v1846 = v1500
                local v1847 = if Data_4.studio then "(Studio)" else "#" .. string.sub(
                    Data_4.jobId or "",
                    1,
                    8
                )
                local v1848 = Data_4.players or 0
                local v1849 = Data_4.maxPlayers or 0
                local v1850 = Data_4.clock or 0
                local v1851 = Data_4.speed or 0
                local v1852 = if not Data_4.locked then "" else " \194\183 \240\159\148\146 \224\184\165\224\185\135\224\184\173\224\184\129\224\184\173\224\184\162\224\184\185\224\185\136"
                v1846.Text = ("\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140 %s \194\183 \224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153 %d/%d \194\183 \224\185\128\224\184\167\224\184\165\224\184\178\224\185\131\224\184\153\224\185\128\224\184\129\224\184\161 %.1f \224\184\153. \194\183 \224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\128\224\184\167\224\184\165\224\184\178 %g%s"):format(
                    v1847,
                    v1848,
                    v1849,
                    v1850,
                    v1851,
                    v1852
                )
                updateWeather()
            end
        end

        local v1853 = ipairs
        local v1854 = t_44

        for _, val_45 in v1853(v1854) do
            v1766 = 104
            local v1858 = btn(
                v101,
                val_45.label,
                v1766,
                "normal",
                function() -- line: 1457
                    -- upvalues:
                    --  [1] v306 (ref)
                    --  [2] val_45 (copy)

                    v306(val_45.id)
                end
            )
            local New_29 = UDim2.new
            v1766 = 0
            New_29 = New_29(1, 0, v1766, 32)
            v1858.Size = New_29
            t_43[val_45.id] = v1858
        end

        local function applyPerms() -- line: 1462
            -- upvalues:
            --  [1] t_37 (copy)
            --  [2] Data (ref)
            --  [3] t_44 (copy)
            --  [4] t_43 (copy)
            --  [5] t_243 (copy)
            --  [6] Data_1 (ref)
            --  [7] v293 (ref)
            --  [8] AdminConfig_m (ref)
            --  [9] t_89 (copy)
            --  [10] v56 (copy)

            local v1861

            for _, val_46 in ipairs(t_37) do
                local Inst = val_46.inst
                v1861 = Data[val_46.perm] == true
                Inst.Visible = v1861
            end

            local v1862

            for _, val_47 in ipairs(t_44) do
                v1862 = t_43[val_47.id]
                v1861 = Data[val_47.perm] == true
                v1862.Visible = v1861
            end

            for _, val_48 in pairs(t_243) do
                v1862 = val_48.level < Data_1 and true
                local v1863 = if not v1862 then 0.6 else 0
                val_48.btn.BackgroundTransparency = v1863
                v1863 = if not v1862 then 0.4 else 0
                val_48.btn.TextTransparency = v1863
            end

            if v293 and AdminConfig_m.BanDurations[v293].sec == -1 and not Data.BanPermanent then
                v293 = 3
            end

            for _, val_49 in ipairs(t_89) do
                val_49.Text = "\226\143\177 " .. AdminConfig_m.BanDurations[v293].label
            end

            v56.Text = "\224\185\143 \224\184\168\224\184\185\224\184\153\224\184\162\224\185\140\224\184\132\224\184\167\224\184\154\224\184\132\224\184\184\224\184\161\224\184\156\224\184\185\224\185\137\224\184\148\224\184\185\224\185\129\224\184\165  \194\183  " .. (AdminConfig_m.LevelNames[Data_1] or "")
        end

        local v1867 = btn(
            v48,
            "\195\151",
            30,
            "normal",
            function() -- line: 1475
                -- upvalues:
                --  [1] v46 (copy)

                v46.Enabled = false
            end
        )
        local New_30 = UDim2.new(1, -40, 0, 6)
        v1867.Position = New_30
        New_30 = UDim2.fromOffset(30, 26)
        v1867.Size = New_30
        v1867.TextSize = 18
        local v1871 = false
        local v1872 = nil
        local t_313 = {}

        local _ = function(arg89) --[[ espClear ]] -- line: 1482
            -- upvalues:
            --  [1] t_313 (copy)

            local v1873 = t_313[arg89]

            if v1873 then
                if v1873.hl then
                    v1873.hl:Destroy()
                end

                if v1873.bb then
                    v1873.bb:Destroy()
                end

                t_313[arg89] = nil
            end
        end

        local function bar(arg90, arg91, arg92) -- line: 1490
            -- upvalues:
            --  [1] mk (ref)
            --  [2] v7 (ref)

            local v1875 = mk(
                "Frame",
                {
                    Position = UDim2.new(0, 4, 0, arg91),
                    Size = UDim2.new(1, -8, 0, 12),
                    BackgroundColor3 = Color3.fromRGB(20, 12, 10),
                    BackgroundTransparency = 0.2,
                    BorderSizePixel = 0
                },
                arg90
            )
            mk("UICorner", { CornerRadius = UDim.new(0, 4) }, v1875)
            local v1879 = mk(
                "Frame",
                { Size = UDim2.fromScale(1, 1), BackgroundColor3 = arg92, BorderSizePixel = 0 },
                v1875
            )
            mk("UICorner", { CornerRadius = UDim.new(0, 4) }, v1879)

            return v1879, (mk(
                "TextLabel",
                {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = 1,
                    FontFace = v7.BodyBold,
                    TextSize = 10,
                    TextColor3 = Color3.new(1, 1, 1),
                    TextStrokeTransparency = 0.4,
                    Text = ""
                },
                v1875
            ))
        end

        local function espBuild(arg93, arg94) -- line: 1500
            -- upvalues:
            --  [1] t_313 (copy)
            --  [2] v1872 (ref)
            --  [3] mk (ref)
            --  [4] v7 (ref)
            --  [5] bar (copy)

            local v1883 = t_313[arg93]

            if v1883 then
                if v1883.hl then
                    v1883.hl:Destroy()
                end

                if v1883.bb then
                    v1883.bb:Destroy()
                end

                t_313[arg93] = nil
            end

            local v1884 = arg94:FindFirstChild("Head") or arg94:FindFirstChild("HumanoidRootPart")

            if not v1884 then
                return
            end

            local Highlight = Instance.new("Highlight")
            Highlight.Adornee = arg94
            Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            Highlight.FillColor = Color3.fromRGB(255, 80, 80)
            Highlight.FillTransparency = 0.75
            Highlight.OutlineColor = Color3.fromRGB(255, 226, 150)
            Highlight.Parent = v1872
            local AdminEsp_BillboardGui = Instance.new("BillboardGui")
            AdminEsp_BillboardGui.Name = "AdminEsp"
            AdminEsp_BillboardGui.Adornee = v1884
            AdminEsp_BillboardGui.AlwaysOnTop = true
            AdminEsp_BillboardGui.Size = UDim2.fromOffset(150, 52)
            AdminEsp_BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 3.4, 0)
            AdminEsp_BillboardGui.LightInfluence = 0
            AdminEsp_BillboardGui.MaxDistance = 100000
            AdminEsp_BillboardGui.Parent = v1872
            v1884 = mk(
                "TextLabel",
                {
                    Size = UDim2.new(1, 0, 0, 18),
                    BackgroundTransparency = 1,
                    FontFace = v7.BodyBold,
                    TextSize = 13,
                    TextColor3 = Color3.fromRGB(255, 226, 150),
                    TextStrokeTransparency = 0.3,
                    Text = arg93.Name
                },
                AdminEsp_BillboardGui
            )
            local v1887, v1888 = bar(AdminEsp_BillboardGui, 20, Color3.fromRGB(220, 60, 60))
            local v1890, v1891 = bar(AdminEsp_BillboardGui, 36, Color3.fromRGB(80, 130, 255))
            t_313[arg93] = {
                char = arg94,
                hl = Highlight,
                bb = AdminEsp_BillboardGui,
                name = v1884,
                hpFill = v1887,
                hpTxt = v1888,
                mpFill = v1890,
                mpTxt = v1891
            }
        end

        local function espUpdate() -- line: 1526
            -- upvalues:
            --  [1] LocalPlayer (ref)
            --  [2] Players (ref)
            --  [3] t_313 (copy)
            --  [4] espBuild (copy)

            local v1892 = LocalPlayer.Character

            if v1892 then
                v1892 = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            end

            local v1895

            for _, val_50 in ipairs(Players:GetPlayers()) do
                if val_50 ~= LocalPlayer then
                    local Character = val_50.Character
                    local v1894 = Character

                    if v1894 then
                        v1894 = Character:FindFirstChildOfClass("Humanoid")
                    end

                    if not Character or not v1894 or not Character.Parent then
                        v1895 = t_313[val_50]

                        if v1895 then
                            if v1895.hl then
                                v1895.hl:Destroy()
                            end

                            if v1895.bb then
                                v1895.bb:Destroy()
                            end

                            t_313[val_50] = nil
                        end
                    else
                        v1895 = t_313[val_50]

                        if not v1895 or v1895.char ~= Character or not v1895.bb.Parent then
                            espBuild(val_50, Character)
                            v1895 = t_313[val_50]
                        end

                        if v1895 then
                            local Health = v1894.Health
                            local maximum = math.max(1, v1894.MaxHealth)
                            v1895.hpFill.Size = UDim2.fromScale(
                                math.clamp(Health / maximum, 0, 1),
                                1
                            )
                            v1895.hpTxt.Text = ("\226\157\164 %d/%d"):format(
                                math.floor(Health + 0.5),
                                (math.floor(maximum + 0.5))
                            )
                            local num_4 = tonumber(val_50:GetAttribute("Energy"))
                            v1895.mpFill.Size = UDim2.fromScale(
                                math.clamp((num_4 or 0) / 100, 0, 1),
                                1
                            )
                            local MpTxt = v1895.mpTxt
                            local v1896 = num_4 and ("\240\159\148\174 \224\184\161\224\184\178\224\184\153\224\184\178 %d/100"):format(
                                num_4
                            ) or "\240\159\148\174 -"
                            MpTxt.Text = v1896
                            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
                            local v1897 = v1892 and HumanoidRootPart and math.floor(
                                (v1892.Position - HumanoidRootPart.Position).Magnitude
                            ) or nil
                            local FullName = val_50:GetAttribute("FullName")
                            local Name_3 = v1895.name
                            local v1898 = type(FullName) == "string" and FullName ~= "" and FullName .. " \194\183 " or ""
                            local Name_4 = val_50.Name
                            local v1899 = v1897 and "  [" .. v1897 .. "m]" or ""
                            Name_3.Text = v1898 .. "@" .. Name_4 .. v1899
                            local Hl = v1895.hl
                            local v1900 = Health <= 0 and Color3.fromRGB(90, 90, 90) or Color3.fromRGB(
                                255,
                                80,
                                80
                            )
                            Hl.FillColor = v1900
                        end
                    end
                end
            end

            for key_52, _ in pairs(t_313) do
                if not key_52.Parent then
                    v1892 = t_313[key_52]

                    if v1892 then
                        if v1892.hl then
                            v1892.hl:Destroy()
                        end

                        if v1892.bb then
                            v1892.bb:Destroy()
                        end

                        t_313[key_52] = nil
                    end
                end
            end
        end

        local v1901 = nil
        local v1902 = nil

        local function setEsp(arg95) -- line: 1559
            -- upvalues:
            --  [1] Data (ref)
            --  [2] v58 (copy)
            --  [3] Color (ref)
            --  [4] v1871 (ref)
            --  [5] v1902 (ref)
            --  [6] t_313 (copy)
            --  [7] v1872 (ref)
            --  [8] RunService (ref)
            --  [9] espUpdate (copy)
            --  [10] v1901 (ref)

            if arg95 and Data.Esp ~= true then
                v58.Text = tostring(
                    "\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\185\131\224\184\138\224\185\137 ESP"
                )
                v58.TextColor3 = Color.DangerSoft

                return
            end

            v1871 = arg95

            if v1902 then
                v1902:Disconnect()
                v1902 = nil
            end

            for key_53, _ in pairs(t_313) do
                local v1904 = t_313[key_53]

                if v1904 then
                    if v1904.hl then
                        v1904.hl:Destroy()
                    end

                    if v1904.bb then
                        v1904.bb:Destroy()
                    end

                    t_313[key_53] = nil
                end
            end

            if v1872 then
                v1872:Destroy()
                v1872 = nil
            end

            if arg95 then
                local New_31 = Instance.new("Folder")
                v1872 = New_31
                v1872.Name = "AdminEsp"
                v1872.Parent = workspace.CurrentCamera
                local v1907 = 0
                v1902 = RunService.Heartbeat:Connect(function(deltaTime: number) -- line: 1570
                    -- upvalues:
                    --  [1] v1907 (ref)
                    --  [2] espUpdate (ref)

                    v1907 += deltaTime

                    if v1907 < 0.2 then
                        return
                    end

                    v1907 = 0
                    espUpdate()
                end)
                espUpdate()
            end

            local v1908 = v1901
            v1908.Text = if not arg95 then "\240\159\145\129 ESP: \224\184\155\224\184\180\224\184\148" else "\240\159\145\129 ESP: \224\185\128\224\184\155\224\184\180\224\184\148"
            local v1910 = v1901
            v1910.BackgroundColor3 = arg95 and Color.Oxblood or Color.Wood
            v1910 = if not arg95 then "\224\184\155\224\184\180\224\184\148 ESP \224\185\129\224\184\165\224\185\137\224\184\167" else "\224\185\128\224\184\155\224\184\180\224\184\148 ESP \224\185\129\224\184\165\224\185\137\224\184\167 (F6 \224\185\128\224\184\155\224\184\180\224\184\148/\224\184\155\224\184\180\224\184\148)"
            v58.Text = tostring(v1910)
            local v1912 = Color.JadeBright
            local v1913 = v58

            if not v1912 then
                v1912 = Color.DangerSoft
            end

            v1913.TextColor3 = v1912
        end

        v1766 = gate(btn(
            v48,
            "\240\159\145\129 ESP: \224\184\155\224\184\180\224\184\148",
            110,
            "normal",
            function() -- line: 1582
                -- upvalues:
                --  [1] setEsp (copy)
                --  [2] v1871 (ref)

                setEsp(not v1871)
            end
        ), "Esp")
        v1901 = v1766
        v1766 = UDim2.new(1, -156, 0, 6)
        v1901.Position = v1766
        v1766 = UDim2.fromOffset(110, 26)
        v1901.Size = v1766
        v1766 = UserInputService.InputBegan
        v1766:Connect(function(arg97, arg98) -- line: 1584
            -- upvalues:
            --  [1] Data (ref)
            --  [2] setEsp (copy)
            --  [3] v1871 (ref)

            if arg98 then
                return
            end

            if arg97.KeyCode == Enum.KeyCode.F6 and Data.Esp == true then
                setEsp(not v1871)
            end
        end)
        v1766 = BindableEvent.Event
        v1766:Connect(function() -- line: 1588
            -- upvalues:
            --  [1] v38 (ref)
            --  [2] v1871 (ref)
            --  [3] v1902 (ref)
            --  [4] t_313 (copy)
            --  [5] v1872 (ref)
            --  [6] v1901 (ref)
            --  [7] Color (ref)
            --  [8] v58 (copy)

            if v38 < 1 and v1871 then
                v1871 = false

                if v1902 then
                    v1902:Disconnect()
                    v1902 = nil
                end

                for key_54, _ in pairs(t_313) do
                    local v1917 = t_313[key_54]

                    if v1917 then
                        if v1917.hl then
                            v1917.hl:Destroy()
                        end

                        if v1917.bb then
                            v1917.bb:Destroy()
                        end

                        t_313[key_54] = nil
                    end
                end

                if v1872 then
                    v1872:Destroy()
                    v1872 = nil
                end

                v1901.Text = "\240\159\145\129 ESP: \224\184\155\224\184\180\224\184\148"
                v1901.BackgroundColor3 = Color.Wood
                v58.Text = tostring(
                    "\224\184\155\224\184\180\224\184\148 ESP \224\185\129\224\184\165\224\185\137\224\184\167"
                )
                local v1919 = Color.JadeBright
                local v1920 = v58

                if not v1919 then
                    v1919 = Color.DangerSoft
                end

                v1920.TextColor3 = v1919
            end
        end)
        v1766 = if v44.data.hidden ~= true then false else true
        local v1921 = nil

        function v1867() --[[ paintHide ]] -- line: 1595
            -- upvalues:
            --  [1] v1921 (ref)
            --  [2] v1766 (ref)
            --  [3] Color (ref)

            local v1922 = v1921
            v1922.Text = if not v1766 then "\240\159\153\136 \224\184\139\224\185\136\224\184\173\224\184\153\224\184\162\224\184\168: \224\184\155\224\184\180\224\184\148" else "\240\159\153\136 \224\184\139\224\185\136\224\184\173\224\184\153\224\184\162\224\184\168: \224\185\128\224\184\155\224\184\180\224\184\148"
            local v1924 = v1921
            v1924.BackgroundColor3 = v1766 and Color.Oxblood or Color.Wood
        end

        v1921 = gate(btn(
            v48,
            "\240\159\153\136 \224\184\139\224\185\136\224\184\173\224\184\153\224\184\162\224\184\168: \224\184\155\224\184\180\224\184\148",
            120,
            "normal",
            function() -- line: 1599
                -- upvalues:
                --  [1] rawCall (copy)
                --  [2] v1766 (ref)
                --  [3] v1921 (ref)
                --  [4] Color (ref)
                --  [5] v58 (copy)

                local v1925 = rawCall("HideTag", { on = not v1766 })
                local v1928

                if v1925.ok and type(v1925.data) == "table" then
                    local v1926 = v1925.data.hidden == true
                    v1766 = v1926
                    v1926 = v1921
                    v1926.Text = if not v1766 then "\240\159\153\136 \224\184\139\224\185\136\224\184\173\224\184\153\224\184\162\224\184\168: \224\184\155\224\184\180\224\184\148" else "\240\159\153\136 \224\184\139\224\185\136\224\184\173\224\184\153\224\184\162\224\184\168: \224\185\128\224\184\155\224\184\180\224\184\148"
                    v1928 = v1921
                    v1928.BackgroundColor3 = v1766 and Color.Oxblood or Color.Wood
                end

                v1928 = v1925.ok and v1925.msg or v1925.err
                local Ok = v1925.ok
                v58.Text = tostring(v1928)
                local v1930 = v58
                v1930.TextColor3 = Ok and Color.JadeBright or Color.DangerSoft
            end
        ), "HideTag")
        v1921.Position = UDim2.new(1, -282, 0, 6)
        v1921.Size = UDim2.fromOffset(120, 26)
        v1867()

        local function reinit() -- line: 1610
            -- upvalues:
            --  [1] rawCall (copy)
            --  [2] Data (ref)
            --  [3] Data_1 (ref)
            --  [4] Data_2 (ref)
            --  [5] Data_3 (ref)
            --  [6] Data_4 (ref)
            --  [7] v1340 (ref)
            --  [8] v1203 (copy)
            --  [9] v1204 (copy)
            --  [10] v1208 (copy)
            --  [11] v1212 (ref)
            --  [12] v1215 (ref)
            --  [13] Color (ref)
            --  [14] v1732 (ref)
            --  [15] v1609 (ref)
            --  [16] fillFood (copy)
            --  [17] updateWeather (copy)
            --  [18] applyPerms (copy)

            local v1932 = rawCall("Init")

            if v1932.ok then
                Data, Data_1, Data_2, Data_3, Data_4 = v1932.data.perms, v1932.data.level, v1932.data.fx, v1932.data.rates, v1932.data.server
                local v1933 = v1932.data.weather or v1340
                v1340 = v1933
                v1203.Text = tostring(Data_3.hungerMinutes)
                v1204.Text = tostring(Data_3.thirstMinutes)
                v1208.Text = tostring(Data_3.starveDamage)
                v1212 = if Data_3.paused ~= true then false else true
                local v1937 = v1215
                v1937.Text = if not v1212 then "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\226\143\184 \224\184\171\224\184\162\224\184\184\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\180\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
                local v1939 = v1215
                v1939.BackgroundColor3 = v1212 and Color.Oxblood or Color.Wood
                local v1940 = v1732
                v1940.Text = if not v1609 then "\240\159\148\147 \224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\184\155\224\184\180\224\184\148" else "\240\159\148\146 \224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140: \224\185\128\224\184\155\224\184\180\224\184\148"
                local v1941 = v1732
                v1941.BackgroundColor3 = v1609 and Color.Oxblood or Color.Wood
                fillFood()
                updateWeather()
            end

            applyPerms()
        end

        _ = function() --[[ openMenu ]] -- line: 1620
            -- upvalues:
            --  [1] reinit (copy)
            --  [2] v46 (copy)
            --  [3] v107 (ref)
            --  [4] t_43 (copy)
            --  [5] v306 (ref)

            reinit()
            v46.Enabled = true
            local v1942 = v107
            v1942 = if not t_43[v1942] then "players" else if t_43[v1942].Visible then v1942 else "players"
            v306(v1942)
        end

        function v1867() --[[ toggleMenu ]] -- line: 1627
            -- upvalues:
            --  [1] v46 (copy)
            --  [2] reinit (copy)
            --  [3] v107 (ref)
            --  [4] t_43 (copy)
            --  [5] v306 (ref)

            if v46.Enabled then
                v46.Enabled = false

                return
            end

            reinit()
            v46.Enabled = true
            local v1943 = v107
            v1943 = if not t_43[v1943] then "players" else if t_43[v1943].Visible then v1943 else "players"
            v306(v1943)
        end

        local v1944 = mk(
            "ScreenGui",
            { Name = "AdminMenuButton", ResetOnSpawn = false, DisplayOrder = 29 },
            PlayerGui
        )
        New_30 = {
            Position = UDim2.new(1, -112, 0, 60),
            Size = UDim2.fromOffset(100, 28),
            BackgroundColor3 = Color.WoodDeep,
            BorderSizePixel = 0,
            FontFace = v7.Heading,
            Text = "\226\154\153 \224\185\129\224\184\173\224\184\148\224\184\161\224\184\180\224\184\153 (F4)",
            TextColor3 = nil,
            TextSize = 12
        }
        local v1945 = mk
        local v1946
        New_30.TextColor3, v1946 = Color.GoldBright, v1944
        local v1947 = v1945("TextButton", New_30, v1946)
        corner(v1947, 6)
        stroke(v1947, Color.Gold, 1)
        v1947.MouseButton1Click:Connect(v1867)
        UserInputService.InputBegan:Connect(function(
            input: InputObject,
            gameProcessedEvent: boolean
        ) -- line: 1637
            -- upvalues:
            --  [1] v46 (copy)
            --  [2] reinit (copy)
            --  [3] v107 (ref)
            --  [4] t_43 (copy)
            --  [5] v306 (ref)

            if gameProcessedEvent then
                return
            end

            if input.KeyCode == Enum.KeyCode.F4 then
                if v46.Enabled then
                    v46.Enabled = false

                    return
                end

                reinit()
                v46.Enabled = true
                local v1948 = v107
                v1948 = if not t_43[v1948] then "players" else if t_43[v1948].Visible then v1948 else "players"
                v306(v1948)
            end
        end)
        task.spawn(function() -- line: 1643
            -- upvalues:
            --  [1] v46 (copy)
            --  [2] v107 (ref)
            --  [3] v128 (copy)
            --  [4] v307 (ref)

            while true do
                if not v46.Parent then
                    break
                end

                task.wait(2)

                if v46.Enabled and v107 == "players" and not v128.Visible then
                    v307()
                end
            end
        end)
        BindableEvent.Event:Connect(function() -- line: 1651
            -- upvalues:
            --  [1] v38 (ref)
            --  [2] v46 (copy)
            --  [3] v1944 (copy)
            --  [4] reinit (copy)

            if v38 < 1 then
                v46.Enabled = false
                v1944.Enabled = false
            else
                v1944.Enabled = true
            end

            if v46.Enabled then
                reinit()
            end
        end)
        applyPerms()
    end
    v306("players")
    do
        local v1949
        t_42.players.Visible, v1949 = false, updateBanBtns
        v1949()
    end
end

local function check() -- line: 1662
    -- upvalues:
    --  [1] v38 (ref)
    --  [2] v43 (ref)
    --  [3] build (copy)

    if v38 > 0 and not v43 then
        v43 = true
        task.spawn(build)
    end
end

BindableEvent.Event:Connect(check)

if v38 > 0 and not v43 then
    v43 = true
    task.spawn(build)
end
