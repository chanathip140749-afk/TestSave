local t_34, t_60, v106, v62
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local FishBuyer = ReplicatedStorage:WaitForChild("FishBuyer")
local BuyerConfig_m = require(FishBuyer:WaitForChild("BuyerConfig"))
local Open = FishBuyer:WaitForChild("Open")
local Trade = FishBuyer:WaitForChild("Trade")
local FishDB_m = require(ReplicatedStorage:WaitForChild("Fishing"):WaitForChild("FishDB"))
local t = {
    Panel = Color3.fromRGB(22, 15, 10),
    Card = Color3.fromRGB(36, 25, 16),
    CardHi = Color3.fromRGB(48, 34, 22),
    Gold = Color3.fromRGB(204, 162, 76),
    GoldHi = Color3.fromRGB(240, 208, 126),
    GoldDim = Color3.fromRGB(141, 106, 45),
    Ivory = Color3.fromRGB(244, 234, 211),
    IvoryDim = Color3.fromRGB(190, 176, 148),
    Mute = Color3.fromRGB(140, 126, 104),
    Jade = Color3.fromRGB(64, 138, 98),
    JadeHi = Color3.fromRGB(108, 184, 132),
    Danger = Color3.fromRGB(196, 62, 50),
    DangerSoft = Color3.fromRGB(240, 150, 132)
}
local t_1 = {
    bold = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
    med = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium),
    reg = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular)
}
local v3, Result = pcall(function() -- line: 29
    -- upvalues:
    --  [1] ReplicatedStorage (copy)

    return require(ReplicatedStorage:WaitForChild("ThaiUI", 3))
end)
local v4

if v3 and type(Result) == "table" and Result.Font then
    v4 = Result.Font.BodyBold or t_1.bold
    t_1.bold = v4
    v4 = Result.Font.Body or t_1.reg
    t_1.reg = v4
end

v3 = 2
local Store = ReplicatedStorage:FindFirstChild("Store")
v4 = Store

if v4 then
    v4 = Store:FindFirstChild("Catalog")
end

if v4 then
    local Success, Result_1 = pcall(require, v4)

    if Success and type(Result_1) == "table" and type(Result_1.BoostMultiplier) == "number" then
        v3 = Result_1.BoostMultiplier
    end
end

local _ = function() --[[ boostMult ]] -- line: 48
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] v3 (ref)

    return (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
end

function v4(arg1) --[[ isBoosted ]] -- line: 51
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] v3 (ref)

    local v6 = false

    if ((tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1) > 1 then
        v6 = not arg1.nb
    end

    return v6
end

local _ = function(arg2) --[[ shownPrice ]] -- line: 54
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] v3 (ref)

    local v8 = false
    local v9 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1

    if v9 > 1 then
        v8 = not arg2.nb
    end

    local v10

    if v8 then
        local Price = arg2.price
        v9 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
        v10 = Price * v9 or arg2.price
    else
        v10 = arg2.price
    end

    return v10
end

local v11 = 0

local function pctText() -- line: 59
    -- upvalues:
    --  [1] v11 (ref)

    return string.format(
        "\224\184\158\224\184\163\224\184\176 +%s%%",
        (tostring((math.floor(v11 * 100 + 0.5))))
    )
end

local t_2 = {
    common = {
        color = Color3.fromRGB(214, 200, 170),
        label = "\224\184\152\224\184\163\224\184\163\224\184\161\224\184\148\224\184\178"
    },
    rare = {
        color = Color3.fromRGB(108, 196, 140),
        label = "\224\184\171\224\184\178\224\184\162\224\184\178\224\184\129"
    },
    epic = {
        color = Color3.fromRGB(246, 206, 110),
        label = "\224\184\165\224\185\137\224\184\179\224\184\132\224\185\136\224\184\178"
    }
}

local function new(arg3, arg4, arg5) -- line: 69
    local v12 = Instance.new(arg3)
    local v14 = arg4 or {}

    for key, val in pairs(v14) do
        v12[key] = val
    end

    if arg5 then
        v12.Parent = arg5
    end

    return v12
end

local _ = function(arg6, arg7) --[[ corner ]] -- line: 75
    -- upvalues:
    --  [1] new (copy)

    return (new("UICorner", { CornerRadius = UDim.new(0, arg7) }, arg6))
end

local _ = function(arg8, arg9, arg10, arg11) --[[ stroke ]] -- line: 76
    -- upvalues:
    --  [1] new (copy)

    local t_7 = {
        Color = arg9,
        Thickness = arg10 or 1,
        Transparency = arg11 or 0,
        ApplyStrokeMode = nil
    }
    local v16
    t_7.ApplyStrokeMode, v16 = Enum.ApplyStrokeMode.Border, arg8

    return (new("UIStroke", t_7, v16))
end

local _ = function(arg12, arg13, arg14, arg15) --[[ tween ]] -- line: 77
    -- upvalues:
    --  [1] TweenService (copy)

    local New = TweenInfo.new(arg13, arg15 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v18 = TweenService:Create(arg12, New, arg14)
    v18:Play()

    return v18
end

local function fmt(arg16) -- line: 82
    local v19 = tostring((math.floor(tonumber(arg16) or 0)))

    repeat
        local v20, v21 = v19:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v19 = v20
    until v21 == 0

    return v19
end

local function bonusLine(arg17) -- line: 89
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] v3 (ref)
    --  [3] v11 (ref)
    --  [4] fmt (copy)
    --  [5] pctText (copy)

    local v22 = false

    if ((tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1) > 1 then
        v22 = not arg17.nb
    end

    if v11 <= 0 and not v22 then
        return ""
    end

    local v24 = arg17.base and fmt(arg17.base) or "-"
    local t_8 = { "\224\185\128\224\184\148\224\184\180\224\184\161 " .. v24 }

    if v11 > 0 then
        table.insert(t_8, pctText())
    end

    if v22 then
        local v25 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
        table.insert(t_8, "\226\154\161x" .. v25)
    end

    return table.concat(t_8, " \194\183 ")
end

local function text(arg18, arg19) -- line: 97
    -- upvalues:
    --  [1] new (copy)
    --  [2] t (copy)
    --  [3] t_1 (copy)

    local v26 = new(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextColor3 = t.Ivory,
            FontFace = t_1.reg,
            TextSize = 15,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd
        },
        arg18
    )

    for key_1, val_1 in pairs(arg19) do
        v26[key_1] = val_1
    end

    return v26
end

