local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v2:WaitForChild("Shared")
local v_u_5 = require(v4.Net)
local v_u_6 = require(v4.Road)
local v_u_7 = require(v4.Shop)
local v_u_8 = require(v4.FirstFive)
local v_u_9 = require(script.Parent.UIKit)
local v_u_10 = require(script.Parent.ProgressHud)
local v_u_11 = require(script.Parent.ShopIcons)
local v_u_12 = require(script.Parent.Sfx)
local v_u_13 = require(script.Parent.FriendInvite)
local v_u_14 = require(script.Parent.SocialAsks)
local v_u_15 = require(script.Parent.UpdateBanner)
local v_u_16 = require(script.Parent.RingFx)
local v_u_17 = v_u_9.C
local v_u_18 = v_u_9.M
local _ = v_u_9.MIN_TEXT
local _ = v_u_16.DIAL
local v_u_19 = {}
local v_u_20 = nil
local v_u_21 = nil
local v_u_22 = 0
local v_u_23 = v_u_16.scaled
local v_u_24 = v_u_16.chip
function v_u_19.start() -- name: start
    -- upvalues: (copy) v_u_1, (copy) v_u_9, (ref) v_u_20, (ref) v_u_21
    local v25 = v_u_1.LocalPlayer
    local v26, v27 = v_u_9.screen("FirstCard", 5, "safe", v25:WaitForChild("PlayerGui"))
    v_u_20 = v26
    v_u_21 = v27
    v_u_20.Enabled = false
    v_u_9.freeMouseWhile(v_u_20)
end
function v_u_19.isOpen() -- name: isOpen
    -- upvalues: (ref) v_u_20
    local v28
    if v_u_20 == nil then
        v28 = false
    else
        v28 = v_u_20.Enabled
    end
    return v28
end
function v_u_19.close() -- name: close
    -- upvalues: (ref) v_u_22, (ref) v_u_20, (ref) v_u_21
    v_u_22 = v_u_22 + 1
    if v_u_20 then
        v_u_20.Enabled = false
        for _, v29 in v_u_21:GetChildren() do
            if not v29:IsA("GuiObject") then
                continue
            end
            v29:Destroy()
        end
    end
