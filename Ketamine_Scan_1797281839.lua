local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("TextService")
local v4 = v2:WaitForChild("Shared")
local v_u_5 = require(v4.Net)
local v_u_6 = require(script.Parent.State)
local v_u_7 = require(script.Parent.Sfx)
local v_u_8 = require(script.Parent.UIKit)
local v_u_9 = require(script.Parent.ShopIcons)
local v_u_10 = require(script.Parent.Admin)
local v_u_11 = require(script.Parent.UpdateBanner)
local v_u_12 = require(script.Parent.StandIn)
local v_u_13 = require(script.Parent.TeamFaces)
local v_u_14 = require(v4.PartyView)
local v_u_15 = v_u_8.C
local v_u_16 = v_u_8.MIN_TEXT
local v_u_17 = {
    ["keepRun"] = false
}
local function v_u_18()
    return false
end
function v_u_17.asking() -- name: asking
    -- upvalues: (ref) v_u_18
    return v_u_18()
end
function v_u_17.build(p_u_19, p_u_20, p_u_21, p_u_22) -- name: build
    -- upvalues: (copy) v_u_11, (copy) v_u_7, (copy) v_u_5, (copy) v_u_8, (copy) v_u_16, (copy) v_u_15, (copy) v_u_12, (copy) v_u_9, (copy) v_u_13, (ref) v_u_18, (copy) v_u_10, (copy) v_u_6, (copy) v_u_3, (copy) v_u_14, (copy) v_u_1, (copy) v_u_17
    local v_u_23 = nil
    local v_u_24 = 0
    local v_u_25 = nil
    local v_u_26 = false
    local v_u_27 = ""
    local v_u_28 = (-1 / 0)
    local v_u_29 = false
    local v_u_30 = false
    local function v_u_35(p31) -- name: press
        -- upvalues: (ref) v_u_26, (ref) v_u_11, (ref) v_u_27, (ref) v_u_28, (ref) v_u_7, (ref) v_u_29, (ref) v_u_23, (ref) v_u_30, (ref) v_u_5, (ref) v_u_25
        if p31 == "rematch" and v_u_26 or v_u_11.closing() then
            return
        elseif p31 ~= v_u_27 or os.clock() - v_u_28 >= 0.4 then
            local v32 = os.clock()
            v_u_27 = p31
            v_u_28 = v32
            v_u_7.play("tap")
            local v33
            if p31 == "rematch" then
                v33 = true
            elseif p31 == "next" then
                v33 = v_u_29
            else
                v33 = false
            end
            if v_u_23 == p31 and v33 then
                p31 = nil
            end
            v_u_23 = p31
            if not v_u_30 then
                local v34 = {
                    ["pick"] = v_u_23
                }
                v_u_5.DuelInput:FireServer("choice", v34)
            end
            v_u_25(true)
        end
    end
    local function v61(p36, p37, p_u_38) -- name: make
        -- upvalues: (ref) v_u_8, (copy) p_u_19, (copy) p_u_21, (copy) v_u_35, (ref) v_u_16, (ref) v_u_15, (ref) v_u_12, (ref) v_u_9
        local v39 = v_u_8.button(p_u_19, 132, UDim2.fromOffset(p36, p_u_21), Vector2.zero, function()
            -- upvalues: (ref) v_u_35, (copy) p_u_38
            v_u_35(p_u_38)
        end)
        v39.hit.Size = UDim2.fromOffset(132, 76)
        local v40 = v_u_8.shortcut
        local v41
        if p_u_38 == "rematch" then
            v41 = Enum.KeyCode.ButtonA
        else
            v41 = Enum.KeyCode.ButtonY
        end
        v40(v39, v41, function()
            -- upvalues: (ref) v_u_35, (copy) p_u_38
            v_u_35(p_u_38)
        end, UDim2.fromOffset(2, 2), 30)
        local v42 = v39.face
        v_u_8.glassSkin(v42, "button", 14)
        local v43 = v42:FindFirstChildOfClass("UIStroke")
        local v44 = v_u_8.box(v42, UDim2.fromScale(1, 1), UDim2.new())
        v44.Name = "Volt"
        v_u_8.glassSkin(v44, "volt", 14)
        local v45 = v_u_8.text(v42, p37, 23)
        v45.Size = UDim2.fromOffset(112, p_u_38 == "next" and 50 or 24)
        v45.TextYAlignment = Enum.TextYAlignment.Top
        v45.LineHeight = 0.95
        v45.Position = UDim2.fromOffset(10, 12)
        v45.TextXAlignment = Enum.TextXAlignment.Left
        v45.ZIndex = 2
        local v46 = v_u_8.label(v42, "", v_u_16, 0, v_u_15.key)
        v46.FontFace = v_u_8.BODY
        v46.ZIndex = 2
        v46.Size = UDim2.fromOffset(112, v_u_16)
        v46.Position = UDim2.fromOffset(10, 39)
        v46.TextXAlignment = Enum.TextXAlignment.Left
        v46.TextTruncate = Enum.TextTruncate.AtEnd
        local v47 = v_u_8.box(v42, UDim2.fromOffset(52, 22), UDim2.fromOffset(10, 38))
        local v48 = {}
        local v49 = {}
        local v50 = {}
        local v51 = {}
        for v52 = 1, 2 do
            local v53 = v_u_8.box(v47, UDim2.fromOffset(22, 22), UDim2.fromOffset((v52 - 1) * 30, 0), nil, v_u_15.ink)
            local v54 = Instance.new("UICorner")
            v54.CornerRadius = UDim.new(0, 6)
            v54.Parent = v53
            v_u_8.border(v53, 2, v_u_15.frame)
            local v55 = Instance.new("ImageLabel")
            v55.BackgroundTransparency = 1
            v55.Size = UDim2.fromScale(1, 1)
            v55.ImageTransparency = 0.55
            local v56 = Instance.new("UICorner")
            v56.CornerRadius = UDim.new(0, 6)
            v56.Parent = v55
            v55.Parent = v53
            v50[v52] = v55
            v51[v52] = v_u_12.viewport(v55, 2)
            local v57 = v_u_9.tick(v53, 14)
            v57.AnchorPoint = Vector2.new(0.5, 0.5)
            v57.Position = UDim2.new(1, -1, 1, -1)
            v57.ZIndex = 3
            v57.Visible = false
            v48[v52] = v53
            v49[v52] = v57
        end
        local v58 = v_u_8.box(v42, UDim2.fromOffset(34, 34), UDim2.new(1, 8, 0, -10), Vector2.new(1, 0), nil, true)
        v_u_8.glassSkin(v58, "glass")
        local v59 = v_u_8.text(v58, "", v_u_16, {
            ["font"] = v_u_8.BODY
        })
        v59.Size = UDim2.fromScale(1, 1)
        v59.ZIndex = 2
        local v60 = v_u_8.box(v42, UDim2.fromOffset(112, 5), UDim2.fromOffset(10, 65), nil, v_u_15.voltLip, true)
        v47.ZIndex = 2
        v58.ZIndex = 2
        v60.ZIndex = 2
        return {
            ["b"] = v39,
            ["stroke"] = v43,
            ["word"] = v45,
            ["sub"] = v46,
            ["pips"] = v47,
            ["pip"] = v48,
            ["tick"] = v49,
            ["faceImg"] = v50,
            ["faceVp"] = v51,
            ["count"] = v58,
            ["countText"] = v59,
            ["drain"] = v60,
            ["volt"] = v44
        }
    end
    local v_u_62 = v61(p_u_20, "Rematch", "rematch")
    local v_u_63 = v61(p_u_20 + 132 + 8, "Next\nmatch", "next")
    v_u_63.pips.Visible = false
    local function v70(p64) -- name: faceRow
        -- upvalues: (ref) v_u_8, (ref) v_u_13
        local v65 = v_u_8.box(p64.b.face, UDim2.fromOffset(70, 30), UDim2.new(0.5, 0, 0, 40), Vector2.new(0.5, 0))
        v65.ZIndex = 2
        v65.Visible = false
        local v66 = {}
        for v67, v68 in { "you", "mate" } do
            local v69 = v_u_13.face(v65, 30, v68, UDim2.fromOffset((v67 - 1) * 40, 0))
            v69.frame.ZIndex = 3
            table.insert(v66, v69)
        end
        return {
            ["frame"] = v65,
            ["faces"] = v66
        }
    end
    local v_u_71 = v70(v_u_62)
    local v_u_72 = v70(v_u_63)
    local function v_u_83(p73, p74, p75) -- name: widen
        -- upvalues: (ref) v_u_16, (copy) v_u_62, (copy) v_u_71, (copy) v_u_63, (copy) v_u_72
        if p73.b.hit.Size.X.Offset ~= p74 then
            p73.b.hit.Size = UDim2.fromOffset(p74, 76)
            p73.word.Size = UDim2.fromOffset(p74 - 20, p73.word.Size.Y.Offset)
            p73.sub.Size = UDim2.fromOffset(p74 - 20, v_u_16)
            p73.drain.Size = UDim2.fromOffset(p74 - 20, 5)
            local v76 = p73.word
            local v77
            if p74 == 272 then
                v77 = Enum.TextXAlignment.Center
            else
                v77 = Enum.TextXAlignment.Left
            end
            v76.TextXAlignment = v77
            p73.sub.TextXAlignment = p73.word.TextXAlignment
            local v78
            if p73 == v_u_62 then
                v78 = v_u_71
            elseif p73 == v_u_63 then
                v78 = v_u_72
            else
                v78 = nil
            end
            if v78 then
                local v79 = v78.frame
                local v80
                if p74 == 272 then
                    v80 = Vector2.new(0.5, 0)
                else
                    v80 = Vector2.zero
                end
                v79.AnchorPoint = v80
                local v81 = v78.frame
                local v82
                if p74 == 272 then
                    v82 = UDim2.new(0.5, 0, 0, 40)
                else
                    v82 = UDim2.fromOffset(10, 40)
                end
                v81.Position = v82
            end
        end
        p73.b.hit.Position = UDim2.fromOffset(p75, p73.b.hit.Position.Y.Offset)
    end
    local v_u_84 = v_u_8.box(p_u_19, UDim2.fromOffset(272, 40), UDim2.fromOffset(p_u_20, p_u_21 - 40 - 6))
    v_u_84.Name = "TeamRow"
    v_u_84.Visible = false
    v_u_8.box(v_u_84, UDim2.fromOffset(2, 28), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5), Color3.new(1, 1, 1)).BackgroundTransparency = 0.75
    local v_u_85 = v_u_23
    local v_u_86 = v_u_29
    local v_u_87 = v_u_30
    local v_u_88 = v_u_26
    local v_u_89 = {
        ["mine"] = {},
        ["theirs"] = {}
    }
    local function v_u_97(p90, p91) -- name: showFaces
        local v92 = p90.frame
        local v93
        if p91 == nil then
            v93 = false
        else
            v93 = #p91 > 0
        end
        v92.Visible = v93
        if p91 then
            for v94, v95 in p90.faces do
                local v96 = p91[v94]
                v95.frame.Visible = v96 ~= nil
                if not v96 then
                    continue
                end
                v95.user(v96.id)
                v95.tick(v96.tick)
                v95.dim(not v96.tick)
            end
        end
    end
    for v98 = 1, 2 do
        for v99 = 1, 3 do
            local v100 = (v99 - 1) * 44 + 24
            local v101 = v98 == 2 and "them" or (v99 == 1 and "you" or "mate")
            local v102 = v_u_13.face
            local v103 = 32
            local v104 = v101
            local v105 = UDim2.new
            local v106 = 0.5
            if v98 == 1 then
                v100 = -v100
            end
            local v107 = v102(v_u_84, v103, v104, v105(v106, v100, 0.5, 0), Vector2.new(0.5, 0.5))
            v107.frame.Visible = false
            local v108
            if v98 == 1 then
                v108 = v_u_89.mine
            else
                v108 = v_u_89.theirs
            end
            table.insert(v108, v107)
        end
    end
    local v_u_109 = Instance.new("TextButton")
    v_u_18 = function()
        -- upvalues: (copy) v_u_109
        local v110 = v_u_109.Visible
        if v110 then
            v110 = v_u_109.Parent ~= nil
        end
        return v110
    end
    v_u_109.Text = ""
    v_u_109.AutoButtonColor = false
    v_u_109.BorderSizePixel = 0
    v_u_109.AnchorPoint = Vector2.new(1, 0.5)
    v_u_109.Position = UDim2.fromOffset(-4, p_u_21 + 38)
    v_u_109.Size = UDim2.fromOffset(238, 58)
    v_u_109.Visible = false
    v_u_109.ZIndex = 5
    v_u_8.glassSkin(v_u_109, "glass", 16)
    v_u_109.BackgroundTransparency = 0.1
    v_u_8.rimColour(v_u_109, v_u_15.volt, 0)
    local v_u_111 = Instance.new("UIScale")
    v_u_111.Parent = v_u_109
    v_u_109.Parent = p_u_19
    local v112 = v_u_8.box(v_u_109, UDim2.fromOffset(16, 16), UDim2.new(1, 1, 0.5, 0), Vector2.new(0.5, 0.5), v_u_15.volt)
    v112.Rotation = 45
    v112.ZIndex = 4
    local v_u_113 = Instance.new("ImageLabel")
    v_u_113.BackgroundColor3 = v_u_15.frame
    v_u_113.Size = UDim2.fromOffset(38, 38)
    v_u_113.Position = UDim2.fromOffset(12, 10)
    v_u_113.ZIndex = 6
    local v114 = Instance.new("UICorner")
    v114.CornerRadius = UDim.new(0.5, 0)
    v114.Parent = v_u_113
    v_u_8.border(v_u_113, 3, Color3.new(1, 1, 1), Enum.LineJoinMode.Round)
    v_u_113.Parent = v_u_109
    local v_u_115 = v_u_12.viewport(v_u_113, 7)
    local v_u_116 = v_u_8.text(v_u_109, "", v_u_16)
    v_u_116.Size = UDim2.fromOffset(160, v_u_16 + 2)
    v_u_116.Position = UDim2.fromOffset(60, 29 - v_u_16 - 1)
    v_u_116.TextXAlignment = Enum.TextXAlignment.Left
    v_u_116.ZIndex = 6
    local v117 = v_u_8.text(v_u_109, "a rematch!", v_u_16, {
        ["colour"] = v_u_15.volt,
        ["font"] = v_u_8.BODY
    })
    v117.Size = UDim2.fromOffset(160, v_u_16 + 2)
    v117.Position = UDim2.fromOffset(60, 30)
    v117.TextXAlignment = Enum.TextXAlignment.Left
    v117.ZIndex = 6
    v_u_109.Activated:Connect(function()
        -- upvalues: (ref) v_u_85, (copy) v_u_35
        if v_u_85 ~= "rematch" then
            v_u_35("rematch")
        end
    end)
    local v_u_118 = ""
    local v_u_119 = 0
    v_u_10.add("PREVIEWS", "REMATCH ASK (END CARD)", function()
        -- upvalues: (ref) v_u_6, (ref) v_u_10, (ref) v_u_119
        if v_u_6.phase ~= "over" or not v_u_6.myKey then
            return "Finish a match first: it shows on the end card"
        end
        v_u_10.close()
        v_u_119 = workspace:GetServerTimeNow() + 5
        return nil
    end)
    local function v_u_138(p120, p121, p122, p123) -- name: paint
        -- upvalues: (ref) v_u_8, (ref) v_u_15
        local v124 = p120.b.face
        local v125 = v_u_8.setShortcutKey
        local v126 = p120.b
        local v127
        if p121 then
            v127 = Enum.KeyCode.ButtonA
        else
            v127 = Enum.KeyCode.ButtonY
        end
        v125(v126, v127)
        p120.volt.Visible = p121
        p120.volt.BackgroundTransparency = p123 and 0.35 or 0
        v124.BackgroundTransparency = p123 and 0.5 or v_u_8.G.buttonClear
        local v128 = p120.stroke
        local v129
        if p122 then
            v129 = v_u_15.volt
        else
            v129 = Color3.new(0, 0, 0)
        end
        v128.Color = v129
        p120.stroke.Thickness = p122 and 4 or v_u_8.G.keyline
        p120.stroke.Transparency = p122 and 0 or v_u_8.G.keylineClear
        local v130 = p120.word
        local v131
        if p121 then
            v131 = v_u_8.G.ink
        else
            v131 = Color3.new(1, 1, 1)
        end
        v130.TextColor3 = v131
        local v132 = p120.word:FindFirstChild("Shadow")
        if v132 then
            v132.Visible = not p121
        end
        v_u_8.fade(p120.word, p123 and 0.4 or 0)
        local v133 = p120.sub
        local v134
        if p121 then
            v134 = v_u_8.G.ink
        else
            v134 = v_u_8.G.sub
        end
        v133.TextColor3 = v134
        for _, v135 in p120.pip do
            local v136 = v135:FindFirstChildOfClass("UIStroke")
            local v137
            if p121 then
                v137 = v_u_8.G.ink
            else
                v137 = Color3.new(1, 1, 1)
            end
            v136.Color = v137
        end
    end
    local v_u_139 = { v_u_62.b.hit, v_u_63.b.hit }
    v_u_25 = function(p140)
        -- upvalues: (ref) v_u_6, (copy) v_u_139, (copy) v_u_84, (copy) v_u_109, (ref) v_u_118, (ref) v_u_24, (ref) v_u_85, (ref) v_u_13, (ref) v_u_11, (ref) v_u_88, (ref) v_u_87, (ref) v_u_14, (ref) v_u_1, (ref) v_u_86, (copy) v_u_62, (copy) p_u_22, (copy) v_u_89, (ref) v_u_17, (ref) v_u_12, (ref) v_u_119, (copy) v_u_113, (copy) v_u_116, (ref) v_u_8, (ref) v_u_16, (ref) v_u_3, (ref) v_u_7, (copy) v_u_111, (copy) v_u_115, (copy) v_u_63, (copy) v_u_138, (copy) v_u_83, (copy) p_u_20, (copy) v_u_71, (copy) v_u_72, (copy) v_u_97
        if p140 then
            if v_u_6.myKey == nil then
                p140 = false
            else
                p140 = v_u_6.phase == "over"
            end
        end
        for _, v141 in v_u_139 do
            v141.Visible = p140
        end
        if p140 then
            if v_u_6.overAt ~= v_u_24 then
                v_u_24 = v_u_6.overAt
                v_u_85 = nil
            end
            local v142 = workspace:GetServerTimeNow()
            local v143 = v_u_6.opponent()
            local v144 = v_u_6.keepers[v143]
            local v145
            if v144 == nil then
                v145 = nil
            else
                local v146 = v144.guise
                if type(v146) == "table" then
                    v145 = v144.guise
                else
                    v145 = nil
                end
            end
            local v147 = v_u_13.team()
            local v148
            if v144 == nil then
                v148 = false
            else
                v148 = v144.kind == "human" and true or v145 ~= nil
            end
            local v149 = v147 and true or v148
            local v150
            if v144 == nil then
                v150 = nil
            else
                local v151 = v144.gone
                if type(v151) == "string" then
                    v150 = v144.gone
                else
                    v150 = nil
                end
            end
            local v152 = v_u_6.rematchUntil
            local v153
            if v149 then
                if v152 > 0 then
                    v153 = v142 < v152
                else
                    v153 = false
                end
            else
                v153 = v149
            end
            local v154 = v_u_11.closing()
            if v154 then
                v153 = false
            end
            v_u_88 = v149 and not v153 or (v150 ~= nil and true or v154)
            if v_u_88 and v_u_85 == "rematch" then
                v_u_85 = nil
            end
            local v155 = v_u_6.myChoices()
            local v156 = v155[v143]
            local v157 = v_u_6.nextUp
            if v157 and v157.key ~= v_u_6.myKey then
                v157 = nil
            end
            local v158 = not v157 and "practice" or v157.kind
            local v159 = v_u_6.partyNow()
            local v160
            if v159 == nil then
                v160 = false
            else
                v160 = v159.preview == true
            end
            v_u_87 = v160
            local v161 = not v147 and v_u_87
            if v161 then
                v161 = v159.mode == "2v2"
            end
            local v162 = 0
            if v159 then
                for v163, v164 in v_u_6.keepers do
                    if v164.match ~= v_u_6.myKey or v164.userId ~= v159.with then
                        continue
                    end
                    v162 = v163
                end
            end
            local v165 = not v147 and {} or v_u_13.sides()
            local v166 = v_u_14.card
            local v167 = v_u_1.LocalPlayer.UserId
            local v168 = {
                ["team"] = v161
            }
            local v169 = not v161
            if v169 then
                if v144 == nil then
                    v169 = false
                else
                    local v170 = v144.userId
                    local v171
                    if v159 then
                        v171 = v159.with
                    else
                        v171 = v159
                    end
                    v169 = v170 == v171
                end
            end
            v168.oppIsMate = v169
            if v161 then
                if v162 == 0 then
                    v161 = false
                else
                    v161 = table.find(v165, v162) ~= nil
                end
            end
            v168.mateHere = v161
            local v172
            if v157 then
                local v173 = v157.kind
                v172 = tostring(v173)
            else
                v172 = ""
            end
            v168.nextKind = v172
            v168.myRematch = v_u_85 == "rematch"
            local v174
            if v_u_87 and v159.mateRematch == true then
                v174 = true
            elseif v162 == 0 then
                v174 = false
            else
                v174 = v155[v162] == "rematch"
            end
            v168.mateRematch = v174
            local v175 = v166(v159, v167, v168)
            local v176
            if v175 == nil then
                v176 = false
            else
                v176 = v175.next == "search"
            end
            v_u_86 = v176
            local v177 = not v149
            if v177 then
                if v150 == nil then
                    v177 = (v158 == "move" or v158 == "queued") and true or v158 == "challenge"
                else
                    v177 = false
                end
            end
            v_u_62.b.hit.Visible = not v177
            local v178
            if v147 then
                if v153 then
                    local v179 = p_u_22
                    if v179 then
                        v179 = p_u_22()
                    end
                    v178 = not v179
                else
                    v178 = v153
                end
            else
                v178 = v147
            end
            v_u_84.Visible = v178
            local v180 = 0
            local v181 = 0
            if v147 then
                local v182, v183 = v_u_13.sides()
                for _, v184 in {
                    { v_u_89.mine, v182 },
                    { v_u_89.theirs, v183 }
                } do
                    for v185, v186 in v184[1] do
                        local v187 = v184[2][v185]
                        v186.frame.Visible = v187 ~= nil
                        if not v187 then
                            continue
                        end
                        v186.set(v187)
                        local v188
                        if v187 == v_u_6.myId then
                            v188 = v_u_85 == "rematch"
                        else
                            v188 = v155[v187] == "rematch"
                        end
                        v186.tick(v188)
                        v186.dim(not v188)
                        v181 = v181 + 1
                        v180 = v180 + (v188 and 1 or 0)
                    end
                end
            end
            local v189 = v_u_62.pips
            local v190
            if v153 then
                v190 = not v147
            else
                v190 = v153
            end
            v189.Visible = v190
            local v191 = v_u_62.sub
            local v192 = not v153
            if not v192 then
                if v147 then
                    v192 = not v178
                else
                    v192 = v147
                end
            end
            v191.Visible = v192
            local v193 = v_u_62.sub
            local v194
            if v154 then
                v194 = "Updating"
            elseif v147 and v153 then
                v194 = ("%*/%*"):format(v180, v181)
            elseif v147 then
                v194 = "Time\'s up"
            elseif v150 then
                v194 = ("%* left"):format(v150)
            else
                v194 = v_u_88 and "Time\'s up" or (v_u_17.keepRun and "Keep run" or "Same bot")
            end
            v193.Text = v194
            v_u_62.tick[1].Visible = v_u_85 == "rematch"
            v_u_62.tick[2].Visible = v156 == "rematch"
            local v195
            if v144 then
                local v196 = v144.userId
                v195 = type(v196) ~= "number" and 0 or v144.userId
            else
                v195 = 0
            end
            local v197 = v_u_1.LocalPlayer.UserId
            local v198 = v197 <= 0 and "" or ("rbxthumb://type=AvatarHeadShot&id=%*&w=48&h=48"):format(v197)
            local v199 = v195 <= 0 and "" or ("rbxthumb://type=AvatarHeadShot&id=%*&w=48&h=48"):format(v195)
            if v_u_62.faceImg[1].Image ~= v198 then
                v_u_62.faceImg[1].Image = v198
            end
            if v_u_62.faceImg[2].Image ~= v199 then
                v_u_62.faceImg[2].Image = v199
            end
            v_u_62.faceImg[1].ImageTransparency = v_u_85 == "rematch" and 0 or 0.55
            v_u_62.faceImg[2].ImageTransparency = v156 == "rematch" and 0 or 0.55
            v_u_12.face(v_u_62.faceVp[2], v145)
            v_u_62.faceVp[2].ImageTransparency = v_u_62.faceImg[2].ImageTransparency
            local v200 = v142 < v_u_119
            local v201
            if v153 and (not v147 and (v156 == "rematch" and v_u_85 ~= "rematch")) then
                v201 = true
            elseif v200 then
                v201 = not v154
            else
                v201 = v200
            end
            local v_u_202 = not (v201 and v144) and "" or (v144.name or "") .. "#" .. tostring(v195) .. (v200 and "#fake" or "")
            if v_u_202 ~= v_u_118 then
                v_u_118 = v_u_202
                v_u_109.Visible = v201
                if v201 and v144 then
                    local v203 = v_u_113
                    if v145 then
                        v198 = ""
                    elseif v195 > 0 then
                        v198 = v199
                    end
                    v203.Image = v198
                    local v_u_204 = v144.name or "They"
                    v_u_116.Text = ("%* wants"):format(v_u_204)
                    task.spawn(function()
                        -- upvalues: (ref) v_u_8, (ref) v_u_16, (ref) v_u_3, (ref) v_u_204, (ref) v_u_118, (copy) v_u_202, (ref) v_u_116
                        local function v210(p205) -- name: width
                            -- upvalues: (ref) v_u_8, (ref) v_u_16, (ref) v_u_3
                            local v_u_206 = Instance.new("GetTextBoundsParams")
                            v_u_206.Text = p205
                            v_u_206.Font = v_u_8.HEAD
                            v_u_206.Size = v_u_16
                            v_u_206.Width = 1000
                            local function v207()
                                -- upvalues: (ref) v_u_3, (copy) v_u_206
                                return v_u_3:GetTextBoundsAsync(v_u_206)
                            end
                            local v208, v209 = pcall(v207)
                            return not v208 and 0 or v209.X
                        end
                        local v211 = ("%* wants"):format(v_u_204)
                        while v210(v211) > 160 and (utf8.len(v_u_204) and utf8.len(v_u_204) > 1) do
                            local v212 = v_u_204
                            local v213 = utf8.offset(v_u_204, -1) - 1
                            v_u_204 = string.sub(v212, 1, v213)
                            v211 = ("%*\226\128\166 wants"):format(v_u_204)
                        end
                        if v_u_118 == v_u_202 then
                            v_u_116.Text = v211
                        end
                    end)
                    v_u_7.play("found")
                    v_u_8.pop(v_u_111, 0.55, 1.08, 0.34)
                end
            end
            local v214 = v_u_12.face
            local v215 = v_u_115
            if not v_u_109.Visible then
                v145 = nil
            end
            v214(v215, v145)
            local v216 = not v153 and 0 or v152 - v142
            v_u_62.count.Visible = v153
            local v217 = v_u_62.countText
            local v218
            if v153 then
                local v219 = math.ceil(v216)
                v218 = tostring(v219)
            else
                v218 = ""
            end
            v217.Text = v218
            v_u_62.drain.Visible = v153
            local v220 = v152 - v_u_6.overAt
            local v221 = math.max(v220, 1)
            local v222 = v_u_62.drain
            local v223 = UDim2.fromOffset
            local v224 = v216 / v221
            local v225 = math.clamp(v224, 0, 1) * 112
            v222.Size = v223(math.max(v225, 0), 5)
            v_u_63.count.Visible = false
            v_u_63.drain.Visible = false
            local v226 = v154 and "Next" or "Next\nmatch"
            if v_u_63.word.Text ~= v226 then
                v_u_63.word.Text = v226
            end
            v_u_63.sub.Visible = v154
            v_u_63.sub.Text = "Updating"
            v_u_138(v_u_62, v153, v_u_85 == "rematch", v_u_88)
            local v227 = v_u_138
            local v228 = v_u_63
            local v229 = not v153
            if v229 then
                v229 = not v154
            end
            v227(v228, v229, v_u_85 == "next", v154)
            if v175 then
                local v230 = v175.rematch == "wide"
                v_u_62.b.hit.Visible = v175.rematch ~= "none"
                v_u_63.b.hit.Visible = v175.next ~= "none"
                v_u_83(v_u_62, v230 and 272 or 132, p_u_20)
                local v231 = v_u_83
                local v232 = v_u_63
                local v233 = v175.nextWide and 272 or 132
                local v234
                if v175.nextWide then
                    v234 = p_u_20
                else
                    v234 = p_u_20 + 132 + 8
                end
                v231(v232, v233, v234)
                if v230 then
                    v_u_62.pips.Visible = false
                    v_u_62.count.Visible = false
                    v_u_62.drain.Visible = false
                    v_u_62.sub.Visible = v154
                    local v235 = v_u_97
                    local v236 = v_u_71
                    local v237
                    if v154 then
                        v237 = nil
                    else
                        v237 = v175.rematchFaces
                    end
                    v235(v236, v237)
                    local v238 = v_u_62.tick[1]
                    local v239 = v_u_62.tick[2]
                    v238.Visible = false
                    v239.Visible = false
                else
                    v_u_71.frame.Visible = false
                end
                if v175.rematch == "dead" then
                    v_u_88 = true
                    v_u_138(v_u_62, false, false, true)
                end
                if v175.next == "search" then
                    if v_u_63.word.Text ~= "Next" then
                        v_u_63.word.Text = "Next"
                    end
                    v_u_63.sub.Visible = v154
                    local v240 = v_u_97
                    local v241 = v_u_72
                    local v242
                    if v154 then
                        v242 = nil
                    else
                        v242 = v175.nextFaces
                    end
                    v240(v241, v242)
                    return
                elseif v175.next == "lobby" then
                    local v243 = not v175.nextWide and "Lobby" or ("Lobby %*"):format(v175.nextSub)
                    if v_u_63.word.Text ~= v243 then
                        v_u_63.word.Text = v243
                    end
                    v_u_63.word.TextTruncate = Enum.TextTruncate.AtEnd
                    v_u_63.sub.Text = v154 and "Updating" or v175.nextSub
                    v_u_63.sub.Visible = v154 or not v175.nextWide
                    v_u_72.frame.Visible = false
                    v_u_138(v_u_63, not v154, v_u_85 == "next", v154)
                else
                    v_u_72.frame.Visible = false
                end
            else
                v_u_83(v_u_62, 132, p_u_20)
                v_u_83(v_u_63, 132, p_u_20 + 132 + 8)
                v_u_71.frame.Visible = false
                v_u_72.frame.Visible = false
                return
            end
        else
            v_u_84.Visible = false
            v_u_109.Visible = false
            v_u_118 = ""
            return
        end
    end
    v_u_25(false)
    return v_u_25, function(p244) -- name: place
        -- upvalues: (copy) v_u_62, (copy) p_u_20, (copy) v_u_63, (copy) v_u_109, (copy) v_u_84
        v_u_62.b.hit.Position = UDim2.fromOffset(p_u_20, p244)
        v_u_63.b.hit.Position = UDim2.fromOffset(p_u_20 + 132 + 8, p244)
        v_u_109.Position = UDim2.fromOffset(-4, p244 + 38)
        v_u_84.Position = UDim2.fromOffset(p_u_20, p244 - 40 - 6)
    end
end
return v_u_17
