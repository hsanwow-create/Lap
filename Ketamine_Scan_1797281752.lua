local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v3 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_4 = require(v3.Config)
local v_u_5 = require(v3.Net)
local v_u_6 = require(script.Parent.UIKit)
local v_u_7 = require(script.Parent.State)
local v_u_8 = require(script.Parent.Sfx)
local v_u_9 = require(script.Parent.ShopIcons)
local v_u_10 = require(script.Parent.UpdateBanner)
local v_u_11 = require(script.Parent.TeamFaces)
local v_u_12 = require(v3.PartyView)
local v_u_13 = require(script.Parent.GlassShop)
local v_u_14 = v_u_6.C
local v_u_15 = v_u_6.G
local v_u_16 = {}
local v_u_17 = {}
for _, v18 in {
    "1v1",
    "2v2",
    "3v3",
    "bot"
} do
    if not table.find(v_u_4.Team.Modes, v18) then
        continue
    end
    table.insert(v_u_16, v18)
end
local v_u_19 = {
    ["1v1"] = "1v1",
    ["2v2"] = "2v2",
    ["3v3"] = "3v3",
    ["bot"] = "VS Bot"
}
local v_u_20 = nil
function v_u_17.picking() -- name: picking
    -- upvalues: (ref) v_u_20
    local v21
    if v_u_20 == nil then
        v21 = false
    else
        v21 = v_u_20.Enabled
    end
    return v21
end
function v_u_17.open() -- name: open
    -- upvalues: (copy) v_u_16, (copy) v_u_1, (copy) v_u_4
    for _, v22 in v_u_16 do
        if v22 == "1v1" then
            continue
        end
        local v23
        if v22 == "1v1" then
            v23 = true
        else
            local v24 = v_u_1.LocalPlayer
            local v25 = v24:GetAttribute("Matches")
            if v24:GetAttribute("ProgressLoaded") == true and type(v25) == "number" then
                v23 = (v_u_4.Team.OpenAfter[v22] or v_u_4.Fair.Protect.Matches) <= v25
            else
                v23 = false
            end
        end
        if not v23 then
            continue
        end
        return true
    end
    return false
end
local v_u_26 = nil
local v_u_27 = false
local function v_u_38(p28, p29, p30, p31, p32) -- name: tag
    -- upvalues: (copy) v_u_6, (copy) v_u_13
    local v33 = v_u_6.box
    local v34 = UDim2.fromOffset(58, 26)
    local v35
    if p32 then
        v35 = UDim2.new(1, 10, 0, -10)
    else
        v35 = UDim2.fromOffset(-8, -10)
    end
    local v36 = v33(p28, v34, v35, Vector2.new(p32 and 1 or 0, 0))
    v36.Name = "Tag"
    v36.Rotation = -6
    v36.ZIndex = p31
    if p30 then
        v_u_6.glassSkin(v36, "volt", 8)
    else
        v_u_13.skin(v36, "lite", 8)
    end
    v_u_13.words(v36, p29, v_u_6.MIN_TEXT, {
        ["ink"] = true,
        ["font"] = nil,
        ["font"] = v_u_6.BODY
    }).ZIndex = p31 + 1
    for _, v37 in v36:GetDescendants() do
        if not v37:IsA("GuiObject") or v37.ZIndex >= p31 then
            continue
        end
        v37.ZIndex = p31
    end
    return v36
end
local function v_u_50(p39, p40, p41, p42, p43, p44, p45) -- name: pill
    -- upvalues: (copy) v_u_6
    local v46 = Instance.new("TextButton")
    v46.Text = ""
    v46.AutoButtonColor = false
    v46.BorderSizePixel = 0
    v46.Size = UDim2.fromOffset(p40, p40)
    v46.Position = p41
    v46.AnchorPoint = p42
    v46.AutomaticSize = Enum.AutomaticSize.X
    v46.Parent = p39
    v_u_6.glassSkin(v46, "chip")
    local v47 = v_u_6.box(v46, UDim2.fromOffset(0, p40), UDim2.new())
    v47.Name = "Row"
    v47.AutomaticSize = Enum.AutomaticSize.X
    v47.ZIndex = 2
    local v48 = Instance.new("UIPadding")
    v48.PaddingLeft = UDim.new(0, p43)
    v48.PaddingRight = UDim.new(0, p44)
    v48.Parent = v47
    local v49 = Instance.new("UIListLayout")
    v49.FillDirection = Enum.FillDirection.Horizontal
    v49.VerticalAlignment = Enum.VerticalAlignment.Center
    v49.Padding = UDim.new(0, p45)
    v49.SortOrder = Enum.SortOrder.LayoutOrder
    v49.Parent = v47
    return v46, v47