local function button(arg20, arg21, arg22, arg23) -- line: 103
    -- upvalues:
    --  [1] t (copy)
    --  [2] new (copy)
    --  [3] t_1 (copy)
    --  [4] TweenService (copy)

    local v27 = if arg22 ~= "primary" then if arg22 ~= "danger" then if arg22 ~= "jade" then t.CardHi else t.Jade or t.CardHi else t.Danger or (if arg22 ~= "jade" then t.CardHi else t.Jade or t.CardHi) else t.Gold or (if arg22 ~= "danger" then if arg22 ~= "jade" then t.CardHi else t.Jade or t.CardHi else t.Danger or (if arg22 ~= "jade" then t.CardHi else t.Jade or t.CardHi))
    local v28 = if arg22 ~= "primary" then t.Ivory else t.Panel or t.Ivory
    local v30 = new(
        "TextButton",
        {
            AutoButtonColor = false,
            BackgroundColor3 = v27,
            Text = arg21,
            TextColor3 = v28,
            FontFace = t_1.bold,
            TextSize = 16
        },
        arg20
    )
    local v29 = arg23 or {}

    for key_2, val_2 in pairs(v29) do
        v30[key_2] = val_2
    end

    new("UICorner", { CornerRadius = UDim.new(0, 10) }, v30)
    v28 = new("UIScale", {}, v30)
    v30:SetAttribute("Kind", arg22)
    v30.MouseEnter:Connect(function() -- line: 111
        -- upvalues:
        --  [1] v30 (copy)
        --  [2] v27 (copy)
        --  [3] TweenService (ref)

        if v30.Active then
            local t_10 = { BackgroundColor3 = nil }
            local v35 = v30
            t_10.BackgroundColor3 = v27:Lerp(Color3.new(1, 1, 1), 0.12)
            TweenService:Create(
                v35,
                TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                t_10
            ):Play()
        end
    end)
    v30.MouseLeave:Connect(function() -- line: 112
        -- upvalues:
        --  [1] v30 (copy)
        --  [2] v27 (copy)
        --  [3] TweenService (ref)

        local t_11 = { BackgroundColor3 = v27 }
        TweenService:Create(
            v30,
            TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            t_11
        ):Play()
    end)
    v30.MouseButton1Down:Connect(function() -- line: 113
        -- upvalues:
        --  [1] v30 (copy)
        --  [2] v28 (copy)
        --  [3] TweenService (ref)

        if v30.Active then
            TweenService:Create(
                v28,
                TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                { Scale = 0.96 }
            ):Play()
        end
    end)
    v30.MouseButton1Up:Connect(function() -- line: 114
        -- upvalues:
        --  [1] v28 (copy)
        --  [2] TweenService (ref)

        TweenService:Create(
            v28,
            TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Scale = 1 }
        ):Play()
    end)

    return v30
end

local _ = function(arg24, arg25) --[[ setEnabled ]] -- line: 117
    arg24.Active = arg25
    arg24.AutoButtonColor = false
    arg24.BackgroundTransparency = if not arg25 then 0.55 else 0
    arg24.TextTransparency = if not arg25 then 0.45 else 0
end

local function fishIcon(arg26, arg27, arg28) -- line: 123
    -- upvalues:
    --  [1] FishDB_m (copy)
    --  [2] new (copy)
    --  [3] t (copy)

    local v45 = FishDB_m.Fish[arg27]
    local v47 = new(
        "Frame",
        {
            Size = UDim2.fromOffset(arg28, arg28),
            BackgroundColor3 = t.Panel,
            BackgroundTransparency = 0.2
        },
        arg26
    )
    local t_15 = { CornerRadius = nil }
    local floorValue_3 = math.floor(arg28 * 0.22)
    local v49 = new
    t_15.CornerRadius = UDim.new(0, floorValue_3)
    v49("UICorner", t_15, v47)

    if v45 and v45.image then
        local t_16 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.9, 0.9),
            BackgroundTransparency = 1,
            Image = v45.image,
            ScaleType = nil
        }
        local v51 = new
        t_16.ScaleType, t_15 = Enum.ScaleType.Fit, v47
        v51("ImageLabel", t_16, t_15)

        return v47
    end

    local t_17 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = nil,
        TextScaled = true
    }
    local v52 = new
    t_17.Text = v45 and v45.icon or "\240\159\144\159"
    v52("TextLabel", t_17, v47)

    return v47
end

local v54 = new(
    "ScreenGui",
    {
        Name = "FishBuyerGui",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 60,
        Enabled = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    },
    LocalPlayer:WaitForChild("PlayerGui")
)
local v55 = new(
    "TextButton",
    {
        Name = "Dim",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false
    },
    v54
)
local v56 = new(
    "CanvasGroup",
    {
        Name = "Window",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(760, 470),
        BackgroundColor3 = t.Panel,
        BackgroundTransparency = 0.04,
        GroupTransparency = 1
    },
    v54
)
new("UICorner", { CornerRadius = UDim.new(0, 18) }, v56)
new(
    "UIStroke",
    {
        Color = t.GoldDim,
        Thickness = 1.2,
        Transparency = 0.2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    },
    v56
)
local v59 = new("UIScale", {}, v56)
local v60 = new("Frame", { Size = UDim2.new(1, 0, 0, 70), BackgroundTransparency = 1 }, v56)
local v61 = new(
    "TextLabel",
    {
        Position = UDim2.fromOffset(22, 15),
        Size = UDim2.fromOffset(40, 40),
        BackgroundColor3 = t.Gold,
        Text = "\240\159\144\159",
        TextSize = 22
    },
    v60
)
new("UICorner", { CornerRadius = UDim.new(0, 20) }, v61)
local v64 = text(
    v60,
    {
        Text = BuyerConfig_m.Title,
        FontFace = t_1.bold,
        TextSize = 22,
        TextColor3 = t.GoldHi,
        Position = UDim2.fromOffset(74, 12),
        Size = UDim2.new(1, -300, 0, 26)
    }
)
local t_27 = {
    Name = "BoostBadge",
    Position = UDim2.fromOffset(74, 12),
    Size = UDim2.fromOffset(0, 26),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = t.Jade,
    Text = "\226\154\161 \224\185\128\224\184\135\224\184\180\224\184\153 x" .. v3,
    TextColor3 = Color3.new(1, 1, 1),
    FontFace = nil,
    TextSize = 14,
    Visible = false
}
t_27.FontFace, v62 = t_1.bold, v60
local v65 = new("TextLabel", t_27, v62)
new("UICorner", { CornerRadius = UDim.new(0, 13) }, v65)
new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, v65)

local function placeBoostBadge() -- line: 157
    -- upvalues:
    --  [1] v65 (copy)
    --  [2] v64 (copy)

    v65.Position = UDim2.fromOffset(74 + v64.TextBounds.X + 10, 12)
end

