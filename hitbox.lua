local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Lottery = ReplicatedStorage:WaitForChild("Lottery")
local LotteryConfig_m = require(Lottery:WaitForChild("LotteryConfig"))
local LotteryStore_m = require(Lottery:WaitForChild("LotteryStore"))
local Remotes = Lottery:WaitForChild("Remotes")
local ThaiUI_m = require(ReplicatedStorage:WaitForChild("ThaiUI"))
local ShopSfx_m = require(ReplicatedStorage:WaitForChild("ShopSfx"))
local Color = ThaiUI_m.Color
local Fmt = LotteryConfig_m.Fmt

local _ = function(s1: string, t1: table, u1: userdata?) --[[ mk ]] -- line: 27
    local v5 = Instance.new(s1)

    for key, val in pairs(t1) do
        v5[key] = val
    end

    v5.Parent = u1

    return v5
end

local _ = function(u2: userdata, n1: number) --[[ corner ]] -- line: 33
    local t = { CornerRadius = UDim.new(0, n1) }
    local UICorner = Instance.new("UICorner")

    for key_1, val_1 in pairs(t) do
        UICorner[key_1] = val_1
    end

    UICorner.Parent = u2

    return UICorner
end

local _ = function(u3: userdata, u4: Color3, n2: number, n3: number?) --[[ stroke ]] -- line: 34
    local t_1 = {
        Color = u4,
        Thickness = n2,
        Transparency = n3 or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    }
    local UIStroke = Instance.new("UIStroke")

    for key_2, val_2 in pairs(t_1) do
        UIStroke[key_2] = val_2
    end

    UIStroke.Parent = u3

    return UIStroke
end

local function label(u5: userdata, t2: table) -- line: 37
    -- upvalues:
    --  [1] ThaiUI_m (copy)
    --  [2] Color (copy)

    local t_2 = {
        BackgroundTransparency = 1,
        FontFace = ThaiUI_m.Font.Body,
        TextColor3 = Color.Ivory,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = ""
    }

    for key_3, val_3 in pairs(t2) do
        t_2[key_3] = val_3
    end

    local TextLabel = Instance.new("TextLabel")

    for key_4, val_4 in pairs(t_2) do
        TextLabel[key_4] = val_4
    end

    TextLabel.Parent = u5

    return TextLabel
end

local _ = function(u6: userdata, n4: number, n5: number) --[[ fitScale ]] -- line: 45
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local ViewportSize = CurrentCamera.ViewportSize
    u6.Scale = math.clamp(
        math.min(ViewportSize.X / (n4 + 24), ViewportSize.Y / (n5 + 24)),
        0.45,
        1.1
    )
end

local v6 = Color.GoldBright:ToHex()