end
local function v_u_59(p51) -- name: partyKids
    -- upvalues: (copy) v_u_1
    local v52 = {}
    local v53 = {}
    for _, v54 in { v_u_1.LocalPlayer.UserId, p51.with } do
        local v55 = v_u_1:GetPlayerByUserId(v54)
        local v56
        if v55 then
            v56 = v55:GetAttribute("Matches")
        else
            v56 = v55
        end
        local v57
        if p51.matches and p51.matches[v54] then
            v57 = p51.matches[v54]
        else
            v57 = type(v56) ~= "number" and 0 or v56
        end
        v52[v54] = v57
        local v58
        if v54 == p51.with then
            v58 = p51.name
        else
            v58 = not v55 and "" or v55.DisplayName
        end
        v53[v54] = v58
    end
    return v52, v53
end
function v_u_17.mode() -- name: mode
    -- upvalues: (copy) v_u_17, (ref) v_u_26, (copy) v_u_1, (copy) v_u_16, (copy) v_u_4
    if not v_u_17.open() then
        return "1v1"
    end
    local v60 = v_u_26 or v_u_1.LocalPlayer:GetAttribute("PlayMode")
    if type(v60) == "string" and table.find(v_u_16, v60) then
        local v61
        if v60 == "1v1" then
            v61 = true
        else
            local v62 = v_u_1.LocalPlayer
            local v63 = v62:GetAttribute("Matches")
            if v62:GetAttribute("ProgressLoaded") == true and type(v63) == "number" then
                v61 = (v_u_4.Team.OpenAfter[v60] or v_u_4.Fair.Protect.Matches) <= v63
            else
                v61 = false
            end
        end
        if v61 then
            return v60
        end
    end
    return "1v1"
