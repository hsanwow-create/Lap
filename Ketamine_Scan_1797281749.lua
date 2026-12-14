local v_u_1 = game:GetService("ContextActionService")
local v_u_2 = game:GetService("Players")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("RunService")
local v_u_5 = game:GetService("TweenService")
local v_u_6 = game:GetService("UserInputService")
local v7 = v3:WaitForChild("Shared")
local v_u_8 = require(v7.Config)
local v_u_9 = require(v7.Net)
local v_u_10 = require(v7.Dev)
local v_u_11 = require(script.Parent.Hud)
local v_u_12 = require(script.Parent.State)
local v_u_13 = require(script.Parent.UIKit)
local v_u_14 = require(script.Parent.Pad)
local v_u_15 = v_u_8.Tutorial
local v_u_16 = v_u_13.C
local v17 = {}
local v18 = Enum.KeyCode
local v_u_19 = {
    ["score"] = {
        ["word"] = "Kick!",
        ["sub"] = "",
        ["phone"] = nil,
        ["keys"] = nil,
        ["pad"] = nil,
        ["phone"] = { "big" },
        ["keys"] = { "CLICK" },
        ["pad"] = { v18.ButtonR2 }
    },
    ["fake"] = {
        ["word"] = "Fake it!",
        ["sub"] = "",
        ["phone"] = nil,
        ["keys"] = nil,
        ["pad"] = nil,
        ["phone"] = { "fake" },
        ["keys"] = {
            {
                ["mouse"] = "Right"
            },
            "/",
            "SPACE"
        },
        ["pad"] = { v18.ButtonL2, "/", v18.ButtonA }
    },
    ["turn"] = {
        ["word"] = "Now kick!",
        ["sub"] = "",
        ["phone"] = nil,
        ["keys"] = nil,
        ["pad"] = nil,
        ["phone"] = { "drag", "big" },
        ["keys"] = { "MOVE MOUSE", "+", "CLICK" },
        ["pad"] = { v18.Thumbstick2, "+", v18.ButtonR2 }
    },
    ["dive"] = {
        ["word"] = "Dive!",
        ["sub"] = "Stick + save",
        ["lsub"] = "",
        ["phone"] = nil,
        ["keys"] = nil,
        ["pad"] = nil,
        ["phone"] = { "stick", "big" },
        ["keys"] = { "A / D", "+", "SPACE" },
        ["pad"] = { v18.Thumbstick1, "+", v18.ButtonA }
    },
    ["volley"] = {
        ["word"] = "Volley it!",
        ["sub"] = "When the diamond shows",
        ["phone"] = nil,
        ["keys"] = nil,
        ["pad"] = nil,
        ["phone"] = { "fake" },
        ["keys"] = { "CLICK" },
        ["pad"] = { v18.ButtonR2 }
    },
    ["back"] = {
        ["word"] = "Kick it back",
        ["sub"] = "",
        ["phone"] = nil,
        ["keys"] = nil,
        ["pad"] = nil,
        ["phone"] = { "big" },
        ["keys"] = { "CLICK" },
        ["pad"] = { v18.ButtonR2 }
    }
}
function v17.start() -- name: start
    -- upvalues: (copy) v_u_2, (copy) v_u_13, (copy) v_u_5, (copy) v_u_15, (copy) v_u_14, (copy) v_u_8, (copy) v_u_16, (copy) v_u_6, (copy) v_u_19, (copy) v_u_12, (copy) v_u_11, (copy) v_u_9, (copy) v_u_1, (copy) v_u_10, (copy) v_u_4
    local v20 = v_u_2.LocalPlayer
    local v21, v_u_22, v_u_23 = v_u_13.screen("Tutorial", 4, "safe", v20:WaitForChild("PlayerGui"))
    local v24 = Instance.new("ScreenGui")
    v24.Name = "TutorialDim"
    v24.ResetOnSpawn = false
    v24.IgnoreGuiInset = true
    v24.ScreenInsets = Enum.ScreenInsets.None
    v24.DisplayOrder = -1
    local v_u_25 = Instance.new("Frame")
    v_u_25.Size = UDim2.fromScale(1, 1)
    v_u_25.BackgroundColor3 = Color3.new(0, 0, 0)
    v_u_25.BackgroundTransparency = 1
    v_u_25.BorderSizePixel = 0
    v_u_25.Parent = v24
    v24.Parent = v20:WaitForChild("PlayerGui")
    local v_u_26 = v_u_13.G
    local v_u_27 = v_u_13.box(v_u_22, UDim2.fromOffset(#v_u_15.Steps * 26, 22), UDim2.new(0.5, 0, 0, 8), Vector2.new(0.5, 0))
    local v_u_28 = {}
    for v29 = 1, #v_u_15.Steps do
        local v30 = v_u_13.diamond(v_u_27, 13, Color3.new(1, 1, 1), 2)
        local v31 = v30:FindFirstChildOfClass("UIStroke")
        if v31 then
            v31.Color = v_u_26.ink
            v31.Transparency = 0.4
        end
        local v32 = Instance.new("UICorner")
        v32.CornerRadius = UDim.new(0, 3)
        v32.Parent = v30
        v30.Position = UDim2.fromOffset((v29 - 1) * 26 + 13, 11)
        v_u_28[v29] = v30
    end
    local v_u_33 = v_u_13.glass(v_u_22, 100, 52, UDim2.new(0.5, 0, 0, 56), Vector2.new(0.5, 0.5), "glass", 26)
    v_u_33.holder.Visible = false
    local v_u_34 = v_u_13.text(v_u_33.face, "", 36)
    v_u_34.Size = UDim2.fromScale(1, 1)
    v_u_34.ZIndex = 2
    local v_u_35 = Instance.new("UIScale")
    v_u_35.Parent = v_u_33.holder
    v_u_34:GetPropertyChangedSignal("TextBounds"):Connect(function()
        -- upvalues: (copy) v_u_33, (ref) v_u_13, (copy) v_u_34
        v_u_33.holder.Size = UDim2.fromOffset(v_u_13.textWidth(v_u_34) + 48, 52)
    end)
    local v_u_36 = v_u_13.glass(v_u_22, 40, 30, UDim2.new(0.5, 0, 0, 90), Vector2.new(0.5, 0), "chip")
    v_u_36.holder.Visible = false
    local v_u_37 = v_u_13.text(v_u_36.face, "", v_u_13.MIN_TEXT, {
        ["font"] = v_u_13.BODY
    })
    v_u_37.Size = UDim2.fromScale(1, 1)
    v_u_37.ZIndex = 2
    v_u_37:GetPropertyChangedSignal("TextBounds"):Connect(function()
        -- upvalues: (copy) v_u_36, (ref) v_u_13, (copy) v_u_37
        v_u_36.holder.Size = UDim2.fromOffset(v_u_13.textWidth(v_u_37) + 28, 30)
    end)
    local v_u_38 = v_u_13.box(v_u_22, UDim2.fromOffset(10, 34), UDim2.new(0.5, 0, 0, 90), Vector2.new(0.5, 0))
    local v_u_39 = Instance.new("UIScale")
    v_u_39.Parent = v_u_38
    local function v_u_48(p40, p41, p42) -- name: cap
        -- upvalues: (ref) v_u_14, (ref) v_u_8, (ref) v_u_13
        if typeof(p41) == "EnumItem" then
            v_u_14.glyph(p40, p41, 34).Position = UDim2.fromOffset(p42, 0)
            return 34
        end
        if type(p41) ~= "table" then
            if p41 == "+" or p41 == "/" then
                local v43 = v_u_13.text(p40, p41, 22, {
                    ["font"] = v_u_13.BODY
                })
                v43.Size = UDim2.fromOffset(20, 34)
                v43.Position = UDim2.fromOffset(p42, 0)
                return 20
            end
            local v44 = #p41 * 13 + 22
            local v45 = v_u_13.box(p40, UDim2.fromOffset(v44, 34), UDim2.fromOffset(p42, 0))
            v_u_13.glassSkin(v45, "button", 9)
            v_u_13.text(v45, p41, v_u_13.MIN_TEXT, {
                ["font"] = nil,
                ["shadow"] = 0,
                ["font"] = v_u_13.BODY
            }).Size = UDim2.fromScale(1, 1)
            return v44
        end
        local v46 = Instance.new("ImageLabel")
        v46.BackgroundTransparency = 1
        local v47 = v_u_8.Legend.Mouse[p41.mouse]
        v46.Image = "rbxassetid://" .. tostring(v47)
        v46.ScaleType = Enum.ScaleType.Fit
        v46.Size = UDim2.fromOffset(30, 40)
        v46.Position = UDim2.fromOffset(p42, -3)
        v46.Parent = p40
        return 30
    end
    local function v52(p49) -- name: ring
        -- upvalues: (ref) v_u_13, (copy) v_u_22, (ref) v_u_16
        local v50 = v_u_13.box(v_u_22, UDim2.fromOffset(p49, p49), UDim2.new(), Vector2.new(0.5, 0.5), nil, true)
        v_u_13.border(v50, 5, v_u_16.volt, Enum.LineJoinMode.Round).BorderStrokePosition = Enum.BorderStrokePosition.Outer
        local v51 = Instance.new("UIScale")
        v51.Parent = v50
        v50.Visible = false
        return v50, v51
    end
    local function v55() -- name: thumb
        -- upvalues: (ref) v_u_13, (copy) v_u_22, (ref) v_u_16
        local v53 = v_u_13.box(v_u_22, UDim2.fromOffset(26, 36), UDim2.new(), Vector2.new(0.5, 0.2), v_u_16.frame)
        local v54 = Instance.new("UICorner")
        v54.CornerRadius = UDim.new(0.45, 0)
        v54.Parent = v53
        v_u_13.border(v53, 3, v_u_16.ink)
        v53.Rotation = -24
        v53.BackgroundTransparency = 0.15
        v53.Visible = false
        return v53
    end
    local v_u_56 = {
        ["big"] = { v52(104) },
        ["fake"] = { v52(72) }
    }
    local v_u_57 = {
        ["big"] = v55(),
        ["fake"] = v55()
    }
    local v_u_58, v_u_59 = v52(64)
    v_u_58.Position = UDim2.new(0, 129, 1, -77)
    local v_u_60 = {}
    local function v_u_66(p61) -- name: setKeys
        -- upvalues: (copy) v_u_38, (copy) v_u_39, (copy) v_u_48
        for _, v62 in v_u_38:GetChildren() do
            if v62 == v_u_39 then
                continue
            end
            v62:Destroy()
        end
        local v63 = 0
        for v64, v65 in p61 do
            if v64 > 1 then
                v63 = v63 + 6
            end
            v63 = v63 + v_u_48(v_u_38, v65, v63)
        end
        v_u_38.Size = UDim2.fromOffset(v63, 34)
    end
    for v67, v68 in { -46, 46 } do
        local v69 = v_u_13.diamond(v_u_22, 14, v_u_16.volt, 3)
        v69.Position = UDim2.new(0, 129 + v68, 1, -77)
        v69.Visible = false
        v_u_60[v67] = v69
    end
    local v_u_70 = v_u_13.box(v_u_22, UDim2.fromOffset(150, 6), UDim2.new(1, -330, 1, -150), Vector2.new(0, 0.5))
    for v71 = 0, 6 do
        v_u_13.box(v_u_70, UDim2.fromOffset(12, 6), UDim2.fromOffset(v71 * 22, 0), nil, v_u_16.frame)
    end
    v_u_70.Visible = false
    local v_u_72 = v55()
    local v_u_73 = Instance.new("TextButton")
    v_u_73.AutoButtonColor = false
    v_u_73.Text = ""
    v_u_73.Size = UDim2.fromOffset(110, 36)
    v_u_73.AnchorPoint = Vector2.new(1, 0)
    v_u_73.Position = UDim2.new(1, -8, 0, 92)
    v_u_73.Parent = v_u_22
    v_u_13.glassSkin(v_u_73, "button")
    local v_u_74 = v_u_13.text(v_u_73, "Skip", v_u_13.MIN_TEXT, {
        ["font"] = v_u_13.BODY
    })
    v_u_74.Size = UDim2.fromScale(1, 1)
    local v_u_75 = v_u_14.glyph(v_u_73, Enum.KeyCode.ButtonY, 28)
    v_u_75.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_75.Position = UDim2.fromScale(0, 0.5)
    v_u_75.Visible = v_u_14.active()
    v_u_73.Visible = false
    local v_u_76 = v_u_13.box(v_u_22, UDim2.new(), UDim2.new(0.5, 0, 0, 54), Vector2.new(0.5, 0.5))
    v_u_76.Visible = false
    local v_u_77 = v_u_13.slam(v_u_76, "NICE!", 48, v_u_16.volt)
    local v_u_78 = v_u_13.text(v_u_76, "Again!", 48)
    v_u_78.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_78.Size = UDim2.fromOffset(400, 48)
    local v_u_79 = Instance.new("UIScale")
    v_u_79.Parent = v_u_78
    local v_u_80 = nil
    local v_u_81 = nil
    local v_u_82 = 0
    local v_u_83 = 0
    local v_u_84 = #v_u_15.Steps
    local v_u_85 = false
    local v_u_86
    if v_u_14.active() then
        v_u_86 = "pad"
    else
        local v87 = v_u_6:GetLastInputType()
        local v88 = v87 ~= Enum.UserInputType.Touch and ((v87 ~= Enum.UserInputType.Keyboard and not string.find(v87.Name, "Mouse") and true or false) and v_u_6.TouchEnabled)
        if v88 then
            v88 = not v_u_6.KeyboardEnabled
        end
        v_u_86 = v88 and "phone" or "keys"
    end
    local v_u_89 = 0
    local function v_u_106(p90) -- name: show
        -- upvalues: (ref) v_u_80, (ref) v_u_19, (copy) v_u_56, (copy) v_u_57, (copy) v_u_58, (copy) v_u_60, (copy) v_u_70, (copy) v_u_72, (copy) v_u_34, (copy) v_u_33, (copy) v_u_37, (copy) v_u_36, (copy) v_u_38, (ref) v_u_14, (ref) v_u_6, (ref) v_u_86, (ref) v_u_12, (ref) v_u_13, (copy) v_u_35, (ref) v_u_82, (ref) v_u_11, (ref) v_u_81, (copy) v_u_66
        v_u_80 = p90
        local v91
        if p90 then
            v91 = v_u_19[p90]
        else
            v91 = p90
        end
        for _, v92 in v_u_56 do
            v92[1].Visible = false
        end
        for _, v93 in v_u_57 do
            v93.Visible = false
        end
        v_u_58.Visible = false
        for _, v94 in v_u_60 do
            v94.Visible = false
        end
        v_u_70.Visible = false
        v_u_72.Visible = false
        v_u_34.Text = ""
        v_u_33.holder.Visible = false
        v_u_37.Text = ""
        v_u_36.holder.Visible = false
        v_u_38.Visible = false
        if v91 then
            local v95
            if v_u_14.active() then
                v95 = "pad"
            else
                local v96 = v_u_6:GetLastInputType()
                local v97 = v96 ~= Enum.UserInputType.Touch and ((v96 ~= Enum.UserInputType.Keyboard and not string.find(v96.Name, "Mouse") and true or false) and v_u_6.TouchEnabled)
                if v97 then
                    v97 = not v_u_6.KeyboardEnabled
                end
                v95 = v97 and "phone" or "keys"
            end
            local v98 = v95 == "phone"
            v_u_86 = v95
            local v99 = {}
            for _, v100 in v91.phone do
                v99[v100] = true
            end
            v_u_12.tutorialButtons = v99
            local v101 = v91.word
            v_u_34.Text = v101
            v_u_33.holder.Visible = v101 ~= ""
            v_u_13.pop(v_u_35, 0.6, 1.08, 0.3)
            if v98 then
                local v102 = v91.sub
                v_u_37.Text = v102
                v_u_36.holder.Visible = v102 ~= ""
                v_u_36.holder.Position = UDim2.new(0.5, 0, 0, 90)
                for _, v103 in v91.phone do
                    if v103 == "stick" then
                        v_u_58.Visible = true
                        v_u_60[1].Visible = v_u_82 <= 0
                        v_u_60[2].Visible = v_u_82 >= 0
                    elseif v103 == "drag" then
                        v_u_70.Visible = true
                        v_u_72.Visible = true
                    else
                        if not v_u_11.targets[v103] then
                            continue
                        end
                        v_u_56[v103][1].Visible = true
                        v_u_57[v103].Visible = true
                    end
                end
            else
                local v104
                if v95 == "pad" then
                    v104 = v91.pad
                else
                    v104 = v91.keys
                end
                v_u_66(v_u_81 and (v_u_82 ~= 0 and (v95 == "keys" and p90 == "dive")) and { v_u_82 < 0 and "A" or "D", "+", "SPACE" } or v104)
                v_u_38.Visible = true
                local v105
                if v91.lsub == nil then
                    v105 = v91.sub
                else
                    v105 = v91.lsub
                end
                v_u_37.Text = v105
                v_u_36.holder.Visible = v105 ~= ""
                v_u_36.holder.Position = UDim2.new(0.5, 0, 0, 132)
            end
        else
            return
        end
    end
    local function v_u_113() -- name: setPips
        -- upvalues: (copy) v_u_27, (ref) v_u_83, (ref) v_u_12, (copy) v_u_28, (copy) v_u_26
        local v107 = v_u_27
        local v108
        if v_u_83 > 0 then
            v108 = v_u_12.tutorial
        else
            v108 = false
        end
        v107.Visible = v108
        for v109, v110 in v_u_28 do
            local v111
            if v109 == v_u_83 then
                v111 = v_u_26.volt[2]
            else
                v111 = Color3.new(1, 1, 1)
            end
            v110.BackgroundColor3 = v111
            v110.BackgroundTransparency = v_u_83 < v109 and 0.7 or 0
            local v112
            if v109 == v_u_83 then
                v112 = UDim2.fromOffset(19, 19)
            else
                v112 = UDim2.fromOffset(13, 13)
            end
            v110.Size = v112
        end
    end
    local function v114() -- name: sendSkip
        -- upvalues: (copy) v_u_73, (ref) v_u_9
        if v_u_73.Visible then
            v_u_9.DuelInput:FireServer("tutorialSkip", {})
            v_u_73.Visible = false
        end
    end
    v_u_73.Activated:Connect(v114)
    v_u_1:BindAction("HussTutorialSkip", function(_, p115)
        -- upvalues: (copy) v_u_73, (ref) v_u_9
        if not v_u_73.Visible then
            return Enum.ContextActionResult.Pass
        end
        if p115 == Enum.UserInputState.Begin and v_u_73.Visible then
            v_u_9.DuelInput:FireServer("tutorialSkip", {})
            v_u_73.Visible = false
        end
        return Enum.ContextActionResult.Sink
    end, false, Enum.KeyCode.K, Enum.KeyCode.ButtonY)
    if v_u_10.allowed(v_u_2.LocalPlayer) then
        v_u_1:BindAction("HussDevTutorial", function(_, p116)
            -- upvalues: (ref) v_u_12, (ref) v_u_9
            if v_u_12.myKey then
                return Enum.ContextActionResult.Pass
            end
            if p116 == Enum.UserInputState.Begin then
                v_u_9.DuelInput:FireServer("devTutorial", {})
            end
            return Enum.ContextActionResult.Sink
        end, false, Enum.KeyCode.T)
    end
    v_u_12.on("tutorial", function(p117, p118)
        -- upvalues: (ref) v_u_12, (ref) v_u_83, (ref) v_u_84, (ref) v_u_85, (ref) v_u_81, (ref) v_u_5, (copy) v_u_25, (ref) v_u_80, (copy) v_u_106, (copy) v_u_56, (copy) v_u_57, (copy) v_u_58, (copy) v_u_60, (copy) v_u_70, (copy) v_u_72, (copy) v_u_34, (copy) v_u_33, (copy) v_u_37, (copy) v_u_36, (copy) v_u_38, (copy) v_u_77, (copy) v_u_78, (copy) v_u_76, (ref) v_u_89, (ref) v_u_13, (copy) v_u_79, (copy) v_u_73, (copy) v_u_74, (ref) v_u_14, (ref) v_u_6, (copy) v_u_75, (copy) v_u_113
        if v_u_12.isMyMatch(p118) and type(p117) == "table" then
            local v119 = p117.i
            v_u_83 = tonumber(v119) or v_u_83
            local v120 = p117.n
            v_u_84 = tonumber(v120) or v_u_84
            v_u_85 = p117.skip == true
            local v121 = p117.say
            if v121 ~= "hang" and v_u_81 then
                v_u_81 = nil
                v_u_5:Create(v_u_25, TweenInfo.new(0.25), {
                    ["BackgroundTransparency"] = 1
                }):Play()
                if v_u_80 then
                    v_u_106(v_u_80)
                end
            end
            if v121 == "nice" or (v121 == "again" or v121 == "done") then
                v_u_12.tutorialPlant = false
            end
            if v121 == "prompt" then
                v_u_12.tutorialNoKick = p117.step == "fake"
            elseif v121 ~= "hang" and v121 ~= "go" then
                v_u_12.tutorialNoKick = false
            end
            if v121 == "hang" then
                v_u_81 = p117.step
                v_u_5:Create(v_u_25, TweenInfo.new(0.25), {
                    ["BackgroundTransparency"] = 0.5
                }):Play()
                if p117.step == "dive" then
                    v_u_12.tutorialPlant = true
                end
                v_u_106(p117.step)
            elseif v121 == "prompt" then
                v_u_12.tutorialVolley = p117.step == "volley"
                v_u_106(p117.step)
            elseif v121 == "turn" then
                v_u_106("turn")
            elseif v121 == "nice" then
                v_u_12.tutorialVolley = false
                v_u_80 = nil
                for _, v122 in v_u_56 do
                    v122[1].Visible = false
                end
                for _, v123 in v_u_57 do
                    v123.Visible = false
                end
                v_u_58.Visible = false
                for _, v124 in v_u_60 do
                    v124.Visible = false
                end
                v_u_70.Visible = false
                v_u_72.Visible = false
                v_u_34.Text = ""
                v_u_33.holder.Visible = false
                v_u_37.Text = ""
                v_u_36.holder.Visible = false
                v_u_38.Visible = false
                v_u_77.frame.Visible = true
                v_u_78.Visible = false
                v_u_76.Visible = true
                v_u_89 = os.clock() + 1
                v_u_77.play()
            elseif v121 == "again" then
                v_u_80 = nil
                for _, v125 in v_u_56 do
                    v125[1].Visible = false
                end
                for _, v126 in v_u_57 do
                    v126.Visible = false
                end
                v_u_58.Visible = false
                for _, v127 in v_u_60 do
                    v127.Visible = false
                end
                v_u_70.Visible = false
                v_u_72.Visible = false
                v_u_34.Text = ""
                v_u_33.holder.Visible = false
                v_u_37.Text = ""
                v_u_36.holder.Visible = false
                v_u_38.Visible = false
                v_u_77.frame.Visible = false
                v_u_78.Visible = true
                v_u_76.Visible = true
                v_u_89 = os.clock() + 1
                v_u_13.pop(v_u_79, 0.4, 1.15, 0.3)
            elseif v121 == "done" then
                v_u_12.tutorialVolley = false
                v_u_80 = nil
                for _, v128 in v_u_56 do
                    v128[1].Visible = false
                end
                for _, v129 in v_u_57 do
                    v129.Visible = false
                end
                v_u_58.Visible = false
                for _, v130 in v_u_60 do
                    v130.Visible = false
                end
                v_u_70.Visible = false
                v_u_72.Visible = false
                v_u_34.Text = ""
                v_u_33.holder.Visible = false
                v_u_37.Text = ""
                v_u_36.holder.Visible = false
                v_u_38.Visible = false
                v_u_12.tutorialButtons = nil
                v_u_83 = 0
                v_u_85 = false
            end
            local v131 = v_u_73
            local v132 = v_u_85
            if v132 then
                v132 = v_u_12.tutorial
            end
            v131.Visible = v132
            local v133 = v_u_74
            local v134
            if v_u_14.active() then
                v134 = "pad"
            else
                local v135 = v_u_6:GetLastInputType()
                local v136 = v135 ~= Enum.UserInputType.Touch and ((v135 ~= Enum.UserInputType.Keyboard and not string.find(v135.Name, "Mouse") and true or false) and v_u_6.TouchEnabled)
                if v136 then
                    v136 = not v_u_6.KeyboardEnabled
                end
                v134 = v136 and "phone" or "keys"
            end
            v133.Text = v134 == "keys" and "Skip (K)" or "Skip"
            v_u_75.Visible = v_u_14.active()
            v_u_113()
        end
    end)
    v_u_12.on("windup", function(p137, p138)
        -- upvalues: (ref) v_u_12, (ref) v_u_80, (copy) v_u_56, (copy) v_u_57, (copy) v_u_58, (copy) v_u_60, (copy) v_u_70, (copy) v_u_72, (copy) v_u_34, (copy) v_u_33, (copy) v_u_37, (copy) v_u_36, (copy) v_u_38
        if v_u_12.isMyMatch(p138) and (v_u_12.isMine(p137.keeper) and (v_u_80 == "score" or (v_u_80 == "fake" or (v_u_80 == "turn" or v_u_80 == "back")))) then
            v_u_80 = nil
            for _, v139 in v_u_56 do
                v139[1].Visible = false
            end
            for _, v140 in v_u_57 do
                v140.Visible = false
            end
            v_u_58.Visible = false
            for _, v141 in v_u_60 do
                v141.Visible = false
            end
            v_u_70.Visible = false
            v_u_72.Visible = false
            v_u_34.Text = ""
            v_u_33.holder.Visible = false
            v_u_37.Text = ""
            v_u_36.holder.Visible = false
            v_u_38.Visible = false
        end
    end)
    local v_u_142 = 0
    local v_u_143 = os.clock()
    local v_u_144 = ""
    v_u_4.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_12, (ref) v_u_142, (ref) v_u_80, (ref) v_u_13, (copy) v_u_35, (copy) v_u_56, (copy) v_u_57, (copy) v_u_58, (copy) v_u_60, (copy) v_u_70, (copy) v_u_72, (copy) v_u_34, (copy) v_u_33, (copy) v_u_37, (copy) v_u_36, (copy) v_u_38, (ref) v_u_81, (ref) v_u_5, (copy) v_u_25, (copy) v_u_76, (copy) v_u_73, (copy) v_u_27, (ref) v_u_14, (ref) v_u_6, (ref) v_u_144, (copy) v_u_74, (copy) v_u_75, (ref) v_u_2, (ref) v_u_82, (copy) v_u_106, (ref) v_u_83, (ref) v_u_86, (copy) v_u_143, (copy) v_u_39, (ref) v_u_11, (copy) v_u_23, (copy) v_u_22, (copy) v_u_59, (ref) v_u_89
        local v145 = os.clock()
        if v_u_12.tutorialKickTried ~= v_u_142 then
            v_u_142 = v_u_12.tutorialKickTried
            if v_u_80 == "fake" then
                v_u_13.pop(v_u_35, 0.6, 1.08, 0.3)
            end
        end
        if not v_u_12.tutorial and v_u_80 then
            v_u_80 = nil
            for _, v146 in v_u_56 do
                v146[1].Visible = false
            end
            for _, v147 in v_u_57 do
                v147.Visible = false
            end
            v_u_58.Visible = false
            for _, v148 in v_u_60 do
                v148.Visible = false
            end
            v_u_70.Visible = false
            v_u_72.Visible = false
            v_u_34.Text = ""
            v_u_33.holder.Visible = false
            v_u_37.Text = ""
            v_u_36.holder.Visible = false
            v_u_38.Visible = false
        end
        if not v_u_12.tutorial then
            v_u_12.tutorialVolley = false
            v_u_12.tutorialPlant = false
            v_u_12.tutorialNoKick = false
            v_u_12.tutorialButtons = nil
            if v_u_81 then
                v_u_81 = nil
                v_u_5:Create(v_u_25, TweenInfo.new(0.25), {
                    ["BackgroundTransparency"] = 1
                }):Play()
            end
            if not v_u_76.Visible then
                v_u_73.Visible = false
                v_u_27.Visible = false
                return
            end
        end
        local v149
        if v_u_14.active() then
            v149 = "pad"
        else
            local v150 = v_u_6:GetLastInputType()
            local v151 = v150 ~= Enum.UserInputType.Touch and ((v150 ~= Enum.UserInputType.Keyboard and not string.find(v150.Name, "Mouse") and true or false) and v_u_6.TouchEnabled)
            if v151 then
                v151 = not v_u_6.KeyboardEnabled
            end
            v149 = v151 and "phone" or "keys"
        end
        if v149 ~= v_u_144 then
            v_u_144 = v149
            v_u_74.Text = v149 == "keys" and "Skip (K)" or "Skip"
            v_u_75.Visible = v_u_14.active()
        end
        local v152 = nil
        for _, v153 in v_u_12.balls do
            if v153.phase ~= "flight" or (v153.planKind ~= "kick" or not (v153.plan and (v153.plan.hung and v_u_12.isMine(v153.target)))) then
                continue
            end
            v152 = v153.plan
        end
        local v154 = v_u_2.LocalPlayer.Character
        local v155
        if v154 then
            v155 = v154:FindFirstChild("HumanoidRootPart")
        else
            v155 = nil
        end
        local v156 = workspace.CurrentCamera
        local v157
        if v152 and (v155 and v156) then
            local v158 = (v152.to - v155.Position):Dot(v156.CFrame.RightVector)
            v157 = math.abs(v158) < 0.5 and 0 or (v158 > 0 and 1 or -1)
        else
            v157 = 0
        end
        if v157 ~= v_u_82 then
            v_u_82 = v157
            if v_u_80 == "dive" then
                v_u_106(v_u_80)
            end
        end
        if not v_u_12.tutorial then
            v_u_73.Visible = false
        end
        local v159 = v_u_27
        local v160
        if v_u_83 > 0 then
            v160 = v_u_12.tutorial
        else
            v160 = false
        end
        v159.Visible = v160
        if v_u_80 then
            local v161
            if v_u_14.active() then
                v161 = "pad"
            else
                local v162 = v_u_6:GetLastInputType()
                local v163 = v162 ~= Enum.UserInputType.Touch and ((v162 ~= Enum.UserInputType.Keyboard and not string.find(v162.Name, "Mouse") and true or false) and v_u_6.TouchEnabled)
                if v163 then
                    v163 = not v_u_6.KeyboardEnabled
                end
                v161 = v163 and "phone" or "keys"
            end
            if v161 ~= v_u_86 then
                v_u_106(v_u_80)
            end
        end
        local v164 = v_u_81 ~= nil
        local v165 = (v145 - v_u_143) * (v164 and 8 or 5.7)
        local v166 = (v164 and 0.18 or 0.08) * math.sin(v165) + 1
        local v167 = v_u_39
        local v168
        if v164 then
            local v169 = (v145 - v_u_143) * 8
            v168 = math.sin(v169) * 0.08 + 1.25
        else
            v168 = 1
        end
        v167.Scale = v168
        for v170, v171 in v_u_56 do
            local v172 = v_u_11.targets[v170]
            if not (v171[1].Visible and v172) then
                continue
            end
            local v173 = v171[1]
            local v174 = v_u_23()
            local v175 = v172.AbsolutePosition + v172.AbsoluteSize / 2 - v_u_22.AbsolutePosition
            v173.Position = UDim2.fromOffset(v175.X / v174 + 0, v175.Y / v174 + 0)
            v171[2].Scale = v166
            local v176
            if v164 then
                local v177 = (v145 - v_u_143) * 8
                local v178 = math.sin(v177)
                v176 = math.max(v178, 0) * 7
            else
                local v179 = (v145 - v_u_143) * 5.7
                v176 = math.sin(v179) * 3
            end
            local v180 = v_u_57[v170]
            local v181 = v176 + 10
            local v182 = v_u_23()
            local v183 = v172.AbsolutePosition + v172.AbsoluteSize / 2 - v_u_22.AbsolutePosition
            v180.Position = UDim2.fromOffset(v183.X / v182 + 14, v183.Y / v182 + v181)
        end
        v_u_59.Scale = v166
        if v_u_72.Visible then
            local v184 = (v145 - v_u_143) % 1.4 / 1.4
            v_u_72.Position = UDim2.new(1, -180 - 150 * v184, 1, -146)
        end
        if v_u_76.Visible and v_u_89 < v145 then
            v_u_76.Visible = false
        end
    end)
    v21.Enabled = true
end
return v17