local _ = function(s2: string, n6: number?) --[[ richTicket ]] -- line: 54
    -- upvalues:
    --  [1] LotteryConfig_m (copy)
    --  [2] v6 (copy)

    local v7 = n6

    if v7 then
        v7 = LotteryConfig_m.PrizeOf(n6)
    end

    if not v7 then
        return s2
    end

    local MatchDigits = v7.matchDigits

    return s2:sub(1, #s2 - MatchDigits) .. "<font color=\"#" .. v6 .. "\">" .. s2:sub(-MatchDigits) .. "</font>"
end

local _ = function(n7: number) --[[ timeText ]] -- line: 61
    return os.date("%d/%m %H:%M", n7)
end

Remotes:WaitForChild("Sync").OnClientEvent:Connect(function(arguments) -- line: 68
    -- upvalues:
    --  [1] LotteryStore_m (copy)

    LotteryStore_m.Apply(arguments)
end)
task.spawn(function() -- line: 72
    -- upvalues:
    --  [1] LotteryStore_m (copy)

    for _ = 1, 15 do
        if LotteryStore_m.HasState() then
            return
        end

        LotteryStore_m.Fetch()
        task.wait(2)
    end
end)
local t_3 = {
    Name = "LotteryMenu",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 62,
    Enabled = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}
local ScreenGui = Instance.new("ScreenGui")

for key_5, val_5 in pairs(t_3) do
    ScreenGui[key_5] = val_5
end

ScreenGui.Parent = PlayerGui
local t_4 = {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(0, 0, 0),
    BackgroundTransparency = 0.5,
    Text = "",
    AutoButtonColor = false
}
local TextButton = Instance.new("TextButton")

for key_6, val_6 in pairs(t_4) do
    TextButton[key_6] = val_6
end

TextButton.Parent = ScreenGui
local t_5 = {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(440, 580),
    BackgroundTransparency = 1
}
local Frame = Instance.new("Frame")

for key_7, val_7 in pairs(t_5) do
    Frame[key_7] = val_7
end

Frame.Parent = ScreenGui
local UIScale = Instance.new("UIScale")

for key_8, val_8 in pairs({}) do
    UIScale[key_8] = val_8
end

UIScale.Parent = Frame
local UIScale_1 = Instance.new("UIScale")

for key_9, val_9 in pairs({ Scale = 0.94 }) do
    UIScale_1[key_9] = val_9
end

UIScale_1.Parent = Frame
local t_8 = { Active = true, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color.WoodDeep }
local Frame_1 = Instance.new("Frame")

for key_10, val_10 in pairs(t_8) do
    Frame_1[key_10] = val_10
end

Frame_1.Parent = Frame
local t_9 = { CornerRadius = UDim.new(0, 14) }
local UICorner_1 = Instance.new("UICorner")

for key_11, val_11 in pairs(t_9) do
    UICorner_1[key_11] = val_11
end

UICorner_1.Parent = Frame_1
local t_10 = {
    Color = Color.WoodLine,
    Thickness = 1.5,
    Transparency = 0,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
}
local UIStroke_1 = Instance.new("UIStroke")

for key_12, val_12 in pairs(t_10) do
    UIStroke_1[key_12] = val_12
end

UIStroke_1.Parent = Frame_1
ThaiUI_m.sinkInput(Frame_1)
label(
    Frame_1,
    {
        Text = "\224\184\171\224\184\167\224\184\162",
        FontFace = ThaiUI_m.Font.Title,
        TextSize = 26,
        TextColor3 = Color.Ivory,
        Position = UDim2.fromOffset(20, 14),
        Size = UDim2.fromOffset(200, 32)
    }
)
label(
    Frame_1,
    {
        Text = ("\224\184\173\224\184\173\224\184\129\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\151\224\184\184\224\184\129 %d \224\184\153\224\184\178\224\184\151\224\184\181  \194\183  \224\185\131\224\184\154\224\184\165\224\184\176 %s \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141"):format(
            LotteryConfig_m.DrawInterval // 60,
            Fmt(LotteryConfig_m.TicketPrice)
        ),
        TextSize = 14,
        TextColor3 = Color.IvoryDim,
        Position = UDim2.fromOffset(21, 46),
        Size = UDim2.new(1, -90, 0, 20)
    }
)
local t_13 = {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -14, 0, 14),
    Size = UDim2.fromOffset(36, 36),
    BackgroundColor3 = Color.Wood,
    AutoButtonColor = false,
    FontFace = ThaiUI_m.Font.Heading,
    Text = "\195\151",
    TextSize = 24,
    TextColor3 = Color.Ivory
}
local v13 = Instance.new("TextButton")

for key_13, val_13 in pairs(t_13) do
    v13[key_13] = val_13
end

v13.Parent = Frame_1
local t_14 = { CornerRadius = UDim.new(0, 18) }
local UICorner_2 = Instance.new("UICorner")

for key_14, val_14 in pairs(t_14) do
    UICorner_2[key_14] = val_14
end

UICorner_2.Parent = v13
local t_15 = {
    Position = UDim2.fromOffset(16, 78),
    Size = UDim2.new(1, -32, 0, 104),
    BackgroundColor3 = Color.Wood
}
local Frame_2 = Instance.new("Frame")

for key_15, val_15 in pairs(t_15) do
    Frame_2[key_15] = val_15
end

Frame_2.Parent = Frame_1
local t_16 = { CornerRadius = UDim.new(0, 12) }
local UICorner_3 = Instance.new("UICorner")

for key_16, val_16 in pairs(t_16) do
    UICorner_3[key_16] = val_16
end

UICorner_3.Parent = Frame_2
label(
    Frame_2,
    {
        Text = "\224\184\173\224\184\173\224\184\129\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\185\131\224\184\153",
        TextSize = 14,
        TextColor3 = Color.IvoryDim,
        Position = UDim2.fromOffset(16, 8),
        Size = UDim2.new(1, -32, 0, 18)
    }
)
local v14 = label(
    Frame_2,
    {
        Text = "--:--",
        FontFace = ThaiUI_m.Font.Number,
        TextSize = 44,
        TextColor3 = Color.GoldBright,
        Position = UDim2.fromOffset(16, 26),
        Size = UDim2.new(0.55, 0, 0, 52)
    }
)
local v15 = label(
    Frame_2,
    {
        TextSize = 14,
        TextColor3 = Color.IvoryDim,
        TextXAlignment = Enum.TextXAlignment.Right,
        Position = UDim2.new(0.5, 0, 0, 44),
        Size = UDim2.new(0.5, -16, 0, 20)
    }
)
local t_20 = {
    Position = UDim2.new(0, 16, 1, -18),
    Size = UDim2.new(1, -32, 0, 4),
    BackgroundColor3 = Color.WoodLine,
    BorderSizePixel = 0
}
local Frame_3 = Instance.new("Frame")

for key_17, val_17 in pairs(t_20) do
    Frame_3[key_17] = val_17
end