end
function v_u_17.build(p64, p_u_65) -- name: build
    -- upvalues: (copy) v_u_1, (copy) v_u_14, (copy) v_u_6, (copy) v_u_38, (ref) v_u_20, (copy) v_u_15, (copy) v_u_16, (copy) v_u_50, (copy) v_u_11, (copy) v_u_8, (copy) v_u_7, (copy) v_u_5, (copy) v_u_17, (ref) v_u_26, (copy) v_u_19, (copy) v_u_4, (copy) v_u_9, (copy) v_u_12, (copy) v_u_59, (ref) v_u_27, (copy) v_u_2, (copy) v_u_10
    local v_u_66 = v_u_1.LocalPlayer
    local v_u_67 = v_u_14.volt:ToHex()
    local v_u_68 = v_u_6.chip(p64, 38, UDim2.new(0.5, 0, 0, -14), Vector2.new(0.5, 1), 21, {
        ["font"] = nil,
        ["shadow"] = 0,
        ["font"] = v_u_6.BODY
    }, 16)
    v_u_68.holder.Name = "ModeChip"
    v_u_68.holder.Visible = false
    v_u_68.text.RichText = true
    local v69 = Instance.new("TextButton")
    v69.Name = "Tap"
    v69.Text = ""
    v69.BackgroundTransparency = 1
    v69.Size = UDim2.new(1, 8, 1, 8)
    v69.Position = UDim2.fromScale(0.5, 0.5)
    v69.AnchorPoint = Vector2.new(0.5, 0.5)
    v69.ZIndex = 4
    v69.Parent = v_u_68.holder
    local v_u_70 = Instance.new("UIScale")
    v_u_70.Parent = v_u_68.holder
    local v_u_71
    if p_u_65 then
        v_u_71 = p_u_65.Position
    else
        v_u_71 = nil
    end
    local v_u_72 = v_u_38(v_u_68.holder, "New!", true, 6, true)
    v_u_72.Visible = false
    local v_u_73, v74 = v_u_6.screen("ModePick", 30, "safe", v_u_66:WaitForChild("PlayerGui"))
    v_u_73.Enabled = false
    v_u_20 = v_u_73
    local v75 = Instance.new("TextButton")
    v75.Name = "Dim"
    v75.Text = ""
    v75.AutoButtonColor = false
    v75.BorderSizePixel = 0
    v75.BackgroundColor3 = v_u_15.ink
    v75.BackgroundTransparency = 0.45
    v75.Size = UDim2.new(1, 2000, 1, 2000)
    v75.Position = UDim2.fromScale(0.5, 0.5)
    v75.AnchorPoint = Vector2.new(0.5, 0.5)
    v75.Parent = v74
    local v_u_76 = v_u_6.box(v74, UDim2.fromOffset(#v_u_16 * 100 + (#v_u_16 - 1) * 10, 96), UDim2.new(0.5, 0, 1, -110), Vector2.new(0.5, 1))
    v_u_76.ZIndex = 2
    local v_u_77, v78 = v_u_50(v74, 34, UDim2.new(0.5, 0, 1, -218), Vector2.new(0.5, 1), 6, 12, 8)
    v_u_77.Active = false
    v_u_77.ZIndex = 2
    v_u_77.Visible = false
    local v_u_79 = v_u_11.face(v78, 24, "mate")
    v_u_79.frame.LayoutOrder = 1
    local v_u_80 = v_u_6.text(v78, "", v_u_6.MIN_TEXT, {
        ["font"] = nil,
        ["shadow"] = 0,
        ["font"] = v_u_6.BODY
    })
    v_u_80.AutomaticSize = Enum.AutomaticSize.X
    v_u_80.Size = UDim2.fromOffset(0, v_u_6.MIN_TEXT + 2)
    v_u_80.LayoutOrder = 2
    v75.Activated:Connect(function()
        -- upvalues: (ref) v_u_8, (copy) v_u_73
        v_u_8.play("tap")
        v_u_73.Enabled = false
    end)
    local v_u_81 = {}
    local v_u_82 = {}
    for v83, v_u_84 in v_u_16 do
        local v88 = v_u_6.glassButton(v_u_76, 100, 96, UDim2.fromOffset((v83 - 1) * 110, 0), Vector2.zero, "glass", function()
            -- upvalues: (ref) v_u_8, (copy) v_u_81, (copy) v_u_84, (copy) v_u_73, (ref) v_u_7, (ref) v_u_5, (ref) v_u_17, (ref) v_u_26
            v_u_8.play("tap")
            if v_u_81[v_u_84] then
                return
            else
                v_u_73.Enabled = false
                local v85 = v_u_7.partyNow()
                if v85 and v85.preview then
                    v85.mode = v_u_84
                elseif v85 then
                    if v85.mode ~= v_u_84 then
                        local v86 = {
                            ["mode"] = v_u_84
                        }
                        v_u_5.DuelInput:FireServer("mode", v86)
                        return
                    end
                elseif v_u_17.mode() ~= v_u_84 then
                    v_u_26 = v_u_84
                    local v87 = {
                        ["mode"] = v_u_84
                    }
                    v_u_5.DuelInput:FireServer("mode", v87)
                end
            end
        end)
        local v89 = v_u_6.text(v88.face, v_u_84 == "bot" and "VS\nBot" or v_u_19[v_u_84], v_u_84 == "bot" and 26 or 30)
        v89.Size = UDim2.fromScale(1, 1)
        v89.ZIndex = 3
        if table.find(v_u_4.Team.Beta, v_u_84) then
            v_u_38(v88.hit, "Beta", false, 6, false)
        end
        local v90 = v_u_9.tick(v88.hit, 26)
        v90.AnchorPoint = Vector2.new(0.5, 0.5)
        v90.Position = UDim2.new(1, -6, 0, 6)
        for _, v91 in v90:GetDescendants() do
            if not v91:IsA("GuiObject") then
                continue
            end
            v91.ZIndex = 5
        end
        v90.ZIndex = 5
        table.insert(v_u_82, {
            ["b"] = v88,
            ["word"] = v89,
            ["tick"] = v90,
            ["mode"] = v_u_84
        })
    end
    local function v_u_112() -- name: paintTiles
        -- upvalues: (ref) v_u_17, (ref) v_u_7, (ref) v_u_12, (ref) v_u_59, (copy) v_u_81, (copy) v_u_77, (copy) v_u_80, (copy) v_u_79, (copy) v_u_82, (ref) v_u_14, (ref) v_u_6, (ref) v_u_15, (copy) v_u_76
        local v92 = v_u_17.mode()
        local v93 = v_u_7.partyNow()
        local v94
        if v93 then
            v94 = v_u_12.chip(v93, v_u_59(v93))
        else
            v94 = nil
        end
        local v95 = nil
        local v96 = v_u_81
        table.clear(v96)
        if v94 then
            v92 = v93.mode
            v95 = {}
            for _, v97 in v94.tiles do
                v95[v97.mode] = true
                v_u_81[v97.mode] = v97.grey
            end
            v_u_77.Visible = v94.line ~= ""
            v_u_80.Text = v94.line
            v_u_79.user(v94.lineId)
        else
            v_u_77.Visible = false
        end
        local v98 = 0
        for _, v99 in v_u_82 do
            local v100 = v95 == nil and true or v95[v99.mode] == true
            v99.b.hit.Visible = v100
            if v100 then
                v99.b.hit.Position = UDim2.fromOffset(v98 * 110, 0)
                v98 = v98 + 1
            end
            local v101 = v99.mode == v92
            local v102 = v_u_81[v99.mode] == true
            local v103 = v99.word
            local v104
            if v101 then
                v104 = v_u_14.volt
            else
                v104 = Color3.new(1, 1, 1)
            end
            v103.TextColor3 = v104
            v_u_6.fade(v99.word, v102 and 0.55 or 0)
            v99.b.face.BackgroundTransparency = v102 and 0.6 or v_u_15.buttonClear
            v99.tick.Visible = v101
            local v105 = v_u_6.rimColour
            local v106 = v99.b.face
            local v107
            if v101 then
                v107 = v_u_14.volt
            else
                v107 = Color3.new(1, 1, 1)
            end
            v105(v106, v107, v101 and 0 or v_u_15.rimClear)
        end
        local v108 = v_u_76
        local v109 = UDim2.fromOffset
        local v110 = math.max(v98, 1) * 100
        local v111 = v98 - 1
        v108.Size = v109(v110 + math.max(v111, 0) * 10, 96)
    end
    v69.Activated:Connect(function()
        -- upvalues: (ref) v_u_7, (copy) v_u_68, (ref) v_u_8, (ref) v_u_6, (copy) v_u_70, (copy) v_u_112, (copy) v_u_73, (ref) v_u_27, (copy) v_u_66, (ref) v_u_5
        if not v_u_7.myKey and (not v_u_7.guide and (not v_u_7.guideHold and v_u_68.holder.Visible)) then
            v_u_8.play("tap")
            v_u_6.pop(v_u_70, 0.9, 1.06, 0.2)
            v_u_112()
            v_u_73.Enabled = true
            local v113 = v_u_7.partyNow()
            if not v_u_27 and (v_u_66:GetAttribute("ModeSeen") ~= true and not (v113 and v113.preview)) then
                v_u_27 = true
                task.spawn(function()
                    -- upvalues: (ref) v_u_5
                    local function v114()
                        -- upvalues: (ref) v_u_5
                        v_u_5.ShopRequest:InvokeServer("modeSeen", {})
                    end
                    pcall(v114)
                end)
            end
        end
    end)
    local v_u_115 = ""
    local v_u_116 = false
    v_u_2.Heartbeat:Connect(function()
        -- upvalues: (ref) v_u_7, (copy) v_u_66, (ref) v_u_26, (ref) v_u_12, (ref) v_u_59, (ref) v_u_10, (ref) v_u_17, (ref) v_u_116, (copy) v_u_68, (ref) v_u_27, (copy) v_u_72, (copy) p_u_65, (copy) v_u_71, (copy) v_u_73, (ref) v_u_115, (copy) v_u_67, (ref) v_u_19, (copy) v_u_112
        local v117 = v_u_7.partyNow()
        local v118
        if v117 then
            v118 = v117.mode
        else
            v118 = v_u_66:GetAttribute("PlayMode")
        end
        if v_u_26 and v118 == v_u_26 then
            v_u_26 = nil
        end
        local v119
        if v117 then
            v119 = v_u_12.chip(v117, v_u_59(v117))
        else
            v119 = nil
        end
        local v120 = not v_u_10.closing()
        if v120 then
            v120 = v_u_7.myKey == nil
        end
        if v120 then
            if v119 then
                v120 = v119.show
            else
                v120 = v_u_17.open()
            end
        end
        if v120 ~= v_u_116 then
            v_u_116 = v120
            v_u_68.holder.Visible = v120
        end
        local v121 = v120 and not v_u_27
        if v121 then
            v121 = v_u_66:GetAttribute("ModeSeen") ~= true
        end
        if v_u_72.Visible ~= v121 then
            v_u_72.Visible = v121
        end
        if p_u_65 and v_u_71 then
            local v122 = p_u_65
            local v123
            if v120 then
                v123 = v_u_71 - UDim2.fromOffset(0, 46)
            else
                v123 = v_u_71
            end
            v122.Position = v123
        end
        if v120 then
            local v124
            if v117 then
                v124 = v117.mode
            else
                v124 = v_u_17.mode()
            end
            if v124 ~= v_u_115 then
                v_u_115 = v124
                v_u_68.text.Text = ("<font color=\"#%*\">%*</font>  \194\183  Change"):format(v_u_67, v_u_19[v124])
                if v_u_73.Enabled then
                    v_u_112()
                end
            end
        elseif v_u_73.Enabled then
            v_u_73.Enabled = false
        end
    end)
end
return v_u_17