end
function v_u_19.open(p_u_30) -- name: open
    -- upvalues: (copy) v_u_19, (ref) v_u_22, (ref) v_u_20, (copy) v_u_5, (copy) v_u_8, (copy) v_u_14, (copy) v_u_9, (ref) v_u_21, (copy) v_u_23, (copy) v_u_18, (copy) v_u_16, (copy) v_u_17, (copy) v_u_15, (copy) v_u_12, (copy) v_u_1, (copy) v_u_6, (copy) v_u_10, (copy) v_u_13, (copy) v_u_7, (copy) v_u_11, (copy) v_u_24, (copy) v_u_3
    v_u_19.close()
    local v_u_31 = v_u_22
    local function v_u_33() -- name: live
        -- upvalues: (copy) v_u_31, (ref) v_u_22, (copy) p_u_30
        local v32
        if v_u_31 == v_u_22 then
            v32 = p_u_30.alive()
        else
            v32 = false
        end
        return v32
    end
    v_u_20.Enabled = true
    local v_u_34 = "card"
    task.spawn(function()
        -- upvalues: (ref) v_u_5, (copy) v_u_34
        local function v36()
            -- upvalues: (ref) v_u_5, (ref) v_u_34
            local v35 = {
                ["step"] = v_u_34
            }
            v_u_5.ShopRequest:InvokeServer("firstKit", v35)
        end
        pcall(v36)
    end)
    local v_u_37 = v_u_8.straight()
    if v_u_37 then
        v_u_14.armFirstLobby()
    end
    local v38 = v_u_9.box(v_u_21, UDim2.new(1, 400, 1, 400), UDim2.fromOffset(-200, -200), nil, v_u_9.G.glass)
    v38.BackgroundTransparency = 0.4
    v38.Active = true
    local v_u_39 = v_u_9.box(v_u_21, UDim2.fromOffset(0, 46), UDim2.new(0.5, 0, 0, 12), Vector2.new(0.5, 0))
    v_u_39.ZIndex = 4
    local v_u_40, v_u_41
    if p_u_30.won then
        local v_u_42 = v_u_9.slam(v_u_39, "You win!", 46)
        v_u_40 = v_u_42.frame
        v_u_42.play(0.1)
        v_u_41 = function()
            -- upvalues: (copy) v_u_42
            return v_u_42.frame.Size.X.Offset
        end
    else
        v_u_40 = v_u_9.text(v_u_39, "Good game", 40)
        v_u_40.AutomaticSize = Enum.AutomaticSize.X
        v_u_40.Size = UDim2.fromOffset(0, 46)
        v_u_40.AnchorPoint = Vector2.new(0.5, 0.5)
        v_u_41 = function()
            -- upvalues: (ref) v_u_9, (copy) v_u_40
            return v_u_9.textWidth(v_u_40)
        end
        v_u_9.pop(v_u_23(v_u_40), v_u_18.call0, v_u_18.callPeak, v_u_18.callTime)
    end
    local v_u_43 = v_u_9.text(v_u_39, ("%*\226\128\147%*"):format(p_u_30.mine, p_u_30.theirs), 36)
    v_u_43.AutomaticSize = Enum.AutomaticSize.X
    v_u_43.Size = UDim2.fromOffset(0, 46)
    v_u_43.AnchorPoint = Vector2.new(0, 0.5)
    local function v46() -- name: lay
        -- upvalues: (ref) v_u_41, (ref) v_u_9, (copy) v_u_43, (copy) v_u_39, (ref) v_u_40
        local v44 = v_u_41()
        local v45 = v_u_9.textWidth(v_u_43)
        v_u_39.Size = UDim2.fromOffset(v44 + 14 + v45, 46)
        v_u_40.Position = UDim2.fromOffset(v44 / 2, 23)
        v_u_43.Position = UDim2.fromOffset(v44 + 14, 23)
    end
    v_u_40:GetPropertyChangedSignal(p_u_30.won and "Size" or "TextBounds"):Connect(v46)
    v_u_43:GetPropertyChangedSignal("TextBounds"):Connect(v46)
    v46()
    local v_u_47 = p_u_30.trophies0
    local v_u_48 = v_u_16.trophy(v_u_21, UDim2.new(0.5, -176, 0, 158), v_u_47)
    local v_u_49 = v_u_16.plate(v_u_21, UDim2.new(0.5, -176, 0, 248))
    local v_u_50 = v_u_16.plate(v_u_21, UDim2.new(0.5, -176, 0, 278), v_u_9.G.sub)
    local v_u_51 = v_u_16.level(v_u_21, UDim2.new(0.5, 176, 0, 158), p_u_30.xp0)
    local v_u_52 = v_u_16.plate(v_u_21, UDim2.new(0.5, 176, 0, 248))
    local v53 = v_u_9.box(v_u_21, UDim2.fromOffset(128, 42), UDim2.new(0.5, 0, 0, 158), Vector2.new(0.5, 0.5))
    v53.ZIndex = 4
    v_u_9.glassSkin(v53, "chip")
    local v54 = v_u_9.icon(v53, "coin", 30)
    v54.Position = UDim2.fromOffset(7, 6)
    v54.ZIndex = 5
    local v_u_55 = v_u_9.text(v53, "+0", 24, {
        ["font"] = v_u_9.BODY,
        ["colour"] = v_u_17.coin
    })
    v_u_55.TextXAlignment = Enum.TextXAlignment.Left
    v_u_55.Position = UDim2.fromOffset(42, 9)
    v_u_55.Size = UDim2.fromOffset(80, 26)
    v_u_55.ZIndex = 5
    local v_u_56 = v_u_23(v53)
    v_u_56.Scale = 0.001
    local v_u_57 = false
    local v_u_58 = false
    local function v_u_64() -- name: go
        -- upvalues: (ref) v_u_57, (ref) v_u_58, (copy) v_u_31, (ref) v_u_22, (copy) p_u_30, (copy) v_u_37, (ref) v_u_15, (ref) v_u_12, (ref) v_u_5, (ref) v_u_19
        if not v_u_57 and v_u_58 then
            local v59
            if v_u_31 == v_u_22 then
                v59 = p_u_30.alive()
            else
                v59 = false
            end
            if v59 then
                if v_u_37 then
                    if not v_u_15.closing() then
                        v_u_57 = true
                        v_u_12.play("tap")
                        v_u_5.DuelInput:FireServer("choice", {
                            ["pick"] = "next"
                        })
                        task.delay(1.5, function()
                            -- upvalues: (ref) v_u_31, (ref) v_u_22, (ref) p_u_30, (ref) v_u_57
                            local v60
                            if v_u_31 == v_u_22 then
                                v60 = p_u_30.alive()
                            else
                                v60 = false
                            end
                            if v60 then
                                v_u_57 = false
                            end
                        end)
                    end
                else
                    v_u_57 = true
                    v_u_12.play("tap")
                    local v_u_61 = "continue"
                    task.spawn(function()
                        -- upvalues: (ref) v_u_5, (copy) v_u_61
                        local function v63()
                            -- upvalues: (ref) v_u_5, (ref) v_u_61
                            local v62 = {
                                ["step"] = v_u_61
                            }
                            v_u_5.ShopRequest:InvokeServer("firstKit", v62)
                        end
                        pcall(v63)
                    end)
                    v_u_5.DuelInput:FireServer("leave", {})
                    v_u_19.close()
                    return
                end
            end
        end
    end
    local function v_u_66() -- name: up
        -- upvalues: (ref) v_u_57, (ref) v_u_58, (copy) v_u_31, (ref) v_u_22, (copy) p_u_30, (ref) v_u_12, (ref) v_u_5, (ref) v_u_19
        if not v_u_57 and v_u_58 then
            local v65
            if v_u_31 == v_u_22 then
                v65 = p_u_30.alive()
            else
                v65 = false
            end
            if v65 then
                v_u_57 = true
                v_u_12.play("tap")
                v_u_5.DuelInput:FireServer("leave", {})
                v_u_19.close()
                return
            end
        end
    end
    local v67 = v_u_9.glassButton(v_u_21, 220, 62, UDim2.new(0.5, 0, 0, 306), Vector2.new(0.5, 0), "volt", function()
        -- upvalues: (copy) v_u_64
        v_u_64()
    end)
    v67.hit.ZIndex = 4
    local v_u_68 = v_u_9.text(v67.face, v_u_37 and "Next match" or "Continue", 28, {
        ["colour"] = nil,
        ["shadow"] = 0,
        ["colour"] = v_u_9.G.ink
    })
    v_u_68.Size = UDim2.fromScale(1, 1)
    v_u_68.ZIndex = 5
    v_u_9.shortcut(v67, Enum.KeyCode.ButtonA, v_u_64)
    local v_u_69 = v_u_23(v67.hit)
    v_u_69.Scale = 0.001
    local v_u_70
    if v_u_37 then
        local v71 = v_u_9.glassButton(v_u_21, 44, 44, UDim2.new(1, -12, 0, 12), Vector2.new(1, 0), "disc", function()
            -- upvalues: (copy) v_u_66
            v_u_66()
        end)
        v71.hit.ZIndex = 4
        for _, v72 in { 45, -45 } do
            local v73 = v_u_9.box(v71.face, UDim2.fromOffset(20, 4), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5), Color3.new(1, 1, 1))
            v73.Rotation = v72
            v73.ZIndex = 3
            local v74 = Instance.new("UICorner")
            v74.CornerRadius = UDim.new(0.5, 0)
            v74.Parent = v73
        end
        v_u_9.shortcut(v71, Enum.KeyCode.ButtonB, v_u_66, UDim2.fromOffset(4, 8), 28)
        v_u_70 = v_u_23(v71.hit)
        v_u_70.Scale = 0.001
    else
        v_u_70 = nil
    end
    local v_u_75 = v_u_47
    task.delay(0.35, function()
        -- upvalues: (copy) v_u_31, (ref) v_u_22, (copy) p_u_30, (ref) v_u_75, (ref) v_u_1, (copy) v_u_47, (ref) v_u_8, (copy) v_u_48, (copy) v_u_33, (ref) v_u_6, (copy) v_u_49, (copy) v_u_50
        local v76
        if v_u_31 == v_u_22 then
            v76 = p_u_30.alive()
        else
            v76 = false
        end
        if not v76 then
            return
        end
        local v77 = p_u_30.road()
        local v78
        if v77 then
            local v79 = v77.after
            if type(v79) == "number" then
                v78 = v77.after
            else
                v78 = v_u_1.LocalPlayer:GetAttribute("Trophies") or v_u_47
            end
        else
            v78 = v_u_1.LocalPlayer:GetAttribute("Trophies") or v_u_47
        end
        v_u_75 = v78
        local v_u_80 = v_u_8.trophyLine(v_u_75)
        v_u_48.play(v_u_75, v_u_33, function(p81)
            -- upvalues: (ref) p_u_30, (ref) v_u_6, (ref) v_u_75, (ref) v_u_49, (ref) v_u_50, (copy) v_u_80
            if p_u_30.won or p81 ~= 0 then
                v_u_49.set(v_u_80)
            else
                local _, v82 = v_u_6.tierOf(v_u_75)
                v_u_49.set((("NO TROPHIES LOST IN %*"):format((string.upper(v82)))))
                v_u_50.set(v_u_80)
            end
        end)
    end)
    task.delay(0.9, function()
        -- upvalues: (copy) v_u_31, (ref) v_u_22, (copy) p_u_30, (ref) v_u_10, (ref) v_u_9, (copy) v_u_56, (ref) v_u_18, (copy) v_u_55, (ref) v_u_13, (ref) v_u_21, (ref) v_u_23, (copy) v_u_51, (copy) v_u_33, (copy) v_u_52, (ref) v_u_8, (ref) v_u_7, (ref) v_u_11, (ref) v_u_24, (ref) v_u_17
        local v83
        if v_u_31 == v_u_22 then
            v83 = p_u_30.alive()
        else
            v83 = false
        end
        if v83 then
            local v_u_84, v85 = v_u_10.totals()
            v_u_9.pop(v_u_56, 0.6, 1.08, v_u_18.popTime)
            local v86 = v_u_9.count
            local v87 = v_u_55
            local v88 = v85 - p_u_30.coins0
            v86(v87, math.max(v88, 0), 0.7, "+")
            local v89 = v_u_13.welcome(v_u_21, UDim2.new(0.5, 0, 0, 182))
            if v89 then
                v89.ZIndex = 4
                for _, v90 in v89:GetDescendants() do
                    if not v90:IsA("GuiObject") then
                        continue
                    end
                    v90.ZIndex = 5
                end
                v_u_9.pop(v_u_23(v89), 0.5, 1.1, v_u_18.popTime)
            end
            v_u_51.play(v_u_84, v_u_33, function()
                -- upvalues: (ref) v_u_52, (ref) v_u_8, (copy) v_u_84, (ref) v_u_7, (ref) v_u_9, (ref) v_u_21, (ref) v_u_11, (ref) v_u_24, (ref) v_u_17, (ref) v_u_23
                v_u_52.set(v_u_8.levelLine(v_u_84))
                local v91, v92 = v_u_8.nextPrize(v_u_84)
                local v93 = v_u_7.item(v91)
                if v93 then
                    local v94 = v_u_9.box(v_u_21, UDim2.fromOffset(62, 62), UDim2.new(0.5, 240, 0, 88), Vector2.new(0.5, 0.5))
                    v94.Rotation = 8
                    v94.ZIndex = 5
                    v_u_11.item(v94, 62, 62, UDim2.new(), v93, v93.kind, 12)
                    v_u_24(v94, ("LV %*"):format(v92), v_u_17.lvl, v_u_17.ink, -8).Position = UDim2.new(0.5, 0, 1, 4)
                    v_u_9.pop(v_u_23(v94), 2.2, 1, 0.38)
                end
            end)
        end
    end)
    task.delay(2.1, function()
        -- upvalues: (copy) v_u_31, (ref) v_u_22, (copy) p_u_30, (ref) v_u_58, (ref) v_u_9, (copy) v_u_69, (ref) v_u_70, (copy) v_u_37, (ref) v_u_8, (ref) v_u_24, (ref) v_u_21, (ref) v_u_17, (ref) v_u_3
        local v95
        if v_u_31 == v_u_22 then
            v95 = p_u_30.alive()
        else
            v95 = false
        end
        if v95 then
            v_u_58 = true
            v_u_9.pop(v_u_69, 0.5, 1.1, 0.3)
            if v_u_70 then
                v_u_9.pop(v_u_70, 0.5, 1.1, 0.3)
            end
            local v96 = 0
            local v97 = {}
            local v98 = p_u_30.levelUp()
            if v98 then
                local v99 = v98.rewards
                if type(v99) == "table" then
                    for _, v100 in v98.rewards do
                        if type(v100) ~= "table" or (not v100.item or v100.swapped) then
                            continue
                        end
                        v96 = v96 + 1
                        local v101 = v100.item
                        table.insert(v97, v101)
                    end
                end
            end
            local v102
            if v_u_37 then
                v102 = v_u_8.kitWords(v97)
            else
                v102 = v96 == 1 and "1 NEW ITEM!" or ("%* NEW ITEMS!"):format(v96)
            end
            if v96 > 0 and v102 then
                local v_u_103, v104 = v_u_24(v_u_21, v102, v_u_17.exit, v_u_17.frame, 4)
                v_u_103.Position = UDim2.new(0.5, 116, 0, 302)
                v_u_9.pop(v104, 0.4, 1.12, 0.3)
                local v_u_105 = os.clock()
                local v_u_106 = nil
                v_u_106 = v_u_3.RenderStepped:Connect(function()
                    -- upvalues: (copy) v_u_103, (ref) v_u_106, (copy) v_u_105
                    if v_u_103.Parent then
                        local v107 = v_u_103
                        local v108 = UDim2.new
                        local v109 = (os.clock() - v_u_105) * 4
                        v107.Position = v108(0.5, 116, 0, math.sin(v109) * 3 + 302)
                    else
                        v_u_106:Disconnect()
                    end
                end)
            end
        end
    end)
    task.spawn(function()
        -- upvalues: (copy) v_u_31, (ref) v_u_22, (copy) p_u_30, (ref) v_u_57, (copy) v_u_37, (ref) v_u_5, (ref) v_u_19, (ref) v_u_15, (copy) v_u_68
        while v_u_31 == v_u_22 do
            if not p_u_30.alive() then
                if not v_u_57 and v_u_37 then
                    local v_u_110 = "Gone"
                    task.spawn(function()
                        -- upvalues: (ref) v_u_5, (copy) v_u_110
                        local function v112()
                            -- upvalues: (ref) v_u_5, (ref) v_u_110
                            local v111 = {
                                ["straight"] = v_u_110
                            }
                            v_u_5.ShopRequest:InvokeServer("firstKit", v111)
                        end
                        pcall(v112)
                    end)
                end
                v_u_19.close()
                return
            end
            if v_u_37 then
                local v113 = v_u_15.closing() and "Updating" or "Next match"
                if v_u_68.Text ~= v113 then
                    v_u_68.Text = v113
                end
            end
            task.wait(0.2)
        end
    end)
end
return v_u_19