Frame_3.Parent = Frame_2
local t_21 = { CornerRadius = UDim.new(0, 2) }
local UICorner_4 = Instance.new("UICorner")

for key_18, val_18 in pairs(t_21) do
    UICorner_4[key_18] = val_18
end

UICorner_4.Parent = Frame_3
local t_22 = { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color.Gold, BorderSizePixel = 0 }
local Frame_4 = Instance.new("Frame")

for key_19, val_19 in pairs(t_22) do
    Frame_4[key_19] = val_19
end

Frame_4.Parent = Frame_3
local t_23 = { CornerRadius = UDim.new(0, 2) }
local UICorner_5 = Instance.new("UICorner")

for key_20, val_20 in pairs(t_23) do
    UICorner_5[key_20] = val_20
end

UICorner_5.Parent = Frame_4
local t_24 = {
    Position = UDim2.fromOffset(16, 194),
    Size = UDim2.new(1, -32, 0, 36),
    BackgroundTransparency = 1
}
local Frame_5 = Instance.new("Frame")

for key_21, val_21 in pairs(t_24) do
    Frame_5[key_21] = val_21
end

Frame_5.Parent = Frame_1
local v16 = "mine"
local t_25 = {}

local function makeTab(s3: string, s4: string, n8: number, n9: number) -- line: 154
    -- upvalues:
    --  [1] Color (copy)
    --  [2] ThaiUI_m (copy)
    --  [3] Frame_5 (copy)
    --  [4] t_25 (copy)

    local t_26 = {
        Position = UDim2.new(n8, n9, 0, 0),
        Size = UDim2.new(0.5, -3, 1, 0),
        BackgroundColor3 = Color.Wood,
        AutoButtonColor = false,
        FontFace = nil,
        Text = nil,
        TextSize = 16,
        TextColor3 = nil
    }
    t_26.FontFace, t_26.Text = ThaiUI_m.Font.Heading, s4
    t_26.TextColor3 = Color.IvoryDim
    local v17 = Frame_5
    local TextButton_1 = Instance.new("TextButton")

    for key_22, val_22 in pairs(t_26) do
        TextButton_1[key_22] = val_22
    end

    TextButton_1.Parent = v17
    local t_27 = { CornerRadius = UDim.new(0, 9) }
    local UICorner_6 = Instance.new("UICorner")

    for key_23, val_23 in pairs(t_27) do
        UICorner_6[key_23] = val_23
    end

    UICorner_6.Parent = TextButton_1
    t_25[s3] = TextButton_1

    return TextButton_1
end

makeTab(
    "mine",
    "\224\185\128\224\184\165\224\184\130\224\184\151\224\184\181\224\185\136\224\184\139\224\184\183\224\185\137\224\184\173",
    0,
    0
)
makeTab(
    "results",
    "\224\184\156\224\184\165\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\162\224\185\137\224\184\173\224\184\153\224\184\171\224\184\165\224\184\177\224\184\135",
    0.5,
    3
)
local t_28 = {
    Position = UDim2.fromOffset(16, 238),
    Size = UDim2.new(1, -32, 1, -308),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Color.GoldDim,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}
local ScrollingFrame = Instance.new("ScrollingFrame")

for key_24, val_24 in pairs(t_28) do
    ScrollingFrame[key_24] = val_24
end

ScrollingFrame.Parent = Frame_1
local t_29 = { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }
local UIListLayout = Instance.new("UIListLayout")

for key_25, val_25 in pairs(t_29) do
    UIListLayout[key_25] = val_25
end

UIListLayout.Parent = ScrollingFrame
local t_30 = { PaddingRight = UDim.new(0, 6) }
local UIPadding = Instance.new("UIPadding")

for key_26, val_26 in pairs(t_30) do
    UIPadding[key_26] = val_26
end

UIPadding.Parent = ScrollingFrame
local t_31 = {
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 16, 1, -12),
    Size = UDim2.new(1, -32, 0, 50),
    BackgroundColor3 = Color.Wood
}
local Frame_6 = Instance.new("Frame")

for key_27, val_27 in pairs(t_31) do
    Frame_6[key_27] = val_27
end

Frame_6.Parent = Frame_1
local t_32 = { CornerRadius = UDim.new(0, 10) }
local UICorner_7 = Instance.new("UICorner")

for key_28, val_28 in pairs(t_32) do
    UICorner_7[key_28] = val_28
end

UICorner_7.Parent = Frame_6

for key_29, val_29 in ipairs(LotteryConfig_m.Prizes) do
    local v18 = 1 / #LotteryConfig_m.Prizes
    label(
        Frame_6,
        {
            Text = val_29.nameTh .. "  " .. val_29.descTh,
            TextSize = 12,
            TextColor3 = Color.IvoryDim,
            Position = UDim2.new(v18 * (key_29 - 1), 6, 0, 6),
            Size = UDim2.new(v18, -12, 0, 16),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd
        }
    )
    label(
        Frame_6,
        {
            Text = Fmt(val_29.amount),
            FontFace = ThaiUI_m.Font.Number,
            TextSize = 16,
            TextColor3 = Color.GoldBright,
            Position = UDim2.new(v18 * (key_29 - 1), 6, 0, 24),
            Size = UDim2.new(v18, -12, 0, 20),
            TextXAlignment = Enum.TextXAlignment.Center
        }
    )
