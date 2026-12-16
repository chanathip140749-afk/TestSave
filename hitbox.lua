local Info = {
    Function = {
        Source = "Players.Thongtang1.PlayerScripts.LotteryClient",
        Type = "Luau function",
        Name = "showResult",
        Address = "function: 0xade69cfe1d9d4b94",
        Protos = {
            --[[ number("1"): ProtoProxy("ProtoProxy") ]]
            --[[ number("2"): ProtoProxy("ProtoProxy") ]]
            --[[ number("3"): ProtoProxy("ProtoProxy") ]]
            --[[ number("4"): ProtoProxy("ProtoProxy") ]]
        },
        Upvalues = {
            {
                LockSeconds = 8,
                Prizes = {
                    {
                        matchDigits = 10,
                        nameTh = "\xE0\xB8\xA3\xE0\xB8\xB2\xE0\xB8\x87\xE0\xB8\xA7\xE0\xB8\xB1\xE0\xB8\xA5\xE0\xB8\x97\xE0\xB8\xB5\xE0\xB9\x88 1",
                        tier = 1,
                        amount = 1000000,
                        descTh = "\xE0\xB9\x80\xE0\xB8\xA5\xE0\xB8\x82\xE0\xB8\x95\xE0\xB8\xA3\xE0\xB8\x87\xE0\xB8\x84\xE0\xB8\xA3\xE0\xB8\x9A 10 \xE0\xB8\x95\xE0\xB8\xB1\xE0\xB8\xA7"
                    },
                    {
                        matchDigits = 3,
                        nameTh = "\xE0\xB8\xA3\xE0\xB8\xB2\xE0\xB8\x87\xE0\xB8\xA7\xE0\xB8\xB1\xE0\xB8\xA5\xE0\xB8\x97\xE0\xB8\xB5\xE0\xB9\x88 2",
                        tier = 2,
                        amount = 100000,
                        descTh = "\xE0\xB9\x80\xE0\xB8\xA5\xE0\xB8\x82\xE0\xB8\x97\xE0\xB9\x89\xE0\xB8\xB2\xE0\xB8\xA2 3 \xE0\xB8\x95\xE0\xB8\xB1\xE0\xB8\xA7\xE0\xB8\x95\xE0\xB8\xA3\xE0\xB8\x87"
                    },
                    {
                        matchDigits = 2,
                        nameTh = "\xE0\xB8\xA3\xE0\xB8\xB2\xE0\xB8\x87\xE0\xB8\xA7\xE0\xB8\xB1\xE0\xB8\xA5\xE0\xB8\x97\xE0\xB8\xB5\xE0\xB9\x88 3",
                        tier = 3,
                        amount = 50000,
                        descTh = "\xE0\xB9\x80\xE0\xB8\xA5\xE0\xB8\x82\xE0\xB8\x97\xE0\xB9\x89\xE0\xB8\xB2\xE0\xB8\xA2 2 \xE0\xB8\x95\xE0\xB8\xB1\xE0\xB8\xA7\xE0\xB8\x95\xE0\xB8\xA3\xE0\xB8\x87"
                    }
                },
                RoundAt = function(arg1)
                    --[[Name: RoundAt | Line: 43
                    Upvalues: 1
                    Function Hash: ac2228561ac81216c280868eb49f835fcf3680d8185a217a32b25edc5e576698cb453522c44598a38ecaa2cc46a1ac00
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                MaxPerPurchase = 20,
                DigitCount = 10,
                Fmt = function(arg1)
                    --[[Name: Fmt | Line: 74
                    Upvalues: 0
                    Function Hash: 4a71a27cacba13b2272b8cd7d9ab54973a585571024a3eb15c3dc1b018d87831cd3bc32ecc75ad15c155c535c72abc79
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                MaxTicketsPerRound = 100,
                RecentDraws = 10,
                HistoryKeep = 20,
                DrawStoreName = "SuwanaLotteryDraws_v1",
                Evaluate = function(arg1, arg2)
                    --[[Name: Evaluate | Line: 53
                    Upvalues: 1
                    Function Hash: 7de2b799ddf6b026d3fc6f0cd2ee207b070613adcccd0007f56bc8359414d561d25c296a4ab4e8ecd4a445558f5e953b
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                DrawTimeOfRound = function(arg1)
                    --[[Name: DrawTimeOfRound | Line: 48
                    Upvalues: 1
                    Function Hash: c46d0592d4cdf9cae354cb2be4e29586e77da60fec643a45b155398a940a8b24155751d84a668ee6e8a34b8be10ef528
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                Title = "\xE0\xB8\xAB\xE0\xB8\xA7\xE0\xB8\xA2 10 \xE0\xB8\x95\xE0\xB8\xB1\xE0\xB8\xA7",
                IsValidNumber = function(arg1)
                    --[[Name: IsValidNumber | Line: 39
                    Upvalues: 1
                    Function Hash: cb3561264fc59976cc098187644c9b12d57fc8994bf62899a2b9a96ce6408e7febb9b7b5cab1c2e376c270564c39b77d
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                DrawInterval = 900,
                PrizeOf = function(arg1)
                    --[[Name: PrizeOf | Line: 65
                    Upvalues: 1
                    Function Hash: 645f1ce2ed18963759eacd99158d56e8168e732021d179ec5f3eda1b1087c55bce4e8ce9b66c8a3b30a961753fbc2c1a
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                DataStoreName = "SuwanaLottery_v1",
                TicketPrice = 2000
            },
            2,
            game:GetService("Players").LocalPlayer.PlayerGui.LotteryAnnounce,
            {
                Ember = Color3.new(0.78431373834609985, 0.47058823704719543, 0.22745098173618317),
                WoodDark = Color3.new(0.10588235408067703, 0.094117648899555206, 0.078431375324726105),
                Danger = Color3.new(0.65882354974746704, 0.25490197539329529, 0.22745098173618317),
                DangerSoft = Color3.new(0.90196079015731812, 0.58823531866073608, 0.52941179275512695),
                Ivory = Color3.new(0.90980392694473267, 0.87450981140136719, 0.78823530673980713),
                WoodBlack = Color3.new(0.039215687662363052, 0.035294119268655777, 0.031372550874948502),
                OxbloodDeep = Color3.new(0.13333334028720856, 0.054901961237192154, 0.054901961237192154),
                IvoryMute = Color3.new(0.43137255311012268, 0.3960784375667572, 0.3333333432674408),
                Parchment = Color3.new(0.90980392694473267, 0.87450981140136719, 0.78823530673980713),
                GoldDim = Color3.new(0.49411764740943909, 0.40000000596046448, 0.21960784494876862),
                Indigo = Color3.new(0.30980393290519714, 0.49803921580314636, 0.69019609689712524),
                GoldBright = Color3.new(0.90196079015731812, 0.78039216995239258, 0.48235294222831726),
                WoodDeep = Color3.new(0.062745101749897003, 0.058823529630899429, 0.050980392843484879),
                WoodLight = Color3.new(0.20000000298023224, 0.17254902422428131, 0.13725490868091583),
                Surface = Color3.new(0.10588235408067703, 0.094117648899555206, 0.078431375324726105),
                OxbloodBright = Color3.new(0.65882354974746704, 0.25490197539329529, 0.22745098173618317),
                Bronze = Color3.new(0.54117649793624878, 0.41960784792900085, 0.26666668057441711),
                Line = Color3.new(0.72549021244049072, 0.60392159223556519, 0.34509804844856262),
                MangosteenBright = Color3.new(0.54117649793624878, 0.35686275362968445, 0.65882354974746704),
                Ink = Color3.new(0.062745101749897003, 0.058823529630899429, 0.050980392843484879),
                TextDim = Color3.new(0.65882354974746704, 0.60784316062927246, 0.50980395078659058),
                Jade = Color3.new(0.36862745881080627, 0.60392159223556519, 0.41568627953529358),
                IvoryDim = Color3.new(0.65882354974746704, 0.60784316062927246, 0.50980395078659058),
                OxbloodDark = Color3.new(0.24313725531101227, 0.086274512112140656, 0.090196080505847931),
                SurfaceRaised = Color3.new(0.14509804546833038, 0.12941177189350128, 0.10588235408067703),
                Wood = Color3.new(0.14509804546833038, 0.12941177189350128, 0.10588235408067703),
                Text = Color3.new(0.90980392694473267, 0.87450981140136719, 0.78823530673980713),
                Oxblood = Color3.new(0.46274510025978088, 0.16862745583057404, 0.16862745583057404),
                GoldDeep = Color3.new(0.3490196168422699, 0.26666668057441711, 0.17254902422428131),
                GoldPale = Color3.new(0.94117647409439087, 0.87058824300765991, 0.66666668653488159),
                BronzeDeep = Color3.new(0.3490196168422699, 0.26666668057441711, 0.17254902422428131),
                WoodLine = Color3.new(0.3490196168422699, 0.26666668057441711, 0.17254902422428131),
                JadeBright = Color3.new(0.54901963472366333, 0.76862746477127075, 0.58823531866073608),
                Gold = Color3.new(0.72549021244049072, 0.60392159223556519, 0.34509804844856262),
                Mangosteen = Color3.new(0.36078432202339172, 0.20392157137393951, 0.37647059559822083),
                IndigoBright = Color3.new(0.50980395078659058, 0.67450982332229614, 0.83921569585800171),
                Accent = Color3.new(0.72549021244049072, 0.60392159223556519, 0.34509804844856262)
            },
            function(arg1)
                --[[Name: Fmt | Line: 74
                Upvalues: 0
                Function Hash: 4a71a27cacba13b2272b8cd7d9ab54973a585571024a3eb15c3dc1b018d87831cd3bc32ecc75ad15c155c535c72abc79
                LuaEncode: Unable to serialize function]]
                return
            end,
            game:GetService("Players").LocalPlayer.PlayerGui,
            function(arg1, arg2)
                --[[Name: label | Line: 37
                Upvalues: 2
                Function Hash: 4e0300d762362763e82cc8af586150283d05c521e76d413ac005ff7f60ddc116f81579dc73316b43181bc2266f2bcf63
                LuaEncode: Unable to serialize function]]
                return
            end,
            {
                tween = function(arg1, arg2, arg3)
                    --[[Name: tween | Line: 157
                    Upvalues: 1
                    Function Hash: 6af8ff43b65c52b91f66728dad0fcef1f0be7e70ac7fc9267c49f222f8471517e7a1b147b717e3eee695490365a56682
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                stroke = function(arg1, arg2, arg3, arg4)
                    --[[Name: stroke | Line: 168
                    Upvalues: 3
                    Function Hash: 6a43d11e7b1f1dcd6c29947da340d4bc72df09ab51cfdbd98a6bdee60d696134f9c2989193a22c57b480d1654b015601
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                pulse = function(arg1)
                    --[[Name: pulse | Line: 1086
                    Upvalues: 2
                    Function Hash: f15b52db36c9ecc1dc008fcfbde62b7c89e1e583af69356372895e2a2a7af44e78ba010ea3e6f3b461edc358ba9e34dd
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                corner = function(arg1, arg2)
                    --[[Name: corner | Line: 163
                    Upvalues: 2
                    Function Hash: 62484ed53e3ea7b63ca788440a70e39a10f1bff1146cbac631353235706a6c1f87d0e390e14254a3a04d1ca6244a2332
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                kanokCorner = function(arg1, arg2, arg3, arg4)
                    --[[Name: kanokCorner | Line: 318
                    Upvalues: 1
                    Function Hash: d8d8b9bec5801a0e6c5d4f37b652ffef7587afb1698ee3eb77e2b2262ff5ce98d2b19cba99eff02874b39de5d593f40b
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                medallion = function(arg1, arg2)
                    --[[Name: medallion | Line: 511
                    Upvalues: 5
                    Function Hash: 22130c231cd9463f6c446c5a870baa0b954b2f8f6d5bdc8f941fb167780f8eaf7f1daa5747bad6784cec92b83e528904
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                Motion = {
                    Hover = TweenInfo.new(0.15999999642372131, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0),
                    Close = TweenInfo.new(0.15999999642372131, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0),
                    Press = TweenInfo.new(0.079999998211860657, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                    Release = TweenInfo.new(0.2199999988079071, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0),
                    Select = TweenInfo.new(0.34999999403953552, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0),
                    Open = TweenInfo.new(0.2800000011920929, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0),
                    Fade = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
                },
                fit = function(arg1, arg2)
                    --[[Name: fit | Line: 212
                    Upvalues: 1
                    Function Hash: 127c4ae90c4cf6baad5b0b4b1521562ea924e2dbd77141148491a9fd86f08e29faef32856424f5cbd135d4440d5d8d41
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                title = function(arg1)
                    --[[Name: title | Line: 207
                    Upvalues: 0
                    Function Hash: caba3747924c696fc1e3181af2796087761ad822880f778e443c3e798bb864cecd2f175b8b6adfe44c0f1c878c00a510
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                popIn = function(arg1)
                    --[[Name: popIn | Line: 808
                    Upvalues: 2
                    Function Hash: 0cbaeed85d25ea859f86f1e7ab45dcc116f25756fc0627c60f8cacc1ec646a5d16cba87a31386e99d3f6461c9bee5491
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                interact = function(arg1)
                    --[[Name: interact | Line: 605
                    Upvalues: 7
                    Function Hash: 7adb24c9f006238667b1e9d9d7d4c6a1fc2df9811ac6b0902a62018988e285377126072f911745705f1eec8ff701ba74
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                divider = function(arg1, arg2)
                    --[[Name: divider | Line: 330
                    Upvalues: 2
                    Function Hash: e0b6481193b8fa094c83ca59b48c39b00ab3b61a8c7c02e39130e1d1677adb33882ca2fde6a63160772363160518aeb1
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                label = function(arg1, arg2)
                    --[[Name: label | Line: 220
                    Upvalues: 3
                    Function Hash: f4eae107d0375327676eb2a8025a9b50672f1a99b36e2d8e97e2df6707f4f65f82d8e31f6658d6ae53fd55f4af740837
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                Color = {--[[LuaEncode: Duplicate reference]]},
                sinkInput = function(arg1)
                    --[[Name: sinkInput | Line: 742
                    Upvalues: 1
                    Function Hash: b02d9ca68b3ef6b89a43426787bd67c658ce0ab8eff3c533afee07f90f265b8dc9b8775bf260a027c0b741cdd038d014
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                deco = function(arg1, arg2, arg3)
                    --[[Name: deco | Line: 178
                    Upvalues: 0
                    Function Hash: db4316d348442723c1cdf3a6fdff7f88368ecb8f77f833c398cc3dfdfb3704f230e4522768e3a14ef9bcf88703154b14
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                prajamyam = function(arg1, arg2, arg3)
                    --[[Name: prajamyam | Line: 269
                    Upvalues: 4
                    Function Hash: 916854ae2e3509d8454a2daf5c19687334297af7053e8fc68780ad7345d2270c6b41c1b30262a41f17efaa262a217a27
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                Size = {
                    Radius = 6,
                    LineTransparency = 0.55000000000000004,
                    RadiusSmall = 4,
                    PanelTransparency = 0.059999999999999998,
                    Stroke = 1,
                    Inset = 0
                },
                band = function(arg1, arg2)
                    --[[Name: band | Line: 324
                    Upvalues: 1
                    Function Hash: 0513922cca1b997cb9ab40c9229ec21e32bd86f99b7c75b1e451913b7274300f3c7b61328801b9fa92c7aaa26a666b9a
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                Rarity = {
                    Legendary = Color3.new(0.90196079015731812, 0.78039216995239258, 0.48235294222831726),
                    Common = Color3.new(0.65882354974746704, 0.60784316062927246, 0.50980395078659058),
                    Epic = Color3.new(0.54117649793624878, 0.35686275362968445, 0.65882354974746704),
                    Mythic = Color3.new(0.78431373834609985, 0.28235295414924622, 0.25098040699958801),
                    Uncommon = Color3.new(0.36862745881080627, 0.60392159223556519, 0.41568627953529358),
                    Rare = Color3.new(0.30980393290519714, 0.49803921580314636, 0.69019609689712524)
                },
                minimalSkin = function(arg1)
                    --[[Name: minimalSkin | Line: 1047
                    Upvalues: 7
                    Function Hash: e29b1a952ffb66bdbdf910b7f1ed3cd53341dba99b6e914553c9031cab7db510c5d489d7efc24995b2a7903e88b851fc
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                getFX = function()
                    --[[Name: getFX | Line: 138
                    Upvalues: 1
                    Function Hash: 3e44731d41b7442f65269a3723cccc06924cf7d7be885128233c6e59ab9d417770757861e692f836d11f754aa22c3896
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                popOut = function(arg1, arg2)
                    --[[Name: popOut | Line: 817
                    Upvalues: 2
                    Function Hash: c156e15eb0c0f8dfbbcbb3b292ba9810706aeb38a04f9aeb80d402d286afeb6b0fa80cab1f085e010888bef66b60c8f9
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                buttonColors = function(arg1)
                    --[[Name: buttonColors | Line: 551
                    Upvalues: 1
                    Function Hash: 02ea8b9f35d64662c9fec0a38cca2aa7a7849bb0488b64fe909d354717560757bec9dbe3bf8f7648af3f8e009e6536c6
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                styleButton = function(arg1, arg2)
                    --[[Name: styleButton | Line: 563
                    Upvalues: 2
                    Function Hash: d2cb90b04ef1160e5de2358a9d6c2c979ef199708864dfcb41a8a452391009ba817702ab9900128a8bed8f3f61e31f56
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                autoInteract = function(arg1)
                    --[[Name: autoInteract | Line: 721
                    Upvalues: 2
                    Function Hash: 8a137caabe77324b230191a3ec94b39b444b394d0b43093129e242ec8b90df9a001c6fb890ec3dccc6bc1ed0d672d2c3
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                Font = {
                    Number = Font.new("rbxasset://fonts/families/Merriweather.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
                    Heading = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                    Title = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                    BodyBold = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
                    Display = Font.new("rbxasset://fonts/families/Merriweather.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
                    Body = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                },
                hasLayout = function(arg1)
                    --[[Name: hasLayout | Line: 196
                    Upvalues: 0
                    Function Hash: 60543b9b87fa2162a77cb1d9e5575424347dc7d0bff52f8b1b22fb6ddfb6777d8e0109a63c0419c16a1ee32288cf420b
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                ornate = function(arg1, arg2)
                    --[[Name: ornate | Line: 424
                    Upvalues: 6
                    Function Hash: a67aec0f84ecc5fc9de8f6af5999c97519056f71ef47b9f5b89be7f394df8a8c6c88a43500f737fa9e26271c7adeb2f5
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                plaque = function(arg1, arg2, arg3)
                    --[[Name: plaque | Line: 361
                    Upvalues: 4
                    Function Hash: 2664e29a3063546b632890903c50c1ab79d5107ef43281f972999647f0585cda1f7803265e2a7b903e867ec86b8da882
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                woodGrain = function(arg1, arg2)
                    --[[Name: woodGrain | Line: 231
                    Upvalues: 2
                    Function Hash: c1b1c82314c363c7013d7ba34fb1a537eecfbf8638a6269d15c6ad9157014c765f6dca30795601a515e406871aaa603b
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                decorate = function(arg1, arg2)
                    --[[Name: decorate | Line: 461
                    Upvalues: 4
                    Function Hash: 186fc884bc38d2ff45240845aa14acbb732f51a711e6f3ee77cd4df321a6c04a5ac277aa755ca7c460a4ff22e93fbe55
                    LuaEncode: Unable to serialize function]]
                    return
                end,
                new = function(arg1, arg2, arg3)
                    --[[Name: new | Line: 124
                    Upvalues: 0
                    Function Hash: 963e0d0499b754b50b62b4ddfacbf994ff1d62351b7d3a67410ec7bfe3a2553f7840c88798610d1edf9a8424e98b22a0
                    LuaEncode: Unable to serialize function]]
                    return
                end
            },
            "e6c77b",
            {
                Sounds = {
                    Win = {
                        id = "1840076509",
                        speed = 1,
                        volume = 0.69999999999999996
                    },
                    Close = {
                        id = "117649901456711",
                        speed = 1.2,
                        volume = 0.40000000000000002
                    },
                    Select = {
                        id = "88442833509532",
                        speed = 1.1499999999999999,
                        volume = 0.45000000000000001
                    },
                    Open = {
                        id = "117649901456711",
                        speed = 0.84999999999999998,
                        volume = 0.5
                    },
                    Tick = {
                        id = "119393948345399",
                        speed = 1.25,
                        volume = 0.29999999999999999
                    },
                    Buy = {
                        id = "134810204798705",
                        speed = 1,
                        volume = 0.59999999999999998
                    },
                    Sell = {
                        id = "131737037329240",
                        speed = 1,
                        volume = 0.59999999999999998
                    },
                    Error = {
                        id = "117724084168887",
                        speed = 1,
                        volume = 0.5
                    },
                    Click = {
                        id = "88442833509532",
                        speed = 1,
                        volume = 0.5
                    }
                },
                Play = function(arg1)
                    --[[Name: Play | Line: 32
                    Upvalues: 3
                    Function Hash: e411a8ad90d2bba98a0d50aac0855a76a1dc8300f7a712d5cbd41a70559c520328e3679790ff292ca4a44e051d5813aa
                    LuaEncode: Unable to serialize function]]
                    return
                end
            },
            game:GetService("TweenService")
        },
        Arguments = {
            {
                number = "3263480641",
                winners = {},
                late = false,
                round = 1997131,
                at = 1797418800
            }
        },
        Constants = {
            "type",
            nil,
            "table",
            "IsValidNumber",
            "number",
            "mine",
            "total",
            "late",
            1,
            "ClearAllChildren",
            "winners",
            "IvoryDim",
            "\xF0\x9F\x8E\x89 \xE0\xB8\x96\xE0\xB8\xB9\xE0\xB8\x81\xE0\xB8\xA3\xE0\xB8\xB2\xE0\xB8\x87\xE0\xB8\xA7\xE0\xB8\xB1\xE0\xB8\xA5 +%s \xE0\xB9\x80\xE0\xB8\xAB\xE0\xB8\xA3\xE0\xB8\xB5\xE0\xB8\xA2\xE0\xB8\x8D",
            "format",
            "JadeBright",
            "\xE0\xB9\x84\xE0\xB8\xA1\xE0\xB9\x88\xE0\xB8\x96\xE0\xB8\xB9\xE0\xB8\x81\xE0\xB8\xA3\xE0\xB8\xB2\xE0\xB8\x87\xE0\xB8\xA7\xE0\xB8\xB1\xE0\xB8\xA5 (\xE0\xB8\x8B\xE0\xB8\xB7\xE0\xB9\x89\xE0\xB8\xAD %d \xE0\xB9\x83\xE0\xB8\x9A)",
            0,
            "count",
            "\xE0\xB8\x9C\xE0\xB8\xB9\xE0\xB9\x89\xE0\xB9\x82\xE0\xB8\x8A\xE0\xB8\x84\xE0\xB8\x94\xE0\xB8\xB5: %s +%s",
            "name",
            "tostring",
            nil,
            " \xE0\xB9\x81\xE0\xB8\xA5\xE0\xB8\xB0\xE0\xB8\xAD\xE0\xB8\xB5\xE0\xB8\x81 %d \xE0\xB8\x84\xE0\xB8\x99",
            "Name",
            "Toast",
            "AnchorPoint",
            "Position",
            "Size",
            "BackgroundColor3",
            "BackgroundTransparency",
            0.45000000000000001,
            "Text",
            "",
            "AutoButtonColor",
            false,
            {
                AnchorPoint = 0,
                AutoButtonColor = false,
                Name = "Toast",
                Position = 0,
                BackgroundTransparency = 0.45000000000000001,
                Text = "",
                BackgroundColor3 = 0,
                Size = 0
            },
            "Vector2",
            "new",
            nil,
            0.5,
            "UDim2",
            nil,
            "fromOffset",
            nil,
            "Color3",
            nil,
            "Instance",
            nil,
            "TextButton",
            "pairs",
            nil,
            "Parent",
            "CornerRadius",
            {
                CornerRadius = 0
            },
            "UDim",
            nil,
            "UICorner",
            "Gold",
            "WoodLine",
            1.5,
            0.40000000000000002,
            "Color",
            "Thickness",
            "Transparency",
            "ApplyStrokeMode",
            {
                Color = 0,
                Transparency = 0,
                ApplyStrokeMode = 0,
                Thickness = 0
            },
            "Enum",
            "Border",
            Enum.ApplyStrokeMode.Border,
            "UIStroke",
            "Scale",
            0.84999999999999998,
            {
                Scale = 0.84999999999999998
            },
            "UIScale",
            "TimeHud",
            "FindFirstChild",
            "Plaque",
            "AbsolutePosition",
            "GetPropertyChangedSignal",
            "Connect",
            "insert",
            nil,
            "AbsoluteSize",
            "\xF0\x9F\x8E\x9F\xEF\xB8\x8F \xE0\xB8\x9C\xE0\xB8\xA5\xE0\xB8\xAB\xE0\xB8\xA7\xE0\xB8\xA2",
            "TextSize",
            11,
            "TextColor3",
            {
                TextColor3 = 0,
                Position = 0,
                Text = "\xF0\x9F\x8E\x9F\xEF\xB8\x8F \xE0\xB8\x9C\xE0\xB8\xA5\xE0\xB8\xAB\xE0\xB8\xA7\xE0\xB8\xA2",
                TextSize = 11,
                Size = 0
            },
            "RichText",
            true,
            "FontFace",
            18,
            "TextXAlignment",
            {
                TextXAlignment = 0,
                RichText = true,
                FontFace = 0,
                TextColor3 = 0,
                Position = 0,
                Text = "",
                TextSize = 18,
                Size = 0
            },
            "Font",
            "Number",
            "Ivory",
            "Right",
            Enum.TextXAlignment.Right,
            12,
            "TextTransparency",
            "TextTruncate",
            {
                FontFace = 0,
                TextColor3 = 0,
                TextTransparency = 1,
                Text = 0,
                Position = 0,
                TextTruncate = 0,
                TextXAlignment = 0,
                TextSize = 12,
                Size = 0
            },
            "Center",
            Enum.TextXAlignment.Center,
            "AtEnd",
            Enum.TextTruncate.AtEnd,
            "BodyBold",
            "Body",
            "Play",
            "Open",
            "TweenInfo",
            nil,
            0.25,
            "EasingStyle",
            "Back",
            Enum.EasingStyle.Back,
            "EasingDirection",
            "Out",
            Enum.EasingDirection.Out,
            {
                Scale = 1
            },
            "Create",
            "Activated",
            "task",
            "spawn"
        }
    },
    Script = game:GetService("Players").LocalPlayer.PlayerScripts.LotteryClient
}
    ------------------------

local Event = game:GetService("ReplicatedStorage").Lottery.Remotes.Result
firesignal(Event.OnClientEvent, 
    {
        number = "3263480641",
        winners = {},
        late = false,
        round = 1997131,
        at = 1797418800
    }
)
--------------------


local Event = game:GetService("ReplicatedStorage").Lottery.Remotes.Result
for _, Connection in getconnections(Event.OnClientEvent) do
	local old; old = hookfunction(Connection.Function, function(...)
		print(`Intercepted (Connection) {Event.Name}.OnClientEvent`, ...)
		return old(...)
	end)
end