v64:GetPropertyChangedSignal("TextBounds"):Connect(placeBoostBadge)
v65.Position = UDim2.fromOffset(74 + v64.TextBounds.X + 10, 12)
local t_30 = {
    Text = BuyerConfig_m.Subtitle,
    TextSize = 14,
    TextColor3 = t.IvoryDim,
    Position = UDim2.fromOffset(74, 38),
    Size = UDim2.new(1, -300, 0, 18)
}
text(v60, t_30)
local t_31 = {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -70, 0, 18),
    Size = UDim2.fromOffset(160, 34),
    BackgroundColor3 = nil
}
t_31.BackgroundColor3, t_30 = t.Card, v60
local v68 = new("Frame", t_31, t_30)
new("UICorner", { CornerRadius = UDim.new(0, 17) }, v68)
local v70 = text(
    v68,
    {
        Text = "\240\159\146\176 0",
        FontFace = t_1.bold,
        TextSize = 16,
        TextColor3 = t.GoldHi,
        Size = UDim2.new(1, -24, 1, 0),
        Position = UDim2.fromOffset(12, 0),
        TextXAlignment = Enum.TextXAlignment.Right
    }
)
local v71 = button(
    v60,
    "\226\156\149",
    "ghost",
    {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -18, 0, 18),
        Size = UDim2.fromOffset(34, 34),
        TextSize = 16
    }
)
local t_35 = {
    Position = UDim2.new(0, 20, 0, 69),
    Size = UDim2.new(1, -40, 0, 1),
    BackgroundColor3 = nil,
    BackgroundTransparency = 0.6,
    BorderSizePixel = 0
}
t_35.BackgroundColor3, t_34 = t.GoldDim, v56
new("Frame", t_35, t_34)
local v72 = new(
    "Frame",
    {
        Position = UDim2.fromOffset(20, 80),
        Size = UDim2.fromOffset(440, 22),
        BackgroundTransparency = 1
    },
    v56
)
text(
    v72,
    {
        Text = "\224\184\155\224\184\165\224\184\178",
        TextSize = 13,
        TextColor3 = t.Mute,
        Position = UDim2.fromOffset(66, 0),
        Size = UDim2.fromOffset(160, 22)
    }
)
text(
    v72,
    {
        Text = "\224\184\153\224\185\137\224\184\179\224\184\171\224\184\153\224\184\177\224\184\129",
        TextSize = 13,
        TextColor3 = t.Mute,
        Position = UDim2.fromOffset(250, 0),
        Size = UDim2.fromOffset(80, 22),
        TextXAlignment = Enum.TextXAlignment.Right
    }
)
text(
    v72,
    {
        Text = "\224\184\163\224\184\178\224\184\132\224\184\178\224\184\130\224\184\178\224\184\162",
        TextSize = 13,
        TextColor3 = t.Mute,
        Position = UDim2.fromOffset(330, 0),
        Size = UDim2.fromOffset(96, 22),
        TextXAlignment = Enum.TextXAlignment.Right
    }
)
local t_40 = {
    Position = UDim2.fromOffset(20, 104),
    Size = UDim2.fromOffset(440, 288),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = t.GoldDim,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = nil
}
t_40.ScrollingDirection, t_34 = Enum.ScrollingDirection.Y, v56
local v73 = new("ScrollingFrame", t_40, t_34)
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, v73)
new(
    "UIPadding",
    { PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2) },
    v73
)
local v74 = text(
    v56,
    {
        Text = "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\155\224\184\165\224\184\178\224\185\131\224\184\153\224\184\162\224\185\136\224\184\178\224\184\161\n\224\185\132\224\184\155\224\184\149\224\184\129\224\184\155\224\184\165\224\184\178 \224\184\171\224\184\167\224\185\136\224\184\178\224\184\153\224\185\129\224\184\171 \224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\129\224\185\135\224\184\154\224\184\173\224\184\167\224\184\153 \224\185\129\224\184\165\224\185\137\224\184\167\224\184\129\224\184\165\224\184\177\224\184\154\224\184\161\224\184\178\224\184\171\224\184\178\224\184\129\224\184\177\224\184\153\224\184\153\224\184\176",
        TextSize = 16,
        TextColor3 = t.IvoryDim,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        Position = UDim2.fromOffset(20, 200),
        Size = UDim2.fromOffset(440, 60),
        Visible = false
    }
)
local v75 = new(
    "Frame",
    {
        Position = UDim2.fromOffset(476, 80),
        Size = UDim2.fromOffset(264, 312),
        BackgroundColor3 = t.Card
    },
    v56
)
new("UICorner", { CornerRadius = UDim.new(0, 14) }, v75)
local v77 = text(
    v75,
    {
        Text = "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\155\224\184\165\224\184\178\224\184\136\224\184\178\224\184\129\224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163\n\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\148\224\184\185\224\184\163\224\184\178\224\184\132\224\184\178\224\185\129\224\184\165\224\184\176\224\184\130\224\184\178\224\184\162\224\184\151\224\184\181\224\184\165\224\184\176\224\184\149\224\184\177\224\184\167",
        TextSize = 15,
        TextColor3 = t.Mute,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        Size = UDim2.new(1, -24, 0, 60),
        Position = UDim2.new(0, 12, 0.5, -30)
    }
)
local v78 = new(
    "Frame",
    { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false },
    v75
)
local v79 = new(
    "Frame",
    {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 16),
        Size = UDim2.fromOffset(96, 96),
        BackgroundTransparency = 1
    },
    v78
)
local v80 = text(
    v78,
    {
        FontFace = t_1.bold,
        TextSize = 20,
        TextXAlignment = Enum.TextXAlignment.Center,
        Position = UDim2.fromOffset(12, 118),
        Size = UDim2.new(1, -24, 0, 26)
    }
)
local v81 = new(
    "TextLabel",
    {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 146),
        Size = UDim2.fromOffset(84, 22),
        BackgroundColor3 = t.Panel,
        FontFace = t_1.bold,
        TextSize = 13,
        Text = ""
    },
    v78
)
new("UICorner", { CornerRadius = UDim.new(0, 11) }, v81)
local v83 = new(
    "UIStroke",
    {
        Color = t.Mute,
        Thickness = 1,
        Transparency = 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    },
    v81
)
local v84 = text(
    v78,
    {
        FontFace = t_1.bold,
        TextSize = 26,
        TextColor3 = t.Ivory,
        TextXAlignment = Enum.TextXAlignment.Center,
        Position = UDim2.fromOffset(12, 174),
        Size = UDim2.new(1, -24, 0, 30)
    }
)
local v85 = text(
    v78,
    {
        FontFace = t_1.bold,
        TextSize = 18,
        TextColor3 = t.GoldHi,
        TextXAlignment = Enum.TextXAlignment.Center,
        Position = UDim2.fromOffset(12, 206),
        Size = UDim2.new(1, -24, 0, 22)
    }
)
local v86 = text(
    v78,
    {
        FontFace = t_1.med,
        TextSize = 13,
        TextColor3 = t.JadeHi,
        TextXAlignment = Enum.TextXAlignment.Center,
        Position = UDim2.fromOffset(8, 230),
        Size = UDim2.new(1, -16, 0, 18),
        TextTruncate = Enum.TextTruncate.None
    }
)
local t_56 = {
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -14),
    Size = UDim2.new(1, -28, 0, 46)
}
local v87 = button(
    v78,
    "\224\184\162\224\184\183\224\184\153\224\184\162\224\184\177\224\184\153\224\184\130\224\184\178\224\184\162\224\184\149\224\184\177\224\184\167\224\184\153\224\184\181\224\185\137",
    "primary",
    t_56
)
local t_57 = {
    Position = UDim2.new(0, 20, 1, -66),
    Size = UDim2.new(1, -40, 0, 50),
    BackgroundColor3 = nil
}
t_57.BackgroundColor3, t_56 = t.Card, v56
local v88 = new("Frame", t_57, t_56)
new("UICorner", { CornerRadius = UDim.new(0, 12) }, v88)
local v90 = text(
    v88,
    {
        Text = "",
        RichText = true,
        TextSize = 15,
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(1, -230, 1, 0)
    }
)
local v91 = button(
    v88,
    "\224\184\130\224\184\178\224\184\162\224\184\155\224\184\165\224\184\178\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148",
    "jade",
    {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.fromOffset(200, 38)
    }
)
local t_61 = {
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -74),
    Size = UDim2.fromOffset(0, 30),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = t.Panel,
    TextColor3 = t.Ivory,
    FontFace = nil,
    TextSize = 14,
    Text = "",
    Visible = false,
    ZIndex = 20
}
t_61.FontFace, t_60 = t_1.med, v56
local v92 = new("TextLabel", t_61, t_60)
new("UICorner", { CornerRadius = UDim.new(0, 15) }, v92)
local v94 = new(
    "UIStroke",
    {
        Color = t.JadeHi,
        Thickness = 1,
        Transparency = 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    },
    v92
)
new("UIPadding", { PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16) }, v92)
local v95 = new(
    "Frame",
    {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.45,
        Visible = false,
        ZIndex = 30
    },
    v56
)
local v96 = new(
    "Frame",
    {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(380, 210),
        BackgroundColor3 = t.Card,
        ZIndex = 31
    },
    v95
)
new("UICorner", { CornerRadius = UDim.new(0, 16) }, v96)
new(
    "UIStroke",
    {
        Color = t.Gold,
        Thickness = 1.2,
        Transparency = 0.2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    },
    v96
)
local t_69 = {
    Text = "\224\184\162\224\184\183\224\184\153\224\184\162\224\184\177\224\184\153\224\184\130\224\184\178\224\184\162\224\184\155\224\184\165\224\184\178\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148",
    FontFace = t_1.bold,
    TextSize = 20,
    TextColor3 = t.GoldHi,
    TextXAlignment = Enum.TextXAlignment.Center,
    Position = nil,
    Size = nil,
    ZIndex = 32
}
local FromOffset = UDim2.fromOffset(16, 18)
t_69.Position = FromOffset
local New_1 = UDim2.new(1, -32, 0, 26)
t_69.Size = New_1
text(v96, t_69)
local t_70 = {
    Text = "",
    RichText = true,
    TextSize = 16,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Center,
    Position = nil,
    Size = nil,
    ZIndex = 32
}
local FromOffset_1 = UDim2.fromOffset(16, 46)
t_70.Position = FromOffset_1
local New_2 = UDim2.new(1, -32, 0, 92)
t_70.Size = New_2
local v100 = text(v96, t_70)
local v102 = button(
    v96,
    "\224\184\162\224\184\129\224\185\128\224\184\165\224\184\180\224\184\129",
    "ghost",
    { Position = UDim2.new(0, 16, 1, -62), Size = UDim2.new(0.5, -22, 0, 44), ZIndex = 32 }
)
local v105 = button(
    v96,
    "\224\184\130\224\184\178\224\184\162\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148",
    "primary",
    {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -16, 1, -62),
        Size = UDim2.new(0.5, -22, 0, 44),
        ZIndex = 32
    }
)
local g_pcall = pcall
g_pcall, v106 = g_pcall(function() -- line: 225
    -- upvalues:
    --  [1] ReplicatedStorage (copy)

    return require(ReplicatedStorage:WaitForChild("ThaiUI", 3))
end)
local g_type = type(v106)
local SinkInput = v106.sinkInput