end

local function clearContent() -- line: 192
    -- upvalues:
    --  [1] ScrollingFrame (copy)

    for _, child in ipairs(ScrollingFrame:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy()
        end
    end
end

local function emptyNote(s5: string) -- line: 198
    -- upvalues:
    --  [1] label (copy)
    --  [2] ScrollingFrame (copy)
    --  [3] Color (copy)

    label(
        ScrollingFrame,
        {
            Text = s5,
            TextSize = 15,
            TextColor3 = Color.IvoryMute,
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 70),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        }
    )
end

local function renderMine() -- line: 205
    -- upvalues:
    --  [1] clearContent (copy)
    --  [2] LotteryStore_m (copy)
    --  [3] label (copy)
    --  [4] ScrollingFrame (copy)
    --  [5] Color (copy)
    --  [6] ThaiUI_m (copy)

    clearContent()
    local v23 = LotteryStore_m.Tickets()
    local t_35 = { Text = nil, TextSize = 15, TextColor3 = nil, Size = nil, LayoutOrder = 0 }
    local v24 = #v23
    local v25 = label
    local v26 = ScrollingFrame
    t_35.Text = ("\224\184\135\224\184\167\224\184\148\224\184\153\224\184\181\224\185\137\224\184\132\224\184\184\224\184\147\224\184\161\224\184\181 %d \224\185\131\224\184\154"):format(
        v24
    )
    t_35.TextColor3 = Color.IvoryDim
    t_35.Size = UDim2.new(1, 0, 0, 22)
    v25(v26, t_35)

    if #v23 == 0 then
        label(
            ScrollingFrame,
            {
                Text = "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\171\224\184\167\224\184\162\224\185\131\224\184\153\224\184\135\224\184\167\224\184\148\224\184\153\224\184\181\224\185\137\n\224\184\139\224\184\183\224\185\137\224\184\173\224\185\132\224\184\148\224\185\137\224\184\151\224\184\181\224\185\136\224\184\158\224\185\136\224\184\173\224\184\132\224\185\137\224\184\178\224\184\163\224\185\137\224\184\178\224\184\153\224\184\138\224\184\179 \224\185\129\224\184\151\224\185\135\224\184\154 \"\224\184\171\224\184\167\224\184\162\"",
                TextSize = 15,
                TextColor3 = Color.IvoryMute,
                TextWrapped = true,
                Size = UDim2.new(1, 0, 0, 70),
                TextXAlignment = Enum.TextXAlignment.Center,
                LayoutOrder = 1
            }
        )

        return
    end

    UDim2.new(1, 0, 0, 22)

    for key_31, val_30 in ipairs(v23) do
        local t_37 = {
            LayoutOrder = key_31,
            Size = UDim2.new(1, 0, 0, 38),
            BackgroundColor3 = Color.Wood
        }
        local v30 = ScrollingFrame
        local Frame_7 = Instance.new("Frame")

        for key_32, val_31 in pairs(t_37) do
            Frame_7[key_32] = val_31
        end

        Frame_7.Parent = v30
        local t_38 = { CornerRadius = UDim.new(0, 9) }
        local UICorner_8 = Instance.new("UICorner")

        for key_33, val_32 in pairs(t_38) do
            UICorner_8[key_33] = val_32
        end

        UICorner_8.Parent = Frame_7
        label(
            Frame_7,
            {
                Text = tostring(key_31),
                TextSize = 14,
                TextColor3 = Color.IvoryMute,
                Position = UDim2.fromOffset(12, 0),
                Size = UDim2.fromOffset(34, 38)
            }
        )
        label(
            Frame_7,
            {
                Text = val_30,
                FontFace = ThaiUI_m.Font.Number,
                TextSize = 22,
                TextColor3 = Color.Ivory,
                Position = UDim2.fromOffset(50, 0),
                Size = UDim2.new(1, -60, 1, 0)
            }
        )
    end
end

