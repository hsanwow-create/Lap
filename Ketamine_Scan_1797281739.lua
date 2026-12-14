local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("SocialService")
local v_u_4 = game:GetService("RunService")
local v_u_5 = game:GetService("UserInputService")
local v6 = v2:WaitForChild("Shared")
local v_u_7 = require(v6.Net)
local v_u_8 = require(v6.PartyView)
local v_u_9 = require(script.Parent.State)
local v_u_10 = require(script.Parent.Sfx)
local v_u_11 = require(script.Parent.UIKit)
local v_u_12 = require(script.Parent.GlassShop)
local v_u_13 = require(script.Parent.Admin)
local v_u_14 = require(script.Parent.SocialAsks)
local v_u_15 = require(script.Parent.Passes)
local v_u_16 = require(script.Parent.StreakCard)
local v_u_17 = require(script.Parent.ShopIcons)
local v_u_18 = v_u_11.C
local v_u_19 = v_u_11.MIN_TEXT
local v_u_20 = v_u_1.LocalPlayer
local v_u_21 = {
    ["openDrawer"] = function() end
}
local v_u_22 = nil
local v_u_23 = nil
local v_u_24 = nil
local v_u_25 = {}
local v_u_26 = {}
local function v_u_39(p27, p_u_28, p29, p30, p31, p32) -- name: headshot
    -- upvalues: (copy) v_u_18, (copy) v_u_26, (copy) v_u_1
    local v_u_33 = Instance.new("ImageLabel")
    v_u_33.Size = UDim2.fromOffset(p29, p29)
    v_u_33.Position = p30
    v_u_33.AnchorPoint = p31 or Vector2.zero
    v_u_33.BackgroundColor3 = v_u_18.well
    v_u_33.Image = v_u_26[p_u_28] or ""
    local v34 = Instance.new("UICorner")
    local v35
    if p32 then
        v35 = UDim.new(0.5, 0)
    else
        v35 = UDim.new(0, 8)
    end
    v34.CornerRadius = v35
    v34.Parent = v_u_33
    v_u_33.Parent = p27
    if not v_u_26[p_u_28] and p_u_28 > 0 then
        task.spawn(function()
            -- upvalues: (ref) v_u_1, (copy) p_u_28, (ref) v_u_26, (copy) v_u_33
            local function v36()
                -- upvalues: (ref) v_u_1, (ref) p_u_28
                return v_u_1:GetUserThumbnailAsync(p_u_28, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
            end
            local v37, v38 = pcall(v36)
            if v37 and v38 then
                v_u_26[p_u_28] = v38
                v_u_33.Image = v38
            end
        end)
    end
    return v_u_33
end
local function v_u_47(p40) -- name: doingOf
    -- upvalues: (copy) v_u_1
    local v41 = v_u_1:GetPlayerByUserId(p40)
    local v42
    if v41 then
        v42 = v41:GetAttribute("Doing")
    else
        v42 = v41
    end
    if v42 == "play" then
        if v41 then
            v41 = v41:GetAttribute("DoingEnds")
        end
        local v43
        if type(v41) == "number" and workspace:GetServerTimeNow() < v41 then
            local v44 = v41 - workspace:GetServerTimeNow()
            local v45 = math.ceil(v44)
            local v46 = math.max(v45, 0)
            v43 = " " .. string.format("%d:%02d", v46 // 60, v46 % 60)
        else
            v43 = ""
        end
        return "Playing" .. v43, true
    elseif v42 == "card" then
        return "End card", false
    elseif v42 == "search" then
        return "Finding a keeper", false
    else
        return "In lobby", false
    end
end
local function v_u_55(p48) -- name: rowDoing
    -- upvalues: (copy) v_u_47
    if typeof(p48) ~= "table" then
        return v_u_47(p48.UserId)
    end
    local v49 = p48.status == "Playing" and true or p48.status == "Vs bot"
    local v50
    if p48.len then
        local v51 = p48.status
        local v52 = p48.len - (workspace:GetServerTimeNow() - p48.t0) % p48.len
        local v53 = math.ceil(v52)
        local v54 = math.max(v53, 0)
        v50 = ("%* %*"):format(v51, (string.format("%d:%02d", v54 // 60, v54 % 60)))
    else
        v50 = p48.status
    end
    return v50, v49
end
function v_u_21.start() -- name: start
    -- upvalues: (copy) v_u_11, (copy) v_u_20, (copy) v_u_21, (copy) v_u_10, (copy) v_u_19, (copy) v_u_3, (copy) v_u_39, (copy) v_u_18, (copy) v_u_15, (copy) v_u_16, (ref) v_u_22, (copy) v_u_7, (copy) v_u_17, (copy) v_u_1, (copy) v_u_25, (ref) v_u_24, (copy) v_u_12, (copy) v_u_9, (copy) v_u_14, (copy) v_u_4, (copy) v_u_55, (copy) v_u_8, (ref) v_u_23, (copy) v_u_13, (copy) v_u_5
    local v56, v_u_57, v_u_58 = v_u_11.screen("Challenge", 4, "safe", v_u_20:WaitForChild("PlayerGui"))
    local v_u_59 = false
    function v_u_21.openDrawer()
        -- upvalues: (ref) v_u_59
        v_u_59 = true
    end
    local v_u_60 = v_u_11.G
    local _, v61 = v_u_11.screen("ChallengeDrawer", 5, "none", v_u_20:WaitForChild("PlayerGui"))
    local v_u_62 = v_u_11.box(v61, UDim2.new(0, 300, 1, 0), UDim2.fromScale(1, 0), Vector2.new(1, 0))
    v_u_62.Active = true
    v_u_62.ZIndex = 5
    local v63 = v_u_11.glass(v_u_62, 360, 100, UDim2.fromOffset(-12, -24))
    v63.holder.Size = UDim2.new(0, 360, 1, 48)
    v63.holder.ZIndex = 0
    v63.face.BackgroundTransparency = v_u_60.drawerClear
    local v64 = v_u_11.text(v_u_62, "Play with friends", 30)
    v64.Size = UDim2.fromOffset(220, 32)
    v64.Position = UDim2.fromOffset(16, 14)
    v64.TextXAlignment = Enum.TextXAlignment.Left
    v64.TextScaled = true
    local v_u_65 = v_u_59
    local v_u_66 = 0
    local function v_u_67() end
    for _, v68 in v64:GetChildren() do
        if not v68:IsA("TextLabel") then
            continue
        end
        local v69 = Instance.new("UITextSizeConstraint")
        v69.MaxTextSize = 30
        v69.Parent = v68
    end
    local v70 = v_u_11.glassButton(v_u_62, 44, 44, UDim2.fromOffset(244, 8), Vector2.zero, "disc", function()
        -- upvalues: (ref) v_u_10, (ref) v_u_65
        v_u_10.play("tap")
        v_u_65 = false
    end)
    v_u_11.shortcut(v70, Enum.KeyCode.ButtonB, function()
        -- upvalues: (ref) v_u_10, (ref) v_u_65
        v_u_10.play("tap")
        v_u_65 = false
    end, UDim2.fromOffset(2, 2), 22)
    for _, v71 in { 45, -45 } do
        local v72 = v_u_11.box(v70.face, UDim2.fromOffset(20, 4), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5), Color3.new(1, 1, 1), true)
        v72.Rotation = v71
        v72.ZIndex = 2
    end
    local v_u_73 = Instance.new("ScrollingFrame")
    v_u_73.BackgroundTransparency = 1
    v_u_73.BorderSizePixel = 0
    v_u_73.Position = UDim2.fromOffset(8, 60)
    v_u_73.Size = UDim2.new(1, -12, 1, -122)
    v_u_73.ScrollBarThickness = 4
    v_u_73.ScrollBarImageColor3 = v_u_60.sub
    v_u_73.CanvasSize = UDim2.new()
    v_u_73.AutomaticCanvasSize = Enum.AutomaticSize.Y
    v_u_73.Parent = v_u_62
    local v74 = Instance.new("UIListLayout")
    v74.SortOrder = Enum.SortOrder.LayoutOrder
    v74.Parent = v_u_73
    local v_u_75 = v_u_11.text(v_u_73, "Nobody else here yet", v_u_19, {
        ["font"] = v_u_11.BODY,
        ["colour"] = v_u_60.sub
    })
    v_u_75.Size = UDim2.new(1, 0, 0, 44)
    v_u_75.LayoutOrder = 1000000
    local v_u_76 = {
        "Your party",
        "Friends",
        "Free",
        "Playing"
    }
    local v_u_77 = {}
    for _, v78 in v_u_76 do
        local v79 = v_u_11.box(v_u_73, UDim2.new(1, -6, 0, 34), UDim2.new())
        local v80 = v_u_11.text(v79, v78, v_u_19, {
            ["colour"] = v_u_60.sub
        })
        v80.Size = UDim2.new(1, -6, 0, v_u_19 + 2)
        v80.Position = UDim2.fromOffset(6, 6)
        v80.TextXAlignment = Enum.TextXAlignment.Left
        v_u_11.box(v79, UDim2.new(1, -6, 0, 1), UDim2.fromOffset(6, 31), nil, Color3.new(1, 1, 1)).BackgroundTransparency = 0.9
        v_u_77[v78] = {
            ["frame"] = v79,
            ["word"] = v80
        }
    end
    local v85 = v_u_11.glassButton(v_u_62, 272, 46, UDim2.new(0, 14, 1, -10), Vector2.new(0, 1), "glass", function()
        -- upvalues: (ref) v_u_10, (ref) v_u_3, (ref) v_u_20
        v_u_10.play("tap")
        task.spawn(function()
            -- upvalues: (ref) v_u_3, (ref) v_u_20
            local function v81()
                -- upvalues: (ref) v_u_3, (ref) v_u_20
                return v_u_3:CanSendGameInviteAsync(v_u_20)
            end
            local v82, v83 = pcall(v81)
            if v82 and v83 then
                local function v84()
                    -- upvalues: (ref) v_u_3, (ref) v_u_20
                    v_u_3:PromptGameInvite(v_u_20)
                end
                pcall(v84)
            end
        end)
    end)
    local v86 = v_u_11.text(v85.face, "Bring a friend", 20)
    v86.Size = UDim2.fromScale(1, 1)
    v86.ZIndex = 2
    local v_u_87 = {}
    local function v_u_105(p_u_88) -- name: makeRow
        -- upvalues: (ref) v_u_11, (copy) v_u_73, (ref) v_u_39, (ref) v_u_18, (ref) v_u_19, (ref) v_u_15, (ref) v_u_16, (copy) v_u_60, (ref) v_u_10, (ref) v_u_22, (ref) v_u_7, (ref) v_u_17
        local v_u_89 = typeof(p_u_88) == "table"
        local v90 = v_u_11.box(v_u_73, UDim2.new(1, -6, 0, 56), UDim2.new())
        local v91 = v_u_39
        local v92
        if v_u_89 then
            v92 = p_u_88.head
        else
            v92 = p_u_88.UserId
        end
        local v93 = v91(v90, v92, 40, UDim2.fromOffset(6, 8), nil, true)
        local v94 = v_u_11.border(v93, 2, v_u_18.volt, Enum.LineJoinMode.Round)
        v94.Transparency = 0.25
        v94.Enabled = false
        local v95 = v_u_11.text(v90, p_u_88.DisplayName, v_u_19)
        v95.Size = UDim2.fromOffset(155, v_u_19 + 2)
        v95.Position = UDim2.fromOffset(56, 7)
        v95.TextXAlignment = Enum.TextXAlignment.Left
        v95.TextTruncate = Enum.TextTruncate.AtEnd
        local v96 = v_u_15.chip(v90, 17)
        v96.AnchorPoint = Vector2.new(0, 0.5)
        v96.Visible = false
        local v97 = v_u_16.flame(v90, 20)
        v97.frame.AnchorPoint = Vector2.new(0, 0.5)
        v97.frame.Visible = false
        local v98 = v_u_11.text(v90, "", v_u_19, {
            ["font"] = v_u_11.BODY,
            ["colour"] = v_u_60.sub
        })
        v98.Size = UDim2.fromOffset(160, v_u_19 + 2)
        v98.Position = UDim2.fromOffset(56, 30)
        v98.TextXAlignment = Enum.TextXAlignment.Left
        local v100 = v_u_11.glassButton(v90, 72, 40, UDim2.new(1, -2, 0.5, 0), Vector2.new(1, 0.5), "glass", function()
            -- upvalues: (ref) v_u_10, (copy) v_u_89, (ref) v_u_22, (copy) p_u_88, (ref) v_u_7
            v_u_10.play("tap")
            if v_u_89 then
                v_u_22 = (not v_u_22 or v_u_22.to ~= p_u_88.UserId) and {
                    ["to"] = nil,
                    ["name"] = nil,
                    ["state"] = "asking",
                    ["untilAt"] = nil,
                    ["preview"] = true,
                    ["to"] = p_u_88.UserId,
                    ["name"] = p_u_88.DisplayName,
                    ["untilAt"] = workspace:GetServerTimeNow() + 10
                } or nil
                return
            elseif v_u_22 and v_u_22.to == p_u_88.UserId then
                v_u_7.DuelInput:FireServer("challengeCancel", {})
            else
                local v99 = {
                    ["userId"] = p_u_88.UserId
                }
                v_u_7.DuelInput:FireServer("challenge", v99 or {})
            end
        end)
        local v101 = v_u_11.box(v100.face, UDim2.fromScale(1, 1), UDim2.new())
        v101.Name = "Volt"
        v_u_11.glassSkin(v101, "volt", v_u_60.buttonRadius)
        local v102 = v_u_11.text(v100.face, "Invite", v_u_19)
        v102.Size = UDim2.fromScale(1, 1)
        v102.ZIndex = 2
        local v103 = v100.face:FindFirstChildOfClass("UIStroke")
        local v104 = Instance.new("CanvasGroup")
        v104.BackgroundTransparency = 1
        v104.GroupTransparency = 0.45
        v104.Size = UDim2.fromOffset(34, 34)
        v104.AnchorPoint = Vector2.new(0.5, 0.5)
        v104.Position = UDim2.new(1, -38, 0.5, 0)
        v104.Visible = false
        v104.Parent = v90
        v_u_17.tick(v104, 34)
        return {
            ["frame"] = v90,
            ["head"] = v93,
            ["name"] = v95,
            ["vip"] = v96,
            ["flame"] = v97,
            ["status"] = v98,
            ["vs"] = v100,
            ["vsWord"] = v102,
            ["vsVolt"] = v101,
            ["vsKey"] = v103,
            ["tick"] = v104,
            ["ring"] = v94
        }
    end
    local function v_u_114() -- name: syncRows
        -- upvalues: (ref) v_u_1, (ref) v_u_20, (copy) v_u_87, (ref) v_u_25, (copy) v_u_105
        for _, v_u_106 in v_u_1:GetPlayers() do
            if v_u_106 == v_u_20 or v_u_87[v_u_106] then
                continue
            end
            if v_u_25[v_u_106.UserId] == nil and v_u_106 ~= v_u_20 then
                v_u_25[v_u_106.UserId] = false
                task.spawn(function()
                    -- upvalues: (ref) v_u_20, (copy) v_u_106, (ref) v_u_25
                    local function v107()
                        -- upvalues: (ref) v_u_20, (ref) v_u_106
                        return v_u_20:IsFriendsWith(v_u_106.UserId)
                    end
                    local v108, v109 = pcall(v107)
                    local v110 = v_u_25
                    local v111 = v_u_106.UserId
                    if v108 then
                        v108 = v109 == true
                    end
                    v110[v111] = v108
                end)
            end
            v_u_87[v_u_106] = v_u_105(v_u_106)
        end
        for v112, v113 in v_u_87 do
            if typeof(v112) ~= "Instance" or v112.Parent then
                continue
            end
            v113.frame:Destroy()
            v_u_87[v112] = nil
        end
    end
    v_u_1.PlayerAdded:Connect(v_u_114)
    v_u_1.PlayerRemoving:Connect(function()
        -- upvalues: (copy) v_u_114
        task.defer(v_u_114)
    end)
    v_u_114()
    local v_u_115, v_u_116 = v_u_11.spotCard(v_u_57, 444, 92, UDim2.new(0.5, 0, 0, 96), Vector2.new(0.5, 0))
    v_u_115.ZIndex = 6
    v_u_115.Visible = false
    local v_u_117 = nil
    local v_u_118 = v_u_11.text(v_u_116, "", 22)
    v_u_118.Size = UDim2.fromOffset(160, 24)
    v_u_118.Position = UDim2.fromOffset(78, 18)
    v_u_118.TextXAlignment = Enum.TextXAlignment.Left
    v_u_118.TextTruncate = Enum.TextTruncate.AtEnd
    local v_u_119 = v_u_11.text(v_u_116, "wants to play!", v_u_19, {
        ["colour"] = v_u_11.G.sub,
        ["font"] = v_u_11.BODY
    })
    v_u_119.Size = UDim2.fromOffset(184, v_u_19)
    v_u_119.Position = UDim2.fromOffset(78, 48)
    v_u_119.TextXAlignment = Enum.TextXAlignment.Left
    local function v120() -- name: askYes
        -- upvalues: (ref) v_u_10, (ref) v_u_24, (ref) v_u_7
        v_u_10.play("tap")
        if v_u_24 and v_u_24.preview then
            v_u_24 = nil
        else
            v_u_7.DuelInput:FireServer("answer", {
                ["yes"] = true
            } or {})
        end
    end
    local v121 = v_u_12.cardButton(v_u_116, 76, 52, UDim2.new(1, -94, 0.5, 0), Vector2.new(1, 0.5), "volt", "Yes", v_u_19, v120)
    v_u_11.shortcut(v121, Enum.KeyCode.ButtonX, v120, UDim2.fromOffset(0, 0), 26)
    v_u_12.cardButton(v_u_116, 66, 52, UDim2.new(1, -14, 0.5, 0), Vector2.new(1, 0.5), "glass", "No", v_u_19, function()
        -- upvalues: (ref) v_u_10, (ref) v_u_24, (ref) v_u_7
        v_u_10.play("tap")
        if not (v_u_24 and v_u_24.preview) then
            v_u_7.DuelInput:FireServer("answer", {
                ["yes"] = false
            } or {})
        end
        v_u_24 = nil
    end)
    local v_u_122 = v_u_11.box(v_u_116, UDim2.fromOffset(416, 4), UDim2.fromOffset(14, 82), nil, Color3.new(1, 1, 1), true)
    v_u_122.BackgroundTransparency = 0.35
    local v_u_123 = 0
    function v_u_14.blockers.challenge()
        -- upvalues: (ref) v_u_24
        return v_u_24 ~= nil
    end
    local v_u_124 = false
    v_u_4.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_9, (ref) v_u_20, (ref) v_u_65, (ref) v_u_124, (ref) v_u_66, (ref) v_u_67, (copy) v_u_62, (ref) v_u_11, (ref) v_u_24, (copy) v_u_57, (copy) v_u_58, (copy) v_u_115, (ref) v_u_123, (ref) v_u_117, (ref) v_u_39, (copy) v_u_116, (copy) v_u_118, (copy) v_u_122, (ref) v_u_22, (copy) v_u_87, (ref) v_u_55, (ref) v_u_25, (copy) v_u_77, (ref) v_u_15, (ref) v_u_16, (ref) v_u_19, (ref) v_u_8, (ref) v_u_23, (ref) v_u_18, (ref) v_u_12, (copy) v_u_60, (copy) v_u_76, (copy) v_u_75
        local v125 = v_u_9.myKey == nil and not v_u_9.menuOpen
        if v125 then
            v125 = v_u_20:GetAttribute("ProgressLoaded") == true
        end
        if v_u_65 and not v_u_124 then
            v_u_9.sideDrawer = "challenge"
        elseif v_u_65 and v_u_9.sideDrawer ~= "challenge" then
            v_u_65 = false
        end
        if not v125 then
            v_u_65 = false
            if v_u_66 > 0 then
                v_u_67()
            end
        end
        local v126 = v_u_62
        local v127
        if v125 then
            v127 = v_u_65
        else
            v127 = v125
        end
        v126.Visible = v127
        if not v_u_65 and v_u_9.sideDrawer == "challenge" then
            v_u_9.sideDrawer = nil
        end
        v_u_124 = v_u_65
        local v128 = v_u_11.freeMouse
        local v129 = "challengeDrawer"
        local v130
        if v125 then
            v130 = v_u_65
        else
            v130 = v125
        end
        v128(v129, v130)
        local v131
        if v_u_24 == nil then
            v131 = false
        else
            v131 = not v_u_24.onCard
        end
        if v131 then
            local v132 = v_u_57.Size.X.Offset / 2
            if v_u_62.Visible then
                local v133 = (v_u_62.AbsolutePosition.X - v_u_57.AbsolutePosition.X) / v_u_58() / 2
                local v134 = math.min(v132, v133)
                v132 = math.max(v134, 226)
            end
            v_u_11.setHome(v_u_115, UDim2.fromOffset(v132, 96))
            if not v_u_115.Visible then
                v_u_11.dropIn(v_u_115)
            end
        end
        v_u_115.Visible = v131
        v_u_11.freeMouse("challengeAsk", v131)
        if v131 then
            if v_u_123 ~= v_u_24.from then
                v_u_123 = v_u_24.from
                if v_u_117 then
                    v_u_117:Destroy()
                end
                v_u_117 = v_u_39(v_u_116, v_u_24.head or v_u_24.from, 56, UDim2.fromOffset(14, 18))
                v_u_118.Text = v_u_24.name
            end
            local v135 = (v_u_24.expiresAt - workspace:GetServerTimeNow()) / 10
            local v136 = math.clamp(v135, 0, 1)
            v_u_122.Size = UDim2.fromOffset(v136 * 416, 4)
            if v136 <= 0 then
                if v_u_24.preview then
                    v_u_24.expiresAt = workspace:GetServerTimeNow() + 10
                else
                    v_u_24 = nil
                end
            end
        end
        if v_u_22 and (v_u_22.preview and (v_u_22.state == "asking" and workspace:GetServerTimeNow() >= v_u_22.untilAt)) then
            v_u_22 = nil
        end
        if v125 and v_u_65 then
            local v137 = {}
            local v138 = {}
            local v_u_139 = {}
            for v140 in v_u_87 do
                table.insert(v137, v140)
                local v141, v142 = v_u_55(v140)
                v138[v140] = v141
                v_u_139[v140] = v142
            end
            local v_u_143 = v_u_9.partyNow()
            local v_u_144 = {
                ["Your party"] = 0,
                ["Friends"] = 1,
                ["Free"] = 2,
                ["Playing"] = 3
            }
            table.sort(v137, function(p145, p146)
                -- upvalues: (copy) v_u_144, (copy) v_u_143, (ref) v_u_25, (copy) v_u_139
                local v147 = v_u_144[v_u_143 and p145.UserId == v_u_143.with and "Your party" or (v_u_25[p145.UserId] == true and "Friends" or (v_u_139[p145] and "Playing" or "Free"))]
                local v148 = v_u_144[v_u_143 and p146.UserId == v_u_143.with and "Your party" or (v_u_25[p146.UserId] == true and "Friends" or (v_u_139[p146] and "Playing" or "Free"))]
                if v147 == v148 then
                    if v_u_139[p145] == v_u_139[p146] then
                        return p145.DisplayName < p146.DisplayName
                    else
                        return not v_u_139[p145]
                    end
                else
                    return v147 < v148
                end
            end)
            local v149 = {
                ["Your party"] = 0,
                ["Friends"] = 0,
                ["Free"] = 0,
                ["Playing"] = 0
            }
            for _, v150 in v137 do
                local v151 = v_u_143 and v150.UserId == v_u_143.with and "Your party" or (v_u_25[v150.UserId] == true and "Friends" or (v_u_139[v150] and "Playing" or "Free"))
                v149[v151] = v149[v151] + 1
            end
            local v152 = 0
            local v153 = ""
            local v154 = v_u_22
            if v154 then
                v154 = (v_u_22.state == "asking" or v_u_22.state == "waiting") and true or v_u_22.state == "accepted"
            end
            for _, v155 in v137 do
                local v156 = v_u_143 and v155.UserId == v_u_143.with and "Your party" or (v_u_25[v155.UserId] == true and "Friends" or (v_u_139[v155] and "Playing" or "Free"))
                if v156 == v153 then
                    v156 = v153
                else
                    v152 = v152 + 1
                    v_u_77[v156].frame.LayoutOrder = v152
                    local v157 = v_u_77[v156].word
                    local v158
                    if v156 == "Your party" then
                        v158 = v156
                    else
                        v158 = ("%* \194\183 %*"):format(v156, v149[v156])
                    end
                    v157.Text = v158
                end
                v152 = v152 + 1
                local v159 = v_u_87[v155]
                v159.frame.LayoutOrder = v152
                local v160
                if typeof(v155) == "table" then
                    v160 = v155.vip == true
                else
                    v160 = v_u_15.has("VIP", v155)
                end
                local v161 = v159.name
                local v162
                if v160 then
                    v162 = v_u_15.GOLD
                else
                    v162 = Color3.new(1, 1, 1)
                end
                v161.TextColor3 = v162
                local v163
                if typeof(v155) == "table" then
                    local v164 = v155.streak
                    v163 = tonumber(v164) or 0
                else
                    v163 = v_u_16.liveOf(v155)
                end
                local v165 = 155 - ((not v160 and 0 or v159.vip.Size.X.Offset + 5) + (v163 > 0 and 25 or 0))
                v159.name.Size = UDim2.fromOffset(v165, v_u_19 + 2)
                local v166 = v_u_11.textWidth(v159.name)
                local v167 = math.min(v166, v165) + 56 + 5
                v159.vip.Visible = v160
                if v160 then
                    v159.vip.Position = UDim2.fromOffset(v167, 18)
                    v167 = v167 + (v159.vip.Size.X.Offset + 5)
                end
                v159.flame.frame.Visible = v163 > 0
                if v163 > 0 then
                    v159.flame.set(v163)
                    v159.flame.frame.Position = UDim2.fromOffset(v167, 17)
                end
                local v168
                if v154 then
                    v168 = v_u_22.to == v155.UserId
                else
                    v168 = v154
                end
                local v169 = v_u_8.rowButton
                local v170 = v155.UserId
                local v171
                if v154 then
                    v171 = v_u_22.to
                else
                    v171 = nil
                end
                local v172 = v169(v_u_143, v170, v171)
                local v173 = v172 == "invite" and true or v172 == "asking"
                local v174 = v_u_23
                if v174 then
                    if v_u_23.to == v155.UserId and workspace:GetServerTimeNow() < v_u_23.untilAt then
                        v174 = v_u_23.line
                    else
                        v174 = false
                    end
                end
                v159.tick.Visible = v172 == "tick"
                v159.ring.Enabled = v172 == "tick"
                if v168 then
                    local v175 = v159.status
                    local v176
                    if v_u_22.state == "waiting" then
                        local v177 = v_u_22.untilAt - workspace:GetServerTimeNow()
                        local v178 = math.ceil(v177)
                        local v179 = math.max(v178, 0)
                        v176 = ("Finishes in %*"):format((string.format("%d:%02d", v179 // 60, v179 % 60)))
                    else
                        v176 = v_u_22.state == "accepted" and "Said yes!" or "Asking..."
                    end
                    v175.Text = v176
                    v159.status.TextColor3 = v_u_18.volt
                    local v180 = v159.vsWord
                    local v181
                    if v_u_22.state == "asking" and v_u_22.untilAt > 0 then
                        local v182 = v_u_22.untilAt - workspace:GetServerTimeNow()
                        local v183 = math.ceil(v182)
                        local v184 = math.max(v183, 0)
                        v181 = string.format("%d:%02d", v184 // 60, v184 % 60)
                    else
                        v181 = "..."
                    end
                    v180.Text = v181
                    v159.vsVolt.Visible = false
                    v159.vsKey.Color = v_u_18.volt
                    v159.vsKey.Transparency = 0
                    v_u_12.ink(v159.vsWord, false)
                    v159.vsWord.TextColor3 = v_u_18.volt
                else
                    v159.status.Text = v174 or v138[v155]
                    v159.status.TextColor3 = v_u_60.sub
                    v159.vsWord.Text = "Invite"
                    v159.vsVolt.Visible = not v_u_139[v155]
                    v159.vsKey.Color = Color3.new(0, 0, 0)
                    v159.vsKey.Transparency = v_u_60.keylineClear
                    v_u_12.ink(v159.vsWord, not v_u_139[v155])
                end
                local v185 = v_u_139[v155] and not v168 and 0.45 or 0
                v_u_11.fade(v159.name, v185)
                v_u_11.fade(v159.status, v185)
                v159.head.ImageTransparency = v185
                v159.head.BackgroundTransparency = v185
                v159.vs.hit.Visible = v173
                v153 = v156
            end
            for _, v186 in v_u_76 do
                v_u_77[v186].frame.Visible = v149[v186] > 0
            end
            v_u_75.Visible = #v137 == 0
        end
    end)
    v_u_9.on("challengeOut", function(p187, p188)
        -- upvalues: (ref) v_u_8, (ref) v_u_23, (ref) v_u_22
        if p188 == "you" then
            local v189 = p187.state
            if v189 == "refused" then
                local v190 = v_u_8.refused(p187.why)
                local v191
                if v190 then
                    local v192 = p187.to
                    v191 = type(v192) == "number" and {
                        ["to"] = p187.to,
                        ["line"] = v190,
                        ["untilAt"] = workspace:GetServerTimeNow() + 3
                    } or nil
                else
                    v191 = nil
                end
                v_u_23 = v191
                v_u_22 = nil
                return
            elseif v189 == "asking" or (v189 == "waiting" or v189 == "accepted") then
                v_u_22 = p187
            else
                v_u_22 = nil
            end
        else
            return
        end
    end)
    v_u_9.on("challengeIn", function(p193, p194)
        -- upvalues: (ref) v_u_24, (copy) v_u_119, (ref) v_u_8, (ref) v_u_10
        if p194 == "you" then
            if p193.state == "ask" then
                v_u_24 = p193
                v_u_119.Text = v_u_8.askLine(p193)
                v_u_10.play("found")
            else
                v_u_24 = nil
            end
        else
            return
        end
    end)
    if v_u_13.on() then
        local v_u_195 = {
            1,
            156,
            261,
            16
        }
        local v_u_196 = {
            {
                "Leo",
                true,
                "Playing",
                32
            },
            { "Maya", true, "In hub" },
            { "SuperStarGoalie_2015", true, "In hub" },
            {
                "Alex",
                false,
                "Vs bot",
                48
            },
            { "Ben", false, "In hub" },
            { "Jo", false, "End card" },
            {
                "Christopher",
                true,
                "Vs bot",
                12
            },
            { "Priya", false, "Waiting" },
            {
                "Sam",
                false,
                "Playing",
                55
            },
            { "Tommy", false, "Playing" },
            { "xXDragonSlayerXx_99", false, "In hub" }
        }
        local v_u_197 = {
            "the list",
            "being asked",
            "asking",
            "waiting",
            "said yes",
            "in a party"
        }
        local v_u_198 = false
        local v_u_199 = {}
        local function v_u_221(p200) -- name: setStage
            -- upvalues: (ref) v_u_66, (ref) v_u_22, (ref) v_u_24, (ref) v_u_198, (ref) v_u_9, (copy) v_u_199, (copy) v_u_87, (ref) v_u_25, (copy) v_u_196, (copy) v_u_195, (copy) v_u_105, (ref) v_u_65, (copy) v_u_197, (copy) v_u_119, (ref) v_u_8, (ref) v_u_20
            v_u_66 = p200
            v_u_22 = nil
            v_u_24 = nil
            if v_u_198 then
                v_u_198 = false
                v_u_9.partyPreview = nil
            end
            if p200 == 0 then
                for _, v201 in v_u_199 do
                    v_u_87[v201].frame:Destroy()
                    v_u_87[v201] = nil
                    v_u_25[v201.UserId] = nil
                end
                local v202 = v_u_199
                table.clear(v202)
                print("[Challenge preview] off")
            else
                if #v_u_199 == 0 then
                    for v203, v204 in v_u_196 do
                        local v205 = {
                            ["vip"] = nil,
                            ["streak"] = nil,
                            ["UserId"] = nil,
                            ["DisplayName"] = nil,
                            ["head"] = nil,
                            ["fake"] = true,
                            ["status"] = nil,
                            ["len"] = nil,
                            ["t0"] = nil,
                            ["vip"] = v203 == 2,
                            ["streak"] = ({
                                0,
                                12,
                                3,
                                0,
                                6
                            })[v203] or 0,
                            ["UserId"] = -100 - v203,
                            ["DisplayName"] = v204[1],
                            ["head"] = v_u_195[(v203 - 1) % #v_u_195 + 1],
                            ["status"] = ({
                                ["In hub"] = "In lobby",
                                ["Vs bot"] = "Playing",
                                ["Waiting"] = "Finding a keeper"
                            })[v204[3]] or v204[3],
                            ["len"] = v204[4],
                            ["t0"] = workspace:GetServerTimeNow()
                        }
                        v_u_25[v205.UserId] = v204[2]
                        local v206 = v_u_199
                        table.insert(v206, v205)
                        v_u_87[v205] = v_u_105(v205)
                    end
                end
                v_u_65 = true
                local v207 = v_u_197[p200]
                if v207 == "being asked" then
                    for _, v209 in v_u_199 do
                        if v209.DisplayName ~= "xXDragonSlayerXx_99" then
                            continue
                        end
                    end
                    local v209 = nil
                    v_u_24 = {
                        ["from"] = nil,
                        ["head"] = nil,
                        ["name"] = nil,
                        ["expiresAt"] = nil,
                        ["onCard"] = false,
                        ["preview"] = true,
                        ["party"] = true,
                        ["from"] = v209.UserId,
                        ["head"] = v209.head,
                        ["name"] = v209.DisplayName,
                        ["expiresAt"] = workspace:GetServerTimeNow() + 10
                    }
                    v_u_119.Text = v_u_8.askLine(v_u_24)
                elseif v207 == "asking" then
                    local v210 = {
                        ["to"] = nil,
                        ["name"] = "Ben",
                        ["state"] = "asking",
                        ["untilAt"] = nil,
                        ["preview"] = true
                    }
                    for _, v212 in v_u_199 do
                        if v212.DisplayName ~= "Ben" then
                            continue
                        end
                    end
                    local v212 = nil
                    v210.to = v212.UserId
                    v210.untilAt = workspace:GetServerTimeNow() + 10
                    v_u_22 = v210
                elseif v207 == "in a party" then
                    for _, v214 in v_u_199 do
                        if v214.DisplayName ~= "Maya" then
                            continue
                        end
                    end
                    local v214 = nil
                    v_u_198 = true
                    v_u_9.partyPreview = v_u_8.read({
                        ["on"] = true,
                        ["with"] = nil,
                        ["name"] = nil,
                        ["leader"] = nil,
                        ["lead"] = true,
                        ["play"] = "tick",
                        ["with"] = v214.UserId,
                        ["name"] = v214.DisplayName,
                        ["leader"] = v_u_20.UserId
                    })
                    v_u_9.partyPreview.preview = true
                elseif v207 == "waiting" then
                    local v215 = {
                        ["to"] = nil,
                        ["name"] = "Leo",
                        ["state"] = "waiting",
                        ["untilAt"] = nil,
                        ["preview"] = true
                    }
                    for _, v217 in v_u_199 do
                        if v217.DisplayName ~= "Leo" then
                            continue
                        end
                    end
                    local v217 = nil
                    v215.to = v217.UserId
                    v215.untilAt = workspace:GetServerTimeNow() + 32
                    v_u_22 = v215
                else
                    local v218 = {
                        ["to"] = nil,
                        ["name"] = "Maya",
                        ["state"] = "accepted",
                        ["untilAt"] = 0,
                        ["preview"] = true
                    }
                    for _, v220 in v_u_199 do
                        if v220.DisplayName ~= "Maya" then
                            continue
                        end
                    end
                    local v220 = nil
                    v218.to = v220.UserId
                    v_u_22 = v218
                end
                print((("[Challenge preview] %*/%* %* (C for the next)"):format(p200, #v_u_197, v207)))
            end
        end
        local function _()
            -- upvalues: (ref) v_u_66, (ref) v_u_22, (ref) v_u_24, (ref) v_u_198, (ref) v_u_9, (copy) v_u_199, (copy) v_u_87, (ref) v_u_25
            v_u_66 = 0
            v_u_22 = nil
            v_u_24 = nil
            if v_u_198 then
                v_u_198 = false
                v_u_9.partyPreview = nil
            end
            for _, v222 in v_u_199 do
                v_u_87[v222].frame:Destroy()
                v_u_87[v222] = nil
                v_u_25[v222.UserId] = nil
            end
            local v223 = v_u_199
            table.clear(v223)
            print("[Challenge preview] off")
        end
        v_u_5.InputBegan:Connect(function(p224, p225)
            -- upvalues: (ref) v_u_9, (ref) v_u_20, (copy) v_u_221, (ref) v_u_66, (copy) v_u_197
            if p225 or p224.KeyCode ~= Enum.KeyCode.C then
                return
            else
                local v226 = v_u_9.myKey == nil and not v_u_9.menuOpen
                if v226 then
                    v226 = v_u_20:GetAttribute("ProgressLoaded") == true
                end
                if v226 then
                    v_u_221(v_u_66 >= #v_u_197 and 0 or v_u_66 + 1)
                else
                    print("[Challenge preview] works in the Hub: press Q to leave your pitch first")
                end
            end
        end)
        v_u_13.add("PREVIEWS", function()
            -- upvalues: (ref) v_u_66, (copy) v_u_197
            return v_u_66 >= #v_u_197 and "CHALLENGE: OFF" or ("CHALLENGE: %*"):format(v_u_197[v_u_66 + 1] and string.upper(v_u_197[v_u_66 + 1]) or "?")
        end, function()
            -- upvalues: (ref) v_u_9, (ref) v_u_20, (copy) v_u_221, (ref) v_u_66, (copy) v_u_197
            local v227 = v_u_9.myKey == nil and not v_u_9.menuOpen
            if v227 then
                v227 = v_u_20:GetAttribute("ProgressLoaded") == true
            end
            if not v227 then
                return "works in the Hub"
            end
            v_u_221(v_u_66 >= #v_u_197 and 0 or v_u_66 + 1)
            return v_u_66 == 0 and "off" or ("%*/%*: %* (close the panel to see it)"):format(v_u_66, #v_u_197, v_u_197[v_u_66])
        end)
    end
    v56.Enabled = true
end
function v_u_21.cardRow(p228, p_u_229, p230) -- name: cardRow
    -- upvalues: (copy) v_u_11, (copy) v_u_19, (copy) v_u_10, (copy) v_u_7, (ref) v_u_24, (copy) v_u_39, (copy) v_u_8
    local v_u_231 = v_u_11.box(p228, UDim2.fromOffset(282, 60), UDim2.fromOffset(10, p230))
    v_u_11.glassSkin(v_u_231, "chip", 12)
    local v_u_232 = nil
    local v_u_233 = v_u_11.text(v_u_231, "", v_u_19)
    v_u_233.Size = UDim2.fromOffset(150, v_u_19 + 2)
    v_u_233.Position = UDim2.fromOffset(50, 8)
    v_u_233.TextXAlignment = Enum.TextXAlignment.Left
    v_u_233.TextTruncate = Enum.TextTruncate.AtEnd
    v_u_233.ZIndex = 2
    local v_u_234 = v_u_11.text(v_u_231, "wants to play!", v_u_19, {
        ["font"] = v_u_11.BODY,
        ["colour"] = v_u_11.G.sub
    })
    v_u_234.Size = UDim2.fromOffset(150, v_u_19 + 2)
    v_u_234.Position = UDim2.fromOffset(50, 31)
    v_u_234.TextXAlignment = Enum.TextXAlignment.Left
    v_u_234.ZIndex = 2
    local v_u_235 = false
    local function v236() -- name: sayYes
        -- upvalues: (ref) v_u_10, (ref) v_u_235, (ref) v_u_7
        v_u_10.play("tap")
        v_u_235 = true
        v_u_7.DuelInput:FireServer("answer", {
            ["yes"] = true
        } or {})
    end
    local v_u_237 = v_u_11.button(v_u_231, 64, UDim2.new(1, -8, 0.5, 0), Vector2.new(1, 0.5), v236)
    v_u_237.hit.Size = UDim2.fromOffset(64, 40)
    v_u_237.press = v_u_11.G.press
    v_u_11.glassSkin(v_u_237.face, "volt", v_u_11.G.buttonRadius)
    v_u_11.shortcut(v_u_237, Enum.KeyCode.ButtonX, v236, UDim2.fromOffset(0, 0), 26)
    local v238 = v_u_11.text(v_u_237.face, "Yes", v_u_19, {
        ["colour"] = nil,
        ["shadow"] = 0,
        ["colour"] = v_u_11.G.ink
    })
    v238.Size = UDim2.fromScale(1, 1)
    v238.ZIndex = 2
    local v_u_239 = 0
    return function(p240) -- name: refresh
        -- upvalues: (ref) v_u_24, (copy) v_u_231, (copy) p_u_229, (ref) v_u_235, (ref) v_u_239, (ref) v_u_232, (ref) v_u_39, (copy) v_u_233, (copy) v_u_234, (ref) v_u_8, (copy) v_u_237
        if p240 then
            if v_u_24 == nil then
                p240 = false
            else
                p240 = v_u_24.onCard == true
            end
        end
        v_u_231.Visible = p240
        p_u_229.Visible = not p240
        if p240 then
            if v_u_239 ~= v_u_24.from then
                v_u_239 = v_u_24.from
                v_u_235 = false
                if v_u_232 then
                    v_u_232:Destroy()
                end
                v_u_232 = v_u_39(v_u_231, v_u_24.from, 34, UDim2.fromOffset(9, 13))
                v_u_233.Text = v_u_24.name
            end
            v_u_234.Text = v_u_8.cardRowLine(v_u_24, v_u_235)
            v_u_237.hit.Visible = not v_u_235
        else
            v_u_235 = false
        end
    end, v_u_231
end
return v_u_21