if g_pcall and g_type == "table" and SinkInput then
    v106.sinkInput(v56)
    v106.sinkInput(v95)
end

local t_73 = { fish = {}, total = 0, money = 0 }
local v110 = nil
local t_75 = {}
local v111 = false
local v112 = false
local v113 = 0

local function toast(arg29, arg30) -- line: 239
    -- upvalues:
    --  [1] v113 (ref)
    --  [2] v92 (copy)
    --  [3] t (copy)
    --  [4] v94 (copy)
    --  [5] TweenService (copy)

    v113 += 1
    local v114 = v113
    v92.Text = arg29
    local v115 = v92
    v115.TextColor3 = arg30 and t.Ivory or t.DangerSoft
    local v117 = v94
    v117.Color = arg30 and t.JadeHi or t.Danger
    v92.Visible = true
    v92.TextTransparency = 0
    v92.BackgroundTransparency = 0.05
    task.delay(2.6, function() -- line: 248
        -- upvalues:
        --  [1] v114 (copy)
        --  [2] v113 (ref)
        --  [3] v92 (ref)
        --  [4] TweenService (ref)

        if v114 ~= v113 then
            return
        end

        TweenService:Create(
            v92,
            TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { TextTransparency = 1, BackgroundTransparency = 1 }
        ):Play()
        task.delay(0.26, function() -- line: 251
            -- upvalues:
            --  [1] v114 (ref)
            --  [2] v113 (ref)
            --  [3] v92 (ref)

            if v114 == v113 then
                v92.Visible = false
            end
        end)
    end)
end

local _ = function(arg31) --[[ findFish ]] -- line: 255
    -- upvalues:
    --  [1] t_73 (ref)

    for _, val_3 in ipairs(t_73.fish) do
        if val_3.u == arg31 then
            return val_3
        end
    end

    return nil
end