local function renderResults() -- line: 233
    -- upvalues:
    --  [1] clearContent (copy)
    --  [2] LotteryStore_m (copy)
    --  [3] emptyNote (copy)
    --  [4] label (copy)
    --  [5] ScrollingFrame (copy)
    --  [6] Fmt (copy)
    --  [7] Color (copy)
    --  [8] ThaiUI_m (copy)

    clearContent()
    local t_41 = {}

    for _, val_33 in ipairs(LotteryStore_m.Recent()) do
        local t_42 = { r = val_33.r, n = val_33.n, at = val_33.at }
        t_41[val_33.r] = t_42
    end

    for _, val_34 in ipairs(LotteryStore_m.History()) do
        local v35 = t_41[val_34.r] or { r = val_34.r, n = val_34.w, at = val_34.at }
        v35.mine = val_34
        t_41[val_34.r] = v35
    end

    local t_43 = {}

    for _, val_35 in pairs(t_41) do
        table.insert(t_43, val_35)
    end

    table.sort(t_43, function(arg2, arg3) -- line: 247
        return arg2.r > arg3.r
    end)

    if #t_43 == 0 then
        emptyNote(
            "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\156\224\184\165\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\162\224\185\137\224\184\173\224\184\153\224\184\171\224\184\165\224\184\177\224\184\135"
        )

        return
    end

    local v37 = LotteryStore_m.TotalWon()

    if v37 > 0 then
        label(
            ScrollingFrame,
            {
                Text = "\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\170\224\184\176\224\184\170\224\184\161\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148  +" .. Fmt(
                    v37
                ) .. " \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141",
                TextSize = 15,
                TextColor3 = Color.JadeBright,
                Size = UDim2.new(1, 0, 0, 22),
                LayoutOrder = 0
            }
        )
    end

    local v43, v44

    for key_37, val_36 in ipairs(t_43) do
        local t_45 = {
            LayoutOrder = key_37,
            Size = UDim2.new(1, 0, 0, 62),
            BackgroundColor3 = Color.Wood
        }
        local v40 = ScrollingFrame
        local Frame_8 = Instance.new("Frame")

        for key_38, val_37 in pairs(t_45) do
            Frame_8[key_38] = val_37
        end

        Frame_8.Parent = v40
        local t_46 = { CornerRadius = UDim.new(0, 10) }
        local UICorner_9 = Instance.new("UICorner")

        for key_39, val_38 in pairs(t_46) do
            UICorner_9[key_39] = val_38
        end

        UICorner_9.Parent = Frame_8
        label(
            Frame_8,
            {
                Text = "\224\184\135\224\184\167\224\184\148 " .. os.date("%d/%m %H:%M", val_36.at),
                TextSize = 13,
                TextColor3 = Color.IvoryMute,
                Position = UDim2.fromOffset(12, 6),
                Size = UDim2.new(0.5, 0, 0, 16)
            }
        )
        label(
            Frame_8,
            {
                Text = val_36.n,
                FontFace = ThaiUI_m.Font.Number,
                TextSize = 22,
                TextColor3 = Color.GoldBright,
                Position = UDim2.fromOffset(12, 22),
                Size = UDim2.new(0.6, 0, 0, 34)
            }
        )

        if not val_36.mine then
            v43 = "\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\139\224\184\183\224\185\137\224\184\173"
            v44 = Color.IvoryMute
        elseif val_36.mine.total > 0 then
            v43 = ("\224\184\150\224\184\185\224\184\129\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\n+%s"):format(
                Fmt(val_36.mine.total)
            )
            v44 = Color.JadeBright
        else
            v43 = ("\224\185\132\224\184\161\224\185\136\224\184\150\224\184\185\224\184\129\n(\224\184\139\224\184\183\224\185\137\224\184\173 %d \224\185\131\224\184\154)"):format(
                val_36.mine.c or 0
            )
            v44 = Color.IvoryDim
        end

        label(
            Frame_8,
            {
                Text = v43,
                TextSize = 14,
                TextColor3 = v44,
                TextXAlignment = Enum.TextXAlignment.Right,
                Position = UDim2.new(0.55, 0, 0, 0),
                Size = UDim2.new(0.45, -12, 1, 0)
            }
        )
    end
end

local function renderTab() -- line: 286
    -- upvalues:
    --  [1] t_25 (copy)
    --  [2] v16 (ref)
    --  [3] Color (copy)
    --  [4] renderMine (copy)
    --  [5] renderResults (copy)

    for key_40, val_39 in pairs(t_25) do
        local v46 = if key_40 ~= v16 then false else true
        local v47 = v46 and Color.WoodLight or Color.Wood
        val_39.BackgroundColor3 = v47
        v47 = v46 and Color.GoldBright or Color.IvoryDim
        val_39.TextColor3 = v47
    end

    if v16 == "mine" then
        renderMine()

        return
    end

    renderResults()
end

for key_41, val_40 in pairs(t_25) do
    val_40.Activated:Connect(function() -- line: 295
        -- upvalues:
        --  [1] ShopSfx_m (copy)
        --  [2] v16 (ref)
        --  [3] key_41 (copy)
        --  [4] ScrollingFrame (copy)
        --  [5] renderTab (copy)

        ShopSfx_m.Play("Click")
        v16 = key_41
        ScrollingFrame.CanvasPosition = Vector2.zero
        renderTab()
    end)
end

local v48 = false

local function updateTimer() -- line: 305
    -- upvalues:
    --  [1] LotteryStore_m (copy)
    --  [2] v14 (copy)
    --  [3] v15 (copy)
    --  [4] Color (copy)
    --  [5] Frame_4 (copy)
    --  [6] LotteryConfig_m (copy)

    if not LotteryStore_m.HasState() then
        v14.Text = "--:--"
        v15.Text = "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\130\224\184\171\224\184\165\224\184\148\224\184\130\224\185\137\224\184\173\224\184\161\224\184\185\224\184\165..."

        return
    end

    local v49 = LotteryStore_m.Remaining()
    local ceiling = math.ceil(v49)
    v14.Text = ("%02d:%02d"):format(ceiling // 60, ceiling % 60)
    v15.Text = "\224\184\135\224\184\167\224\184\148\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155 " .. os.date(
        "%H:%M",
        LotteryStore_m.NextDrawAt() - (LotteryStore_m.ServerNow() - os.time())
    )

    if LotteryStore_m.IsLocked() then
        v14.TextColor3 = Color.DangerSoft
    else
        v14.TextColor3 = Color.GoldBright
    end

    Frame_4.Size = UDim2.fromScale(math.clamp(1 - v49 / LotteryConfig_m.DrawInterval, 0, 1), 1)
end

local v57 = 0

local function openMenu() -- line: 324
    -- upvalues:
    --  [1] v48 (ref)
    --  [2] v16 (ref)
    --  [3] UIScale (copy)
    --  [4] renderTab (copy)
    --  [5] updateTimer (copy)
    --  [6] ShopSfx_m (copy)
    --  [7] ScreenGui (copy)
    --  [8] TextButton (copy)
    --  [9] UIScale_1 (copy)
    --  [10] TweenService (copy)
    --  [11] LotteryStore_m (copy)
    --  [12] v57 (ref)

    if v48 then
        return
    end

    v48 = true
    v16 = "mine"
    local CurrentCamera_1 = workspace.CurrentCamera

    if CurrentCamera_1 then
        local ViewportSize_1 = CurrentCamera_1.ViewportSize
        UIScale.Scale = math.clamp(
            math.min(ViewportSize_1.X / 464, ViewportSize_1.Y / 604),
            0.45,
            1.1
        )
    end

    renderTab()
    updateTimer()
    ShopSfx_m.Play("Open")
    ScreenGui.Enabled = true
    TextButton.BackgroundTransparency = 1
    UIScale_1.Scale = 0.94
    TweenService:Create(TextButton, TweenInfo.new(0.2), { BackgroundTransparency = 0.5 }):Play()
    TweenService:Create(
        UIScale_1,
        TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        { Scale = 1 }
    ):Play()
    task.spawn(LotteryStore_m.Fetch)
    v57 += 1
    local v63 = v57
    task.spawn(function() -- line: 340
        -- upvalues:
        --  [1] v48 (ref)
        --  [2] v57 (ref)
        --  [3] v63 (copy)
        --  [4] updateTimer (ref)

        while true do
            if not v48 or v57 ~= v63 then
                break
            end

            updateTimer()
            task.wait(0.25)
        end
    end)
end

local function closeMenu() -- line: 348
    -- upvalues:
    --  [1] v48 (ref)
    --  [2] v57 (ref)
    --  [3] ShopSfx_m (copy)
    --  [4] TweenService (copy)
    --  [5] TextButton (copy)
    --  [6] ScreenGui (copy)

    if not v48 then
        return
    end

    v48 = false
    v57 += 1
    ShopSfx_m.Play("Close")
    TweenService:Create(TextButton, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
    task.delay(0.16, function() -- line: 354
        -- upvalues:
        --  [1] v48 (ref)
        --  [2] ScreenGui (ref)

        if not v48 then
            ScreenGui.Enabled = false
        end
    end)
end

v13.Activated:Connect(closeMenu)
TextButton.Activated:Connect(closeMenu)
LotteryStore_m.Changed:Connect(function() -- line: 361
    -- upvalues:
    --  [1] v48 (ref)
    --  [2] renderTab (copy)

    if v48 then
        renderTab()
    end
end)

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 365
        -- upvalues:
        --  [1] UIScale (copy)

        local CurrentCamera_2 = workspace.CurrentCamera

        if not CurrentCamera_2 then
            return
        end

        local ViewportSize_3 = CurrentCamera_2.ViewportSize
        UIScale.Scale = math.clamp(
            math.min(ViewportSize_3.X / 464, ViewportSize_3.Y / 604),
            0.45,
            1.1
        )
    end)
end

v13 = LocalPlayer:FindFirstChild("MenuCommand") or LocalPlayer:WaitForChild("MenuCommand", 30)

if v13 then
    v13.Event:Connect(function(arguments_1) -- line: 374
        -- upvalues:
        --  [1] v48 (ref)
        --  [2] closeMenu (copy)
        --  [3] openMenu (copy)

        if arguments_1 == "lottery" then
            if v48 then
                closeMenu()

                return
            end

            openMenu()
        end
    end)
end

local t_50 = {
    Name = "LotteryAnnounce",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 70,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}
local ScreenGui_1 = Instance.new("ScreenGui")

for key_42, val_41 in pairs(t_50) do
    ScreenGui_1[key_42] = val_41
end

ScreenGui_1.Parent = PlayerGui
local v67 = 0

local function showResult(arg5) -- line: 391
    -- upvalues:
    --  [1] LotteryConfig_m (copy)
    --  [2] v67 (ref)
    --  [3] ScreenGui_1 (copy)
    --  [4] Color (copy)
    --  [5] Fmt (copy)
    --  [6] PlayerGui (copy)
    --  [7] label (copy)
    --  [8] ThaiUI_m (copy)
    --  [9] v6 (copy)
    --  [10] ShopSfx_m (copy)
    --  [11] TweenService (copy)

    if type(arg5) ~= "table" or not LotteryConfig_m.IsValidNumber(arg5.number) then
        return
    end

    local Mine = arg5.mine
    local v68 = Mine and Mine.total and Mine.total > 0

    if arg5.late and not v68 then
        return
    end

    v67 += 1
    local v69 = v67
    ScreenGui_1:ClearAllChildren()
    local v70 = arg5.winners or {}
    local v71 = nil
    local v72 = Color.IvoryDim

    if Mine then
        if v68 then
            v71 = ("\240\159\142\137 \224\184\150\224\184\185\224\184\129\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165 +%s \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141"):format(
                Fmt(Mine.total)
            )
            v72 = Color.JadeBright
        else
            v71 = ("\224\185\132\224\184\161\224\185\136\224\184\150\224\184\185\224\184\129\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165 (\224\184\139\224\184\183\224\185\137\224\184\173 %d \224\185\131\224\184\154)"):format(
                Mine.count or 0
            )
        end
    elseif #v70 > 0 then
        local v73 = v70[1]
        v71 = ("\224\184\156\224\184\185\224\185\137\224\185\130\224\184\138\224\184\132\224\184\148\224\184\181: %s +%s"):format(
            tostring(v73.name),
            Fmt(v73.total or 0)
        )

        if #v70 > 1 then
            v71 = v71 .. (" \224\185\129\224\184\165\224\184\176\224\184\173\224\184\181\224\184\129 %d \224\184\132\224\184\153"):format(
                #v70 - 1
            )
        end
    end

    v70 = if not v71 then 36 else 52
    local t_51 = {
        Name = "Toast",
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 66),
        Size = UDim2.fromOffset(230, v70),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.45,
        Text = "",
        AutoButtonColor = false
    }
    local v76 = ScreenGui_1
    local TextButton_2 = Instance.new("TextButton")

    for key_43, val_42 in pairs(t_51) do
        TextButton_2[key_43] = val_42
    end

    TextButton_2.Parent = v76
    local v77 = { CornerRadius = UDim.new(0, 8) }
    local UICorner_10 = Instance.new("UICorner")

    for key_44, val_43 in pairs(v77) do
        UICorner_10[key_44] = val_43
    end

    UICorner_10.Parent = TextButton_2
    local v78 = v68 and Color.Gold or Color.WoodLine
    v77 = if not v68 then 1 else 1.5
    local v79 = if not v68 then 0.4 else 0
    local t_58 = {
        Color = v78,
        Thickness = v77,
        Transparency = v79 or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    }
    local UIStroke_2 = Instance.new("UIStroke")

    for key_45, val_44 in pairs(t_58) do
        UIStroke_2[key_45] = val_44
    end

    UIStroke_2.Parent = TextButton_2
    v70 = Instance.new("UIScale")

    for key_46, val_45 in pairs({ Scale = 0.85 }) do
        v70[key_46] = val_45
    end

    v70.Parent = TextButton_2
    local t_53 = {}

    local function place() -- line: 432
        -- upvalues:
        --  [1] PlayerGui (ref)
        --  [2] ScreenGui_1 (ref)
        --  [3] TextButton_2 (copy)

        local TimeHud = PlayerGui:FindFirstChild("TimeHud")
        local v81 = TimeHud

        if v81 then
            v81 = TimeHud:FindFirstChild("Plaque")
        end

        if v81 and v81:IsA("GuiObject") and TimeHud.Enabled then
            local AbsolutePosition = v81.AbsolutePosition
            local AbsoluteSize = v81.AbsoluteSize
            local AbsolutePosition_1 = ScreenGui_1.AbsolutePosition
            TextButton_2.Position = UDim2.fromOffset(
                AbsolutePosition.X - AbsolutePosition_1.X + AbsoluteSize.X / 2,
                AbsolutePosition.Y - AbsolutePosition_1.Y + AbsoluteSize.Y + 2
            )

            return
        end

        TextButton_2.Position = UDim2.new(0.5, 0, 0, 66)
    end

    place()
    local TimeHud_1 = PlayerGui:FindFirstChild("TimeHud")
    local v84 = TimeHud_1

    if v84 then
        v84 = TimeHud_1:FindFirstChild("Plaque")
    end

    if v84 then
        table.insert(t_53, v84:GetPropertyChangedSignal("AbsolutePosition"):Connect(place))
        table.insert(t_53, v84:GetPropertyChangedSignal("AbsoluteSize"):Connect(place))
    end

    label(
        TextButton_2,
        {
            Text = "\240\159\142\159\239\184\143 \224\184\156\224\184\165\224\184\171\224\184\167\224\184\162",
            TextSize = 11,
            TextColor3 = Color.IvoryDim,
            Position = UDim2.fromOffset(8, 4),
            Size = UDim2.fromOffset(62, 26)
        }
    )
    local v87 = label(
        TextButton_2,
        {
            Text = "",
            RichText = true,
            FontFace = ThaiUI_m.Font.Number,
            TextSize = 18,
            TextColor3 = Color.Ivory,
            Position = UDim2.fromOffset(66, 4),
            Size = UDim2.new(1, -74, 0, 26),
            TextXAlignment = Enum.TextXAlignment.Right
        }
    )

    local function renderDigits(n10: number) -- line: 462
        -- upvalues:
        --  [1] arg5 (copy)
        --  [2] LotteryConfig_m (ref)
        --  [3] v6 (ref)
        --  [4] v87 (copy)

        local Number = arg5.number
        local v88 = LotteryConfig_m.DigitCount - 2
        local t_56 = {}

        for index_1 = 1, LotteryConfig_m.DigitCount do
            local v89 = n10 >= index_1 and Number:sub(index_1, index_1) or "\226\128\162"

            if v88 <= index_1 then
                v89 = "<font color=\"#" .. v6 .. "\">" .. v89 .. "</font>"
            end

            t_56[index_1] = v89
        end

        v87.Text = table.concat(t_56)
    end

    renderDigits(0)
    local v92 = v71

    if v92 then
        local t_57 = {
            Text = v71,
            TextSize = 12,
            TextColor3 = v72,
            TextTransparency = 1,
            Position = UDim2.fromOffset(8, 30),
            Size = UDim2.new(1, -16, 0, 18),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd,
            FontFace = nil
        }
        local v93 = label
        t_57.FontFace = v68 and ThaiUI_m.Font.BodyBold or ThaiUI_m.Font.Body
        v92 = v93(TextButton_2, t_57)
    end

    ShopSfx_m.Play("Open")
    local v95 = TweenService
    local tweenInfo_3 = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    v95:Create(v70, tweenInfo_3, { Scale = 1 }):Play()

    function v72() --[[ close ]] -- line: 487
        -- upvalues:
        --  [1] v67 (ref)
        --  [2] v69 (copy)
        --  [3] t_53 (copy)
        --  [4] TweenService (ref)
        --  [5] v70 (copy)
        --  [6] TextButton_2 (copy)

        if v67 ~= v69 then
            return
        end

        v67 += 1

        for _, val_46 in ipairs(t_53) do
            val_46:Disconnect()
        end

        TweenService:Create(v70, TweenInfo.new(0.2), { Scale = 0.85 }):Play()
        task.delay(0.2, function() -- line: 492
            -- upvalues:
            --  [1] TextButton_2 (ref)

            if TextButton_2.Parent then
                TextButton_2:Destroy()
            end
        end)
    end

    TextButton_2.Activated:Connect(v72)
    task.spawn(function() -- line: 497
        -- upvalues:
        --  [1] LotteryConfig_m (ref)
        --  [2] v67 (ref)
        --  [3] v69 (copy)
        --  [4] renderDigits (copy)
        --  [5] ShopSfx_m (ref)
        --  [6] v92 (copy)
        --  [7] TweenService (ref)
        --  [8] v68 (copy)
        --  [9] v70 (copy)
        --  [10] v72 (copy)

        for index_2 = 1, LotteryConfig_m.DigitCount do
            if v67 ~= v69 then
                return
            end

            renderDigits(index_2)
            ShopSfx_m.Play("Tick")
            task.wait(0.15)
        end

        if v67 ~= v69 then
            return
        end

        if v92 then
            TweenService:Create(v92, TweenInfo.new(0.25), { TextTransparency = 0 }):Play()
        end

        if v68 then
            ShopSfx_m.Play("Win")
            task.delay(0.35, ShopSfx_m.Play, "Sell")
            v70.Scale = 1.12
            TweenService:Create(
                v70,
                TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                { Scale = 1 }
            ):Play()
        end

        task.wait(if not v68 then 6 else 10)
        v72()
    end)
end

Remotes:WaitForChild("Result").OnClientEvent:Connect(showResult)