local function refreshDetail() -- line: 260
    -- upvalues:
    --  [1] v110 (ref)
    --  [2] t_73 (ref)
    --  [3] v77 (copy)
    --  [4] v78 (copy)
    --  [5] v79 (copy)
    --  [6] FishDB_m (copy)
    --  [7] t_2 (copy)
    --  [8] fishIcon (copy)
    --  [9] new (copy)
    --  [10] v80 (copy)
    --  [11] v81 (copy)
    --  [12] v83 (copy)
    --  [13] v84 (copy)
    --  [14] LocalPlayer (copy)
    --  [15] v3 (ref)
    --  [16] v85 (copy)
    --  [17] fmt (copy)
    --  [18] t (copy)
    --  [19] v86 (copy)
    --  [20] bonusLine (copy)
    --  [21] v87 (copy)
    --  [22] v112 (ref)

    local v120 = v110

    if v120 then
        local v121 = v110
        local loop_exited = false

        for _, val_4 in ipairs(t_73.fish) do
            if val_4.u == v121 then
                v120 = val_4
                loop_exited = true
                break
            end
        end

        if not loop_exited then
            v120 = nil
        end
    end

    if not v120 then
        v110 = nil
    end

    local v122 = v77
    v122.Visible = v120 == nil
    local v124 = v78
    v124.Visible = v120 ~= nil

    for _, child in ipairs(v79:GetChildren()) do
        child:Destroy()
    end

    if not v120 then
        return
    end

    local v126 = FishDB_m.Fish[v120.key]
    local v127 = t_2[v126.rarity]
    local v128 = fishIcon(v79, v120.key, 96)
    new(
        "UIStroke",
        {
            Color = v127.color,
            Thickness = 1.5,
            Transparency = 0.3,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        },
        v128
    )
    v80.Text = v126.name
    v80.TextColor3 = v127.color
    v81.Text = v127.label
    v81.TextColor3 = v127.color
    v83.Color = v127.color
    v84.Text = FishDB_m.FormatKG(v120.kg)
    v128 = false

    if ((tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1) > 1 then
        v128 = not v120.nb
    end

    local v133 = false
    local v134 = v85
    local v135 = fmt
    local v136 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1

    if v136 > 1 then
        v133 = not v120.nb
    end

    local v137

    if v133 then
        local Price_1 = v120.price
        v136 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
        v137 = Price_1 * v136 or v120.price
    else
        v137 = v120.price
    end

    local v138 = v135(v137)

    if v128 then
        v133 = "  \226\154\161x" .. ((tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1) or ""
    else
        v133 = ""
    end

    v134.Text = "\240\159\146\176 " .. v138 .. " \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141" .. v133
    local v140 = v85
    v140.TextColor3 = v128 and t.JadeHi or t.GoldHi
    v86.Text = bonusLine(v120)
    v133 = false
    local v143 = v87
    local v144 = fmt
    v136 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1

    if v136 > 1 then
        v133 = not v120.nb
    end

    if v133 then
        local Price_2 = v120.price
        v136 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
        v137 = Price_2 * v136 or v120.price
    else
        v137 = v120.price
    end

    v143.Text = "\224\184\162\224\184\183\224\184\153\224\184\162\224\184\177\224\184\153\224\184\130\224\184\178\224\184\162 \194\183 " .. v144(
        v137
    )
    local v145 = v87
    local v146 = not v112
    v145.Active = v146
    v145.AutoButtonColor = false
    v145.BackgroundTransparency = if v146 then 0 else 0.55
    v145.TextTransparency = if not v146 then 0.45 else 0
end

local _ = function() --[[ shownTotal ]] -- line: 285
    -- upvalues:
    --  [1] t_73 (ref)
    --  [2] LocalPlayer (copy)
    --  [3] v3 (ref)

    local v148 = 0
    local v151

    for _, val_5 in ipairs(t_73.fish) do
        local v149 = false
        local v150 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1

        if v150 > 1 then
            v149 = not val_5.nb
        end

        if v149 then
            local Price_3 = val_5.price
            v150 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
            v151 = Price_3 * v150 or val_5.price
        else
            v151 = val_5.price
        end

        v148 += v151
    end

    return v148
end

local function footBonus() -- line: 291
    -- upvalues:
    --  [1] v11 (ref)
    --  [2] pctText (copy)
    --  [3] LocalPlayer (copy)
    --  [4] v3 (ref)
    --  [5] t (copy)

    local t_78 = {}

    if v11 > 0 then
        table.insert(t_78, pctText())
    end

    if ((tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1) > 1 then
        local v153 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
        table.insert(t_78, "\226\154\161x" .. v153)
    end

    if #t_78 == 0 then
        return ""
    end

    return string.format(
        "  <font color=\"#%s\" size=\"13\">(%s)</font>",
        t.JadeHi:ToHex(),
        table.concat(t_78, " \194\183 ")
    )
end

local function refreshFooter() -- line: 299
    -- upvalues:
    --  [1] t_73 (ref)
    --  [2] v90 (copy)
    --  [3] LocalPlayer (copy)
    --  [4] v3 (ref)
    --  [5] t (copy)
    --  [6] fmt (copy)
    --  [7] footBonus (copy)
    --  [8] v91 (copy)
    --  [9] v112 (ref)
    --  [10] v70 (copy)

    local v155 = #t_73.fish
    local v156 = v90
    local v157

    if v155 > 0 then
        v157 = string.format
        local v161 = ((tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1) > 1 and t.JadeHi or t.GoldHi
        v161 = v161:ToHex()
        local v162 = fmt
        local v163 = 0
        local v166

        for _, val_6 in ipairs(t_73.fish) do
            local v164 = false
            local v165 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1

            if v165 > 1 then
                v164 = not val_6.nb
            end

            if v164 then
                local Price_4 = val_6.price
                v165 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
                v166 = Price_4 * v165 or val_6.price
            else
                v166 = val_6.price
            end

            v163 += v166
        end

        v162 = v162(v163)
        v157 = v157(
            "\224\184\155\224\184\165\224\184\178\224\185\131\224\184\153\224\184\162\224\185\136\224\184\178\224\184\161 <b>%d</b> \224\184\149\224\184\177\224\184\167  \194\183  \224\184\163\224\184\167\224\184\161 <font color=\"#%s\"><b>%s</b> \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141</font>%s",
            v155,
            v161,
            v162,
            footBonus()
        ) or "<font color=\"#" .. t.Mute:ToHex() .. "\">\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\155\224\184\165\224\184\178\224\185\131\224\184\171\224\185\137\224\184\130\224\184\178\224\184\162</font>"
    else
        v157 = "<font color=\"#" .. t.Mute:ToHex() .. "\">\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\155\224\184\165\224\184\178\224\185\131\224\184\171\224\185\137\224\184\130\224\184\178\224\184\162</font>"
    end

    v156.Text = v157
    local v167 = v91
    v157 = if v155 > 0 then not v112 else false
    v167.Active = v157
    v167.AutoButtonColor = false
    v167.BackgroundTransparency = if not v157 then 0.55 else 0
    v167.TextTransparency = if not v157 then 0.45 else 0
    v70.Text = "\240\159\146\176 " .. fmt(t_73.money)
end

local function paintRow(arg32, arg33) -- line: 307
    -- upvalues:
    --  [1] t (copy)
    --  [2] TweenService (copy)

    local v170 = { BackgroundColor3 = nil }
    local Frame = arg32.frame
    v170.BackgroundColor3 = arg33 and t.CardHi or t.Card
    TweenService:Create(
        Frame,
        TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        v170
    ):Play()
    arg32.stroke.Transparency = if arg33 then 0 else 0.75
    local Stroke_1 = arg32.stroke
    v170 = arg33 and t.Gold or arg32.rcol
    Stroke_1.Color = v170
end

local function rebuildList() -- line: 313
    -- upvalues:
    --  [1] v73 (copy)
    --  [2] t_75 (ref)
    --  [3] t_73 (ref)
    --  [4] FishDB_m (copy)
    --  [5] t_2 (copy)
    --  [6] new (copy)
    --  [7] t (copy)
    --  [8] fishIcon (copy)
    --  [9] text (copy)
    --  [10] t_1 (copy)
    --  [11] fmt (copy)
    --  [12] LocalPlayer (copy)
    --  [13] v3 (ref)
    --  [14] v110 (ref)
    --  [15] TweenService (copy)
    --  [16] paintRow (copy)
    --  [17] refreshDetail (copy)
    --  [18] v74 (copy)
    --  [19] v72 (copy)

    for _, child_1 in ipairs(v73:GetChildren()) do
        if child_1:IsA("GuiObject") then
            child_1:Destroy()
        end
    end

    t_75 = {}
    local v192

    for key_9, val_7 in ipairs(t_73.fish) do
        local v174 = FishDB_m.Fish[val_7.key]
        local v175 = t_2[v174.rarity]
        local v176 = {
            Name = "Row" .. key_9,
            Size = UDim2.new(1, 0, 0, 56),
            BackgroundColor3 = nil,
            AutoButtonColor = false,
            Text = "",
            LayoutOrder = nil
        }
        local v177 = new
        v176.BackgroundColor3, v176.LayoutOrder = t.Card, key_9
        local v178 = v177("TextButton", v176, v73)
        new("UICorner", { CornerRadius = UDim.new(0, 10) }, v178)
        local v181 = new(
            "UIStroke",
            {
                Color = v175.color,
                Thickness = 1,
                Transparency = 0.75,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            },
            v178
        )
        fishIcon(v178, val_7.key, 44).Position = UDim2.fromOffset(8, 6)
        local t_81 = {
            Text = v174.name,
            FontFace = t_1.bold,
            TextSize = 16,
            Position = UDim2.fromOffset(62, 7),
            Size = UDim2.fromOffset(180, 22)
        }
        text(v178, t_81)
        local t_82 = {
            Position = UDim2.fromOffset(62, 31),
            Size = UDim2.fromOffset(0, 18),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = t.Panel,
            Text = v175.label,
            TextColor3 = v175.color,
            FontFace = nil,
            TextSize = 12
        }
        local v183 = new
        t_82.FontFace, t_81 = t_1.bold, v178
        v176 = v183("TextLabel", t_82, t_81)
        new("UICorner", { CornerRadius = UDim.new(0, 9) }, v176)
        new("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, v176)
        text(
            v178,
            {
                Text = FishDB_m.FormatKG(val_7.kg),
                FontFace = t_1.med,
                TextSize = 15,
                Position = UDim2.fromOffset(240, 0),
                Size = UDim2.fromOffset(90, 56),
                TextXAlignment = Enum.TextXAlignment.Right
            }
        )
        local t_86 = {
            Text = nil,
            FontFace = nil,
            TextSize = 16,
            TextColor3 = nil,
            Position = nil,
            Size = nil,
            TextXAlignment = nil
        }
        local v188 = false
        local v189 = text
        local v190 = fmt
        local v191 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1

        if v191 > 1 then
            v188 = not val_7.nb
        end

        if v188 then
            local Price_5 = val_7.price
            v191 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
            v192 = Price_5 * v191 or val_7.price
        else
            v192 = val_7.price
        end

        t_86.Text = v190(v192)
        t_86.FontFace = t_1.bold
        v192 = false
        v188 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1

        if v188 > 1 then
            v192 = not val_7.nb
        end

        local v193 = v192 and t.JadeHi or t.GoldHi
        t_86.TextColor3 = v193
        t_86.Position = UDim2.fromOffset(330, 0)
        t_86.Size = UDim2.new(1, -342, 1, 0)
        t_86.TextXAlignment = Enum.TextXAlignment.Right
        v189(v178, t_86)
        local v176 = { frame = v178, stroke = v181, rcol = v175.color, u = val_7.u }
        t_75[val_7.u] = v176
        v178.MouseEnter:Connect(function() -- line: 335
            -- upvalues:
            --  [1] v110 (ref)
            --  [2] val_7 (copy)
            --  [3] v178 (copy)
            --  [4] t (ref)
            --  [5] TweenService (ref)

            if v110 ~= val_7.u then
                local t_87 = { BackgroundColor3 = t.CardHi:Lerp(t.Card, 0.5) }
                TweenService:Create(
                    v178,
                    TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    t_87
                ):Play()
            end
        end)
        v178.MouseLeave:Connect(function() -- line: 336
            -- upvalues:
            --  [1] paintRow (ref)
            --  [2] v176 (copy)
            --  [3] v110 (ref)
            --  [4] val_7 (copy)

            local v196 = paintRow
            v196(v176, v110 == val_7.u)
        end)
        v178.Activated:Connect(function() -- line: 337
            -- upvalues:
            --  [1] v110 (ref)
            --  [2] t_75 (ref)
            --  [3] val_7 (copy)
            --  [4] t (ref)
            --  [5] TweenService (ref)
            --  [6] v176 (copy)
            --  [7] refreshDetail (ref)

            local v199 = v110

            if v199 then
                v199 = t_75[v110]
            end

            v110 = val_7.u

            if v199 then
                local t_88 = { BackgroundColor3 = t.Card }
                TweenService:Create(
                    v199.frame,
                    TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    t_88
                ):Play()
                v199.stroke.Transparency = 0.75
                v199.stroke.Color = v199.rcol
            end

            local v201 = v176
            local t_89 = { BackgroundColor3 = nil }
            local v202 = t.CardHi
            local Frame_2 = v201.frame
            v202 = v202 or t.Card
            t_89.BackgroundColor3 = v202
            TweenService:Create(
                Frame_2,
                TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                t_89
            ):Play()
            v201.stroke.Transparency = 0
            local v204 = t.Gold
            local Stroke_2 = v201.stroke

            if not v204 then
                v204 = v201.rcol
            end

            Stroke_2.Color = v204
            refreshDetail()
        end)
        paintRow(v176, if v110 ~= val_7.u then false else true)
    end

    local v207 = v74
    v207.Visible = #t_73.fish == 0
    local v209 = v72
    v209.Visible = #t_73.fish > 0
end

local function apply(arg34) -- line: 350
    -- upvalues:
    --  [1] t_73 (ref)
    --  [2] v11 (ref)
    --  [3] v110 (ref)
    --  [4] rebuildList (copy)
    --  [5] refreshDetail (copy)
    --  [6] refreshFooter (copy)

    if type(arg34) ~= "table" then
        return
    end

    local t_90 = {
        fish = type(arg34.fish) == "table" and arg34.fish or {},
        total = tonumber(arg34.total) or 0,
        money = nil
    }
    t_90.money, t_73 = tonumber(arg34.money) or 0, t_90
    v11 = math.clamp(tonumber(arg34.pct) or 0, 0, 1)

    if v110 then
        local v211 = v110
        local loop_exited_1 = false
        local v212

        for _, val_8 in ipairs(t_73.fish) do
            if val_8.u == v211 then
                v212 = val_8
                loop_exited_1 = true
                break
            end
        end

        if not loop_exited_1 then
            v212 = nil
        end

        if not v212 then
            v110 = nil
        end
    end

    rebuildList()
    refreshDetail()
    refreshFooter()
end

local _ = function() --[[ scaleFor ]] -- line: 361
    -- upvalues:
    --  [1] v54 (copy)

    local v213 = v54.AbsoluteSize
    v213 = if not (v213.X <= 0) then v213 else workspace.CurrentCamera.ViewportSize
    local minimum = math.min((v213.X - 24) / 760, (v213.Y - 24) / 470)

    return (math.clamp(minimum, 0.5, 1.15))
end

local function closeModal() -- line: 366
    -- upvalues:
    --  [1] v95 (copy)

    v95.Visible = false
end

local function setOpen(arg35) -- line: 367
    -- upvalues:
    --  [1] v111 (ref)
    --  [2] v54 (copy)
    --  [3] v59 (copy)
    --  [4] v56 (copy)
    --  [5] TweenService (copy)
    --  [6] v55 (copy)
    --  [7] v95 (copy)

    if v111 == arg35 then
        return
    end

    v111 = arg35

    if arg35 then
        v54.Enabled = true
        local v214 = v54.AbsoluteSize
        local v215 = v59
        v214 = if not (v214.X <= 0) then v214 else workspace.CurrentCamera.ViewportSize
        v215.Scale = math.clamp(math.min((v214.X - 24) / 760, (v214.Y - 24) / 470), 0.5, 1.15) * 0.94
        TweenService:Create(
            v56,
            TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { GroupTransparency = 0 }
        ):Play()
        local t_92 = { Scale = nil }
        local v218 = v54.AbsoluteSize
        local v219 = v59

        if v218.X <= 0 then
            v218 = workspace.CurrentCamera.ViewportSize
        end

        t_92.Scale = math.clamp(math.min((v218.X - 24) / 760, (v218.Y - 24) / 470), 0.5, 1.15)
        local v220 = Enum.EasingStyle.Back
        local v221 = TweenService
        local New_3 = TweenInfo.new

        if not v220 then
            v220 = Enum.EasingStyle.Quad
        end

        v221:Create(v219, New_3(0.3, v220, Enum.EasingDirection.Out), t_92):Play()
        TweenService:Create(
            v55,
            TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { BackgroundTransparency = 0.5 }
        ):Play()

        return
    end

    v95.Visible = false
    TweenService:Create(
        v56,
        TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { GroupTransparency = 1 }
    ):Play()
    local t_95 = { Scale = nil }
    local v227 = v54.AbsoluteSize
    local v228 = v59

    if v227.X <= 0 then
        v227 = workspace.CurrentCamera.ViewportSize
    end

    t_95.Scale = math.clamp(math.min((v227.X - 24) / 760, (v227.Y - 24) / 470), 0.5, 1.15) * 0.96
    TweenService:Create(
        v228,
        TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        t_95
    ):Play()
    TweenService:Create(
        v55,
        TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { BackgroundTransparency = 1 }
    ):Play()
    task.delay(0.17, function() -- line: 381
        -- upvalues:
        --  [1] v111 (ref)
        --  [2] v54 (ref)

        if not v111 then
            v54.Enabled = false
        end
    end)
end

v54:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 384
    -- upvalues:
    --  [1] v111 (ref)
    --  [2] v59 (copy)
    --  [3] v54 (copy)

    if v111 then
        local v232 = v54.AbsoluteSize
        local v233 = v59
        v232 = if not (v232.X <= 0) then v232 else workspace.CurrentCamera.ViewportSize
        v233.Scale = math.clamp(math.min((v232.X - 24) / 760, (v232.Y - 24) / 470), 0.5, 1.15)
    end
end)
v71.Activated:Connect(function() -- line: 385
    -- upvalues:
    --  [1] setOpen (copy)

    setOpen(false)
end)
v55.Activated:Connect(function() -- line: 386
    -- upvalues:
    --  [1] v95 (copy)
    --  [2] setOpen (copy)

    if not v95.Visible then
        setOpen(false)
    end
end)
UserInputService.InputBegan:Connect(function(input: InputObject) -- line: 387
    -- upvalues:
    --  [1] v111 (ref)
    --  [2] v95 (copy)
    --  [3] setOpen (copy)

    if not v111 or input.KeyCode ~= Enum.KeyCode.Escape then
        return
    end

    if v95.Visible then
        v95.Visible = false

        return
    end

    setOpen(false)
end)
local ShopBranches_m = require(game:GetService("ReplicatedStorage"):WaitForChild("ShopBranches"))
RunService.Heartbeat:Connect(function() -- line: 395
    -- upvalues:
    --  [1] v111 (ref)
    --  [2] LocalPlayer (copy)
    --  [3] BuyerConfig_m (copy)
    --  [4] ShopBranches_m (copy)
    --  [5] setOpen (copy)

    if not v111 then
        return
    end

    local v235 = LocalPlayer.Character

    if v235 then
        v235 = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    end

    local v236 = workspace:FindFirstChild(BuyerConfig_m.NpcName)
    local v237 = v235

    if v237 then
        local v238 = v236
        local NearestRoot = ShopBranches_m.NearestRoot

        if v238 then
            v238 = v236:FindFirstChild("HumanoidRootPart")
        end

        v237 = NearestRoot("FishBuyer", v238, v235.Position)
    end

    if
        not v235
        or not v237
        or (v235.Position - v237.Position).Magnitude > BuyerConfig_m.MaxDistance + 6
    then
        setOpen(false)
    end
end)

local function call(arg37, arg38) -- line: 404
    -- upvalues:
    --  [1] v112 (ref)
    --  [2] refreshDetail (copy)
    --  [3] refreshFooter (copy)
    --  [4] Trade (copy)
    --  [5] v113 (ref)
    --  [6] v92 (copy)
    --  [7] t (copy)
    --  [8] v94 (copy)
    --  [9] TweenService (copy)
    --  [10] apply (copy)
    --  [11] toast (copy)
    --  [12] v68 (copy)
    --  [13] new (copy)

    if v112 then
        return
    end

    v112 = true
    refreshDetail()
    refreshFooter()
    local Success_1, Result_2, v239, v240, v241 = pcall(function() -- line: 409
        -- upvalues:
        --  [1] Trade (ref)
        --  [2] arg37 (copy)
        --  [3] arg38 (copy)

        return Trade:InvokeServer(arg37, arg38)
    end)
    v112 = false

    if not Success_1 then
        v113 += 1
        local v242 = v113
        v92.Text = "\224\185\128\224\184\138\224\184\183\224\185\136\224\184\173\224\184\161\224\184\149\224\185\136\224\184\173\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137 \224\184\165\224\184\173\224\184\135\224\185\131\224\184\171\224\184\161\224\185\136\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135"
        v92.TextColor3 = t.DangerSoft
        v94.Color = t.Danger
        v92.Visible = true
        v92.TextTransparency = 0
        v92.BackgroundTransparency = 0.05
        task.delay(2.6, function() -- line: 248
            -- upvalues:
            --  [1] v242 (copy)
            --  [2] v113 (ref)
            --  [3] v92 (ref)
            --  [4] TweenService (ref)

            if v242 ~= v113 then
                return
            end

            TweenService:Create(
                v92,
                TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                { TextTransparency = 1, BackgroundTransparency = 1 }
            ):Play()
            task.delay(0.26, function() -- line: 251
                -- upvalues:
                --  [1] v242 (ref)
                --  [2] v113 (ref)
                --  [3] v92 (ref)

                if v242 == v113 then
                    v92.Visible = false
                end
            end)
        end)
        refreshDetail()
        refreshFooter()

        return
    end

    if type(v240) == "table" then
        apply(v240)
    else
        refreshDetail()
        refreshFooter()
    end

    if type(v239) == "string" then
        toast(v239, Result_2 == true)
    end

    if Result_2 == true and (tonumber(v241) or 0) > 0 then
        v240 = v68:FindFirstChildOfClass("UIScale") or new("UIScale", {}, v68)
        v240.Scale = 1.15
        local v247 = Enum.EasingStyle.Back
        local v248 = TweenService
        local New_4 = TweenInfo.new
        v247 = v247 or Enum.EasingStyle.Quad
        New_4 = New_4(0.35, v247, Enum.EasingDirection.Out)
        v248:Create(v240, New_4, { Scale = 1 }):Play()
    end

    return v241
end

v87.Activated:Connect(function() -- line: 428
    -- upvalues:
    --  [1] v87 (copy)
    --  [2] v110 (ref)
    --  [3] call (copy)

    if not v87.Active or not v110 then
        return
    end

    local v249 = v110
    v110 = nil
    call("Sell", v249)
end)
local v250 = nil
v91.Activated:Connect(function() -- line: 436
    -- upvalues:
    --  [1] v91 (copy)
    --  [2] t_73 (ref)
    --  [3] v250 (ref)
    --  [4] FishDB_m (copy)
    --  [5] v100 (copy)
    --  [6] t (copy)
    --  [7] fmt (copy)
    --  [8] LocalPlayer (copy)
    --  [9] v3 (ref)
    --  [10] footBonus (copy)
    --  [11] v105 (copy)
    --  [12] v95 (copy)
    --  [13] v96 (copy)
    --  [14] TweenService (copy)

    if not v91.Active or #t_73.fish == 0 then
        return
    end

    local v251 = { count = #t_73.fish, total = t_73.total }
    v250 = v251
    v251 = 0
    local v252 = 0
    local v253 = 0

    for _, val_9 in ipairs(t_73.fish) do
        local Rarity = FishDB_m.Fish[val_9.key].rarity

        if Rarity == "epic" then
            v251 += 1
        elseif Rarity == "rare" then
            v252 += 1
        else
            v253 += 1
        end
    end

    local v254 = v100
    local string_format_2 = string.format
    local Count = v250.count
    local v256 = t.GoldHi:ToHex()
    local v257 = fmt
    local v258 = 0
    local v261

    for _, val_10 in ipairs(t_73.fish) do
        local v259 = false
        local v260 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1

        if v260 > 1 then
            v259 = not val_10.nb
        end

        if v259 then
            local Price_6 = val_10.price
            v260 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
            v261 = Price_6 * v260 or val_10.price
        else
            v261 = val_10.price
        end

        v258 += v261
    end

    v257 = v257(v258)
    v254.Text = string_format_2(
        "\224\184\130\224\184\178\224\184\162\224\184\155\224\184\165\224\184\178 <b>%d</b> \224\184\149\224\184\177\224\184\167 \224\185\132\224\184\148\224\185\137 <font color=\"#%s\"><b>%s \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141</b></font>%s\n<font color=\"#%s\" size=\"14\">\224\184\165\224\185\137\224\184\179\224\184\132\224\185\136\224\184\178 %d \194\183 \224\184\171\224\184\178\224\184\162\224\184\178\224\184\129 %d \194\183 \224\184\152\224\184\163\224\184\163\224\184\161\224\184\148\224\184\178 %d\n\224\184\130\224\184\178\224\184\162\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\155\224\184\165\224\184\178 \224\185\132\224\184\161\224\185\136\224\184\163\224\184\167\224\184\161\224\185\128\224\184\154\224\185\135\224\184\148 \224\185\129\224\184\171 \224\185\129\224\184\165\224\184\176\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140</font>",
        Count,
        v256,
        v257,
        footBonus():gsub("size=\"13\"", "size=\"14\""),
        t.IvoryDim:ToHex(),
        v251,
        v252,
        v253
    )
    local v262 = v105
    local v264 = fmt
    v256 = 0
    t.IvoryDim:ToHex()
    local v267

    for _, val_11 in ipairs(t_73.fish) do
        local v266 = false
        v261 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1

        if v261 > 1 then
            v266 = not val_11.nb
        end

        if v266 then
            local Price_7 = val_11.price
            v261 = (tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1
            v267 = Price_7 * v261 or val_11.price
        else
            v267 = val_11.price
        end

        v256 += v267
    end

    v262.Text = "\224\184\130\224\184\178\224\184\162 \194\183 " .. v264(v256)
    v95.Visible = true
    v96.Size = UDim2.fromOffset(360, 196)
    local t_99 = { Size = UDim2.fromOffset(380, 210) }
    local v269 = v96
    local v270 = Enum.EasingStyle.Back
    local v271 = TweenService
    local New_5 = TweenInfo.new

    if not v270 then
        v270 = Enum.EasingStyle.Quad
    end

    v271:Create(v269, New_5(0.22, v270, Enum.EasingDirection.Out), t_99):Play()
end)
v102.Activated:Connect(closeModal)
v105.Activated:Connect(function() -- line: 452
    -- upvalues:
    --  [1] v250 (ref)
    --  [2] v95 (copy)
    --  [3] v110 (ref)
    --  [4] call (copy)

    if not v250 then
        return
    end

    local v273 = v250
    v250 = nil
    v95.Visible = false
    v110 = nil
    call("SellAll", v273)
end)
Open.OnClientEvent:Connect(function(arguments) -- line: 461
    -- upvalues:
    --  [1] v110 (ref)
    --  [2] apply (copy)
    --  [3] setOpen (copy)

    v110 = nil
    apply(arguments)
    setOpen(true)
end)
local v275 = ((tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1) > 1
v65.Visible = v275
LocalPlayer:GetAttributeChangedSignal("MoneyBoostSeconds"):Connect(function() -- line: 470
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] v3 (ref)
    --  [3] v275 (ref)
    --  [4] v65 (copy)
    --  [5] v111 (ref)
    --  [6] rebuildList (copy)
    --  [7] refreshDetail (copy)
    --  [8] refreshFooter (copy)

    local v277 = ((tonumber(LocalPlayer:GetAttribute("MoneyBoostSeconds")) or 0) > 0 and v3 or 1) > 1 and true

    if v277 == v275 then
        return
    end

    v275 = v277
    v65.Visible = v277

    if v111 then
        rebuildList()
        refreshDetail()
        refreshFooter()
    end
end)
