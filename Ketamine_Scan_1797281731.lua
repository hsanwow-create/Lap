local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("GuiService")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("UserInputService")
local v5 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_6 = require(v5.Config)
local v_u_7 = require(v5.Heat)
local v_u_8 = require(v5.BallPath)
local v_u_9 = require(v5.Miss)
local v_u_10 = require(v5.HudLayout)
local v_u_11 = require(v5.Net)
local v_u_12 = require(v5.Progress)
local v_u_13 = require(v5.Road)
local v_u_14 = require(v5.Shop)
local v_u_15 = require(v5.Twist)
local v_u_16 = require(v5.Titles)
local v_u_17 = require(v5.CoachMog)
local v_u_18 = require(v5.FirstFive)
require(v5.WinRun)
local v_u_19 = require(v5.EndNews)
local v_u_20 = require(v5.Rank)
local v_u_21 = require(v5.Rings)
local v_u_22 = require(v5.Arena)
local v_u_23 = require(script.Parent.State)
local v_u_24 = require(script.Parent.Control)
local v_u_25 = require(script.Parent.Sfx)
local v_u_26 = require(script.Parent.UpdateBanner)
local v_u_27 = require(script.Parent.UIKit)
local v_u_28 = require(script.Parent.Pad)
local v_u_29 = require(script.Parent.ProgressHud)
local v_u_30 = require(script.Parent.StreakCard)
local v_u_31 = require(script.Parent.SocialAsks)
local v_u_32 = require(script.Parent.FriendInvite)
v_u_31.blockers.endCard = v_u_23.endBusy
local v_u_33 = require(script.Parent.EndChoice)
local v_u_34 = require(script.Parent.AdWatch)
local v_u_35 = require(script.Parent.Challenge)
local v_u_36 = require(script.Parent.MatchIntro)
local v_u_37 = require(script.Parent.FirstCard)
local v_u_38 = require(script.Parent.RingFx)
local v_u_39 = require(script.Parent.ShopIcons)
local v_u_40 = require(script.Parent.RunFx)
local v_u_41 = require(script.Parent.RankFx)
local v_u_42 = require(script.Parent.Admin)
local v_u_43 = require(script.Parent.Lineup)
local v_u_44 = v_u_27.C
local v_u_45 = v_u_27.M
local v_u_46 = v_u_27.words
local v_u_47 = {
    ["targets"] = {}
}
local v_u_48 = v_u_4.TouchEnabled
local v_u_49 = (-1 / 0)
local v_u_50 = 0
local function v_u_54(p51) -- name: nameOf
    -- upvalues: (copy) v_u_23, (copy) v_u_17
    local v52 = v_u_23.keepers[p51]
    if not v52 then
        return "?"
    end
    if v_u_23.isMine(p51) then
        return "YOU"
    end
    if v52.mog then
        return v_u_17.NAME
    end
    if v52.kind == "bot" then
        local v53 = v52.guise
        if type(v53) ~= "table" then
            return ("BOT %*"):format(v52.personality or "")
        end
    end
    return v52.name or "?"
end
local function v_u_59() -- name: clockText
    -- upvalues: (copy) v_u_23, (copy) v_u_6
    if v_u_23.golden and v_u_23.phase == "play" then
        return "GOLDEN GOAL", nil
    end
    if v_u_23.phase ~= "play" and v_u_23.phase ~= "intro" then
        return "", nil
    end
    local v55 = v_u_23.endsAt - workspace:GetServerTimeNow()
    local v56 = math.ceil(v55)
    local v57 = v_u_6.Duel.MatchTime
    local v58 = math.clamp(v56, 0, v57)
    return string.format("%d:%02d", v58 // 60, v58 % 60), v58
end
local v_u_60 = v_u_6.Heat.Colours[2]
local v_u_61 = 0
local v_u_62 = false
local function v_u_66(p63, p64, p65) -- name: setPiece
    -- upvalues: (copy) v_u_27
    if p63.on == p64 then
        return
    else
        p63.on = p64
        if p64 and p65 == "pop" then
            v_u_27.slide(p63.g, p63.dir, true, false)
            v_u_27.swap(p63.scale)
        else
            v_u_27.slide(p63.g, p63.dir, p64, p65 == "slide")
        end
    end
end
local v_u_67 = v_u_27.G
local v_u_227 = {
    ["WHITE"] = Color3.new(1, 1, 1),
    ["DIM"] = 0.55,
    ["seeThrough"] = function(p68, p_u_69) -- name: seeThrough
        -- upvalues: (copy) v_u_27
        local function v86(p70) -- name: one
            -- upvalues: (ref) v_u_27, (copy) p_u_69
            if p70:IsA("TextLabel") then
                local v71
                if p70 == nil then
                    v71 = false
                else
                    v71 = p70:GetAttribute("Soft") == true
                end
                if v71 then
                    v_u_27.fade(p70, p_u_69)
                    return
                end
                local v72 = p70.Parent
                local v73
                if v72 == nil then
                    v73 = false
                else
                    v73 = v72:GetAttribute("Soft") == true
                end
                if not v73 then
                    local v74 = p70.TextTransparency
                    local v75 = p70:GetAttribute("BaseText")
                    if type(v75) == "number" then
                        v74 = v75
                    else
                        p70:SetAttribute("BaseText", v74)
                    end
                    p70.TextTransparency = v74 + (1 - v74) * p_u_69
                    return
                end
                return
            elseif p70:IsA("UIStroke") then
                local v76 = p70.Parent
                local v77, v78
                if v76 then
                    local v79
                    if v76 == nil then
                        v79 = false
                    else
                        v79 = v76:GetAttribute("Soft") == true
                    end
                    if v79 then
                        return
                    else
                        local v80 = v76.Parent
                        local v81
                        if v80 == nil then
                            v81 = false
                        else
                            v81 = v80:GetAttribute("Soft") == true
                        end
                        if not v81 then
                            v77 = p70.Transparency
                            v78 = p70:GetAttribute("BaseClear")
                            if type(v78) == "number" then
                                v77 = v78
                            else
                                p70:SetAttribute("BaseClear", v77)
                            end
                            p70.Transparency = v77 + (1 - v77) * p_u_69
                        end
                    end
                else
                    v77 = p70.Transparency
                    v78 = p70:GetAttribute("BaseClear")
                    if type(v78) == "number" then
                        v77 = v78
                    else
                        p70:SetAttribute("BaseClear", v77)
                    end
                    p70.Transparency = v77 + (1 - v77) * p_u_69
                    return
                end
            else
                if p70:IsA("ImageLabel") then
                    local v82 = p70.ImageTransparency
                    local v83 = p70:GetAttribute("BaseImage")
                    if type(v83) == "number" then
                        v82 = v83
                    else
                        p70:SetAttribute("BaseImage", v82)
                    end
                    p70.ImageTransparency = v82 + (1 - v82) * p_u_69
                    return
                end
                if p70:IsA("GuiObject") then
                    local v84 = p70.BackgroundTransparency
                    local v85 = p70:GetAttribute("BaseBack")
                    if type(v85) == "number" then
                        v84 = v85
                    else
                        p70:SetAttribute("BaseBack", v84)
                    end
                    p70.BackgroundTransparency = v84 + (1 - v84) * p_u_69
                end
                return
            end
        end
        v86(p68)
        for _, v87 in p68:GetDescendants() do
            v86(v87)
        end
    end,
    ["riseFill"] = function(p88, p89, p_u_90, p91) -- name: riseFill
        -- upvalues: (copy) v_u_27
        local v92 = v_u_27.box(p88, UDim2.fromScale(1, 1), UDim2.new(), nil, p89, true)
        v92.Name = "Fill"
        v92.ZIndex = p91
        local v_u_93 = Instance.new("UIGradient")
        v_u_93.Rotation = 90
        v_u_93.Transparency = NumberSequence.new(1)
        v_u_93.Parent = v92
        local v_u_94 = -1
        return function(p95)
            -- upvalues: (ref) v_u_94, (copy) v_u_93, (copy) p_u_90
            local v96 = math.clamp(p95, 0, 1)
            local v97 = v96 - v_u_94
            if math.abs(v97) < 0.001 then
                return
            else
                v_u_94 = v96
                local v98 = 1 - v96
                if v96 <= 0 then
                    v_u_93.Transparency = NumberSequence.new(1)
                    return
                elseif v98 <= 0.001 then
                    v_u_93.Transparency = NumberSequence.new(p_u_90)
                else
                    local v99 = v_u_93
                    local v100 = NumberSequence.new
                    local v101 = {}
                    local v102 = NumberSequenceKeypoint.new(0, 1)
                    local v103 = NumberSequenceKeypoint.new(v98, 1)
                    local v104 = NumberSequenceKeypoint.new
                    local v105 = v98 + 0.001
                    __set_list(v101, 1, {v102, v103, v104(math.min(v105, 0.9995), p_u_90), NumberSequenceKeypoint.new(1, p_u_90)})
                    v99.Transparency = v100(v101)
                end
            end
        end
    end,
    ["innerRing"] = function(p106, p107, p108, p109) -- name: innerRing
        -- upvalues: (copy) v_u_27
        local v110 = v_u_27.box(p106, UDim2.fromScale(1, 1), UDim2.new(), nil, nil, true)
        v110.Name = "Ring"
        v110.ZIndex = p109
        local v111 = v_u_27.border(v110, p107, p108, Enum.LineJoinMode.Round)
        v111.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        return v111
    end,
    ["chip"] = v_u_27.chip,
    ["BUG"] = {
        ["h"] = 48,
        ["tileW"] = 42,
        ["tileH"] = 38,
        ["tileGap"] = 3,
        ["name"] = 21,
        ["nameSmall"] = nil,
        ["face"] = 34,
        ["faceGap"] = 6,
        ["slot"] = 80,
        ["edge"] = 7,
        ["minSlot"] = 24,
        ["clockY"] = 49,
        ["nameSmall"] = v_u_27.MIN_TEXT
    },
    ["scoreBug"] = function(p112) -- name: scoreBug
        -- upvalues: (copy) v_u_227, (copy) v_u_27, (copy) v_u_44, (copy) v_u_1, (copy) v_u_10
        local v_u_113 = v_u_227.BUG
        local v_u_114 = require(script.Parent.StandIn)
        local v_u_115 = v_u_27.glass(p112, 400, v_u_113.h, UDim2.fromScale(0.5, 0), Vector2.new(0.5, 0), "glass", 16)
        local function v128(p116) -- name: tile
            -- upvalues: (ref) v_u_44, (ref) v_u_227, (ref) v_u_27, (copy) v_u_115, (copy) v_u_113
            local v117
            if p116 then
                v117 = v_u_44.volt
            else
                v117 = v_u_227.WHITE
            end
            local v118 = v_u_27.box
            local v119 = v_u_115.face
            local v120 = UDim2.fromOffset(v_u_113.tileW, v_u_113.tileH)
            local v121 = UDim2.new
            local v122 = 0.5
            local v123
            if p116 then
                v123 = -v_u_113.tileGap
            else
                v123 = v_u_113.tileGap
            end
            local v124 = v118(v119, v120, v121(v122, v123, 0.5, 0), Vector2.new(p116 and 1 or 0, 0.5), v117)
            v124.Name = p116 and "Mine" or "Theirs"
            v124.BackgroundTransparency = p116 and 0.84 or 0.9
            local v125 = Instance.new("UICorner")
            v125.CornerRadius = UDim.new(0, 10)
            v125.Parent = v124
            local v126 = v_u_27.border(v124, 2, v117, Enum.LineJoinMode.Round)
            v126.BorderStrokePosition = Enum.BorderStrokePosition.Inner
            v126.Transparency = p116 and 0.45 or 0.82
            local v127 = v_u_27.text(v124, "0", 28, {
                ["font"] = v_u_27.BODY,
                ["colour"] = v117
            })
            v127.AnchorPoint = Vector2.new(0.5, 0.5)
            v127.Position = UDim2.fromScale(0.5, 0.5)
            v127.Size = UDim2.new(1, 0, 0, 30)
            return v127
        end
        local v129 = v128(true)
        local v130 = v128(false)
        local v_u_131 = v_u_113.tileGap + v_u_113.tileW + v_u_113.faceGap + v_u_113.face / 2
        local function v145(p132) -- name: face
            -- upvalues: (ref) v_u_27, (copy) v_u_115, (copy) v_u_113, (copy) v_u_131, (ref) v_u_227, (ref) v_u_44, (copy) v_u_114
            local v133 = v_u_27.box
            local v134 = v_u_115.face
            local v135 = UDim2.fromOffset(v_u_113.face, v_u_113.face)
            local v136 = UDim2.new
            local v137 = 0.5
            local v138
            if p132 then
                v138 = -v_u_131
            else
                v138 = v_u_131
            end
            local v139 = v133(v134, v135, v136(v137, v138, 0.5, 0), Vector2.new(0.5, 0.5), v_u_227.WHITE)
            v139.Name = p132 and "MyFace" or "TheirFace"
            v139.BackgroundTransparency = 0.88
            local v140 = Instance.new("UICorner")
            v140.CornerRadius = UDim.new(0.5, 0)
            v140.Parent = v139
            local v141 = v_u_27.border
            local v142 = 2
            local v143
            if p132 then
                v143 = v_u_44.volt
            else
                v143 = v_u_227.WHITE
            end
            v141(v139, v142, v143, Enum.LineJoinMode.Round).Transparency = p132 and 0 or 0.6
            local v144 = Instance.new("ImageLabel")
            v144.BackgroundTransparency = 1
            v144.Size = UDim2.fromScale(1, 1)
            v140:Clone().Parent = v144
            v144.Parent = v139
            return v144, v_u_114.viewport(v144, v139.ZIndex + 1)
        end
        local v146 = v145(true)
        local v_u_147, v_u_148 = v145(false)
        local v149 = v_u_1.LocalPlayer.UserId
        v146.Image = v149 <= 0 and "" or ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v149)
        local v_u_150 = {}
        local v_u_151 = {
            ["mog"] = true
        }
        local v_u_152 = v_u_131 + v_u_113.face / 2 + v_u_113.faceGap
        local function v161(p153, p154, p155) -- name: name
            -- upvalues: (ref) v_u_27, (copy) v_u_115, (copy) v_u_113, (copy) v_u_152
            local v156 = v_u_27.text(v_u_115.face, p153, v_u_113.name, {
                ["colour"] = p155
            })
            v156.AnchorPoint = Vector2.new(p154 and 1 or 0, 0.5)
            local v157 = UDim2.new
            local v158 = 0.5
            local v159
            if p154 then
                v159 = -v_u_152
            else
                v159 = v_u_152
            end
            v156.Position = v157(v158, v159, 0.5, 0)
            local v160
            if p154 then
                v160 = Enum.TextXAlignment.Right
            else
                v160 = Enum.TextXAlignment.Left
            end
            v156.TextXAlignment = v160
            v156.TextTruncate = Enum.TextTruncate.AtEnd
            return v156
        end
        local v_u_162 = v161("You", true, v_u_44.volt)
        local v_u_163 = v161("", false, v_u_227.WHITE)
        local v_u_164 = Instance.new("TextLabel")
        v_u_164.Name = "Measure"
        v_u_164.BackgroundTransparency = 1
        v_u_164.TextTransparency = 1
        v_u_164.FontFace = v_u_27.HEAD
        v_u_164.TextSize = v_u_113.name
        v_u_164.Size = UDim2.fromOffset(0, v_u_113.name)
        v_u_164.AutomaticSize = Enum.AutomaticSize.X
        v_u_164.Parent = v_u_115.face
        local v_u_165 = v_u_113.slot
        local v_u_166 = false
        local function v169() -- name: fitName
            -- upvalues: (copy) v_u_163, (ref) v_u_27, (copy) v_u_164, (ref) v_u_165, (copy) v_u_113
            local v167 = v_u_163
            local v168
            if v_u_165 < v_u_27.textWidth(v_u_164) then
                v168 = v_u_113.nameSmall
            else
                v168 = v_u_113.name
            end
            v167.TextSize = v168
        end
        v_u_163:GetPropertyChangedSignal("Text"):Connect(function()
            -- upvalues: (copy) v_u_164, (copy) v_u_163
            v_u_164.Text = v_u_163.Text
        end)
        v_u_164:GetPropertyChangedSignal("TextBounds"):Connect(v169)
        local function v181(p170) -- name: setRoom
            -- upvalues: (ref) v_u_165, (copy) v_u_113, (ref) v_u_10, (copy) v_u_152, (copy) v_u_115, (copy) v_u_162, (copy) v_u_163, (ref) v_u_166, (ref) v_u_27, (copy) v_u_164
            local v171 = v_u_113.slot
            local v172 = v_u_10.NAME_IN + p170 - v_u_152 - v_u_113.edge
            v_u_165 = math.min(v171, v172)
            if v_u_165 < v_u_113.minSlot then
                v_u_165 = 0
            end
            local v173 = v_u_152
            local v174
            if v_u_165 > 0 then
                v174 = v_u_165
            else
                v174 = -v_u_113.faceGap
            end
            local v175 = v173 + v174 + v_u_113.edge
            v_u_115.holder.Size = UDim2.fromOffset(2 * v175, v_u_113.h)
            for _, v176 in { v_u_162, v_u_163 } do
                local v177
                if v_u_165 > 0 then
                    v177 = not v_u_166
                else
                    v177 = false
                end
                v176.Visible = v177
                local v178 = v_u_165
                v176.Size = UDim2.fromOffset(math.max(v178, 1), v_u_113.name + 2)
            end
            local v179 = v_u_163
            local v180
            if v_u_165 < v_u_27.textWidth(v_u_164) then
                v180 = v_u_113.nameSmall
            else
                v180 = v_u_113.name
            end
            v179.TextSize = v180
        end
        v181(v_u_10.NAME_W)
        local function v198(p182) -- name: smallFaces
            -- upvalues: (copy) v_u_152, (ref) v_u_27, (copy) v_u_115, (ref) v_u_227, (ref) v_u_44, (copy) v_u_114
            local v183 = {}
            for v184 = 1, 2 do
                local v185 = v_u_152 + (v184 - 1) * 28 + 12
                local v186 = v_u_27.box
                local v187 = v_u_115.face
                local v188 = UDim2.fromOffset(24, 24)
                local v189 = UDim2.new
                local v190 = 0.5
                if p182 then
                    v185 = -v185
                end
                local v191 = v186(v187, v188, v189(v190, v185, 0.5, 0), Vector2.new(0.5, 0.5), v_u_227.WHITE)
                v191.Name = p182 and "MateFace" or "FoeFace"
                v191.BackgroundTransparency = 0.88
                v191.Visible = false
                local v192 = Instance.new("UICorner")
                v192.CornerRadius = UDim.new(0.5, 0)
                v192.Parent = v191
                local v193 = v_u_27.border
                local v194 = 2
                local v195
                if p182 then
                    v195 = v_u_44.volt
                else
                    v195 = v_u_227.WHITE
                end
                v193(v191, v194, v195, Enum.LineJoinMode.Round).Transparency = p182 and 0.3 or 0.6
                local v196 = Instance.new("ImageLabel")
                v196.BackgroundTransparency = 1
                v196.Size = UDim2.fromScale(1, 1)
                v192:Clone().Parent = v196
                v196.Parent = v191
                local v197 = {
                    ["img"] = v196,
                    ["vp"] = v_u_114.viewport(v196, v191.ZIndex + 1),
                    ["frame"] = v191
                }
                table.insert(v183, v197)
            end
            return v183
        end
        local v_u_199 = v198(true)
        local v_u_200 = v198(false)
        local function v217(p201, p202) -- name: setTeam
            -- upvalues: (ref) v_u_166, (copy) v_u_162, (ref) v_u_165, (copy) v_u_163, (copy) v_u_199, (copy) v_u_200, (copy) v_u_114, (copy) v_u_151, (copy) v_u_150
            local v203 = #p201 + #p202 > 0
            v_u_166 = v203
            local v204 = v_u_162
            local v205 = not v203
            if v205 then
                v205 = v_u_165 > 0
            end
            v204.Visible = v205
            local v206 = v_u_163
            local v207 = not v203
            if v207 then
                v207 = v_u_165 > 0
            end
            v206.Visible = v207
            for _, v208 in {
                { v_u_199, p201 },
                { v_u_200, p202 }
            } do
                for v209, v210 in v208[1] do
                    local v211 = v208[2][v209]
                    v210.frame.Visible = v211 ~= nil
                    if not v211 then
                        continue
                    end
                    local v212
                    if v211.guise or v211.bot then
                        v212 = ""
                    else
                        local v213 = v211.userId or 0
                        v212 = v213 <= 0 and "" or ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v213)
                    end
                    if v210.img.Image ~= v212 then
                        v210.img.Image = v212
                    end
                    local v214 = v_u_114.face
                    local v215 = v210.vp
                    local v216
                    if v211.guise then
                        v216 = v211.guise
                    elseif v211.bot and v211.mog then
                        v216 = v_u_151
                    elseif v211.bot then
                        v216 = v_u_150
                    else
                        v216 = nil
                    end
                    v214(v215, v216)
                end
            end
        end
        local v218 = v_u_227.chip(p112, 28, UDim2.new(0.5, 0, 0, v_u_113.clockY), Vector2.new(0.5, 0), 20, {
            ["font"] = v_u_27.BODY
        }, 12)
        local v219 = Instance.new("UIScale")
        v219.Parent = v218.holder
        return {
            ["card"] = v_u_115.holder,
            ["mine"] = v129,
            ["theirs"] = v130,
            ["opName"] = v_u_163,
            ["clock"] = v218,
            ["clockScale"] = v219,
            ["setRoom"] = v181,
            ["setFaces"] = function(p220, p221, p222, p223) -- name: setFaces
                -- upvalues: (copy) v_u_147, (copy) v_u_114, (copy) v_u_148, (copy) v_u_151, (copy) v_u_150
                local v224 = (p221 or p222 or p220 <= 0) and "" or ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(p220)
                if v_u_147.Image ~= v224 then
                    v_u_147.Image = v224
                end
                local v225 = v_u_114.face
                local v226 = v_u_148
                if not p221 then
                    if p222 and p223 then
                        p221 = v_u_151
                    elseif p222 then
                        p221 = v_u_150
                    else
                        p221 = nil
                    end
                end
                v225(v226, p221)
            end,
            ["setTeam"] = v217
        }
    end
}
local function v_u_239(p228, p229, p230, p231) -- name: leaveButton
    -- upvalues: (copy) v_u_27, (copy) v_u_227, (copy) v_u_4, (copy) v_u_25, (copy) v_u_24
    local v232 = v_u_27.button(p228, 66, p229, p230)
    local v233 = p231 and 44 or 40
    local v234 = v_u_27.box(v232.face, UDim2.fromOffset(v233, v233), UDim2.new(0.5, 0, 0, (p231 and 2 or 4) + v233 / 2), Vector2.new(0.5, 0.5))
    v234.Name = "Disc"
    local v235 = v_u_27.box(v234, UDim2.fromScale(1, 1), UDim2.new())
    v235.ZIndex = 1
    v_u_27.glassSkin(v235, "button")
    for _, v236 in { 45, -45 } do
        local v237 = v_u_27.box(v235, UDim2.fromOffset(20, 4), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5), v_u_227.WHITE)
        v237.Rotation = v236
        v237.ZIndex = 2
        local v238 = Instance.new("UICorner")
        v238.CornerRadius = UDim.new(0.5, 0)
        v238.Parent = v237
    end
    if v_u_4.KeyboardEnabled and not p231 then
        v_u_227.chip(v232.face, 21, UDim2.new(1, 0, 0, v233 + 4 + 2), Vector2.new(1, 0), 15, {
            ["font"] = nil,
            ["shadow"] = 0,
            ["font"] = v_u_27.BODY
        }, 8).text.Text = "Leave (Q)"
    end
    v232.tap.Activated:Connect(function()
        -- upvalues: (ref) v_u_25, (ref) v_u_24
        v_u_25.play("tap")
        v_u_24.leave()
    end)
    v_u_27.shortcut(v232, Enum.KeyCode.ButtonB, function()
        -- upvalues: (ref) v_u_25, (ref) v_u_24
        v_u_25.play("tap")
        v_u_24.leave()
    end, UDim2.fromOffset(4, 8), 28)
    return v232
end
function v_u_47.start() -- name: start
    -- upvalues: (copy) v_u_1, (copy) v_u_27, (copy) v_u_227, (copy) v_u_23, (copy) v_u_239, (copy) v_u_10, (copy) v_u_2, (copy) v_u_48, (copy) v_u_24, (copy) v_u_67, (copy) v_u_47, (copy) v_u_44, (copy) v_u_28, (copy) v_u_6, (copy) v_u_7, (copy) v_u_25, (copy) v_u_40, (copy) v_u_46, (copy) v_u_18, (copy) v_u_29, (copy) v_u_14, (copy) v_u_39, (copy) v_u_3, (copy) v_u_36, (copy) v_u_41, (copy) v_u_33, (copy) v_u_35, (copy) v_u_54, (copy) v_u_59, (copy) v_u_60, (ref) v_u_50, (copy) v_u_66, (copy) v_u_26, (ref) v_u_61, (copy) v_u_45, (copy) v_u_11, (copy) v_u_16, (copy) v_u_13, (copy) v_u_30, (copy) v_u_17, (copy) v_u_34, (copy) v_u_12, (copy) v_u_19, (ref) v_u_62, (copy) v_u_32, (copy) v_u_21, (copy) v_u_38, (copy) v_u_22, (copy) v_u_43, (copy) v_u_37, (copy) v_u_20, (copy) v_u_42, (copy) v_u_31, (copy) v_u_15, (copy) v_u_9, (copy) v_u_8, (ref) v_u_49
    local v240 = v_u_1.LocalPlayer:WaitForChild("PlayerGui")
    local _, v_u_241, v_u_242 = v_u_27.screen("DuelHud", 1, "safe", v240)
    local _, v_u_243, _ = v_u_27.screen("DuelCard", 3, "none", v240)
    local v_u_244 = v_u_27.box(v_u_241, UDim2.fromOffset(400, 88), UDim2.new(0.5, 0, 0, 6), Vector2.new(0.5, 0))
    local v245 = Instance.new("UIScale")
    v245.Parent = v_u_244
    v_u_244.Visible = false
    local v_u_246 = {
        ["g"] = nil,
        ["dir"] = "top",
        ["scale"] = nil,
        ["on"] = false,
        ["g"] = v_u_244,
        ["scale"] = v245
    }
    local v_u_247 = v_u_227.scoreBug(v_u_244)
    local v_u_248 = v_u_247.clock.text
    local v_u_249 = v_u_247.clockScale
    local v_u_250 = v_u_239(v_u_241, UDim2.new(1, -1, 0, 2), Vector2.new(1, 0))
    local v251 = v_u_250.hit
    local v252 = Instance.new("UIScale")
    v252.Parent = v251
    v251.Visible = false
    local v_u_253 = {
        ["g"] = nil,
        ["dir"] = "right",
        ["scale"] = nil,
        ["on"] = false,
        ["g"] = v251,
        ["scale"] = v252
    }
    local function v263() -- name: placeChrome
        -- upvalues: (copy) v_u_242, (ref) v_u_27, (copy) v_u_241, (ref) v_u_10, (copy) v_u_244, (copy) v_u_247, (copy) v_u_250
        local v254 = v_u_242()
        local v255, v256, v257 = v_u_27.topbar(v_u_241, v254)
        local v258 = v_u_241.Size.X.Offset
        local v259 = v255 < v256
        local v260, v261 = v_u_10.topRow(v258, v255, v256, v257)
        v_u_27.setHome(v_u_244, UDim2.new(0.5, 0, 0, v260))
        v_u_247.setRoom(v261)
        local v262 = (not v259 or v256 >= v258 - 1) and 0 or v258 - 1 - (v256 - 4)
        v_u_27.setHome(v_u_250.hit, UDim2.new(1, -1 - v262, 0, 2))
    end
    v_u_241:GetPropertyChangedSignal("Size"):Connect(v263)
    v_u_241:GetPropertyChangedSignal("AbsolutePosition"):Connect(v263)
    v_u_2:GetPropertyChangedSignal("TopbarInset"):Connect(v263)
    v263()
    local function v_u_264(_) end
    local v_u_265 = {}
    local v_u_266, v_u_267, v_u_268, v_u_269, v_u_270, v_u_271, v_u_272, v_u_273, v_u_274, v_u_275, v_u_276
    if v_u_48 then
        local v_u_281 = v_u_27.button(v_u_241, 96, UDim2.new(1, -12, 1, -22), Vector2.new(1, 1), function(p277)
            -- upvalues: (ref) v_u_24
            if v_u_24.isHolding() then
                v_u_24.kick(p277)
            else
                v_u_24.save(p277)
            end
        end, function(p278)
            -- upvalues: (copy) v_u_265, (ref) v_u_67, (ref) v_u_227
            for _, v279 in { v_u_265.saveSkin, v_u_265.kickSkin } do
                local v280
                if p278 then
                    v280 = v_u_67.voltDown
                else
                    v280 = v_u_227.WHITE
                end
                v279.BackgroundColor3 = v280
            end
        end, true)
        local v282 = v_u_281.hit
        local v283 = Instance.new("UIScale")
        v283.Parent = v282
        v282.Visible = false
        v_u_266 = {
            ["g"] = nil,
            ["dir"] = "right",
            ["scale"] = nil,
            ["on"] = false,
            ["g"] = v282,
            ["scale"] = v283
        }
        v_u_47.targets.big = v_u_281.hit
        local function v293(p284, p285) -- name: face
            -- upvalues: (ref) v_u_27, (copy) v_u_281, (ref) v_u_44, (ref) v_u_67, (ref) v_u_264, (ref) v_u_227, (copy) v_u_265
            local v286 = v_u_27.box(v_u_281.face, UDim2.fromOffset(90, 90), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
            local v287 = v_u_27.halo
            local v288
            if p284 then
                v288 = v_u_44.heat[1]
            else
                v288 = v_u_67.volt[2]
            end
            local v289 = v287(v286, v288, v_u_67.glow, "round")
            local v290 = v_u_27.box(v286, UDim2.fromScale(1, 1), UDim2.new())
            v290.ZIndex = 1
            v_u_27.glassSkin(v290, "volt")
            if p284 then
                v_u_264 = v_u_227.riseFill(v290, v_u_67.ink, 0.72, 2)
                v_u_265.kickRing = v_u_227.innerRing(v290, 6, v_u_44.heat[1], 4)
                v_u_265.kickGlow = v289
                v_u_265.kickSkin = v290
            else
                v_u_265.saveSkin = v290
            end
            local v291 = v_u_27.text(v290, p285, 25, {
                ["colour"] = nil,
                ["shadow"] = 0,
                ["colour"] = v_u_67.ink
            })
            v291.AnchorPoint = Vector2.new(0.5, 0.5)
            v291.Position = UDim2.fromScale(0.5, 0.5)
            v291.Size = UDim2.new(1, 0, 0, 27)
            v291.ZIndex = 3
            local v292 = Instance.new("UIScale")
            v292.Parent = v286
            return v286, v292
        end
        local v294, v295 = v293(false, "Save")
        v_u_267 = v294
        v_u_268 = v295
        local v296, v297 = v293(true, "Kick")
        v_u_269 = v296
        v_u_270 = v297
        v_u_269.Visible = false
        local v299 = v_u_27.button(v_u_241, 64, UDim2.new(1, -26, 1, -145), Vector2.new(1, 1), function(p298)
            -- upvalues: (ref) v_u_24
            if v_u_24.isHolding() then
                v_u_24.save(p298)
            else
                v_u_24.volley(p298)
            end
        end, nil, true)
        local v300 = v299.hit
        local v301 = Instance.new("UIScale")
        v301.Parent = v300
        v300.Visible = false
        v_u_271 = {
            ["g"] = nil,
            ["dir"] = "right",
            ["scale"] = nil,
            ["on"] = false,
            ["g"] = v300,
            ["scale"] = v301
        }
        v_u_47.targets.fake = v299.hit
        v_u_272 = v_u_27.box(v299.face, UDim2.fromOffset(60, 60), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
        local v302 = v_u_27.halo(v_u_272, v_u_44.volt, v_u_67.glow, "round")
        if v302 then
            v302.Visible = false
        end
        v_u_265.litGlow = v302
        local v303 = v_u_27.box(v_u_272, UDim2.fromScale(1, 1), UDim2.new())
        v303.ZIndex = 1
        v_u_27.glassSkin(v303, "button")
        v_u_273 = v_u_227.riseFill(v303, v_u_227.WHITE, 0.78, 2)
        v_u_265.litRing = v_u_227.innerRing(v303, 3, v_u_44.volt, 4)
        v_u_265.litRing.Parent.Visible = false
        v_u_274 = v_u_27.text(v303, "Fake", 19, {
            ["font"] = nil,
            ["shadow"] = 0,
            ["font"] = v_u_27.BODY
        })
        v_u_274.AnchorPoint = Vector2.new(0.5, 0.5)
        v_u_274.Position = UDim2.fromScale(0.5, 0.5)
        v_u_274.Size = UDim2.new(1, 0, 0, 21)
        v_u_274.ZIndex = 3
        v_u_275 = v_u_27.backArrow(v303, 30, v_u_227.WHITE)
        v_u_275.ZIndex = 3
        for _, v304 in v_u_275:GetDescendants() do
            if not v304:IsA("GuiObject") then
                continue
            end
            v304.ZIndex = 3
        end
        v_u_275.Visible = false
        v_u_265.volleyChip = v_u_227.chip(v299.hit, 26, UDim2.new(0, -6, 0.5, 0), Vector2.new(1, 0.5), v_u_27.MIN_TEXT, {
            ["font"] = nil,
            ["shadow"] = 0,
            ["font"] = v_u_27.BODY
        }, 9)
        v_u_265.volleyChip.text.Text = "Volley"
        v_u_276 = v_u_265.volleyChip.holder
        v_u_276.Visible = false
    else
        v_u_274 = nil
        v_u_267 = nil
        v_u_275 = nil
        v_u_276 = nil
        v_u_269 = nil
        v_u_270 = nil
        v_u_268 = nil
        v_u_266 = nil
        v_u_271 = nil
        v_u_273 = function(_) end
        v_u_272 = nil
    end
    local v_u_305 = v_u_27.box(v_u_241, UDim2.fromOffset(444, 52), UDim2.new(1, -10, 1, -10), Vector2.new(1, 1))
    v_u_27.glass(v_u_305, 444, 52, UDim2.new(), nil, "glass", 14).holder.Size = UDim2.fromScale(1, 1)
    local v_u_306 = v_u_27.box(v_u_305, UDim2.fromOffset(420, 40), UDim2.new(1, -14, 0.5, 0), Vector2.new(1, 0.5))
    v_u_306.ZIndex = 2
    local v307 = Instance.new("UIListLayout")
    v307.FillDirection = Enum.FillDirection.Horizontal
    v307.HorizontalAlignment = Enum.HorizontalAlignment.Right
    v307.VerticalAlignment = Enum.VerticalAlignment.Center
    v307.SortOrder = Enum.SortOrder.LayoutOrder
    v307.Padding = UDim.new(0, 18)
    v307.Parent = v_u_306
    function v_u_227.legendFit()
        -- upvalues: (copy) v_u_306, (copy) v_u_305
        local v308 = 0
        local v309 = 0
        for _, v310 in v_u_306:GetChildren() do
            if not (v310:IsA("Frame") and v310.Visible) then
                continue
            end
            v308 = v308 + v310.Size.X.Offset
            v309 = v309 + 1
        end
        local v311 = v_u_305
        local v312 = UDim2.fromOffset
        local v313 = v309 - 1
        v311.Size = v312(v308 + math.max(v313, 0) * 18 + 24, 52)
    end
    local function v327(p_u_314, p315, p316, p317) -- name: chip
        -- upvalues: (ref) v_u_27, (copy) v_u_306, (ref) v_u_227
        local v_u_318 = v_u_27.box(v_u_306, UDim2.fromOffset(40, 40), UDim2.new())
        v_u_318.LayoutOrder = p315
        local v319
        if p317 then
            local v320 = v_u_27.text(v_u_318, "Hold", 22)
            v320.Size = UDim2.fromOffset(62, 24)
            v320.AnchorPoint = Vector2.new(0, 0.5)
            v320.Position = UDim2.fromScale(0, 0.5)
            v320.TextXAlignment = Enum.TextXAlignment.Left
            v319 = 62
        else
            v319 = 0
        end
        local v_u_321 = v319 + (p316(v_u_318, v319) + 8)
        local v_u_322 = v_u_27.text(v_u_318, p_u_314, 22)
        v_u_322.AnchorPoint = Vector2.new(0, 0.5)
        v_u_322.Position = UDim2.new(0, v_u_321, 0.5, 0)
        v_u_322.TextXAlignment = Enum.TextXAlignment.Left
        local function v326() -- name: fit
            -- upvalues: (ref) v_u_27, (copy) v_u_322, (copy) p_u_314, (copy) v_u_318, (ref) v_u_321, (ref) v_u_227
            local v323 = v_u_27.textWidth(v_u_322)
            local v324 = #p_u_314 * 12
            local v325 = math.max(v323, v324)
            v_u_322.Size = UDim2.fromOffset(v325 + 4, 24)
            v_u_318.Size = UDim2.fromOffset(v_u_321 + v325 + 4, 40)
            v_u_227.legendFit()
        end
        v_u_322:GetPropertyChangedSignal("TextBounds"):Connect(v326)
        v326()
        return v_u_318
    end
    local v_u_328 = Enum.KeyCode.ButtonA
    local v_u_331 = v327("Save", 1, function(p329, p330)
        -- upvalues: (ref) v_u_28, (copy) v_u_328
        v_u_28.glyph(p329, v_u_328, 38).Position = UDim2.fromOffset(p330, 1)
        return 38
    end)
    local v_u_332 = Enum.KeyCode.ButtonR2
    local v_u_335 = v327("Volley", 2, function(p333, p334)
        -- upvalues: (ref) v_u_28, (copy) v_u_332
        v_u_28.glyph(p333, v_u_332, 38).Position = UDim2.fromOffset(p334, 1)
        return 38
    end)
    local v_u_336 = Enum.KeyCode.ButtonL2
    local function v_u_339(p337, p338)
        -- upvalues: (ref) v_u_28, (copy) v_u_336
        v_u_28.glyph(p337, v_u_336, 38).Position = UDim2.fromOffset(p338, 1)
        return 38
    end
    local v_u_340 = Enum.KeyCode.ButtonA
    local function v_u_343(p341, p342)
        -- upvalues: (ref) v_u_28, (copy) v_u_340
        v_u_28.glyph(p341, v_u_340, 38).Position = UDim2.fromOffset(p342, 1)
        return 38
    end
    local v_u_348 = v327("Fake", 3, function(p344, p345)
        -- upvalues: (copy) v_u_339, (ref) v_u_27, (copy) v_u_343
        local v346 = v_u_339(p344, p345)
        local v347 = v_u_27.text(p344, "/", 22, {
            ["font"] = v_u_27.BODY
        })
        v347.Size = UDim2.fromOffset(16, 24)
        v347.AnchorPoint = Vector2.new(0, 0.5)
        v347.Position = UDim2.new(0, p345 + v346 + 2, 0.5, 0)
        return v346 + 20 + v_u_343(p344, p345 + v346 + 20)
    end)
    local v_u_349 = Enum.KeyCode.ButtonR2
    local v_u_352 = v327("Kick", 4, function(p350, p351)
        -- upvalues: (ref) v_u_28, (copy) v_u_349
        v_u_28.glyph(p350, v_u_349, 38).Position = UDim2.fromOffset(p351, 1)
        return 38
    end)
    local v353 = v_u_6.Legend.Mouse
    local v_u_354 = "Space"
    local v_u_360 = v327("Save", 1, function(p355, p356)
        -- upvalues: (copy) v_u_354, (ref) v_u_27
        local v357 = #v_u_354 * 13 + 22
        local v358 = v_u_27.box(p355, UDim2.fromOffset(v357, 36), UDim2.fromOffset(p356, 2))
        v358.Name = "Cap"
        v_u_27.glassSkin(v358, "button", 10)
        local v359 = v_u_27.text(v358, v_u_354, v_u_27.MIN_TEXT, {
            ["font"] = nil,
            ["shadow"] = 0,
            ["font"] = v_u_27.BODY
        })
        v359.AnchorPoint = Vector2.new(0.5, 0.5)
        v359.Position = UDim2.fromScale(0.5, 0.5)
        v359.Size = UDim2.new(1, 0, 0, v_u_27.MIN_TEXT + 2)
        return v357
    end)
    local v_u_361 = v353.Left
    local v_u_366 = v327("Volley", 2, function(p362, p363)
        -- upvalues: (copy) v_u_361
        local v364 = Instance.new("ImageLabel")
        v364.Name = "Glyph"
        v364.BackgroundTransparency = 1
        local v365 = v_u_361
        v364.Image = "rbxassetid://" .. tostring(v365)
        v364.ScaleType = Enum.ScaleType.Fit
        v364.Size = UDim2.fromOffset(34, 46)
        v364.Position = UDim2.fromOffset(p363, -3)
        v364.Parent = p362
        return 34
    end)
    local v_u_367 = v353.Left
    local v_u_372 = v327("Kick", 3, function(p368, p369)
        -- upvalues: (copy) v_u_367
        local v370 = Instance.new("ImageLabel")
        v370.Name = "Glyph"
        v370.BackgroundTransparency = 1
        local v371 = v_u_367
        v370.Image = "rbxassetid://" .. tostring(v371)
        v370.ScaleType = Enum.ScaleType.Fit
        v370.Size = UDim2.fromOffset(34, 46)
        v370.Position = UDim2.fromOffset(p369, -3)
        v370.Parent = p368
        return 34
    end)
    local v_u_373 = v353.Right
    local function v_u_378(p374, p375)
        -- upvalues: (copy) v_u_373
        local v376 = Instance.new("ImageLabel")
        v376.Name = "Glyph"
        v376.BackgroundTransparency = 1
        local v377 = v_u_373
        v376.Image = "rbxassetid://" .. tostring(v377)
        v376.ScaleType = Enum.ScaleType.Fit
        v376.Size = UDim2.fromOffset(34, 46)
        v376.Position = UDim2.fromOffset(p375, -3)
        v376.Parent = p374
        return 34
    end
    local v_u_379 = "Space"
    local function v_u_385(p380, p381)
        -- upvalues: (copy) v_u_379, (ref) v_u_27
        local v382 = #v_u_379 * 13 + 22
        local v383 = v_u_27.box(p380, UDim2.fromOffset(v382, 36), UDim2.fromOffset(p381, 2))
        v383.Name = "Cap"
        v_u_27.glassSkin(v383, "button", 10)
        local v384 = v_u_27.text(v383, v_u_379, v_u_27.MIN_TEXT, {
            ["font"] = nil,
            ["shadow"] = 0,
            ["font"] = v_u_27.BODY
        })
        v384.AnchorPoint = Vector2.new(0.5, 0.5)
        v384.Position = UDim2.fromScale(0.5, 0.5)
        v384.Size = UDim2.new(1, 0, 0, v_u_27.MIN_TEXT + 2)
        return v382
    end
    local v_u_390 = v327("Fake", 4, function(p386, p387)
        -- upvalues: (copy) v_u_378, (ref) v_u_27, (copy) v_u_385
        local v388 = v_u_378(p386, p387)
        local v389 = v_u_27.text(p386, "/", 22, {
            ["font"] = v_u_27.BODY
        })
        v389.Size = UDim2.fromOffset(16, 24)
        v389.AnchorPoint = Vector2.new(0, 0.5)
        v389.Position = UDim2.new(0, p387 + v388 + 2, 0.5, 0)
        return v388 + 20 + v_u_385(p386, p387 + v388 + 20)
    end)
    local v391 = Instance.new("UIScale")
    v391.Parent = v_u_305
    v_u_305.Visible = false
    local v_u_392 = {
        ["g"] = nil,
        ["dir"] = "right",
        ["scale"] = nil,
        ["on"] = false,
        ["g"] = v_u_305,
        ["scale"] = v391
    }
    local v_u_393 = false
    local v_u_394 = false
    local v_u_395 = false
    local function v_u_400() -- name: fakeLate
        -- upvalues: (ref) v_u_24
        local v396 = v_u_24.shotState()
        local v397 = v396 and (not v396.done and (v396.kickAt == nil and not v396.cancelled))
        if v397 then
            v397 = not v396.fake
        end
        local v398 = v_u_24.fakeOpen
        local v399
        if v397 then
            v399 = workspace:GetServerTimeNow()
        else
            v399 = nil
        end
        return not v398(v399)
    end
    local v401 = v_u_227.chip(v_u_244, 28, UDim2.new(0.5, 0, 0, v_u_227.BUG.clockY), Vector2.new(0.5, 0), v_u_27.MIN_TEXT, {
        ["font"] = v_u_27.BODY
    }, 12)
    local v_u_402 = v401.text
    local v403 = v401.holder
    local v404 = Instance.new("UIScale")
    v404.Parent = v403
    v403.Visible = false
    local v_u_405 = {
        ["g"] = nil,
        ["dir"] = "top",
        ["scale"] = nil,
        ["on"] = false,
        ["g"] = v403,
        ["scale"] = v404
    }
    local v406 = v_u_27.glassButton(v_u_241, 220, 74, UDim2.new(0.5, 0, 1, -16), Vector2.new(0.5, 1), "volt", function()
        -- upvalues: (ref) v_u_23, (ref) v_u_25, (ref) v_u_24
        if not v_u_23.guideHold and (not v_u_23.guide or v_u_23.guidePlay) then
            v_u_25.play("tap")
            v_u_24.play()
        end
    end)
    local v407 = v_u_27.box(v406.hit, UDim2.fromScale(1, 1), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
    v407.Name = "Breath"
    v407.ZIndex = 1
    local v408 = v406.hit:FindFirstChild("Halo")
    if v408 then
        v408.Parent = v407
    end
    v406.face.Parent = v407
    v_u_27.shortcut(v406, Enum.KeyCode.ButtonA, function()
        -- upvalues: (ref) v_u_23, (ref) v_u_25, (ref) v_u_24
        if not v_u_23.guide or v_u_23.guidePlay then
            v_u_25.play("tap")
            v_u_24.play()
        end
    end, UDim2.fromScale(0.08, 0.2))
    local v_u_409 = v_u_27.text(v406.face, "Play", 40, {
        ["colour"] = nil,
        ["shadow"] = 0,
        ["colour"] = v_u_27.G.ink
    })
    v_u_409.Size = UDim2.fromScale(1, 1)
    v_u_409.ZIndex = 3
    v_u_23.playButton = v406.hit
    local v_u_410 = v_u_40.chip(v406.hit, 20)
    local v411 = v_u_410.frame
    v411.BackgroundTransparency = 0
    v411.BackgroundColor3 = v_u_27.G.ink
    v411.Size = UDim2.fromOffset(40, 32)
    v411.AnchorPoint = Vector2.new(0, 0.5)
    v411.Position = UDim2.new(1, -30, 0, 1)
    v411.ZIndex = 3
    local v412 = Instance.new("UICorner")
    v412.CornerRadius = UDim.new(0.5, 0)
    v412.Parent = v411
    v_u_27.border(v411, 2, Color3.new(1, 1, 1)).Transparency = 0.75
    local v413 = Instance.new("UIPadding")
    v413.PaddingLeft = UDim.new(0, 6)
    v413.PaddingRight = UDim.new(0, 10)
    v413.Parent = v411
    for _, v414 in v411:GetDescendants() do
        if v414:IsA("GuiObject") then
            v414.ZIndex = 3
        end
        if not v414:IsA("TextLabel") then
            continue
        end
        v414.FontFace = v_u_27.BODY
        v414.TextColor3 = Color3.new(1, 1, 1)
        local v415 = v414:FindFirstChildOfClass("UIStroke")
        if not v415 then
            continue
        end
        v415:Destroy()
    end
    local v416 = v406.hit
    local v417 = Instance.new("UIScale")
    v417.Parent = v416
    v416.Visible = false
    local v_u_418 = {
        ["g"] = nil,
        ["dir"] = "bottom",
        ["scale"] = nil,
        ["on"] = false,
        ["g"] = v416,
        ["scale"] = v417
    }
    local v_u_419 = v_u_27.label(v406.hit, v_u_46("You\'re next!"), v_u_27.MIN_TEXT, 2.5)
    v_u_419.Size = UDim2.fromOffset(300, v_u_27.MIN_TEXT)
    v_u_419.AnchorPoint = Vector2.new(0.5, 1)
    v_u_419.Position = UDim2.new(0.5, 0, 0, -8)
    v_u_419.Visible = false
    require(script.Parent.ModeChip).build(v406.hit, v_u_419)
    local v_u_420 = require(script.Parent.PartyPlay).build(v406.face, v_u_409, v_u_419)
    local v_u_421 = v_u_27.box(v406.face, UDim2.fromScale(1, 1), UDim2.new())
    v_u_421.ZIndex = 2
    v_u_421.Visible = false
    v_u_27.glassSkin(v_u_421, "button", 14)
    local v_u_422 = v_u_27.box(v406.hit, UDim2.fromOffset(340, 58), UDim2.new(0.5, 0, 0, -12), Vector2.new(0.5, 1), v_u_44.ink)
    v_u_23.playBar = v_u_422
    local v423 = Instance.new("UICorner")
    v423.CornerRadius = UDim.new(0, 16)
    v423.Parent = v_u_422
    v_u_27.border(v_u_422, 3, v_u_44.frame)
    v_u_422.Visible = false
    local v424 = v_u_27.icon(v_u_422, "badge", 40)
    v424.Position = UDim2.fromOffset(10, 9)
    local v_u_425 = v_u_27.label(v424, "", 20, 2)
    v_u_425.Size = UDim2.fromScale(1, 1)
    local v426 = v_u_27.box(v_u_422, UDim2.fromOffset(200, 16), UDim2.fromOffset(60, 21), nil, v_u_44.well)
    local v427 = Instance.new("UICorner")
    v427.CornerRadius = UDim.new(0.5, 0)
    v427.Parent = v426
    v_u_27.border(v426, 2.5, v_u_44.ink)
    local v_u_428 = v_u_27.box(v426, UDim2.fromScale(0, 1), UDim2.new(), nil, v_u_44.lvlDeep)
    local v429 = Instance.new("UICorner")
    v429.CornerRadius = UDim.new(0.5, 0)
    v429.Parent = v_u_428
    local v_u_430 = v_u_27.label(v_u_422, "", v_u_27.MIN_TEXT, 2.5, v_u_44.lvl)
    v_u_430.TextXAlignment = Enum.TextXAlignment.Left
    v_u_430.Size = UDim2.fromOffset(260, v_u_27.MIN_TEXT)
    v_u_430.Position = UDim2.fromOffset(60, -v_u_27.MIN_TEXT - 6)
    local v_u_431 = v_u_27.box(v_u_422, UDim2.fromOffset(56, 56), UDim2.new(1, -6, 0.5, 0), Vector2.new(1, 0.5))
    local v_u_432 = Instance.new("UIScale")
    v_u_432.Parent = v407
    local v_u_433 = ""
    local function v457() -- name: refreshNextBar
        -- upvalues: (ref) v_u_1, (ref) v_u_18, (ref) v_u_23, (copy) v_u_419, (copy) v_u_422, (copy) v_u_432, (copy) v_u_420, (ref) v_u_29, (ref) v_u_433, (copy) v_u_425, (copy) v_u_428, (copy) v_u_430, (copy) v_u_431, (ref) v_u_14, (ref) v_u_39, (ref) v_u_27, (ref) v_u_44
        local v434 = v_u_1.LocalPlayer
        local v435 = v434:GetAttribute("Matches")
        local v436 = v434:GetAttribute("ProgressLoaded") == true and (type(v435) == "number" and v_u_18.playBar(v435)) and (v434:GetAttribute("FirstKit") ~= true and ((not v_u_23.guide or v_u_23.guidePlay) and not v_u_419.Visible))
        if v436 then
            v436 = v_u_23.myKey == nil
        end
        v_u_422.Visible = v436
        local v437 = v_u_432
        local v438
        if v436 or v_u_420.breathe then
            local v439 = os.clock() * 4
            v438 = math.sin(v439) * 0.04 + 1
        else
            v438 = 1
        end
        v437.Scale = v438
        if v436 then
            local v440 = v_u_29.totals()
            local v441 = tostring(v440)
            if v441 == v_u_433 then
                return
            else
                v_u_433 = v441
                local v442, v443, v444 = v_u_18.toNextLevel(v440)
                local v445 = v_u_425
                local v446 = v443 - 1
                v445.Text = tostring(v446)
                v_u_428.Size = UDim2.fromScale(math.clamp(v444, 0.06, 1), 1)
                local v447, v448 = string.match(v442, "^(%d+) (.+)$")
                local v449 = v_u_430
                if v447 then
                    v442 = ("%* MORE %*!"):format(v447, v448)
                end
                v449.Text = v442
                for _, v450 in v_u_431:GetChildren() do
                    v450:Destroy()
                end
                local v451 = v_u_18.nextPrize(v440)
                local v452 = v_u_14.item(v451)
                if v452 then
                    v_u_39.item(v_u_431, 56, 56, UDim2.new(), v452, v452.kind, 10)
                    local v453 = v_u_27.box(v_u_431, UDim2.fromOffset(52, 24), UDim2.new(0.5, 0, 1, 2), Vector2.new(0.5, 0), v_u_44.lvl)
                    v453.ZIndex = 4
                    local v454 = Instance.new("UICorner")
                    v454.CornerRadius = UDim.new(0, 6)
                    v454.Parent = v453
                    v_u_27.border(v453, 2, v_u_44.ink)
                    local v455 = v_u_27.label(v453, ("LV %*"):format(v443), v_u_27.MIN_TEXT, 0, v_u_44.ink)
                    v455.Size = UDim2.fromScale(1, 1)
                    v455.ZIndex = 5
                else
                    local v456 = v_u_27.icon(v_u_431, "coin", 40)
                    v456.AnchorPoint = Vector2.new(0.5, 0.5)
                    v456.Position = UDim2.fromScale(0.5, 0.5)
                end
            end
        else
            return
        end
    end
    v_u_3.RenderStepped:Connect(v457)
    local v_u_458 = v_u_27.box(v_u_241, UDim2.new(1, 0, 0, 32), UDim2.new(0.5, 0, 0, 118), Vector2.new(0.5, 0))
    v_u_458.ZIndex = 3
    v_u_458.Visible = false
    local v_u_459 = Instance.new("UIScale")
    v_u_459.Parent = v_u_458
    local v_u_460 = v_u_227.chip(v_u_458, 32, UDim2.fromScale(0.5, 0), Vector2.new(0.5, 0), 22, nil, 14)
    local v_u_461 = v_u_27.box(v_u_241, UDim2.new(1, 0, 0, 96), UDim2.new(0.5, 0, 0, 150), Vector2.new(0.5, 0))
    v_u_461.ZIndex = 3
    v_u_461.Visible = false
    local v_u_462 = Instance.new("UIScale")
    v_u_462.Parent = v_u_461
    local v_u_463 = {
        ["slam"] = nil,
        ["pill"] = nil,
        ["slams"] = nil,
        ["slams"] = {}
    }
    local function v_u_469(p464, p465) -- name: slamFor
        -- upvalues: (copy) v_u_463, (ref) v_u_27, (copy) v_u_461
        local v466 = ("%*@%*"):format(p464, p465)
        local v467 = v_u_463.slams[v466]
        if not v467 then
            v467 = v_u_27.slam(v_u_461, p464, p465)
            v467.frame.Position = UDim2.fromScale(0.5, 0.5)
            v467.frame.Visible = false
            local v468 = Instance.new("UIScale")
            v468.Name = "Fit"
            v468.Parent = v467.frame
            v_u_463.slams[v466] = v467
        end
        return v467
    end
    for v470, v471 in {
        ["GOAL!"] = 96,
        ["ANKLES!"] = 64,
        ["POST AND IN!"] = 44,
        ["BALL SPEED UP!"] = 44
    } do
        v_u_469(v470, v471)
    end
    local v_u_472 = v_u_36.new(v_u_241)
    local function v_u_474(p473) -- name: fadeBig
        -- upvalues: (ref) v_u_227, (copy) v_u_461
        v_u_227.seeThrough(v_u_461, p473)
    end
    local v475 = v_u_27.box(v_u_243, UDim2.new(0, 320, 1, 0), UDim2.new(1, -300, 0, 0))
    v475.Active = true
    local v476 = v_u_27.glass(v475, 320, 393, UDim2.fromOffset(0, -2), nil, nil, 22)
    v476.holder.Size = UDim2.new(1, 0, 1, 4)
    v476.holder.ZIndex = 0
    v476.face.BackgroundTransparency = 0.2
    local v477 = Instance.new("UIScale")
    v477.Parent = v475
    v475.Visible = false
    local v_u_478 = {
        ["g"] = nil,
        ["dir"] = "drawer",
        ["scale"] = nil,
        ["on"] = false,
        ["g"] = v475,
        ["scale"] = v477
    }
    local v_u_479 = v_u_27.slam(v475, "You win!", 44)
    local v_u_480 = v_u_479.frame
    v_u_480:GetPropertyChangedSignal("Size"):Connect(function() -- name: place
        -- upvalues: (copy) v_u_480
        v_u_480.Position = UDim2.fromOffset(18 + v_u_480.Size.X.Offset / 2, 34)
    end)
    v_u_480.Position = UDim2.fromOffset(18 + v_u_480.Size.X.Offset / 2, 34)
    local v_u_481 = v_u_27.text(v475, "", 38)
    v_u_481.Size = UDim2.fromOffset(220, 40)
    v_u_481.Position = UDim2.fromOffset(18, 16)
    v_u_481.TextXAlignment = Enum.TextXAlignment.Left
    v_u_481.TextYAlignment = Enum.TextYAlignment.Top
    local v482 = v_u_27.box(v475, UDim2.fromOffset(280, 62), UDim2.fromOffset(14, 70))
    local v_u_483 = Instance.new("UIScale")
    v_u_483.Parent = v482
    local v_u_484 = v_u_27.icon(v482, "rookie", 56)
    v_u_484.AnchorPoint = Vector2.new(0, 0.5)
    v_u_484.Position = UDim2.fromScale(0, 0.5)
    local v_u_485 = Instance.new("UIScale")
    v_u_485.Parent = v_u_484
    local v_u_486 = v_u_27.text(v482, "", 50, {
        ["font"] = v_u_27.BODY,
        ["colour"] = v_u_44.cup
    })
    v_u_486.TextXAlignment = Enum.TextXAlignment.Left
    v_u_486.AutomaticSize = Enum.AutomaticSize.X
    v_u_486.Size = UDim2.fromOffset(0, 52)
    v_u_486.AnchorPoint = Vector2.new(0, 0.5)
    v_u_486.Position = UDim2.new(0, 66, 0.5, 0)
    local v_u_487 = Instance.new("UIScale")
    v_u_487.Parent = v_u_486
    local v_u_488 = Instance.new("CanvasGroup")
    v_u_488.Name = "Change"
    v_u_488.BorderSizePixel = 0
    v_u_488.Size = UDim2.fromOffset(60, 34)
    v_u_488.AnchorPoint = Vector2.new(0, 0.5)
    v_u_488.Position = UDim2.new(0, 160, 0.5, 0)
    local v489 = Instance.new("UICorner")
    v489.CornerRadius = UDim.new(0.5, 0)
    v489.Parent = v_u_488
    local v490 = v_u_27.border(v_u_488, 2, Color3.new(1, 1, 1), Enum.LineJoinMode.Round)
    v490.BorderStrokePosition = Enum.BorderStrokePosition.Inner
    v490.Transparency = 0.75
    v_u_488.Parent = v482
    local v_u_491 = v_u_27.text(v_u_488, "", 22, {
        ["font"] = nil,
        ["shadow"] = 0,
        ["font"] = v_u_27.BODY
    })
    v_u_491.Size = UDim2.fromScale(1, 1)
    local v_u_492 = Instance.new("UIScale")
    v_u_492.Parent = v_u_488
    local function v_u_502(p493, p494) -- name: setChange
        -- upvalues: (copy) v_u_491, (ref) v_u_27, (copy) v_u_488, (ref) v_u_44
        v_u_491.Text = p493
        local v495 = v_u_491
        local v496
        if p494 then
            v496 = Color3.new(1, 1, 1)
        else
            v496 = v_u_27.G.sub
        end
        v495.TextColor3 = v496
        local v497 = v_u_488
        local v498
        if p494 then
            v498 = v_u_44.cupDeep
        else
            v498 = v_u_27.G.glass
        end
        v497.BackgroundColor3 = v498
        v_u_488.BackgroundTransparency = p494 and 0 or v_u_27.G.chipClear
        local v499 = v_u_488
        local v500 = UDim2.fromOffset
        local v501 = v_u_27.textWidth(v_u_491) + 24
        v499.Size = v500(math.max(v501, 46), 34)
    end
    v_u_491:GetPropertyChangedSignal("TextBounds"):Connect(function()
        -- upvalues: (copy) v_u_488, (ref) v_u_27, (copy) v_u_491
        local v503 = v_u_488
        local v504 = UDim2.fromOffset
        local v505 = v_u_27.textWidth(v_u_491) + 24
        v503.Size = v504(math.max(v505, 46), 34)
    end)
    local v_u_506 = v_u_27.box(v475, UDim2.fromOffset(280, 52), UDim2.fromOffset(14, 142))
    local v_u_507 = Instance.new("UIScale")
    v_u_507.Parent = v_u_506
    local v508 = v_u_27.icon(v_u_506, "coin", 32)
    v508.AnchorPoint = Vector2.new(0, 0.5)
    v508.Position = UDim2.fromScale(0, 0.5)
    local v_u_509 = Instance.new("UIScale")
    v_u_509.Parent = v508
    local v_u_510 = v_u_27.text(v_u_506, "+0", 26, {
        ["font"] = v_u_27.BODY,
        ["colour"] = v_u_44.coin
    })
    v_u_510.TextXAlignment = Enum.TextXAlignment.Left
    v_u_510.Size = UDim2.fromOffset(120, 30)
    v_u_510.AnchorPoint = Vector2.new(0, 0.5)
    v_u_510.Position = UDim2.new(0, 40, 0.5, 0)
    local v_u_511 = v_u_27.box(v_u_506, UDim2.fromOffset(42, 28), UDim2.new(1, -64, 0.5, 0), Vector2.new(1, 0.5), Color3.new(1, 1, 1))
    local v512 = Instance.new("UICorner")
    v512.CornerRadius = UDim.new(0, 9)
    v512.Parent = v_u_511
    local v513 = Instance.new("UIGradient")
    v513.Rotation = 90
    v513.Color = ColorSequence.new(Color3.fromRGB(255, 215, 94), Color3.fromRGB(240, 169, 26))
    v513.Parent = v_u_511
    local v_u_514 = v_u_27.text(v_u_511, "x2", v_u_27.MIN_TEXT, {
        ["font"] = nil,
        ["colour"] = nil,
        ["shadow"] = 0,
        ["font"] = v_u_27.BODY,
        ["colour"] = v_u_27.G.ink
    })
    v_u_514.Size = UDim2.fromScale(1, 1)
    local v_u_515 = Instance.new("UIScale")
    v_u_515.Parent = v_u_511
    local v_u_516 = v_u_27.dial(v_u_506, 52, 5, v_u_44.lvl, 0, true)
    v_u_516.f.AnchorPoint = Vector2.new(1, 0.5)
    v_u_516.f.Position = UDim2.fromScale(1, 0.5)
    local v517, v_u_518 = v_u_29.badge(v_u_516.inner, 36)
    v517.AnchorPoint = Vector2.new(0.5, 0.5)
    v517.Position = UDim2.fromScale(0.5, 0.5)
    v517.ZIndex = 4
    v_u_518.ZIndex = 5
    local v_u_519 = v_u_516.scale
    local v_u_520 = v_u_27.box(v475, UDim2.fromOffset(280, 40), UDim2.fromOffset(14, 206), nil, v_u_27.G.glass)
    local v521 = Instance.new("UICorner")
    v521.CornerRadius = UDim.new(0, 12)
    v521.Parent = v_u_520
    local v_u_522 = v_u_27.border(v_u_520, 2, Color3.new(1, 1, 1), Enum.LineJoinMode.Round)
    v_u_522.BorderStrokePosition = Enum.BorderStrokePosition.Inner
    local v_u_523 = Instance.new("UIScale")
    v_u_523.Parent = v_u_520
    local v524 = v_u_27.box(v_u_520, UDim2.new(1, -20, 1, 0), UDim2.fromOffset(10, 0))
    local v_u_525 = v_u_27.icon(v524, "rookie", 28)
    v_u_525.AnchorPoint = Vector2.new(0, 0.5)
    v_u_525.Position = UDim2.fromScale(0, 0.5)
    local v_u_526 = v_u_40.icon(v524, "flame", 26)
    v_u_526.AnchorPoint = Vector2.new(0, 0.5)
    v_u_526.Position = UDim2.new(0, 1, 0.5, 0)
    local v_u_527 = v_u_27.text(v524, "", 20, {
        ["font"] = v_u_27.BODY
    })
    v_u_527.TextXAlignment = Enum.TextXAlignment.Left
    v_u_527.TextTruncate = Enum.TextTruncate.AtEnd
    v_u_527.Size = UDim2.fromOffset(224, 22)
    v_u_527.AnchorPoint = Vector2.new(0, 0.5)
    v_u_527.Position = UDim2.new(0, 36, 0.5, 0)
    local v_u_528 = v_u_41.line(v524)
    v_u_239(v475, UDim2.fromOffset(229, 2), Vector2.zero, true)
    local v530 = v_u_27.hubDiscAt(v475, UDim2.fromOffset(-12, 14), Vector2.new(1, 0), "Shop", function()
        -- upvalues: (ref) v_u_25, (ref) v_u_23, (copy) v_u_243
        local v_u_529 = require(script.Parent.Locker)
        if not v_u_529.isOpen() and v_u_529.onCard() then
            v_u_25.play("tap")
            v_u_529.open("shop")
            task.spawn(function()
                -- upvalues: (copy) v_u_529, (ref) v_u_23, (ref) v_u_243
                while v_u_529.isOpen() do
                    if v_u_23.myKey and not v_u_529.onCard() then
                        v_u_529.close()
                        break
                    end
                    v_u_243.Visible = false
                    task.wait(0.1)
                end
                v_u_243.Visible = true
            end)
        end
    end)
    local v531 = v_u_39.bag(v530.disc, 34)
    v531.Position = UDim2.fromScale(0.5, 0.5)
    v531.ZIndex = 2
    local v532 = v_u_27.box(v475, UDim2.fromScale(1, 1), UDim2.new())
    local v_u_534 = v_u_33.build(v532, 18, 300, function()
        -- upvalues: (copy) v_u_520
        local v533 = v_u_520.Visible
        if v533 then
            v533 = v_u_520.Position.Y.Offset > 206
        end
        return v533
    end)
    local v_u_535 = v_u_35.cardRow(v475, v_u_506, 152)
    local v_u_536 = v_u_27.box(v_u_243, UDim2.fromScale(1, 1), UDim2.new(), nil)
    v_u_536.ZIndex = 4
    v_u_536.Visible = false
    local v_u_537 = v_u_27.box(v_u_536, UDim2.new(1, 0, 0, 196), UDim2.fromScale(0, 0.5), Vector2.new(0, 0.5), v_u_67.glass)
    v_u_537.Name = "Wash"
    v_u_537.ZIndex = 0
    v_u_537.BackgroundTransparency = 1
    local v538 = Instance.new("UIGradient")
    v538.Rotation = 90
    v538.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.3, 0),
        NumberSequenceKeypoint.new(0.7, 0),
        NumberSequenceKeypoint.new(1, 1)
    })
    v538.Parent = v_u_537
    local v_u_539 = {}
    for v540 = 1, 2 do
        local v541 = v_u_27.box(v_u_536, UDim2.new(1, 0, 0, 16), UDim2.new(), Vector2.new(0, 0.5), v_u_67.glass)
        v541.BackgroundTransparency = 0.2
        v541.ZIndex = 1
        local v542 = v_u_27.box(v541, UDim2.new(1, 0, 0, 3), UDim2.fromScale(0, v540 == 1 and 1 or 0), Vector2.new(0, v540 == 1 and 1 or 0), v_u_44.volt)
        v542.ZIndex = 2
        v_u_539[v540] = {
            ["f"] = v541,
            ["edge"] = v542
        }
    end
    local v_u_543 = v_u_27.box(v_u_536, UDim2.fromOffset(10, 80), UDim2.new(0.5, 0, 0.5, 3), Vector2.new(0.5, 0.5))
    v_u_543.Name = "Word"
    v_u_543.ZIndex = 3
    local v_u_544 = Instance.new("UIScale")
    v_u_544.Parent = v_u_543
    local v_u_545 = {
        ["won"] = true,
        ["slam"] = nil,
        ["gg"] = nil,
        ["title"] = nil,
        ["slam"] = v_u_27.slam(v_u_543, "You win!", 78, v_u_44.volt),
        ["gg"] = v_u_27.text(v_u_543, "Good game", 54),
        ["title"] = {
            ["win"] = 44,
            ["loss"] = 38
        }
    }
    v_u_545.slam.frame.Position = UDim2.fromScale(0.5, 0.5)
    v_u_545.gg.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_545.gg.Position = UDim2.fromScale(0.5, 0.5)
    v_u_545.gg.Size = UDim2.fromOffset(600, 58)
    local v_u_546 = Instance.new("CanvasGroup")
    v_u_546.Name = "Score"
    v_u_546.BackgroundTransparency = 1
    v_u_546.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_546.Position = UDim2.new(0.5, 0, 0.5, -55)
    v_u_546.Size = UDim2.fromOffset(100, 38)
    v_u_546.ZIndex = 3
    v_u_546.Visible = false
    v_u_546.Parent = v_u_536
    local v_u_547 = Instance.new("UIScale")
    v_u_547.Parent = v_u_546
    local v548 = v_u_27.box(v_u_546, UDim2.new(1, -8, 1, -8), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
    v_u_27.glassSkin(v548, "chip")
    local v_u_549 = v_u_27.text(v548, "", 22, {
        ["font"] = v_u_27.BODY
    })
    v_u_549.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_549.Position = UDim2.fromScale(0.5, 0.5)
    v_u_549.Size = UDim2.new(1, 0, 0, 24)
    v_u_549:GetPropertyChangedSignal("TextBounds"):Connect(function()
        -- upvalues: (copy) v_u_546, (ref) v_u_27, (ref) v_u_549
        v_u_546.Size = UDim2.fromOffset(v_u_27.textWidth(v_u_549) + 28 + 8, 38)
    end)
    local function v_u_581() -- name: refreshTop
        -- upvalues: (ref) v_u_23, (copy) v_u_247, (ref) v_u_54, (ref) v_u_59, (copy) v_u_248, (ref) v_u_60, (ref) v_u_227
        if v_u_23.myKey then
            local v550 = v_u_23.opponent()
            local v551
            if v_u_23.phase == "waiting" then
                v551 = false
            else
                v551 = v550 ~= 0
            end
            v_u_247.card.Visible = v551
            if v551 then
                local v552 = {}
                local v553 = 0
                local v554 = {}
                local v555 = 0
                for _, v556 in v_u_23.ring do
                    local v557 = v_u_23.keepers[v556]
                    if not (v557 and v_u_23.seatOf(v556)) then
                        continue
                    end
                    local v558 = {
                        ["userId"] = v557.userId
                    }
                    local v559
                    if v557.kind == "bot" then
                        local v560 = v557.guise
                        v559 = type(v560) ~= "table"
                    else
                        v559 = false
                    end
                    v558.bot = v559
                    local v561 = v557.guise
                    local v562
                    if type(v561) == "table" then
                        v562 = v557.guise
                    else
                        v562 = nil
                    end
                    v558.guise = v562
                    v558.mog = v557.mog == true
                    if v_u_23.onMySide(v556) then
                        local v563 = v_u_23.keepers[v556]
                        local v564
                        if v563 then
                            local v565 = v563.goals
                            v564 = type(v565) ~= "number" and 0 or v563.goals
                        else
                            v564 = 0
                        end
                        v553 = v553 + v564
                        if v556 == v_u_23.myId then
                            continue
                        end
                        table.insert(v554, v558)
                    else
                        local v566 = v_u_23.keepers[v556]
                        local v567
                        if v566 then
                            local v568 = v566.goals
                            v567 = type(v568) ~= "number" and 0 or v566.goals
                        else
                            v567 = 0
                        end
                        v555 = v555 + v567
                        if v556 == v550 then
                            continue
                        end
                        table.insert(v552, v558)
                    end
                end
                v_u_247.mine.Text = tostring(v553)
                v_u_247.theirs.Text = tostring(v555)
                v_u_247.setTeam(v554, v552)
                v_u_247.opName.Text = string.gsub(v_u_54(v550), "^BOT ", "Bot ")
                local v569 = v_u_23.keepers[v550]
                local v570
                if v569 then
                    local v571 = v569.guise
                    if type(v571) == "table" then
                        v570 = v569.guise
                    else
                        v570 = nil
                    end
                else
                    v570 = nil
                end
                local v572 = v_u_247.setFaces
                local v573
                if v569 then
                    local v574 = v569.userId
                    v573 = type(v574) ~= "number" and 0 or v569.userId
                else
                    v573 = 0
                end
                local v575
                if v569 == nil or v569.kind ~= "bot" then
                    v575 = false
                else
                    v575 = v570 == nil
                end
                local v576
                if v569 == nil then
                    v576 = false
                else
                    v576 = v569.mog == true
                end
                v572(v573, v570, v575, v576)
            end
            local v577 = v_u_59()
            v_u_248.Text = v577 == "GOLDEN GOAL" and "Golden goal" or v577
            v_u_247.clock.holder.Visible = v577 ~= ""
            local v578 = v_u_248
            local v579
            if v_u_23.hot == "" or (v_u_23.golden or (v_u_23.tutorial or (v_u_23.practice ~= 0 or v_u_23.phase ~= "play"))) then
                v579 = false
            else
                v579 = v_u_23.endsAt - workspace:GetServerTimeNow() <= v_u_23.hotFor
            end
            local v580
            if v579 then
                v580 = v_u_60
            else
                v580 = v_u_227.WHITE
            end
            v578.TextColor3 = v580
        end
    end
    local v_u_582 = ""
    local v_u_583 = "save"
    local function v_u_637() -- name: refreshPieces
        -- upvalues: (ref) v_u_23, (ref) v_u_50, (copy) v_u_246, (copy) v_u_402, (ref) v_u_582, (copy) v_u_405, (ref) v_u_27, (ref) v_u_66, (copy) v_u_253, (copy) v_u_418, (ref) v_u_26, (copy) v_u_419, (ref) v_u_46, (ref) v_u_1, (copy) v_u_409, (copy) v_u_420, (copy) v_u_421, (copy) v_u_410, (ref) v_u_48, (ref) v_u_7, (copy) v_u_265, (ref) v_u_266, (ref) v_u_271, (ref) v_u_583, (ref) v_u_267, (ref) v_u_269, (ref) v_u_270, (ref) v_u_268, (ref) v_u_24, (ref) v_u_274, (ref) v_u_275, (ref) v_u_276, (ref) v_u_28, (copy) v_u_352, (copy) v_u_348, (copy) v_u_331, (copy) v_u_335, (copy) v_u_372, (copy) v_u_390, (copy) v_u_360, (copy) v_u_366, (ref) v_u_227, (copy) v_u_392
        local v584 = v_u_23.myBall()
        local v585 = v_u_23.myKey ~= nil
        local v586 = v_u_23.phase == "over"
        local v587 = workspace:GetServerTimeNow() >= v_u_50
        local v588
        if v585 then
            v588 = not v586
            if v588 then
                v588 = v587
            end
        else
            v588 = v585
        end
        local v589 = workspace:GetServerTimeNow() < v_u_50 and "cut" or (v_u_246.on and v588 and "pop" or "slide")
        local v590, v591
        if v585 and (v_u_23.phase == "waiting" and not v_u_23.gather) then
            v590 = "Waiting for an opponent..."
            v591 = "wait"
        else
            v590 = ""
            v591 = ""
        end
        v_u_402.Text = v590
        if v591 ~= v_u_582 and (v_u_405.on and (v590 ~= "" and v589 == "pop")) then
            v_u_27.swap(v_u_405.scale)
        end
        v_u_582 = v591
        local v592 = v_u_66
        local v593 = v_u_246
        local v594 = v588 and not v_u_23.tutorial
        if v594 then
            v594 = v_u_23.practice == 0
        end
        v592(v593, v594, v589)
        v_u_66(v_u_253, v588, v589)
        local v595 = v_u_66
        local v596 = v_u_405
        if v585 then
            if v587 then
                v587 = v590 ~= ""
            end
        else
            v587 = v585
        end
        v595(v596, v587, v589)
        v_u_66(v_u_418, not v585, v585 and "cut" or "slide")
        local v597 = v_u_26.closing()
        local v598 = v_u_419
        local v599
        if v597 then
            if v_u_26.rejoining() then
                v599 = v_u_46("Moving you...")
            else
                v599 = v_u_46("Get the update now!")
            end
        else
            v599 = v_u_46("You\'re next!")
        end
        v598.Text = v599
        local v600 = v_u_23.team
        local v601 = not (v585 or v597)
        if v601 then
            v601 = v_u_23.teamBusy()
        end
        local v602 = v_u_419
        local v603 = not (v585 or v601)
        if v603 then
            v603 = v597 or v_u_1.LocalPlayer:GetAttribute("PlayQueued") == true
        end
        v602.Visible = v603
        v_u_409.Text = v597 and "Rejoin" or "Play"
        v_u_409.TextSize = v597 and 30 or 40
        v_u_420.step(v585, v597)
        v_u_421.Visible = v601
        if v601 then
            v_u_409.Visible = true
            v_u_409.Text = v600.state == "trip" and v600.name and "Joining" or "Searching"
            v_u_409.TextSize = 30
            v_u_409.TextColor3 = Color3.new(1, 1, 1)
            v_u_27.fade(v_u_409, 0.45)
        end
        local v604 = v_u_410.set
        local v605
        if v585 then
            v605 = 0
        else
            local v606 = game:GetService("Players").LocalPlayer:GetAttribute("WinRun")
            v605 = type(v606) ~= "number" and 0 or v606
        end
        v604(v605)
        if v584 then
            local v607 = v584.heat
            if v_u_48 then
                local v608 = v_u_7.colour(v607)
                v_u_265.kickRing.Color = v608
                if v_u_265.kickGlow then
                    v_u_265.kickGlow.ImageColor3 = v608
                end
            end
        end
        if v_u_266 and v_u_271 then
            local v609 = v584 and "kick" or "save"
            if v609 ~= v_u_583 then
                v_u_583 = v609
                v_u_267.Visible = v609 == "save"
                v_u_269.Visible = v609 == "kick"
                if v_u_266.on and v589 == "pop" then
                    local v610 = v_u_27.swap
                    local v611
                    if v609 == "kick" then
                        v611 = v_u_270
                    else
                        v611 = v_u_268
                    end
                    v610(v611)
                end
            end
            local v612 = v_u_23.tutorialButtons
            local v613 = v_u_66
            local v614 = v_u_266
            local v615
            if v588 then
                v615 = v612 == nil and true or v612.big == true
            else
                v615 = v588
            end
            v613(v614, v615, v589)
            local v616 = v_u_24.volleyHeld()
            if not v616 then
                if v584 == nil then
                    v616 = v_u_24.volleyComing()
                else
                    v616 = false
                end
            end
            v_u_274.Visible = not v616
            v_u_275.Visible = v616
            v_u_276.Visible = v616
            local v617 = v_u_66
            local v618 = v_u_271
            if v588 then
                if v584 ~= nil or v616 then
                    v616 = v612 == nil and true or v612.fake == true
                end
            else
                v616 = v588
            end
            v617(v618, v616, v589)
        end
        local v619 = v_u_28.active()
        local v620 = not (v619 or v_u_48)
        if v620 then
            v620 = not v_u_23.tutorial
        end
        local v621 = v_u_1.LocalPlayer:GetAttribute("Filming") == true
        local v622 = v_u_24.volleyHeld()
        if not v622 then
            if v584 == nil then
                v622 = v_u_24.volleyComing()
            else
                v622 = false
            end
        end
        local v623 = v_u_352
        local v624
        if v619 then
            v624 = v584 ~= nil
        else
            v624 = v619
        end
        v623.Visible = v624
        local v625 = v_u_348
        local v626
        if v619 then
            v626 = v584 ~= nil
        else
            v626 = v619
        end
        v625.Visible = v626
        local v627 = v_u_331
        local v628
        if v619 then
            v628 = v584 == nil
        else
            v628 = v619
        end
        v627.Visible = v628
        v_u_335.Visible = v619 and v622
        local v629 = v_u_372
        local v630
        if v620 then
            v630 = v584 ~= nil
        else
            v630 = v620
        end
        v629.Visible = v630
        local v631 = v_u_390
        local v632
        if v620 then
            v632 = v584 ~= nil
        else
            v632 = v620
        end
        v631.Visible = v632
        local v633 = v_u_360
        local v634
        if v620 then
            v634 = v584 == nil
        else
            v634 = v620
        end
        v633.Visible = v634
        v_u_366.Visible = v620 and v622
        v_u_227.legendFit()
        local v635 = v_u_66
        local v636 = v_u_392
        if v588 then
            if v619 or v620 then
                v620 = not v621
            end
        else
            v620 = v588
        end
        v635(v636, v620, v589)
    end
    local function v_u_645() -- name: refreshEnd
        -- upvalues: (ref) v_u_23, (ref) v_u_61, (copy) v_u_534, (copy) v_u_478, (copy) v_u_535, (ref) v_u_27, (copy) v_u_536, (copy) v_u_539, (copy) v_u_543, (copy) v_u_546, (copy) v_u_544, (copy) v_u_547, (copy) v_u_537
        if v_u_23.myKey ~= nil then
            v_u_61 = 0
        end
        local v638
        if v_u_23.myKey == nil or v_u_23.phase ~= "over" then
            if os.clock() < v_u_61 then
                v638 = v_u_23.myKey == nil
            else
                v638 = false
            end
        else
            v638 = true
        end
        local v639 = v_u_534
        local v640
        if v638 then
            v640 = v_u_478.on == true
        else
            v640 = v638
        end
        v639(v640)
        local v641 = v_u_535
        local v642
        if v638 then
            v642 = v_u_478.on == true
        else
            v642 = v638
        end
        v641(v642)
        if not v638 then
            if v_u_478.on then
                local v643 = v_u_478
                if v643.on ~= false then
                    v643.on = false
                    v_u_27.slide(v643.g, v643.dir, false, true)
                end
            end
            if v_u_536.Visible then
                for _, v644 in {
                    v_u_539,
                    v_u_543,
                    v_u_546,
                    v_u_544,
                    v_u_547,
                    v_u_537
                } do
                    v_u_27.stop(v644)
                end
                v_u_536.Visible = false
            end
        end
    end
    local function v_u_646() -- name: refresh
        -- upvalues: (copy) v_u_581, (copy) v_u_637, (copy) v_u_645
        v_u_581()
        v_u_637()
        v_u_645()
    end
    local v_u_647 = 0
    local function v_u_692(p648, p649, p650, p651) -- name: showBig
        -- upvalues: (ref) v_u_647, (copy) v_u_241, (ref) v_u_27, (copy) v_u_462, (copy) v_u_463, (copy) v_u_461, (copy) v_u_469, (ref) v_u_227, (ref) v_u_45, (copy) v_u_474
        v_u_647 = v_u_647 + 1
        local v_u_652 = v_u_647
        local v653 = #p648
        local v654 = v653 > 8 and 44 or (v653 > 5 and 64 or 96)
        local v_u_655 = v_u_241.Size.X.Offset - 24
        v_u_27.stop(v_u_462)
        v_u_462.Scale = 1
        if v_u_463.slam then
            v_u_463.slam.frame.Visible = false
        end
        if v_u_463.pill then
            v_u_463.pill:Destroy()
        end
        local v656 = v_u_463
        v_u_463.slam = nil
        v656.pill = nil
        v_u_461.Size = UDim2.new(1, 0, 0, v654)
        v_u_461.Visible = true
        if p651 then
            local v657 = v_u_463.slams[("%*@%*"):format(p648, v654)] == nil
            local v_u_658 = v_u_469(p648, v654)
            for _, v659 in v_u_658.frame:GetChildren() do
                if not v659:IsA("TextLabel") then
                    continue
                end
                v659.TextColor3 = p650 or v_u_227.WHITE
            end
            local v_u_660 = v_u_658.frame:FindFirstChild("Fit")
            local v661 = v_u_658.frame.Size.X.Offset
            local v662 = v_u_655 / math.max(v661, 1)
            v_u_660.Scale = math.min(1, v662)
            v_u_463.slam = v_u_658
            v_u_227.seeThrough(v_u_658.frame, 1)
            v_u_658.frame.Visible = true
            task.delay(v657 and 0.05 or 0, function()
                -- upvalues: (copy) v_u_652, (ref) v_u_647, (copy) v_u_660, (copy) v_u_655, (copy) v_u_658
                if v_u_652 == v_u_647 then
                    local v663 = v_u_660
                    local v664 = v_u_655
                    local v665 = v_u_658.frame.Size.X.Offset
                    local v666 = v664 / math.max(v665, 1)
                    v663.Scale = math.min(1, v666)
                    v_u_658.play(0)
                end
            end)
        else
            local v_u_667 = v654 + 18
            local v668 = v_u_27.glass
            local v669 = v_u_461
            local v670 = UDim2.fromScale(0.5, 0.5)
            local v671 = Vector2.new(0.5, 0.5)
            local v672 = v_u_667 / 2
            local v_u_673 = v668(v669, v_u_667, v_u_667, v670, v671, "glass", (math.floor(v672)))
            local v674 = v_u_27.text
            local v675 = v_u_673.face
            local v676 = v_u_27.cased(p648)
            local v677 = v654 * 0.82
            local v_u_678 = v674(v675, v676, math.floor(v677), {
                ["colour"] = p650 or v_u_227.WHITE
            })
            v_u_678.AnchorPoint = Vector2.new(0.5, 0.5)
            v_u_678.Position = UDim2.fromScale(0.5, 0.5)
            local v679 = UDim2.new
            local v680 = v654 * 0.82
            v_u_678.Size = v679(1, 0, 0, math.floor(v680) + 4)
            local v_u_681 = Instance.new("UIScale")
            v_u_681.Parent = v_u_673.holder
            local function v686() -- name: fit
                -- upvalues: (ref) v_u_27, (copy) v_u_678, (copy) v_u_673, (copy) v_u_667, (copy) v_u_681, (copy) v_u_655
                local v682 = v_u_27.textWidth(v_u_678) + 44
                local v683 = v_u_667
                v_u_673.holder.Size = UDim2.fromOffset(math.max(v682, v683), v_u_667)
                local v684 = v_u_681
                local v685 = v_u_655 / math.max(v682, 1)
                v684.Scale = math.min(1, v685)
            end
            v_u_678:GetPropertyChangedSignal("TextBounds"):Connect(v686)
            local v687 = v_u_27.textWidth(v_u_678) + 44
            v_u_673.holder.Size = UDim2.fromOffset(math.max(v687, v_u_667), v_u_667)
            local v688 = v_u_655 / math.max(v687, 1)
            v_u_681.Scale = math.min(1, v688)
            v_u_463.pill = v_u_673.holder
            v_u_27.pop(v_u_462, v_u_45.call0, v_u_45.callPeak, v_u_45.callTime, function(p689)
                -- upvalues: (ref) v_u_227, (ref) v_u_461
                local v690 = p689 / 0.2
                local v691 = 1 - math.min(v690, 1)
                v_u_227.seeThrough(v_u_461, v691)
            end)
        end
        task.delay(p649 or 1.1, function()
            -- upvalues: (copy) v_u_652, (ref) v_u_647, (ref) v_u_27, (ref) v_u_462, (ref) v_u_474, (ref) v_u_461
            if v_u_652 == v_u_647 then
                v_u_27.close(v_u_462, v_u_474, function()
                    -- upvalues: (ref) v_u_652, (ref) v_u_647, (ref) v_u_461
                    if v_u_652 == v_u_647 then
                        v_u_461.Visible = false
                    end
                end)
            end
        end)
    end
    local v_u_693 = 0
    local function v_u_704(p694, p695, p696) -- name: showSmall
        -- upvalues: (ref) v_u_693, (copy) v_u_460, (ref) v_u_227, (ref) v_u_27, (copy) v_u_458, (copy) v_u_459, (ref) v_u_45
        v_u_693 = v_u_693 + 1
        local v_u_697 = v_u_693
        local v698 = #p694 > 16
        v_u_460.text.Text = p694
        v_u_460.text.TextColor3 = p695 or v_u_227.WHITE
        v_u_460.text.TextSize = not v698 and 22 or v_u_27.MIN_TEXT
        v_u_458.Visible = true
        local function v_u_700(p699) -- name: fadeAll
            -- upvalues: (ref) v_u_227, (ref) v_u_458
            v_u_227.seeThrough(v_u_458, p699)
        end
        v_u_27.pop(v_u_459, v_u_45.call0, v_u_45.callPeak, v_u_45.callTime, function(p701)
            -- upvalues: (ref) v_u_227, (ref) v_u_458
            local v702 = p701 / 0.2
            local v703 = 1 - math.min(v702, 1)
            v_u_227.seeThrough(v_u_458, v703)
        end)
        task.delay(p696 or 1.4, function()
            -- upvalues: (copy) v_u_697, (ref) v_u_693, (ref) v_u_27, (ref) v_u_459, (copy) v_u_700, (ref) v_u_458
            if v_u_697 == v_u_693 then
                v_u_27.close(v_u_459, v_u_700, function()
                    -- upvalues: (ref) v_u_697, (ref) v_u_693, (ref) v_u_458
                    if v_u_697 == v_u_693 then
                        v_u_458.Visible = false
                    end
                end)
            end
        end)
    end
    local v_u_705 = nil
    local v_u_706 = nil
    local v_u_707 = nil
    local v_u_708 = nil
    local v_u_709 = nil
    local v_u_710 = nil
    local v_u_711 = nil
    local v_u_712 = nil
    local v_u_713 = nil
    v_u_11.ShopEvent.OnClientEvent:Connect(function(p714, p715)
        -- upvalues: (ref) v_u_712, (ref) v_u_713
        if p714 == "road" and type(p715) == "table" then
            v_u_712 = p715
        elseif p714 == "levelUp" and (type(p715) == "table" and p715.title == nil) then
            v_u_713 = p715
        end
    end)
    local v_u_716 = nil
    function v_u_47.introInfo() -- name: introInfo
        -- upvalues: (ref) v_u_23, (ref) v_u_29, (ref) v_u_1, (ref) v_u_16, (ref) v_u_13, (ref) v_u_30, (ref) v_u_17, (ref) v_u_54
        local v717 = v_u_23.opponent()
        local v718 = v_u_23.keepers[v717]
        local v719
        if v718 then
            local v720 = v718.guise
            if type(v720) == "table" then
                v719 = v718.guise
            else
                v719 = nil
            end
        else
            v719 = nil
        end
        local v_u_721 = nil
        local v722 = nil
        local v723 = nil
        local v724 = false
        local v725
        if v_u_29.loaded() then
            v725 = v_u_1.LocalPlayer:GetAttribute("Title")
            if type(v725) ~= "string" then
                v725 = v_u_16.START
            end
        else
            v725 = nil
        end
        if v718 and v718.kind == "human" then
            local v726 = v_u_1:GetPlayerByUserId(v718.userId or 0)
            if v726 then
                v723 = v726:GetAttribute("Title")
            else
                v723 = v726
            end
            if type(v723) ~= "string" then
                v723 = nil
            end
            if v726 == nil then
                v724 = false
            else
                v724 = v726:GetAttribute("VIP") == true
            end
        elseif v719 then
            local v727 = v719.title
            if type(v727) == "string" and v719.title ~= "" then
                v723 = v719.title
            else
                v723 = nil
            end
        elseif v718 and v718.mog then
            v723 = nil
        elseif v718 then
            v723 = v_u_16.bot(v718.difficulty, v717)
        end
        if v_u_29.loaded() then
            local v728 = v_u_1.LocalPlayer:GetAttribute("Trophies")
            v_u_721 = type(v728) ~= "number" and 0 or v728
            v722 = v_u_13.botTrophies(v_u_721, v717)
            if v718 and v718.kind == "human" then
                v722 = v_u_1:GetPlayerByUserId(v718.userId or 0)
                if v722 then
                    v722 = v722:GetAttribute("Trophies")
                end
                if type(v722) ~= "number" then
                    v722 = 0
                end
            elseif v719 then
                local v729 = v719.trophies
                if type(v729) == "number" then
                    v722 = v719.trophies
                else
                    v722 = 0
                end
            end
        end
        local v730 = 0
        local v731 = 0
        if v718 and v718.kind == "human" then
            v731 = v_u_1:GetPlayerByUserId(v718.userId or 0)
            v730 = not v731 and 0 or v_u_30.liveOf(v731)
            if v731 then
                v731 = v731:GetAttribute("WinRun")
            end
            if type(v731) ~= "number" then
                v731 = 0
            end
        elseif v719 then
            local v732 = v719.streak
            v730 = type(v732) ~= "number" and 0 or v719.streak
            local v733 = v719.run
            if type(v733) == "number" then
                v731 = v719.run
            else
                v731 = 0
            end
        end
        local v734 = {
            ["mineStreak"] = nil,
            ["theirStreak"] = nil,
            ["mineRun"] = nil,
            ["theirRun"] = nil,
            ["friendly"] = nil,
            ["theirBadge"] = nil,
            ["team"] = nil,
            ["opp"] = nil,
            ["mine"] = nil,
            ["theirs"] = nil,
            ["mineTitle"] = nil,
            ["theirTitle"] = nil,
            ["mineVip"] = nil,
            ["theirVip"] = nil,
            ["twist"] = "",
            ["mineStreak"] = v_u_30.liveOf(v_u_1.LocalPlayer),
            ["theirStreak"] = v730
        }
        local v735 = game:GetService("Players").LocalPlayer:GetAttribute("WinRun")
        v734.mineRun = type(v735) ~= "number" and 0 or v735
        v734.theirRun = v731
        v734.friendly = v_u_23.friendly
        local v736
        if v718 and (v718.mog or v_u_23.vsBot and v718.kind == "bot") then
            v736 = v_u_17.BADGE
        else
            v736 = nil
        end
        v734.theirBadge = v736
        local v_u_737 = require(script.Parent.TeamFaces)
        local v738
        if v_u_737.team() then
            local v739, v740 = v_u_737.sides()
            local function v745(p741) -- name: sum
                -- upvalues: (ref) v_u_23, (ref) v_u_721, (copy) v_u_737
                local v742 = 0
                for _, v743 in p741 do
                    local v744
                    if v743 == v_u_23.myId then
                        v744 = v_u_721
                    else
                        v744 = v_u_737.trophies(v743)
                    end
                    if v744 == nil then
                        return nil
                    end
                    v742 = v742 + v744
                end
                return v742
            end
            v738 = {
                ["mine"] = v739,
                ["theirs"] = v740,
                ["mineCups"] = v745(v739),
                ["theirCups"] = v745(v740)
            }
        else
            v738 = nil
        end
        v734.team = v738
        v734.opp = v_u_54(v717)
        v734.mine = v_u_721
        v734.theirs = v722
        v734.mineTitle = v725
        v734.theirTitle = v723
        v734.mineVip = v_u_1.LocalPlayer:GetAttribute("VIP") == true
        v734.theirVip = v724
        return v734
    end
    local v_u_746 = 0
    local v_u_747 = v_u_27.box(v475, UDim2.fromOffset(280, 40), UDim2.fromOffset(14, 202))
    local v_u_748 = -1
    local function v_u_758() -- name: boostClock
        -- upvalues: (copy) v_u_747, (ref) v_u_1, (copy) v_u_520, (ref) v_u_27, (ref) v_u_44, (ref) v_u_748
        v_u_747:ClearAllChildren()
        local v_u_749 = v_u_1.LocalPlayer:GetAttribute("BoostEnds")
        if type(v_u_749) == "number" and v_u_749 > workspace:GetServerTimeNow() then
            v_u_520.Position = UDim2.fromOffset(14, 252)
            local v_u_750 = v_u_27.box(v_u_747, UDim2.fromScale(1, 1), UDim2.new())
            v_u_27.glassSkin(v_u_750, "chip")
            local v751 = v_u_750:FindFirstChildOfClass("UIStroke")
            if v751 then
                v751.Color = v_u_44.coin
                v751.Transparency = 0
            end
            local v752 = v_u_27.icon(v_u_750, "coin", 26)
            v752.AnchorPoint = Vector2.new(0, 0.5)
            v752.Position = UDim2.new(0, 8, 0.5, 0)
            local v_u_753 = v_u_27.text(v_u_750, "", v_u_27.MIN_TEXT, {
                ["font"] = v_u_27.BODY,
                ["colour"] = v_u_44.coin
            })
            v_u_753.Size = UDim2.new(1, -44, 1, 0)
            v_u_753.Position = UDim2.fromOffset(40, 0)
            local v_u_754 = v_u_748
            task.spawn(function()
                -- upvalues: (copy) v_u_750, (copy) v_u_754, (ref) v_u_748, (copy) v_u_749, (copy) v_u_753
                while v_u_750.Parent and v_u_754 == v_u_748 do
                    local v755 = v_u_749 - workspace:GetServerTimeNow()
                    local v756 = math.floor(v755)
                    local v757 = math.max(0, v756)
                    v_u_753.Text = string.format("x2 coins \194\183 %d:%02d", v757 // 60, v757 % 60)
                    if v757 <= 0 then
                        break
                    end
                    task.wait(0.5)
                end
            end)
        else
            v_u_520.Position = UDim2.fromOffset(14, 206)
        end
    end
    local function v_u_762(p759, p760) -- name: offerAd
        -- upvalues: (ref) v_u_748, (ref) v_u_746, (copy) v_u_747, (copy) v_u_520, (ref) v_u_1, (copy) v_u_758, (ref) v_u_711, (ref) v_u_34, (ref) v_u_6
        v_u_748 = v_u_746
        v_u_747:ClearAllChildren()
        v_u_520.Position = UDim2.fromOffset(14, 206)
        local v761 = v_u_1.LocalPlayer:GetAttribute("BoostEnds")
        if p760 or (type(v761) ~= "number" or workspace:GetServerTimeNow() >= v761) then
            if p760 or p759 > 0 and ((v_u_711 or 0) >= 1 and v_u_34.allowed("Boost")) then
                v_u_34.button(v_u_747, {
                    ["placement"] = "Boost",
                    ["w"] = 280,
                    ["h"] = 40,
                    ["pos"] = nil,
                    ["words"] = nil,
                    ["glass"] = true,
                    ["preview"] = nil,
                    ["onShow"] = nil,
                    ["onRefused"] = nil,
                    ["pos"] = UDim2.new(),
                    ["words"] = ("x2 coins \194\183 %* min"):format(v_u_6.Ads.Boost.Minutes),
                    ["preview"] = p760,
                    ["onShow"] = function() -- name: onShow
                        -- upvalues: (ref) v_u_520
                        v_u_520.Position = UDim2.fromOffset(14, 252)
                    end,
                    ["onRefused"] = function() -- name: onRefused
                        -- upvalues: (ref) v_u_748, (ref) v_u_746, (ref) v_u_747, (ref) v_u_520
                        if v_u_748 == v_u_746 then
                            v_u_747:ClearAllChildren()
                            v_u_520.Position = UDim2.fromOffset(14, 206)
                        end
                    end
                })
            end
        else
            v_u_758()
            return
        end
    end
    v_u_34.onResult("Boost", function(p763)
        -- upvalues: (ref) v_u_748, (ref) v_u_746, (copy) v_u_747, (copy) v_u_520
        if p763 ~= "ShowCompleted" and v_u_748 == v_u_746 then
            v_u_747:ClearAllChildren()
            v_u_520.Position = UDim2.fromOffset(14, 206)
        end
    end)
    v_u_34.onReward(function(p764)
        -- upvalues: (ref) v_u_748, (ref) v_u_746, (ref) v_u_23, (ref) v_u_1, (copy) v_u_514, (copy) v_u_511, (ref) v_u_27, (copy) v_u_515, (ref) v_u_25, (copy) v_u_510, (copy) v_u_509, (copy) v_u_758
        if p764.placement == "Boost" and (v_u_748 == v_u_746 and v_u_23.phase == "over") then
            local v765 = p764.extra
            local v_u_766 = tonumber(v765) or 0
            if v_u_766 > 0 then
                local v767 = v_u_1.LocalPlayer:GetAttribute("CoinMult")
                v_u_514.Text = ("x%*"):format((type(v767) ~= "number" or v767 < 2) and 2 or math.floor(v767))
                v_u_511.Visible = true
                v_u_27.pop(v_u_515, 2.4, 1, 0.22)
                v_u_25.play("joyStamp")
                local v768 = v_u_510.Text
                local v769 = string.sub(v768, 2)
                local v_u_770 = tonumber(v769) or 0
                v_u_27.run(v_u_510, 0.6, function(p771)
                    -- upvalues: (ref) v_u_510, (copy) v_u_770, (copy) v_u_766
                    local v772 = v_u_510
                    local v773 = v_u_770 + v_u_766 * (1 - (1 - p771) ^ 3)
                    local v774 = math.round(v773)
                    v772.Text = "+" .. tostring(v774)
                end, function()
                    -- upvalues: (ref) v_u_27, (ref) v_u_509
                    v_u_27.bump(v_u_509)
                end)
            end
            task.delay(0.4, v_u_758)
        end
    end)
    local function v_u_936(p_u_775, p_u_776) -- name: openCard
        -- upvalues: (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_29, (ref) v_u_716, (ref) v_u_705, (ref) v_u_706, (ref) v_u_707, (ref) v_u_1, (ref) v_u_708, (ref) v_u_709, (copy) v_u_479, (copy) v_u_481, (ref) v_u_27, (copy) v_u_488, (copy) v_u_486, (copy) v_u_483, (copy) v_u_507, (copy) v_u_523, (copy) v_u_511, (copy) v_u_491, (copy) v_u_510, (ref) v_u_12, (copy) v_u_518, (copy) v_u_516, (ref) v_u_712, (ref) v_u_710, (ref) v_u_13, (copy) v_u_484, (ref) v_u_19, (copy) v_u_528, (copy) v_u_525, (copy) v_u_526, (copy) v_u_527, (copy) v_u_520, (copy) v_u_522, (ref) v_u_44, (ref) v_u_748, (copy) v_u_747, (ref) v_u_62, (ref) v_u_6, (copy) v_u_762, (ref) v_u_33, (copy) v_u_645, (copy) v_u_478, (ref) v_u_41, (ref) v_u_39, (copy) v_u_243, (copy) v_u_502, (ref) v_u_45, (copy) v_u_492, (copy) v_u_487, (ref) v_u_32, (copy) v_u_506, (copy) v_u_514, (copy) v_u_515, (ref) v_u_25, (copy) v_u_509, (copy) v_u_519, (copy) v_u_485
        local v_u_777 = v_u_746
        local v778, v779 = v_u_29.totals()
        if v_u_716 then
            local v780
            if os.clock() < v_u_61 then
                v780 = v_u_23.myKey == nil
            else
                v780 = false
            end
            if v780 then
                v778 = v_u_716
            end
        end
        local v781 = v_u_705 or v778
        local v_u_782 = v_u_706 or v779
        if p_u_776 and p_u_776.level then
            v781 = p_u_776.xp1
        end
        local v_u_783 = v_u_707
        if not v_u_783 then
            local v784 = v_u_1.LocalPlayer:GetAttribute("CoinBonus")
            v_u_783 = type(v784) ~= "number" and 0 or v784
        end
        local v_u_785 = v_u_708
        if not v_u_785 then
            local v786 = v_u_1.LocalPlayer:GetAttribute("FriendBonus")
            v_u_785 = type(v786) ~= "number" and 0 or v786
        end
        if v_u_709 then
            v_u_709:Destroy()
            v_u_709 = nil
        end
        v_u_479.frame.Visible = p_u_775
        v_u_481.Visible = not p_u_775
        v_u_481.Text = "Good game"
        v_u_27.fade(v_u_481, 1)
        if p_u_775 then
            v_u_479.play(0.24)
        end
        task.delay(0.24, function()
            -- upvalues: (copy) v_u_777, (ref) v_u_746, (copy) p_u_775, (ref) v_u_27, (ref) v_u_481
            if v_u_777 == v_u_746 and not p_u_775 then
                v_u_27.run(v_u_481, 0.08, function(p787)
                    -- upvalues: (ref) v_u_27, (ref) v_u_481
                    v_u_27.fade(v_u_481, 1 - p787)
                end)
            end
        end)
        v_u_27.stop(v_u_488)
        v_u_27.stop(v_u_486)
        local v788 = v_u_507
        local v789 = v_u_523
        v_u_483.Scale = 0.001
        v788.Scale = 0.001
        v789.Scale = 0.001
        v_u_511.Visible = false
        v_u_488.Visible = false
        v_u_491.Text = ""
        v_u_486.Text = ""
        v_u_510.Text = "+0"
        local v_u_790, v791, v792 = v_u_12.levelOf((math.max(v781, 0)))
        local v_u_793 = v791 / math.max(v792, 1)
        v_u_518.Text = tostring(v_u_790)
        v_u_27.stop(v_u_516.f)
        v_u_516.setFrac(v_u_793)
        local v_u_794, v795
        if v_u_712 then
            local v796 = v_u_712.before
            if type(v796) == "number" then
                v_u_794 = v_u_712.before
            else
                v_u_794 = v_u_710
                if not v_u_794 then
                    v795 = v_u_1.LocalPlayer:GetAttribute("Trophies")
                    v_u_794 = type(v795) ~= "number" and 0 or v795
                end
            end
        else
            v_u_794 = v_u_710
            if not v_u_794 then
                v795 = v_u_1.LocalPlayer:GetAttribute("Trophies")
                v_u_794 = type(v795) ~= "number" and 0 or v795
            end
        end
        local v_u_797 = v_u_13.tierOf(v_u_794)
        if p_u_776 and p_u_776.rank then
            v_u_797 = v_u_13.tierOf(p_u_776.t1)
        end
        v_u_27.setIcon(v_u_484, v_u_27.tierIcon(v_u_797))
        local v_u_798 = v_u_712
        local v_u_799
        if v_u_798 then
            v_u_799 = v_u_798.world
        else
            v_u_799 = nil
        end
        local v_u_800 = nil
        local v_u_801 = false
        local function v_u_820(p802) -- name: fillNews
            -- upvalues: (ref) v_u_800, (ref) v_u_19, (ref) v_u_801, (ref) v_u_528, (ref) v_u_525, (ref) v_u_526, (ref) v_u_527, (ref) v_u_520, (ref) v_u_522, (ref) v_u_44, (ref) v_u_27
            v_u_800 = v_u_19.pick(p802)
            local v803 = v_u_800
            local v804
            if v803 == nil or v803.kind ~= "rank" then
                v804 = false
            else
                local v805 = v_u_528.set
                local v806
                if p802 then
                    v806 = p802.world
                else
                    v806 = nil
                end
                v804 = v805(v806)
            end
            v_u_801 = v804
            if v803 and (v803.kind == "rank" and not v_u_801) then
                v_u_800 = v_u_19.pick(p802, true)
                v803 = v_u_800
            end
            v_u_528.f.Visible = v_u_801
            local v807
            if v803 == nil then
                v807 = false
            else
                v807 = (v803.kind == "tier" or v803.kind == "bot") and true or v803.kind == "job"
            end
            v_u_525.Visible = v807
            local v808 = v_u_526
            local v809
            if v803 == nil then
                v809 = false
            else
                v809 = not v_u_801
                if v809 then
                    v809 = not v807
                end
            end
            v808.Visible = v809
            local v810 = v_u_527
            local v811
            if v803 == nil then
                v811 = false
            else
                v811 = not v_u_801
            end
            v810.Visible = v811
            v_u_520.Visible = v803 ~= nil
            local v812 = v_u_522
            local v813
            if v803 and v803.lit then
                v813 = v_u_44.volt
            else
                v813 = Color3.new(1, 1, 1)
            end
            v812.Color = v813
            v_u_522.Transparency = v803 and v803.lit and 0.35 or 0.84
            if v803 and not v_u_801 then
                local v814 = v_u_527
                local v815
                if v803.kind == "job" then
                    v815 = v803.text
                else
                    v815 = v_u_27.cased(v803.text)
                end
                v814.Text = v815
                local v816 = v_u_527
                local v817
                if v803.lit then
                    v817 = v_u_44.volt
                elseif v803.kind == "tier" or v803.kind == "job" then
                    v817 = Color3.new(1, 1, 1)
                else
                    v817 = v_u_27.G.sub
                end
                v816.TextColor3 = v817
                local v818 = v_u_526
                local v819
                if v803.lit then
                    v819 = Color3.new(1, 1, 1)
                else
                    v819 = v_u_27.G.sub
                end
                v818.ImageColor3 = v819
                if v803.kind == "tier" then
                    v_u_27.setIcon(v_u_525, v_u_27.tierIcon(v803.tier or 1))
                    return
                end
                if v803.kind == "bot" then
                    v_u_27.setIcon(v_u_525, "cup")
                    return
                end
                if v803.kind == "job" then
                    v_u_27.setIcon(v_u_525, v803.icon or "coin")
                end
            end
        end
        v_u_820(v_u_798)
        v_u_748 = v_u_746
        v_u_747:ClearAllChildren()
        v_u_520.Position = UDim2.fromOffset(14, 206)
        local v_u_821 = v_u_62
        v_u_62 = false
        task.delay(v_u_6.Postmatch.Beats.Extra + 0.4, function()
            -- upvalues: (copy) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_29, (ref) v_u_716, (ref) v_u_762, (copy) v_u_782, (copy) v_u_821
            local v822
            if v_u_777 == v_u_746 then
                if v_u_23.phase == "over" then
                    v822 = true
                elseif os.clock() < v_u_61 then
                    v822 = v_u_23.myKey == nil
                else
                    v822 = false
                end
            else
                v822 = false
            end
            if v822 then
                local _, v823 = v_u_29.totals()
                if v_u_716 then
                    local v824
                    if os.clock() < v_u_61 then
                        v824 = v_u_23.myKey == nil
                    else
                        v824 = false
                    end
                end
                local v825 = v_u_762
                local v826 = v823 - v_u_782
                v825(math.max(v826, 0), v_u_821)
            end
        end)
        local v827
        if v_u_798 then
            local v828 = v_u_798.run
            v827 = tonumber(v828) or 0
        else
            v827 = 0
        end
        local v829 = v_u_33
        if p_u_775 then
            if v827 >= 2 and v_u_798 ~= nil then
                p_u_775 = v_u_798.counted ~= false
            else
                p_u_775 = false
            end
        end
        v829.keepRun = p_u_775
        v_u_645()
        local v830 = v_u_478
        if v830.on ~= true then
            v830.on = true
            v_u_27.slide(v830.g, v830.dir, true, true)
        end
        local v_u_831 = os.clock()
        v_u_23.endBusyUntil = v_u_831 + v_u_6.Postmatch.Beats.Extra + 0.6
        local v832 = v_u_41.moves(v_u_799)
        if (v832 or v_u_801 and v_u_41.climbs(v_u_799)) and not v_u_39.reducedMotion() then
            local v_u_833 = v_u_41.times(v_u_799)
            local function v835() -- name: boardAlive
                -- upvalues: (copy) v_u_777, (ref) v_u_746, (ref) v_u_478, (ref) v_u_33
                local v834
                if v_u_777 == v_u_746 then
                    v834 = v_u_478.on == true
                else
                    v834 = false
                end
                if v834 then
                    v834 = not v_u_33.asking()
                end
                return v834
            end
            if v832 then
                local v836
                if v_u_801 then
                    v836 = v_u_528.f
                else
                    v836 = v_u_486
                end
                local v837 = v_u_41.board
                local v838 = v_u_243
                local v839 = {
                    ["f"] = v836
                }
                local v840
                if v_u_798 then
                    local v841 = v_u_798.after
                    v840 = tonumber(v841) or v_u_794
                else
                    v840 = v_u_794
                end
                v837(v838, v839, v_u_799, v_u_794, v840, v_u_831, v835)
                local v842 = v_u_23
                local v843 = v_u_23.endBusyUntil
                local v844 = v_u_831 + v_u_833.done
                v842.endBusyUntil = math.max(v843, v844)
            end
            if v_u_801 then
                local v_u_845
                if v832 then
                    v_u_845 = 0
                else
                    local v846 = v_u_6.Postmatch.Beats.Extra + 0.2 - v_u_833.rank
                    v_u_845 = math.max(0, v846)
                end
                if not v832 then
                    local v847 = v_u_23
                    local v848 = v_u_23.endBusyUntil
                    local v849 = v_u_831 + v_u_845 + v_u_833.rankEnd + 0.4
                    v847.endBusyUntil = math.max(v848, v849)
                end
                task.spawn(function()
                    -- upvalues: (copy) v_u_777, (ref) v_u_746, (ref) v_u_478, (copy) v_u_831, (copy) v_u_845, (copy) v_u_833, (ref) v_u_528, (copy) v_u_799
                    while true do
                        local v850
                        if v_u_777 == v_u_746 then
                            v850 = v_u_478.on == true
                        else
                            v850 = false
                        end
                        if not v850 or os.clock() - v_u_831 - v_u_845 > v_u_833.done then
                            local v851
                            if v_u_777 == v_u_746 then
                                v851 = v_u_478.on == true
                            else
                                v851 = false
                            end
                            if v851 then
                                v_u_528.climb(v_u_799, v_u_833.done)
                            end
                            return
                        end
                        v_u_528.climb(v_u_799, os.clock() - v_u_831 - v_u_845)
                        task.wait()
                    end
                end)
            end
        end
        local v852 = v_u_6.Postmatch.Beats
        local v_u_853 = v_u_6.Postmatch.Merge
        local v_u_854 = v_u_794
        local v_u_855 = v_u_797
        task.delay(v852.Trophies, function()
            -- upvalues: (copy) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_712, (ref) v_u_854, (ref) v_u_1, (ref) v_u_855, (ref) v_u_13, (copy) v_u_794, (ref) v_u_502, (ref) v_u_29, (ref) v_u_491, (ref) v_u_486, (ref) v_u_27, (ref) v_u_483, (ref) v_u_45, (copy) v_u_853, (ref) v_u_488, (ref) v_u_492, (ref) v_u_487, (ref) v_u_39
            local v856
            if v_u_777 == v_u_746 then
                if v_u_23.phase == "over" then
                    v856 = true
                elseif os.clock() < v_u_61 then
                    v856 = v_u_23.myKey == nil
                else
                    v856 = false
                end
            else
                v856 = false
            end
            if not v856 then
                return
            end
            local v857 = v_u_712
            local v858, v859
            if v857 then
                local v860 = v857.after
                if type(v860) == "number" then
                    v858 = v857.after
                else
                    v859 = v_u_1.LocalPlayer:GetAttribute("Trophies")
                    v858 = type(v859) ~= "number" and 0 or v859
                end
            else
                v859 = v_u_1.LocalPlayer:GetAttribute("Trophies")
                v858 = type(v859) ~= "number" and 0 or v859
            end
            v_u_854 = v858
            v_u_855 = v_u_13.tierOf(v_u_854)
            local v_u_861 = v_u_854 - v_u_794
            local v_u_862 = v857 and v857.shield and "SAVED" or (v857 and (v857.floor and v_u_861 == 0) and "FLOOR" or nil)
            local v863 = v_u_502
            local v864
            if v_u_862 == "SAVED" then
                v864 = "Saved"
            elseif v_u_862 == "FLOOR" then
                v864 = "Floor"
            elseif v_u_861 > 0 then
                v864 = ("+%*"):format(v_u_861)
            else
                v864 = v_u_861 >= 0 and "+0" or ("\226\136\146%*"):format(-v_u_861)
            end
            v863(v864, v_u_861 > 0)
            local v865 = v_u_794
            local v866 = v_u_854
            local v867 = #v_u_29.commas((math.max(v865, v866)))
            local v868 = 204 - (24 + 14.520000000000001 * (utf8.len(v_u_491.Text) or 3))
            local v869 = 28
            for _, v870 in {
                50,
                46,
                40,
                34
            } do
                if v870 * 0.62 * v867 > v868 then
                    continue
                end
                v869 = v870
            end
            v_u_486.TextSize = v869
            v_u_486.Text = v_u_29.commas(v_u_794)
            v_u_27.pop(v_u_483, 0.6, 1.06, v_u_45.popTime)
            task.delay(v_u_45.popTime + v_u_853.Delta, function()
                -- upvalues: (ref) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_27, (ref) v_u_486, (ref) v_u_502, (ref) v_u_491, (copy) v_u_861, (ref) v_u_488, (ref) v_u_492, (ref) v_u_45, (copy) v_u_862, (ref) v_u_29, (ref) v_u_854, (ref) v_u_487, (ref) v_u_39, (ref) v_u_853, (ref) v_u_794
                local v871
                if v_u_777 == v_u_746 then
                    if v_u_23.phase == "over" then
                        v871 = true
                    elseif os.clock() < v_u_61 then
                        v871 = v_u_23.myKey == nil
                    else
                        v871 = false
                    end
                else
                    v871 = false
                end
                if v871 then
                    local v_u_872 = 66 + v_u_27.textWidth(v_u_486) + 10
                    v_u_502(v_u_491.Text, v_u_861 > 0)
                    v_u_488.Position = UDim2.new(0, v_u_872, 0.5, 0)
                    v_u_488.GroupTransparency = 0
                    v_u_488.Visible = true
                    v_u_27.pop(v_u_492, 0.4, 1.15, v_u_45.popTime)
                    if v_u_862 or v_u_861 == 0 then
                        return
                    elseif v_u_39.reducedMotion() then
                        task.delay(v_u_853.Hold, function()
                            -- upvalues: (ref) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_488, (ref) v_u_486, (ref) v_u_29, (ref) v_u_854, (ref) v_u_27, (ref) v_u_487
                            local v873
                            if v_u_777 == v_u_746 then
                                if v_u_23.phase == "over" then
                                    v873 = true
                                elseif os.clock() < v_u_61 then
                                    v873 = v_u_23.myKey == nil
                                else
                                    v873 = false
                                end
                            else
                                v873 = false
                            end
                            if v873 then
                                v_u_488.Visible = false
                                v_u_486.Text = v_u_29.commas(v_u_854)
                                v_u_27.bump(v_u_487, 1.18, 0.25)
                            end
                        end)
                    else
                        task.delay(v_u_853.Hold, function()
                            -- upvalues: (ref) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_27, (ref) v_u_486, (ref) v_u_488, (ref) v_u_492, (ref) v_u_853, (copy) v_u_872, (ref) v_u_861, (ref) v_u_29, (ref) v_u_794, (ref) v_u_854, (ref) v_u_487
                            local v874
                            if v_u_777 == v_u_746 then
                                if v_u_23.phase == "over" then
                                    v874 = true
                                elseif os.clock() < v_u_61 then
                                    v874 = v_u_23.myKey == nil
                                else
                                    v874 = false
                                end
                            else
                                v874 = false
                            end
                            if v874 then
                                local v875 = v_u_27.textWidth(v_u_486)
                                local v876 = v_u_488.Size.X.Offset
                                local v_u_877 = 66 + v875 / 2 - v876 / 2
                                v_u_27.stop(v_u_492)
                                v_u_27.run(v_u_488, v_u_853.Fly, function(p878)
                                    -- upvalues: (ref) v_u_488, (ref) v_u_872, (copy) v_u_877, (ref) v_u_492
                                    local v879 = p878 * p878
                                    v_u_488.Position = UDim2.new(0, v_u_872 + (v_u_877 - v_u_872) * v879, 0.5, 0)
                                    v_u_492.Scale = 1 - 0.55 * v879
                                    local v880 = v_u_488
                                    local v881 = (p878 - 0.6) / 0.4
                                    v880.GroupTransparency = math.clamp(v881, 0, 1)
                                end, function()
                                    -- upvalues: (ref) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_488, (ref) v_u_861, (ref) v_u_853, (ref) v_u_27, (ref) v_u_486, (ref) v_u_29, (ref) v_u_794, (ref) v_u_854, (ref) v_u_487
                                    local v882
                                    if v_u_777 == v_u_746 then
                                        if v_u_23.phase == "over" then
                                            v882 = true
                                        elseif os.clock() < v_u_61 then
                                            v882 = v_u_23.myKey == nil
                                        else
                                            v882 = false
                                        end
                                    else
                                        v882 = false
                                    end
                                    if v882 then
                                        v_u_488.Visible = false
                                        local v883 = v_u_861
                                        local v884 = math.abs(v883) * v_u_853.Step
                                        local v885 = v_u_853.Step
                                        local v886 = v_u_853.MaxCount
                                        local v887 = math.clamp(v884, v885, v886)
                                        v_u_27.run(v_u_486, v887, function(p888)
                                            -- upvalues: (ref) v_u_486, (ref) v_u_29, (ref) v_u_794, (ref) v_u_861
                                            local v889 = v_u_486
                                            local v890 = v_u_29.commas
                                            local v891 = v_u_794
                                            local v892 = v_u_861 * p888
                                            v889.Text = v890(v891 + math.round(v892))
                                        end, function()
                                            -- upvalues: (ref) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_488, (ref) v_u_486, (ref) v_u_29, (ref) v_u_854, (ref) v_u_27, (ref) v_u_487
                                            local v893
                                            if v_u_777 == v_u_746 then
                                                if v_u_23.phase == "over" then
                                                    v893 = true
                                                elseif os.clock() < v_u_61 then
                                                    v893 = v_u_23.myKey == nil
                                                else
                                                    v893 = false
                                                end
                                            else
                                                v893 = false
                                            end
                                            if v893 then
                                                v_u_488.Visible = false
                                                v_u_486.Text = v_u_29.commas(v_u_854)
                                                v_u_27.bump(v_u_487, 1.18, 0.25)
                                            end
                                        end)
                                    end
                                end)
                            end
                        end)
                    end
                else
                    return
                end
            end)
        end)
        local v_u_894 = v_u_790
        local v_u_895 = v_u_793
        local v_u_896 = 0
        task.delay(v852.Earned, function()
            -- upvalues: (copy) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_29, (ref) v_u_716, (copy) p_u_776, (copy) v_u_782, (ref) v_u_894, (ref) v_u_12, (ref) v_u_895, (ref) v_u_27, (ref) v_u_507, (ref) v_u_45, (ref) v_u_1, (copy) v_u_783, (ref) v_u_896, (ref) v_u_510, (copy) v_u_785, (ref) v_u_709, (ref) v_u_32, (ref) v_u_506, (ref) v_u_514, (ref) v_u_511, (ref) v_u_515, (ref) v_u_25, (ref) v_u_509, (copy) v_u_790, (ref) v_u_516, (copy) v_u_793
            local v897
            if v_u_777 == v_u_746 then
                if v_u_23.phase == "over" then
                    v897 = true
                elseif os.clock() < v_u_61 then
                    v897 = v_u_23.myKey == nil
                else
                    v897 = false
                end
            else
                v897 = false
            end
            if v897 then
                local v898, v899 = v_u_29.totals()
                if v_u_716 then
                    local v900
                    if os.clock() < v_u_61 then
                        v900 = v_u_23.myKey == nil
                    else
                        v900 = false
                    end
                    if v900 then
                        v898 = v_u_716
                    end
                end
                if p_u_776 and p_u_776.level then
                    local v901 = p_u_776.xp1
                    v898 = math.max(v898, v901)
                end
                local v902 = v899 - v_u_782
                local v_u_903 = math.max(v902, 0)
                local v904, v905, v906 = v_u_12.levelOf((math.max(v898, 0)))
                v_u_894 = v904
                v_u_895 = v905 / math.max(v906, 1)
                v_u_27.pop(v_u_507, 0.6, 1.06, v_u_45.popTime)
                local v907 = v_u_1.LocalPlayer:GetAttribute("CoinBonus")
                local v908 = (type(v907) ~= "number" and 0 or v907) - v_u_783
                local v_u_909 = math.clamp(v908, 0, v_u_903)
                if v_u_909 > 0 then
                    v_u_896 = 0.6
                end
                v_u_27.count(v_u_510, v_u_903 - v_u_909, 0.6, "+")
                local v910 = v_u_1.LocalPlayer:GetAttribute("FriendBonus")
                if (type(v910) ~= "number" and 0 or v910) - v_u_785 > 0 then
                    local v911 = v_u_1.LocalPlayer:GetAttribute("FriendsMatch")
                    local v912 = type(v911) == "string" and v911 ~= "" and #string.split(v911, ",") or 0
                    local v913 = v_u_32.endChip
                    local v914 = v_u_506
                    local v915 = v_u_909 > 0 and 170 or 222
                    local v916
                    if v_u_909 == 0 then
                        v916 = v912 <= 2
                    else
                        v916 = false
                    end
                    v_u_709 = v913(v914, v915, v916)
                    local v917 = v_u_709
                    if v917 then
                        local v918 = v_u_27.pop
                        local v919 = Instance.new("UIScale")
                        v919.Parent = v917
                        v918(v919, 0.4, 1.1, 0.22)
                    end
                end
                if v_u_909 > 0 then
                    task.delay(0.65, function()
                        -- upvalues: (ref) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_1, (ref) v_u_514, (ref) v_u_511, (ref) v_u_27, (ref) v_u_515, (ref) v_u_25, (copy) v_u_903, (copy) v_u_909, (ref) v_u_510, (ref) v_u_509
                        local v920
                        if v_u_777 == v_u_746 then
                            if v_u_23.phase == "over" then
                                v920 = true
                            elseif os.clock() < v_u_61 then
                                v920 = v_u_23.myKey == nil
                            else
                                v920 = false
                            end
                        else
                            v920 = false
                        end
                        if v920 then
                            local v921 = v_u_1.LocalPlayer:GetAttribute("CoinMult")
                            v_u_514.Text = ("x%*"):format((type(v921) ~= "number" or v921 < 2) and 2 or math.floor(v921))
                            v_u_511.Visible = true
                            v_u_27.pop(v_u_515, 2.4, 1, 0.22)
                            v_u_25.play("joyStamp")
                            local v_u_922 = v_u_903 - v_u_909
                            v_u_27.run(v_u_510, 0.5, function(p923)
                                -- upvalues: (ref) v_u_510, (copy) v_u_922, (ref) v_u_909
                                local v924 = v_u_510
                                local v925 = v_u_922 + v_u_909 * (1 - (1 - p923) ^ 3)
                                local v926 = math.round(v925)
                                v924.Text = "+" .. tostring(v926)
                            end, function()
                                -- upvalues: (ref) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_27, (ref) v_u_509
                                local v927
                                if v_u_777 == v_u_746 then
                                    if v_u_23.phase == "over" then
                                        v927 = true
                                    elseif os.clock() < v_u_61 then
                                        v927 = v_u_23.myKey == nil
                                    else
                                        v927 = false
                                    end
                                else
                                    v927 = false
                                end
                                if v927 then
                                    v_u_27.bump(v_u_509)
                                end
                            end)
                        end
                    end)
                end
                task.delay(0.6, function()
                    -- upvalues: (ref) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (copy) v_u_903, (copy) v_u_909, (ref) v_u_27, (ref) v_u_509
                    local v928
                    if v_u_777 == v_u_746 then
                        if v_u_23.phase == "over" then
                            v928 = true
                        elseif os.clock() < v_u_61 then
                            v928 = v_u_23.myKey == nil
                        else
                            v928 = false
                        end
                    else
                        v928 = false
                    end
                    if v928 and (v_u_903 > 0 and v_u_909 == 0) then
                        v_u_27.bump(v_u_509)
                    end
                end)
                local v_u_929 = v_u_790 < v_u_894 and 1 or v_u_895
                v_u_27.run(v_u_516.f, 0.6, function(p930)
                    -- upvalues: (ref) v_u_516, (ref) v_u_793, (copy) v_u_929
                    local v931 = 1 - (1 - p930) ^ 3
                    v_u_516.setFrac(v_u_793 + (v_u_929 - v_u_793) * v931)
                end)
            end
        end)
        task.delay(v852.Extra, function()
            -- upvalues: (copy) v_u_777, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (copy) v_u_798, (ref) v_u_712, (copy) v_u_820, (ref) v_u_800, (ref) v_u_27, (ref) v_u_523, (ref) v_u_45, (ref) v_u_896, (ref) v_u_894, (copy) v_u_790, (ref) v_u_518, (ref) v_u_516, (ref) v_u_895, (ref) v_u_519, (ref) v_u_25, (ref) v_u_855, (ref) v_u_797, (ref) v_u_484, (ref) v_u_485
            local v932
            if v_u_777 == v_u_746 then
                if v_u_23.phase == "over" then
                    v932 = true
                elseif os.clock() < v_u_61 then
                    v932 = v_u_23.myKey == nil
                else
                    v932 = false
                end
            else
                v932 = false
            end
            if v932 and (v_u_798 == nil and v_u_712 ~= nil) then
                v_u_820(v_u_712)
            end
            local v933
            if v_u_777 == v_u_746 then
                if v_u_23.phase == "over" then
                    v933 = true
                elseif os.clock() < v_u_61 then
                    v933 = v_u_23.myKey == nil
                else
                    v933 = false
                end
            else
                v933 = false
            end
            if v933 and v_u_800 then
                v_u_27.pop(v_u_523, 0.6, 1.08, v_u_45.popTime)
            end
            if v_u_896 > 0 then
                task.wait(v_u_896)
            end
            local v934
            if v_u_777 == v_u_746 then
                if v_u_23.phase == "over" then
                    v934 = true
                elseif os.clock() < v_u_61 then
                    v934 = v_u_23.myKey == nil
                else
                    v934 = false
                end
            else
                v934 = false
            end
            if v934 then
                if v_u_790 < v_u_894 then
                    local v935 = v_u_894
                    v_u_518.Text = tostring(v935)
                    v_u_27.stop(v_u_516.f)
                    v_u_516.setFrac(v_u_895)
                    v_u_27.bump(v_u_519, 1.4, 0.32)
                    v_u_25.play("perfect")
                end
                if v_u_797 < v_u_855 then
                    v_u_27.setIcon(v_u_484, v_u_27.tierIcon(v_u_855))
                    v_u_27.pop(v_u_485, 2.2, 1, 0.38)
                    if v_u_894 <= v_u_790 then
                        v_u_25.play("perfect")
                    end
                end
            end
        end)
    end
    local function v_u_947() -- name: ringsFor
        -- upvalues: (ref) v_u_39, (ref) v_u_711, (ref) v_u_712, (ref) v_u_710, (ref) v_u_705, (ref) v_u_29, (ref) v_u_716, (ref) v_u_61, (ref) v_u_23, (ref) v_u_21
        if v_u_39.reducedMotion() or (v_u_711 == nil or v_u_711 == 0) then
            return nil
        end
        local v937 = v_u_712
        local v938, v939, v940, v941, v942, v943, v944, v945
        if v937 then
            local v946 = v937.before
            if type(v946) == "number" then
                v938 = v937.before
                if v937 then
                    v939 = v937.after
                    if type(v939) == "number" then
                        v940 = v937.after
                    else
                        v940 = nil
                    end
                else
                    v940 = nil
                end
                v941 = v_u_705
                v942, v943 = v_u_29.totals()
                if v_u_716 then
                    if os.clock() < v_u_61 then
                        v944 = v_u_23.myKey == nil
                    else
                        v944 = false
                    end
                    if v944 then
                        v942 = v_u_716
                    end
                end
                v945 = v_u_21.which(v938, v940, v941, v942)
                return v_u_21.any(v945) and {
                    ["rank"] = v945.rank,
                    ["level"] = v945.level,
                    ["t0"] = v938 or 0,
                    ["t1"] = v940 or (v938 or 0),
                    ["xp0"] = v941 or v942,
                    ["xp1"] = v942
                } or nil
            else
                v938 = v_u_710
                if v937 then
                    v939 = v937.after
                    if type(v939) == "number" then
                        v940 = v937.after
                    else
                        v940 = nil
                    end
                else
                    v940 = nil
                end
                v941 = v_u_705
                v942, v943 = v_u_29.totals()
                if v_u_716 then
                    if os.clock() < v_u_61 then
                        v944 = v_u_23.myKey == nil
                    else
                        v944 = false
                    end
                    if v944 then
                        v942 = v_u_716
                    end
                end
                v945 = v_u_21.which(v938, v940, v941, v942)
                return v_u_21.any(v945) and {
                    ["rank"] = v945.rank,
                    ["level"] = v945.level,
                    ["t0"] = v938 or 0,
                    ["t1"] = v940 or (v938 or 0),
                    ["xp0"] = v941 or v942,
                    ["xp1"] = v942
                } or nil
            end
        else
            v938 = v_u_710
            if v937 then
                v939 = v937.after
                if type(v939) == "number" then
                    v940 = v937.after
                else
                    v940 = nil
                end
            else
                v940 = nil
            end
            v941 = v_u_705
            v942, v943 = v_u_29.totals()
            if v_u_716 then
                if os.clock() < v_u_61 then
                    v944 = v_u_23.myKey == nil
                else
                    v944 = false
                end
                if v944 then
                    v942 = v_u_716
                end
            end
            v945 = v_u_21.which(v938, v940, v941, v942)
            return v_u_21.any(v945) and {
                ["rank"] = v945.rank,
                ["level"] = v945.level,
                ["t0"] = v938 or 0,
                ["t1"] = v940 or (v938 or 0),
                ["xp0"] = v941 or v942,
                ["xp1"] = v942
            } or nil
        end
    end
    local function v_u_1058(p_u_948, p949) -- name: ceremony
        -- upvalues: (ref) v_u_746, (ref) v_u_23, (ref) v_u_38, (ref) v_u_61, (copy) v_u_243, (copy) v_u_539, (ref) v_u_44, (ref) v_u_227, (copy) v_u_537, (ref) v_u_27, (copy) v_u_545, (copy) v_u_543, (copy) v_u_544, (ref) v_u_549, (copy) v_u_546, (copy) v_u_536, (ref) v_u_45, (ref) v_u_25, (ref) v_u_22, (copy) v_u_547, (ref) v_u_6, (ref) v_u_43, (ref) v_u_711, (ref) v_u_29, (ref) v_u_37, (ref) v_u_705, (ref) v_u_706, (ref) v_u_710, (ref) v_u_1, (ref) v_u_712, (ref) v_u_713, (copy) v_u_947, (copy) v_u_936, (ref) v_u_40
        v_u_746 = v_u_746 + 1
        v_u_23.endBusyUntil = os.clock() + 20
        v_u_38.close()
        local v_u_950 = v_u_746
        local function v_u_952() -- name: live
            -- upvalues: (copy) v_u_950, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61
            local v951
            if v_u_950 == v_u_746 then
                if v_u_23.phase == "over" then
                    v951 = true
                elseif os.clock() < v_u_61 then
                    v951 = v_u_23.myKey == nil
                else
                    v951 = false
                end
            else
                v951 = false
            end
            return v951
        end
        local v_u_953 = v_u_243.Size.X.Offset
        local v_u_954 = v_u_243.Size.Y.Offset
        local v_u_955 = p_u_948 and { -75, 85 } or { -57, 60 }
        for v956, v957 in v_u_539 do
            local v958 = v957.edge
            local v959
            if p_u_948 then
                v959 = v_u_44.volt
            else
                v959 = v_u_227.WHITE
            end
            v958.BackgroundColor3 = v959
            v957.edge.BackgroundTransparency = p_u_948 and 0 or 0.65
            local v960 = v957.f
            local v961 = UDim2.new
            local v962 = 0
            local v963
            if v956 == 1 then
                v963 = -v_u_953
            else
                v963 = v_u_953
            end
            v960.Position = v961(v962, v963, 0.5, v_u_955[v956])
        end
        v_u_537.Size = UDim2.new(1, 0, 0, v_u_955[2] - v_u_955[1] + 36)
        v_u_537.Position = UDim2.new(0, 0, 0.5, (v_u_955[1] + v_u_955[2]) / 2)
        v_u_27.stop(v_u_537)
        v_u_537.BackgroundTransparency = 1
        v_u_545.won = p_u_948
        v_u_545.slam.frame.Visible = false
        v_u_545.gg.Visible = false
        v_u_227.seeThrough(v_u_543, 0)
        v_u_544.Scale = 1
        v_u_549.Text = ""
        v_u_546.Visible = false
        v_u_546.GroupTransparency = 0
        v_u_543.Position = UDim2.new(0.5, 0, 0.5, p_u_948 and 3 or 0)
        v_u_546.Position = UDim2.new(0.5, 0, 0.5, -55)
        local v_u_964 = p_u_948 and 3 or 0
        local v_u_965 = nil
        v_u_536.Visible = true
        task.delay(p949 + 0.15, function()
            -- upvalues: (copy) v_u_950, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_27, (ref) v_u_45, (copy) v_u_953, (ref) v_u_539, (copy) v_u_955, (ref) v_u_537
            local v966
            if v_u_950 == v_u_746 then
                if v_u_23.phase == "over" then
                    v966 = true
                elseif os.clock() < v_u_61 then
                    v966 = v_u_23.myKey == nil
                else
                    v966 = false
                end
            else
                v966 = false
            end
            if v966 then
                local v_u_967 = v_u_27.sFor(v_u_45.slide * v_u_27.W / v_u_953)
                v_u_27.run(v_u_539, v_u_45.slideTime, function(p968)
                    -- upvalues: (ref) v_u_953, (ref) v_u_27, (copy) v_u_967, (ref) v_u_539, (ref) v_u_955
                    local v969 = v_u_953 * (1 - v_u_27.backOut(p968, v_u_967))
                    v_u_539[1].f.Position = UDim2.new(0, -v969, 0.5, v_u_955[1])
                    v_u_539[2].f.Position = UDim2.new(0, v969, 0.5, v_u_955[2])
                end)
                v_u_27.run(v_u_537, v_u_45.slideTime, function(p970)
                    -- upvalues: (ref) v_u_537
                    v_u_537.BackgroundTransparency = 1 - 0.45 * p970
                end)
            end
        end)
        task.delay(p949 + (p_u_948 and 0.3 or 0.25), function()
            -- upvalues: (copy) v_u_950, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (copy) p_u_948, (ref) v_u_545, (ref) v_u_25, (ref) v_u_27, (ref) v_u_544, (ref) v_u_45, (ref) v_u_227, (ref) v_u_543
            local v971
            if v_u_950 == v_u_746 then
                if v_u_23.phase == "over" then
                    v971 = true
                elseif os.clock() < v_u_61 then
                    v971 = v_u_23.myKey == nil
                else
                    v971 = false
                end
            else
                v971 = false
            end
            if v971 then
                if p_u_948 then
                    v_u_545.slam.frame.Visible = true
                    v_u_545.slam.play(0)
                    v_u_25.play("win")
                else
                    v_u_545.gg.Visible = true
                    v_u_27.pop(v_u_544, v_u_45.call0, v_u_45.callPeak, v_u_45.callTime, function(p972)
                        -- upvalues: (ref) v_u_227, (ref) v_u_543
                        local v973 = p972 / 0.2
                        local v974 = 1 - math.min(v973, 1)
                        v_u_227.seeThrough(v_u_543, v974)
                    end)
                end
            else
                return
            end
        end)
        if p_u_948 then
            task.delay(p949 + 0.55, function()
                -- upvalues: (copy) v_u_950, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_22, (ref) v_u_549, (ref) v_u_546, (ref) v_u_27, (ref) v_u_547, (ref) v_u_45
                local v975
                if v_u_950 == v_u_746 then
                    if v_u_23.phase == "over" then
                        v975 = true
                    elseif os.clock() < v_u_61 then
                        v975 = v_u_23.myKey == nil
                    else
                        v975 = false
                    end
                else
                    v975 = false
                end
                if v975 then
                    local v976 = v_u_23.opponent()
                    local v977 = v_u_22.teamSize(v_u_23.myPitch) > 1
                    local v978 = 0
                    local v979 = 0
                    for _, v980 in v_u_23.stats do
                        if v977 then
                            if v_u_23.onMySide(v980.id) then
                                v978 = v978 + (v980.goals or 0)
                            else
                                v979 = v979 + (v980.goals or 0)
                            end
                        elseif v980.id == v_u_23.myId then
                            v978 = v980.goals or 0
                        else
                            if v980.id ~= v976 and v976 ~= 0 then
                                continue
                            end
                            v979 = v980.goals or 0
                        end
                    end
                    v_u_549.Text = ("%* \226\128\147 %*"):format(v978, v979)
                    v_u_546.Visible = true
                    v_u_27.pop(v_u_547, v_u_45.pop0, v_u_45.popPeak, v_u_45.popTime)
                end
            end)
        end
        local v_u_981 = v_u_6.Run
        local v_u_982
        if p_u_948 then
            v_u_982 = v_u_981.At
        else
            v_u_982 = v_u_981.LossAt
        end
        local v_u_983 = p_u_948 and 1.75 or 1.2
        local v_u_984 = nil
        local function v_u_994() -- name: off
            -- upvalues: (copy) v_u_950, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_965, (ref) v_u_27, (ref) v_u_539, (copy) v_u_953, (copy) v_u_955, (ref) v_u_546, (ref) v_u_537, (ref) v_u_43, (copy) p_u_948, (copy) v_u_952, (ref) v_u_543, (ref) v_u_227, (ref) v_u_536, (ref) v_u_6, (ref) v_u_984
            local v985
            if v_u_950 == v_u_746 then
                if v_u_23.phase == "over" then
                    v985 = true
                elseif os.clock() < v_u_61 then
                    v985 = v_u_23.myKey == nil
                else
                    v985 = false
                end
            else
                v985 = false
            end
            if v985 then
                if v_u_965 then
                    v_u_965.out()
                end
                v_u_27.run(v_u_539, 0.22, function(p986)
                    -- upvalues: (ref) v_u_953, (ref) v_u_539, (ref) v_u_955
                    local v987 = v_u_953 * p986 * p986
                    v_u_539[1].f.Position = UDim2.new(0, v987, 0.5, v_u_955[1])
                    v_u_539[2].f.Position = UDim2.new(0, v987, 0.5, v_u_955[2])
                end)
                v_u_27.run(v_u_546, 0.12, function(p988)
                    -- upvalues: (ref) v_u_546
                    v_u_546.GroupTransparency = p988
                end)
                v_u_27.run(v_u_537, 0.22, function(p989)
                    -- upvalues: (ref) v_u_537
                    v_u_537.BackgroundTransparency = 0.55 + 0.45 * p989
                end)
                local v990
                if os.clock() < v_u_61 then
                    v990 = v_u_23.myKey == nil
                else
                    v990 = false
                end
                local v991
                if v990 then
                    v991 = v_u_43.preview(p_u_948, v_u_952)
                else
                    v991 = v_u_43.cut(v_u_952)
                end
                if v991 then
                    v_u_27.run(v_u_543, 0.22, function(p992)
                        -- upvalues: (ref) v_u_227, (ref) v_u_543
                        v_u_227.seeThrough(v_u_543, p992)
                    end, function()
                        -- upvalues: (ref) v_u_950, (ref) v_u_746, (ref) v_u_536
                        if v_u_950 == v_u_746 then
                            v_u_536.Visible = false
                        end
                    end)
                    task.delay(v_u_6.Lineup.CardAfter, function()
                        -- upvalues: (ref) v_u_950, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_984
                        local v993
                        if v_u_950 == v_u_746 then
                            if v_u_23.phase == "over" then
                                v993 = true
                            elseif os.clock() < v_u_61 then
                                v993 = v_u_23.myKey == nil
                            else
                                v993 = false
                            end
                        else
                            v993 = false
                        end
                        if v993 then
                            v_u_984(true)
                        end
                    end)
                else
                    v_u_984(false)
                end
            else
                return
            end
        end
        v_u_984 = function(p995)
            -- upvalues: (ref) v_u_545, (ref) v_u_27, (copy) v_u_953, (copy) v_u_954, (ref) v_u_964, (ref) v_u_711, (ref) v_u_543, (ref) v_u_227, (copy) v_u_950, (ref) v_u_746, (ref) v_u_536, (ref) v_u_23, (ref) v_u_29, (ref) v_u_37, (copy) p_u_948, (ref) v_u_705, (ref) v_u_706, (ref) v_u_710, (ref) v_u_1, (ref) v_u_712, (ref) v_u_713, (copy) v_u_952, (ref) v_u_947, (ref) v_u_38, (ref) v_u_61, (ref) v_u_936, (ref) v_u_544
            local v996 = v_u_545.won and 78 or 54
            local v997
            if v_u_545.won then
                v997 = v_u_545.slam.frame.Size.X.Offset
            else
                v997 = v_u_27.textWidth(v_u_545.gg)
            end
            local v998
            if v_u_545.won then
                v998 = v_u_545.title.win
            else
                v998 = v_u_545.title.loss
            end
            local v_u_999 = v998 / v996
            local v_u_1000 = v_u_953 / 2
            local v_u_1001 = v_u_954 / 2 + v_u_964
            local v_u_1002 = v_u_953 - 300 + 18 + v997 * v_u_999 / 2
            if v_u_711 == 0 then
                v_u_27.run(v_u_543, 0.16, function(p1003)
                    -- upvalues: (ref) v_u_227, (ref) v_u_543
                    v_u_227.seeThrough(v_u_543, p1003)
                end, function()
                    -- upvalues: (ref) v_u_950, (ref) v_u_746, (ref) v_u_536
                    if v_u_950 == v_u_746 then
                        v_u_536.Visible = false
                    end
                end)
                local v1004 = v_u_23.opponent()
                local v1005 = 0
                local v1006 = 0
                for _, v1007 in v_u_23.stats do
                    if v1007.id == v_u_23.myId then
                        v1005 = v1007.goals or 0
                    else
                        if v1007.id ~= v1004 and v1004 ~= 0 then
                            continue
                        end
                        v1006 = v1007.goals or 0
                    end
                end
                local v1008, v1009 = v_u_29.totals()
                local v1010 = v_u_37.open
                local v1011 = {
                    ["won"] = p_u_948,
                    ["mine"] = v1005,
                    ["theirs"] = v1006,
                    ["xp0"] = v_u_705 or v1008,
                    ["coins0"] = v_u_706 or v1009
                }
                local v1012 = v_u_710
                if not v1012 then
                    local v1013 = v_u_1.LocalPlayer:GetAttribute("Trophies")
                    v1012 = type(v1013) ~= "number" and 0 or v1013
                end
                v1011.trophies0 = v1012
                function v1011.road() -- name: road
                    -- upvalues: (ref) v_u_712
                    return v_u_712
                end
                function v1011.levelUp() -- name: levelUp
                    -- upvalues: (ref) v_u_713
                    return v_u_713
                end
                v1011.alive = v_u_952
                v1010(v1011)
                return
            else
                local v_u_1014 = v_u_947()
                if v_u_1014 then
                    v_u_27.run(v_u_543, 0.16, function(p1015)
                        -- upvalues: (ref) v_u_227, (ref) v_u_543
                        v_u_227.seeThrough(v_u_543, p1015)
                    end, function()
                        -- upvalues: (ref) v_u_950, (ref) v_u_746, (ref) v_u_536
                        if v_u_950 == v_u_746 then
                            v_u_536.Visible = false
                        end
                    end)
                    v_u_38.beat({
                        ["t0"] = v_u_1014.t0,
                        ["t1"] = v_u_1014.t1,
                        ["xp0"] = v_u_1014.xp0,
                        ["xp1"] = v_u_1014.xp1,
                        ["rank"] = v_u_1014.rank,
                        ["level"] = v_u_1014.level,
                        ["alive"] = function() -- name: alive
                            -- upvalues: (ref) v_u_950, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61
                            local v1016
                            if v_u_950 == v_u_746 then
                                if v_u_23.phase == "over" then
                                    v1016 = true
                                elseif os.clock() < v_u_61 then
                                    v1016 = v_u_23.myKey == nil
                                else
                                    v1016 = false
                                end
                            else
                                v1016 = false
                            end
                            if v1016 then
                                v1016 = v_u_23.myChoices()[v_u_23.opponent()] ~= "rematch"
                            end
                            return v1016
                        end,
                        ["done"] = function() -- name: done
                            -- upvalues: (ref) v_u_950, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_936, (ref) p_u_948, (copy) v_u_1014
                            local v1017
                            if v_u_950 == v_u_746 then
                                if v_u_23.phase == "over" then
                                    v1017 = true
                                elseif os.clock() < v_u_61 then
                                    v1017 = v_u_23.myKey == nil
                                else
                                    v1017 = false
                                end
                            else
                                v1017 = false
                            end
                            if v1017 then
                                v_u_936(p_u_948, v_u_1014)
                            end
                        end
                    })
                else
                    if not p995 then
                        v_u_27.run(v_u_543, 0.32, function(p1018)
                            -- upvalues: (ref) v_u_543, (copy) v_u_1000, (copy) v_u_1002, (copy) v_u_1001, (ref) v_u_544, (copy) v_u_999, (ref) v_u_227
                            local v1019 = 3.141592653589793 * p1018
                            local v1020 = 0.5 - math.cos(v1019) / 2
                            v_u_543.Position = UDim2.fromOffset(v_u_1000 + (v_u_1002 - v_u_1000) * v1020, v_u_1001 + (34 - v_u_1001) * v1020)
                            v_u_544.Scale = 1 + (v_u_999 - 1) * v1020
                            local v1021 = (p1018 - 0.75) / 0.25
                            local v1022 = math.clamp(v1021, 0, 1)
                            v_u_227.seeThrough(v_u_543, v1022)
                        end, function()
                            -- upvalues: (ref) v_u_950, (ref) v_u_746, (ref) v_u_536
                            if v_u_950 == v_u_746 then
                                v_u_536.Visible = false
                            end
                        end)
                    end
                    v_u_936(p_u_948)
                end
            end
        end
        task.delay(p949 + v_u_982, function()
            -- upvalues: (copy) v_u_950, (ref) v_u_746, (ref) v_u_23, (ref) v_u_61, (ref) v_u_712, (ref) v_u_711, (copy) p_u_948, (copy) v_u_981, (copy) v_u_955, (ref) v_u_964, (ref) v_u_27, (ref) v_u_539, (ref) v_u_537, (ref) v_u_543, (ref) v_u_546, (ref) v_u_965, (ref) v_u_40, (ref) v_u_536, (copy) v_u_952, (copy) v_u_983, (copy) v_u_982, (copy) v_u_994
            local v1023
            if v_u_950 == v_u_746 then
                if v_u_23.phase == "over" then
                    v1023 = true
                elseif os.clock() < v_u_61 then
                    v1023 = v_u_23.myKey == nil
                else
                    v1023 = false
                end
            else
                v1023 = false
            end
            if v1023 then
                local v1024 = v_u_712
                local v1025 = 0
                if v1024 and v_u_711 ~= 0 then
                    local v1026 = v1024.run
                    local v1027 = tonumber(v1026) or 0
                    local v1028
                    if v1024.lostRun then
                        local v1029 = v1024.runBefore
                        v1028 = tonumber(v1029) or 0
                    else
                        v1028 = 0
                    end
                    if p_u_948 and (v1024.counted ~= false and v1027 >= 2) then
                        v1025 = v_u_981.Extra
                        local v_u_1030 = v_u_955[1]
                        local v_u_1031 = v_u_955[2]
                        local v_u_1032 = v_u_964
                        local v_u_1033 = v_u_964 + -70
                        v_u_27.run(v_u_955, 0.2, function(p1034)
                            -- upvalues: (ref) v_u_955, (copy) v_u_1030, (copy) v_u_1031, (ref) v_u_539, (ref) v_u_537, (ref) v_u_964, (copy) v_u_1032, (copy) v_u_1033, (ref) v_u_543, (ref) v_u_546
                            local v1035 = 1 - (1 - p1034) ^ 3
                            local v1036 = v_u_955
                            local v1037 = v_u_955
                            local v1038 = v_u_1030 + (-130 - v_u_1030) * v1035
                            local v1039 = v_u_1031 + (114 - v_u_1031) * v1035
                            v1036[1] = v1038
                            v1037[2] = v1039
                            v_u_539[1].f.Position = UDim2.new(0, 0, 0.5, v_u_955[1])
                            v_u_539[2].f.Position = UDim2.new(0, 0, 0.5, v_u_955[2])
                            v_u_537.Size = UDim2.new(1, 0, 0, v_u_955[2] - v_u_955[1] + 36)
                            v_u_537.Position = UDim2.new(0, 0, 0.5, (v_u_955[1] + v_u_955[2]) / 2)
                            v_u_964 = v_u_1032 + (v_u_1033 - v_u_1032) * v1035
                            v_u_543.Position = UDim2.new(0.5, 0, 0.5, v_u_964)
                            v_u_546.Position = UDim2.new(0.5, 0, 0.5, -55 + -97 * v1035)
                        end)
                        local v1040 = v_u_40.beat
                        local v1041 = v_u_536
                        local v1042 = {
                            ["won"] = true,
                            ["run"] = nil,
                            ["best"] = nil,
                            ["newBest"] = nil,
                            ["breaker"] = nil,
                            ["alive"] = nil,
                            ["run"] = v1027
                        }
                        local v1043 = v1024.bestRun
                        v1042.best = tonumber(v1043) or v1027
                        v1042.newBest = v1024.newBest == true
                        v1042.breaker = v1024.breaker == true
                        v1042.alive = v_u_952
                        v_u_965 = v1040(v1041, v1042)
                    elseif p_u_948 or v1028 < 2 then
                        if p_u_948 and v1024.breaker then
                            v_u_965 = v_u_40.breakerOnly(v_u_536, v_u_952)
                        end
                    else
                        v1025 = v_u_981.LossExtra
                        local v_u_1044 = v_u_955[1]
                        local v_u_1045 = v_u_955[2]
                        local v_u_1046 = v_u_964
                        local v_u_1047 = v_u_964 + -60
                        v_u_27.run(v_u_955, 0.2, function(p1048)
                            -- upvalues: (ref) v_u_955, (copy) v_u_1044, (copy) v_u_1045, (ref) v_u_539, (ref) v_u_537, (ref) v_u_964, (copy) v_u_1046, (copy) v_u_1047, (ref) v_u_543, (ref) v_u_546
                            local v1049 = 1 - (1 - p1048) ^ 3
                            local v1050 = v_u_955
                            local v1051 = v_u_955
                            local v1052 = v_u_1044 + (-130 - v_u_1044) * v1049
                            local v1053 = v_u_1045 + (114 - v_u_1045) * v1049
                            v1050[1] = v1052
                            v1051[2] = v1053
                            v_u_539[1].f.Position = UDim2.new(0, 0, 0.5, v_u_955[1])
                            v_u_539[2].f.Position = UDim2.new(0, 0, 0.5, v_u_955[2])
                            v_u_537.Size = UDim2.new(1, 0, 0, v_u_955[2] - v_u_955[1] + 36)
                            v_u_537.Position = UDim2.new(0, 0, 0.5, (v_u_955[1] + v_u_955[2]) / 2)
                            v_u_964 = v_u_1046 + (v_u_1047 - v_u_1046) * v1049
                            v_u_543.Position = UDim2.new(0.5, 0, 0.5, v_u_964)
                            v_u_546.Position = UDim2.new(0.5, 0, 0.5, -55 + -97 * v1049)
                        end)
                        local v1054 = v_u_40.beat
                        local v1055 = v_u_536
                        local v1056 = {
                            ["won"] = false,
                            ["run"] = nil,
                            ["best"] = nil,
                            ["alive"] = nil,
                            ["run"] = v1028
                        }
                        local v1057 = v1024.bestRun
                        v1056.best = tonumber(v1057) or v1028
                        v1056.alive = v_u_952
                        v_u_965 = v1054(v1055, v1056)
                    end
                end
                task.delay(v_u_983 - v_u_982 + v1025, v_u_994)
            end
        end)
    end
    local v_u_1059 = {
        "AVA",
        "NOAH",
        "ZOE",
        "KAI",
        "LILY",
        "OMAR",
        "RUBY",
        "ETHAN",
        "SKY",
        "JADE",
        "MAX",
        "NIA",
        "OLLIE",
        "ROSA",
        "FINN",
        "IVY",
        "DEV"
    }
    local function v_u_1090(p1060, p1061, p1062, p1063) -- name: fakeWorld
        -- upvalues: (copy) v_u_1059, (ref) v_u_20
        local v1064 = math.max(p1060, p1061)
        local v1065 = math.min(p1060, p1061)
        local v1066 = {}
        for v1067 = p1062, 1, -1 do
            local v1068 = v1064 + v1067 * 2
            local v1069 = {
                ["id"] = #v1066 + 1,
                ["trophies"] = v1068
            }
            table.insert(v1066, v1069)
        end
        for v1070 = 1, v1065 >= v1064 and 0 or p1063 do
            local v1071 = (v1070 - 1) * (v1064 - v1065) / p1063
            local v1072 = v1064 - math.floor(v1071)
            local v1073 = {
                ["id"] = #v1066 + 1,
                ["trophies"] = v1072
            }
            table.insert(v1066, v1073)
        end
        for v1074 = 1, 20 do
            local v1075 = v1065 - v1074 * 2
            local v1076 = {
                ["id"] = #v1066 + 1,
                ["trophies"] = v1075
            }
            table.insert(v1066, v1076)
        end
        local v1077 = {
            ["list"] = nil,
            ["complete"] = true,
            ["full"] = false,
            ["list"] = v1066
        }
        local v1078 = v_u_20.of(v1077, p1060, 0)
        local v1079 = v_u_20.of(v1077, p1061, 0)
        local v1080, v1081 = v_u_20.moved(v1078, v1079)
        local v1082, v1083 = v_u_20.target(v1077, p1061, 0)
        local v1084 = {
            ["before"] = nil,
            ["after"] = nil,
            ["moved"] = nil,
            ["entered"] = nil,
            ["fell"] = nil,
            ["toPass"] = nil,
            ["nextName"] = nil,
            ["top"] = 1000,
            ["before"] = v1078,
            ["after"] = v1079,
            ["moved"] = v1080,
            ["entered"] = v1081,
            ["fell"] = v_u_20.fell(v1078, v1079),
            ["toPass"] = v1083
        }
        local v1085
        if v1082 then
            v1085 = v_u_1059[v1082.id % #v_u_1059 + 1]
        else
            v1085 = nil
        end
        v1084.nextName = v1085
        local v1086 = v_u_20.board(v1077, v1077, p1060, p1061, 0)
        if v1086 then
            local v1087 = {}
            for _, v1088 in v1086.rows do
                local v1089
                if v1088.gap then
                    v1089 = {
                        ["gap"] = nil,
                        ["trophies"] = 0,
                        ["base"] = 0,
                        ["gap"] = v1088.gap
                    }
                else
                    v1089 = {
                        ["name"] = v_u_1059[v1088.id % #v_u_1059 + 1],
                        ["trophies"] = v1088.trophies,
                        ["base"] = v1088.base
                    }
                end
                table.insert(v1087, v1089)
            end
            v1084.board = {
                ["rows"] = v1087,
                ["start"] = v1086.start,
                ["land"] = v1086.land,
                ["dir"] = v1086.dir,
                ["n"] = v1086.n
            }
        end
        return v1084
    end
    function v_u_47.preview(p1091) -- name: preview
        -- upvalues: (ref) v_u_23, (ref) v_u_1, (ref) v_u_13, (ref) v_u_710, (ref) v_u_711, (ref) v_u_705, (ref) v_u_706, (ref) v_u_707, (ref) v_u_708, (ref) v_u_713, (ref) v_u_712, (copy) v_u_1090, (ref) v_u_716, (ref) v_u_18, (ref) v_u_12, (ref) v_u_29, (ref) v_u_61, (ref) v_u_42, (copy) v_u_1058, (copy) v_u_581, (copy) v_u_637, (copy) v_u_645
        if v_u_23.myKey ~= nil or v_u_23.phase == "over" then
            return "Go up to the box first"
        end
        local v1092 = p1091 == "rankDrop" and true or p1091 == "rankDeepDrop"
        local v1093
        if p1091 == "lost" or p1091 == "lineupLose" then
            v1093 = false
        else
            v1093 = not v1092
        end
        local v1094 = tonumber(p1091) or 0
        local v1095 = v_u_1.LocalPlayer:GetAttribute("Trophies")
        local v1096 = type(v1095) ~= "number" and 0 or v1095
        if v1092 then
            v1096 = math.max(v1096, 40)
        end
        local v1097 = not v1093 and 0 or v_u_13.runBonus(v1094)
        local v1098
        if v1093 then
            v1098 = v1096 + 25 + v1097
        elseif v1092 then
            v1098 = v1096 - 15
        else
            v1098 = v1096
        end
        v_u_710 = v1096
        v_u_711 = 5
        v_u_705 = nil
        v_u_706 = nil
        v_u_707 = nil
        v_u_708 = nil
        v_u_713 = nil
        local v1099 = {
            ["before"] = nil,
            ["after"] = nil,
            ["delta"] = nil,
            ["coins"] = 0,
            ["won"] = nil,
            ["bonus"] = nil,
            ["counted"] = true,
            ["run"] = nil,
            ["runBefore"] = nil,
            ["bestRun"] = nil,
            ["newBest"] = nil,
            ["lostRun"] = nil,
            ["breaker"] = false,
            ["world"] = nil,
            ["before"] = v1096,
            ["after"] = v1098,
            ["delta"] = v1098 - v1096,
            ["won"] = v1093,
            ["bonus"] = v1097,
            ["run"] = not v1093 and 0 or v1094
        }
        local v1100
        if v1093 then
            v1100 = v1094 - 1
        else
            v1100 = v1092 and 0 or 5
        end
        v1099.runBefore = v1100
        v1099.bestRun = not v1093 and 5 or math.max(v1094, 4)
        local v1101
        if v1093 then
            v1101 = v1094 == 5
        else
            v1101 = v1093
        end
        v1099.newBest = v1101
        local v1102 = not v1093
        if v1102 then
            v1102 = not v1092
        end
        v1099.lostRun = v1102
        local v1103
        if v1093 then
            v1103 = v_u_1090(v1096, v1098, 66, 3)
        else
            v1103 = v_u_1090(v1096, v1098, 66, 0)
        end
        v1099.world = v1103
        v_u_712 = v1099
        if p1091 == "rank" or p1091 == "rankBig" then
            local v1104 = v_u_712
            local v1105 = v_u_712
            local v1106 = v_u_712
            v_u_712.run = 1
            v1104.runBefore = 0
            v1105.bonus = 0
            v1106.bestRun = 4
            v_u_712.after = v1096 + 25
            v_u_712.delta = 25
            v_u_712.world = v_u_1090(v1096, v_u_712.after, 66, p1091 == "rankBig" and 60 or 17)
        elseif p1091 == "rankDeepDrop" then
            v_u_712.world = {
                ["before"] = nil,
                ["after"] = nil,
                ["moved"] = 0,
                ["entered"] = false,
                ["fell"] = 37,
                ["top"] = 1000,
                ["before"] = {
                    ["kind"] = "ranked",
                    ["rank"] = 8375,
                    ["deep"] = true
                },
                ["after"] = {
                    ["kind"] = "ranked",
                    ["rank"] = 8412,
                    ["deep"] = true
                }
            }
        elseif v1092 then
            v_u_712.world = v_u_1090(v1096, v1098, 66, 8)
        elseif p1091 == "rankDeep" then
            v_u_712.world = {
                ["before"] = nil,
                ["after"] = nil,
                ["moved"] = 37,
                ["entered"] = false,
                ["fell"] = 0,
                ["top"] = 1000,
                ["before"] = {
                    ["kind"] = "ranked",
                    ["rank"] = 8412,
                    ["deep"] = true
                },
                ["after"] = {
                    ["kind"] = "ranked",
                    ["rank"] = 8375,
                    ["deep"] = true
                }
            }
        elseif p1091 == "jobDone" or (p1091 == "jobSpin" or p1091 == "jobNear") then
            local v1107 = v_u_712
            local v1108 = v_u_712
            local v1109 = v_u_712
            local v1110 = v_u_712
            v_u_712.run = 1
            v1107.runBefore = 0
            v1108.bonus = 0
            v1109.bestRun = 4
            v1110.newBest = false
            local v1111 = v_u_712
            v_u_712.after = v1096 + 25
            v1111.delta = 25
            v_u_712.world = nil
            v_u_712.job = p1091 == "jobDone" and {
                ["kind"] = "done",
                ["text"] = "Job done! +10",
                ["spin"] = false
            } or (p1091 == "jobSpin" and {
                ["kind"] = "done",
                ["text"] = "Job done! +1 spin",
                ["spin"] = true
            } or {
                ["kind"] = "near",
                ["text"] = "3 more saves \194\183 +10",
                ["spin"] = false
            })
        end
        v_u_716 = nil
        if p1091 == "ringLevel" or p1091 == "ringRank" then
            local v1112 = v_u_712
            local v1113 = v_u_712
            local v1114 = v_u_712
            local v1115 = v_u_712
            v_u_712.run = 1
            v1112.runBefore = 0
            v1113.bonus = 0
            v1114.bestRun = 4
            v1115.newBest = false
            v_u_712.world = nil
            local v1116 = v_u_18.nextRank(v1096)
            if p1091 == "ringRank" and v1116 then
                local v1117 = v1116 - 8
                local v1118 = math.max(v1117, 0)
                v_u_710 = v1118
                local v1119 = v_u_712
                local v1120 = v_u_712
                local v1121 = v_u_712
                local v1122 = v1116 + 17
                local v1123 = v1116 + 17 - v1118
                v1119.before = v1118
                v1120.after = v1122
                v1121.delta = v1123
            else
                local v1124
                if v1116 then
                    local v1125 = v1096 + 25
                    local v1126 = v1116 - 1
                    local v1127 = math.min(v1125, v1126)
                    v1124 = math.max(v1127, v1096)
                else
                    v1124 = v1096 + 25
                end
                local v1128 = v_u_712
                local v1129 = v_u_712
                local v1130 = v1124 - v1096
                v1128.after = v1124
                v1129.delta = v1130
            end
            if p1091 == "ringLevel" then
                local v1131 = v_u_12.levelOf
                local v1132 = v_u_29.totals()
                local v1133 = v1131((math.max(v1132, 0)))
                local v1134 = math.max(v1133, 3)
                local v1135 = 0
                for v1136 = 1, v1134 - 1 do
                    v1135 = v1135 + v_u_12.xpToNext(v1136)
                end
                local v1137 = 0.2 * v_u_12.xpToNext(v1134 - 1)
                v_u_705 = v1135 - math.round(v1137)
                local v1138 = 0.35 * v_u_12.xpToNext(v1134)
                v_u_716 = v1135 + math.round(v1138)
            end
        end
        v_u_61 = os.clock() + ((v_u_716 or (p1091 == "ringRank" or string.sub(p1091, 1, 4) == "rank")) and 13 or 10)
        v_u_42.close()
        v_u_1058(v1093, 0)
        task.delay(v_u_61 - os.clock() + 0.1, function()
            -- upvalues: (ref) v_u_61, (ref) v_u_23, (ref) v_u_581, (ref) v_u_637, (ref) v_u_645
            local v1139
            if os.clock() < v_u_61 then
                v1139 = v_u_23.myKey == nil
            else
                v1139 = false
            end
            if not v1139 then
                v_u_581()
                v_u_637()
                v_u_645()
            end
        end)
    end
    local v_u_1140, v_u_1141, v_u_1142, v_u_1143, v_u_1144, v_u_1145, v_u_1146, v_u_1147, v_u_1148
    if v_u_42.on() then
        v_u_42.add("PREVIEWS", "AD: END CARD", function()
            -- upvalues: (ref) v_u_62, (ref) v_u_47
            v_u_62 = true
            local v1149 = v_u_47.preview("2")
            if v1149 then
                v_u_62 = false
            end
            return v1149
        end)
        v_u_1140 = v_u_647
        v_u_1141 = v_u_706
        v_u_1142 = v_u_711
        v_u_1143 = v_u_708
        v_u_1144 = v_u_707
        v_u_1145 = v_u_705
        v_u_1146 = v_u_713
        v_u_1147 = v_u_712
        v_u_1148 = v_u_710
        for _, v_u_1150 in {
            "lineupWin",
            "lineupLose",
            "2",
            "3",
            "5",
            "10",
            "lost",
            "rank",
            "rankBig",
            "rankDrop",
            "rankDeep",
            "rankDeepDrop",
            "ringLevel",
            "ringRank"
        } do
            local v1151 = v_u_1150 == "lost" and "RUN BEAT: LOST 5" or (v_u_1150 == "lineupWin" and "LINE-UP WIN" or (v_u_1150 == "lineupLose" and "LINE-UP LOSE" or (v_u_1150 == "rank" and "RANK CLIMB (#84 TO #67)" or (v_u_1150 == "rankBig" and "RANK BIG CLIMB (#127 TO #67)" or (v_u_1150 == "rankDrop" and "RANK DROP (#67 TO #75)" or (v_u_1150 == "rankDeep" and "RANK DEEP CLIMB (#8,412 TO #8,375)" or (v_u_1150 == "rankDeepDrop" and "RANK DEEP DROP (#8,375 TO #8,412)" or (v_u_1150 == "ringLevel" and "RING LEVEL UP" or (v_u_1150 == "ringRank" and "RING RANK UP" or ("RUN BEAT: %* IN A ROW"):format(v_u_1150))))))))))
            v_u_42.add("PREVIEWS", v1151, function()
                -- upvalues: (ref) v_u_47, (copy) v_u_1150
                return v_u_47.preview(v_u_1150)
            end)
        end
        if v_u_6.Jobs.On then
            for _, v_u_1152 in {
                { "jobDone", "JOB LINE: DONE" },
                { "jobSpin", "JOB LINE: SPIN" },
                { "jobNear", "JOB LINE: NEAR" }
            } do
                v_u_42.add("PREVIEWS", v_u_1152[2], function()
                    -- upvalues: (ref) v_u_47, (copy) v_u_1152
                    return v_u_47.preview(v_u_1152[1])
                end)
            end
        end
    else
        v_u_1140 = v_u_647
        v_u_1141 = v_u_706
        v_u_1142 = v_u_711
        v_u_1143 = v_u_708
        v_u_1144 = v_u_707
        v_u_1145 = v_u_705
        v_u_1146 = v_u_713
        v_u_1147 = v_u_712
        v_u_1148 = v_u_710
    end
    for _, v1153 in {
        "snapshot",
        "hold",
        "windup",
        "fakeEnd",
        "kick",
        "launch",
        "goal",
        "miss",
        "golden",
        "over",
        "volley",
        "volleyOff"
    } do
        v_u_23.on(v1153, v_u_646)
    end
    local v_u_1154 = -1
    local v_u_1155 = ""
    local v_u_1156 = false
    local v_u_1157 = nil
    local v_u_1158 = false
    local v_u_1159 = false
    v_u_3.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_23, (ref) v_u_61, (copy) v_u_478, (ref) v_u_31, (ref) v_u_27, (copy) v_u_534, (copy) v_u_535, (ref) v_u_1154, (copy) v_u_581, (copy) v_u_637, (copy) v_u_645, (ref) v_u_59, (ref) v_u_1155, (copy) v_u_248, (copy) v_u_247, (ref) v_u_6, (copy) v_u_249, (ref) v_u_1157, (ref) v_u_1156, (ref) v_u_50, (copy) v_u_692, (ref) v_u_60, (ref) v_u_25, (copy) v_u_392, (ref) v_u_266, (ref) v_u_271, (copy) v_u_400, (ref) v_u_24, (copy) v_u_335, (copy) v_u_366, (ref) v_u_393, (copy) v_u_352, (copy) v_u_372, (ref) v_u_227, (ref) v_u_395, (copy) v_u_348, (copy) v_u_390, (ref) v_u_394, (ref) v_u_264, (ref) v_u_273, (ref) v_u_1158, (ref) v_u_269, (ref) v_u_276, (ref) v_u_1159, (ref) v_u_272, (copy) v_u_265, (ref) v_u_44, (ref) v_u_275
        local v1160, v1161, v1162, v1163, v1164, v1165, v1166, v1167, v1168, v1169, v1170, v1171, v1172, v1173, v1174, v1175, v1176, v1177, v1178, v1179, v1180, v1181, v1182, v1183, v1184, v1185, v1186, v1187, v1188, v1189
        if v_u_23.myKey == nil or v_u_23.phase ~= "over" then
            if os.clock() < v_u_61 then
                v1160 = v_u_23.myKey == nil
            else
                v1160 = false
            end
            if v1160 then
                v1160 = v_u_478.on == true
                v_u_31.cardUp = v1160
                v_u_27.freeMouse("endCard", v1160)
                v_u_534(v1160)
                v_u_535(v1160)
                v1161 = workspace:GetServerTimeNow()
                v1162 = math.floor(v1161)
                if v1162 ~= v_u_1154 then
                    v_u_1154 = v1162
                    v_u_581()
                    v_u_637()
                    v_u_645()
                end
                v1163, v1164 = v_u_59()
                if v1163 ~= v_u_1155 then
                    v_u_1155 = v1163
                    v_u_248.Text = v1163 == "GOLDEN GOAL" and "Golden goal" or v1163
                    v1165 = v_u_247.clock.holder
                    if v1163 == "" then
                        v1166 = false
                    else
                        v1166 = v_u_23.myKey ~= nil
                    end
                    v1165.Visible = v1166
                    if v1164 and (v1164 > 0 and (v1164 <= v_u_6.Duel.LastSeconds and v_u_23.phase == "play")) then
                        v_u_27.pop(v_u_249, 1.4, 1, 0.25)
                    end
                end
                if v_u_23.hot == "" or (v_u_23.golden or (v_u_23.tutorial or (v_u_23.practice ~= 0 or v_u_23.phase ~= "play"))) then
                    v1167 = false
                else
                    v1167 = v_u_23.endsAt - workspace:GetServerTimeNow() <= v_u_23.hotFor
                end
                if v_u_1157 == v_u_23.myKey then
                    if v1167 and not v_u_1156 then
                        if workspace:GetServerTimeNow() >= v_u_50 then
                            v_u_1156 = true
                            v_u_692("BALL SPEED UP!", 1, v_u_60, true)
                            v_u_25.play("hotFinish")
                            v_u_27.pop(v_u_249, 1.4, 1, 0.25)
                        end
                    elseif not v1167 then
                        v_u_1156 = false
                    end
                else
                    v1168 = v_u_23.myKey
                    v_u_1156 = v1167
                    v_u_1157 = v1168
                end
                v1169 = v_u_25.hotMusic
                if v1167 then
                    v1170 = v_u_23.endsAt - workspace:GetServerTimeNow()
                else
                    v1170 = nil
                end
                v1169(v1170)
                v_u_25.music((v_u_23.myKey == nil or (v_u_23.practice ~= 0 or (v_u_23.phase == "over" or v_u_23.phase == "none"))) and "theme" or (v1167 and "hot" or "match"), v_u_23.myKey)
                v1171 = v_u_392.on or v_u_266 and (v_u_271 and (v_u_266.on or v_u_271.on))
                if v1171 then
                    v1171 = v_u_400()
                end
                if v_u_392.on then
                    v1172 = workspace:GetServerTimeNow() < v_u_24.lockedUntil()
                    v1173 = v_u_335.Visible or v_u_366.Visible
                    if v1173 then
                        v1174 = v_u_24.volleyHeld() or v_u_24.canVolley()
                        v1173 = not v1174
                    end
                    if v1172 ~= v_u_393 then
                        v_u_393 = v1172
                        for v1198, v1199 in { v_u_352, v_u_372 } do
                            v_u_227.seeThrough(v1199, not v1172 and 0 or v_u_227.DIM)
                        end
                    end
                    v1175 = v1172 or v1171 == true
                    if v1175 ~= v_u_395 then
                        v_u_395 = v1175
                        v1176 = v_u_348
                        v_u_227.seeThrough(v1176, not v1175 and 0 or v_u_227.DIM)
                        v1177 = v_u_390
                        v_u_227.seeThrough(v1177, not v1175 and 0 or v_u_227.DIM)
                    end
                    if v1173 ~= v_u_394 then
                        v_u_394 = v1173
                        v1178 = v_u_335
                        v_u_227.seeThrough(v1178, not v1173 and 0 or v_u_227.DIM)
                        v1179 = v_u_366
                        v_u_227.seeThrough(v1179, not v1173 and 0 or v_u_227.DIM)
                    end
                end
                if v_u_266 and (v_u_271 and (v_u_266.on or v_u_271.on)) then
                    v1180 = v_u_24.shotState()
                    v1181 = 0
                    v1182 = 0
                    if v1180 and (v1180.kickAt == nil and not v1180.cancelled) then
                        if v1180.fake or v_u_24.volleyHeld() then
                            v1182 = v1180.power
                        else
                            v1181 = v1180.power
                        end
                    end
                    v_u_264(v1181)
                    v_u_273(v1182)
                    v1183 = workspace:GetServerTimeNow() < v_u_24.lockedUntil()
                    if v1183 ~= v_u_1158 then
                        v_u_1158 = v1183
                        v1184 = v_u_269
                        v_u_227.seeThrough(v1184, not v1183 and 0 or v_u_227.DIM)
                    end
                    v1185 = v_u_276.Visible
                    if v1185 then
                        v1186 = v_u_24.volleyHeld() or v_u_24.canVolley()
                    else
                        v1186 = v1185
                    end
                    v1187 = not v1183 and ((not v1185 or v1186) and not v1185 and true or false)
                    if v1187 then
                        v1187 = v1171 == true
                    end
                    if v1187 ~= v_u_1159 then
                        v_u_1159 = v1187
                        v1188 = v_u_272
                        v_u_227.seeThrough(v1188, not v1187 and 0 or v_u_227.DIM)
                        v_u_227.seeThrough(v_u_276, not v1187 and 0 or v_u_227.DIM)
                    end
                    if v1186 ~= v_u_265.lit then
                        v_u_265.lit = v1186
                        if v1186 then
                            v1189 = v_u_44.volt
                        else
                            v1189 = v_u_227.WHITE
                        end
                        for v1200, v1201 in v_u_275:GetDescendants() do
                            if not v1201:IsA("Frame") or v1201.BackgroundTransparency >= 1 then
                                continue
                            end
                            v1201.BackgroundColor3 = v1189
                        end
                        v_u_265.volleyChip.text.TextColor3 = v1189
                        v_u_265.litRing.Parent.Visible = v1186
                        if v_u_265.litGlow then
                            v_u_265.litGlow.Visible = v1186
                        end
                    end
                end
            else
                v_u_31.cardUp = v1160
                v_u_27.freeMouse("endCard", v1160)
                v_u_534(v1160)
                v_u_535(v1160)
                v1161 = workspace:GetServerTimeNow()
                v1162 = math.floor(v1161)
                if v1162 ~= v_u_1154 then
                    v_u_1154 = v1162
                    v_u_581()
                    v_u_637()
                    v_u_645()
                end
                v1163, v1164 = v_u_59()
                if v1163 ~= v_u_1155 then
                    v_u_1155 = v1163
                    v_u_248.Text = v1163 == "GOLDEN GOAL" and "Golden goal" or v1163
                    v1165 = v_u_247.clock.holder
                    if v1163 == "" then
                        v1166 = false
                    else
                        v1166 = v_u_23.myKey ~= nil
                    end
                    v1165.Visible = v1166
                    if v1164 and (v1164 > 0 and (v1164 <= v_u_6.Duel.LastSeconds and v_u_23.phase == "play")) then
                        v_u_27.pop(v_u_249, 1.4, 1, 0.25)
                    end
                end
                if v_u_23.hot == "" or (v_u_23.golden or (v_u_23.tutorial or (v_u_23.practice ~= 0 or v_u_23.phase ~= "play"))) then
                    v1167 = false
                else
                    v1167 = v_u_23.endsAt - workspace:GetServerTimeNow() <= v_u_23.hotFor
                end
                if v_u_1157 == v_u_23.myKey then
                    if v1167 and not v_u_1156 then
                        if workspace:GetServerTimeNow() >= v_u_50 then
                            v_u_1156 = true
                            v_u_692("BALL SPEED UP!", 1, v_u_60, true)
                            v_u_25.play("hotFinish")
                            v_u_27.pop(v_u_249, 1.4, 1, 0.25)
                        end
                    elseif not v1167 then
                        v_u_1156 = false
                    end
                else
                    v1168 = v_u_23.myKey
                    v_u_1156 = v1167
                    v_u_1157 = v1168
                end
                v1169 = v_u_25.hotMusic
                if v1167 then
                    v1170 = v_u_23.endsAt - workspace:GetServerTimeNow()
                else
                    v1170 = nil
                end
                v1169(v1170)
                v_u_25.music((v_u_23.myKey == nil or (v_u_23.practice ~= 0 or (v_u_23.phase == "over" or v_u_23.phase == "none"))) and "theme" or (v1167 and "hot" or "match"), v_u_23.myKey)
                v1171 = v_u_392.on or v_u_266 and (v_u_271 and (v_u_266.on or v_u_271.on))
                if v1171 then
                    v1171 = v_u_400()
                end
                if v_u_392.on then
                    v1172 = workspace:GetServerTimeNow() < v_u_24.lockedUntil()
                    v1173 = v_u_335.Visible or v_u_366.Visible
                    if v1173 then
                        v1174 = v_u_24.volleyHeld() or v_u_24.canVolley()
                        v1173 = not v1174
                    end
                    if v1172 ~= v_u_393 then
                        v_u_393 = v1172
                        for v1198, v1199 in { v_u_352, v_u_372 } do
                            v_u_227.seeThrough(v1199, not v1172 and 0 or v_u_227.DIM)
                        end
                    end
                    v1175 = v1172 or v1171 == true
                    if v1175 ~= v_u_395 then
                        v_u_395 = v1175
                        v1176 = v_u_348
                        v_u_227.seeThrough(v1176, not v1175 and 0 or v_u_227.DIM)
                        v1177 = v_u_390
                        v_u_227.seeThrough(v1177, not v1175 and 0 or v_u_227.DIM)
                    end
                    if v1173 ~= v_u_394 then
                        v_u_394 = v1173
                        v1178 = v_u_335
                        v_u_227.seeThrough(v1178, not v1173 and 0 or v_u_227.DIM)
                        v1179 = v_u_366
                        v_u_227.seeThrough(v1179, not v1173 and 0 or v_u_227.DIM)
                    end
                end
                if v_u_266 and (v_u_271 and (v_u_266.on or v_u_271.on)) then
                    v1180 = v_u_24.shotState()
                    v1181 = 0
                    v1182 = 0
                    if v1180 and (v1180.kickAt == nil and not v1180.cancelled) then
                        if v1180.fake or v_u_24.volleyHeld() then
                            v1182 = v1180.power
                        else
                            v1181 = v1180.power
                        end
                    end
                    v_u_264(v1181)
                    v_u_273(v1182)
                    v1183 = workspace:GetServerTimeNow() < v_u_24.lockedUntil()
                    if v1183 ~= v_u_1158 then
                        v_u_1158 = v1183
                        v1184 = v_u_269
                        v_u_227.seeThrough(v1184, not v1183 and 0 or v_u_227.DIM)
                    end
                    v1185 = v_u_276.Visible
                    if v1185 then
                        v1186 = v_u_24.volleyHeld() or v_u_24.canVolley()
                    else
                        v1186 = v1185
                    end
                    v1187 = not v1183 and ((not v1185 or v1186) and not v1185 and true or false)
                    if v1187 then
                        v1187 = v1171 == true
                    end
                    if v1187 ~= v_u_1159 then
                        v_u_1159 = v1187
                        v1188 = v_u_272
                        v_u_227.seeThrough(v1188, not v1187 and 0 or v_u_227.DIM)
                        v_u_227.seeThrough(v_u_276, not v1187 and 0 or v_u_227.DIM)
                    end
                    if v1186 ~= v_u_265.lit then
                        v_u_265.lit = v1186
                        if v1186 then
                            v1189 = v_u_44.volt
                        else
                            v1189 = v_u_227.WHITE
                        end
                        for v1200, v1201 in v_u_275:GetDescendants() do
                            if not v1201:IsA("Frame") or v1201.BackgroundTransparency >= 1 then
                                continue
                            end
                            v1201.BackgroundColor3 = v1189
                        end
                        v_u_265.volleyChip.text.TextColor3 = v1189
                        v_u_265.litRing.Parent.Visible = v1186
                        if v_u_265.litGlow then
                            v_u_265.litGlow.Visible = v1186
                        end
                    end
                end
            end
        else
            v1160 = v_u_478.on == true
            v_u_31.cardUp = v1160
            v_u_27.freeMouse("endCard", v1160)
            v_u_534(v1160)
            v_u_535(v1160)
            v1161 = workspace:GetServerTimeNow()
            v1162 = math.floor(v1161)
            if v1162 ~= v_u_1154 then
                v_u_1154 = v1162
                v_u_581()
                v_u_637()
                v_u_645()
            end
            v1163, v1164 = v_u_59()
            if v1163 ~= v_u_1155 then
                v_u_1155 = v1163
                v_u_248.Text = v1163 == "GOLDEN GOAL" and "Golden goal" or v1163
                v1165 = v_u_247.clock.holder
                if v1163 == "" then
                    v1166 = false
                else
                    v1166 = v_u_23.myKey ~= nil
                end
                v1165.Visible = v1166
                if v1164 and (v1164 > 0 and (v1164 <= v_u_6.Duel.LastSeconds and v_u_23.phase == "play")) then
                    v_u_27.pop(v_u_249, 1.4, 1, 0.25)
                end
            end
            if v_u_23.hot == "" or (v_u_23.golden or (v_u_23.tutorial or (v_u_23.practice ~= 0 or v_u_23.phase ~= "play"))) then
                v1167 = false
            else
                v1167 = v_u_23.endsAt - workspace:GetServerTimeNow() <= v_u_23.hotFor
            end
            if v_u_1157 == v_u_23.myKey then
                if v1167 and not v_u_1156 then
                    if workspace:GetServerTimeNow() >= v_u_50 then
                        v_u_1156 = true
                        v_u_692("BALL SPEED UP!", 1, v_u_60, true)
                        v_u_25.play("hotFinish")
                        v_u_27.pop(v_u_249, 1.4, 1, 0.25)
                    end
                elseif not v1167 then
                    v_u_1156 = false
                end
            else
                v1168 = v_u_23.myKey
                v_u_1156 = v1167
                v_u_1157 = v1168
            end
            v1169 = v_u_25.hotMusic
            if v1167 then
                v1170 = v_u_23.endsAt - workspace:GetServerTimeNow()
            else
                v1170 = nil
            end
            v1169(v1170)
            v_u_25.music((v_u_23.myKey == nil or (v_u_23.practice ~= 0 or (v_u_23.phase == "over" or v_u_23.phase == "none"))) and "theme" or (v1167 and "hot" or "match"), v_u_23.myKey)
            v1171 = v_u_392.on or v_u_266 and (v_u_271 and (v_u_266.on or v_u_271.on))
            if v1171 then
                v1171 = v_u_400()
            end
            if v_u_392.on then
                v1172 = workspace:GetServerTimeNow() < v_u_24.lockedUntil()
                v1173 = v_u_335.Visible or v_u_366.Visible
                if v1173 then
                    v1174 = v_u_24.volleyHeld() or v_u_24.canVolley()
                    v1173 = not v1174
                end
                if v1172 ~= v_u_393 then
                    v_u_393 = v1172
                    for v1198, v1199 in { v_u_352, v_u_372 } do
                        v_u_227.seeThrough(v1199, not v1172 and 0 or v_u_227.DIM)
                    end
                end
                v1175 = v1172 or v1171 == true
                if v1175 ~= v_u_395 then
                    v_u_395 = v1175
                    v1176 = v_u_348
                    v_u_227.seeThrough(v1176, not v1175 and 0 or v_u_227.DIM)
                    v1177 = v_u_390
                    v_u_227.seeThrough(v1177, not v1175 and 0 or v_u_227.DIM)
                end
                if v1173 ~= v_u_394 then
                    v_u_394 = v1173
                    v1178 = v_u_335
                    v_u_227.seeThrough(v1178, not v1173 and 0 or v_u_227.DIM)
                    v1179 = v_u_366
                    v_u_227.seeThrough(v1179, not v1173 and 0 or v_u_227.DIM)
                end
            end
            if v_u_266 and (v_u_271 and (v_u_266.on or v_u_271.on)) then
                v1180 = v_u_24.shotState()
                v1181 = 0
                v1182 = 0
                if v1180 and (v1180.kickAt == nil and not v1180.cancelled) then
                    if v1180.fake or v_u_24.volleyHeld() then
                        v1182 = v1180.power
                    else
                        v1181 = v1180.power
                    end
                end
                v_u_264(v1181)
                v_u_273(v1182)
                v1183 = workspace:GetServerTimeNow() < v_u_24.lockedUntil()
                if v1183 ~= v_u_1158 then
                    v_u_1158 = v1183
                    v1184 = v_u_269
                    v_u_227.seeThrough(v1184, not v1183 and 0 or v_u_227.DIM)
                end
                v1185 = v_u_276.Visible
                if v1185 then
                    v1186 = v_u_24.volleyHeld() or v_u_24.canVolley()
                else
                    v1186 = v1185
                end
                v1187 = not v1183 and ((not v1185 or v1186) and not v1185 and true or false)
                if v1187 then
                    v1187 = v1171 == true
                end
                if v1187 ~= v_u_1159 then
                    v_u_1159 = v1187
                    v1188 = v_u_272
                    v_u_227.seeThrough(v1188, not v1187 and 0 or v_u_227.DIM)
                    v_u_227.seeThrough(v_u_276, not v1187 and 0 or v_u_227.DIM)
                end
                if v1186 ~= v_u_265.lit then
                    v_u_265.lit = v1186
                    if v1186 then
                        v1189 = v_u_44.volt
                    else
                        v1189 = v_u_227.WHITE
                    end
                    for v1200, v1201 in v_u_275:GetDescendants() do
                        if not v1201:IsA("Frame") or v1201.BackgroundTransparency >= 1 then
                            continue
                        end
                        v1201.BackgroundColor3 = v1189
                    end
                    v_u_265.volleyChip.text.TextColor3 = v1189
                    v_u_265.litRing.Parent.Visible = v1186
                    if v_u_265.litGlow then
                        v_u_265.litGlow.Visible = v1186
                    end
                end
            end
            return
        end
    end)
    v_u_28.onChange(function()
        -- upvalues: (copy) v_u_581, (copy) v_u_637, (copy) v_u_645
        v_u_581()
        v_u_637()
        v_u_645()
    end)
    v_u_1.LocalPlayer:GetAttributeChangedSignal("Filming"):Connect(function()
        -- upvalues: (copy) v_u_581, (copy) v_u_637, (copy) v_u_645
        v_u_581()
        v_u_637()
        v_u_645()
    end)
    local v_u_1202 = -1
    local v_u_1203 = nil
    local v_u_1204 = 0
    local v_u_1205 = ""
    local v_u_1206 = ""
    local v_u_1207 = ""
    local v_u_1208 = nil
    v_u_23.on("snapshot", function(_, p_u_1209)
        -- upvalues: (ref) v_u_23, (ref) v_u_1203, (ref) v_u_1202, (ref) v_u_1204, (ref) v_u_1207, (ref) v_u_1208, (ref) v_u_25, (ref) v_u_29, (ref) v_u_1145, (ref) v_u_1141, (ref) v_u_1144, (ref) v_u_1, (ref) v_u_1143, (ref) v_u_1148, (ref) v_u_1142, (ref) v_u_1147, (ref) v_u_1146, (copy) v_u_692, (ref) v_u_6, (ref) v_u_15, (ref) v_u_47, (copy) v_u_472, (ref) v_u_1205, (copy) v_u_704, (ref) v_u_1206
        if not v_u_23.isMyMatch(p_u_1209) then
            if v_u_1203 ~= v_u_23.myKey then
                v_u_1203 = v_u_23.myKey
                v_u_1202 = -1
                v_u_1204 = 0
            end
            return
        end
        if v_u_23.phase == "play" and (v_u_1207 == "intro" and v_u_1208 == p_u_1209) then
            v_u_25.play("start")
        end
        v_u_1207 = v_u_23.phase
        v_u_1208 = p_u_1209
        local v1210 = v_u_23.opponent()
        local v1211 = v_u_23.keepers[v1210]
        local v1212
        if v1211 then
            local v1213 = v1211.guise
            if type(v1213) == "table" then
                v1212 = "guise"
            else
                v1212 = not v1211 and "" or v1211.kind
            end
        else
            v1212 = not v1211 and "" or v1211.kind
        end
        if v_u_23.round ~= v_u_1202 or v_u_1203 ~= p_u_1209 then
            if v_u_29.loaded() then
                local v1214, v1215 = v_u_29.totals()
                v_u_1145 = v1214
                v_u_1141 = v1215
                local v1216 = v_u_1.LocalPlayer:GetAttribute("CoinBonus")
                v_u_1144 = type(v1216) ~= "number" and 0 or v1216
                local v1217 = v_u_1.LocalPlayer:GetAttribute("FriendBonus")
                v_u_1143 = type(v1217) ~= "number" and 0 or v1217
                local v1218 = v_u_1.LocalPlayer:GetAttribute("Trophies")
                v_u_1148 = type(v1218) ~= "number" and 0 or v1218
                local v1219 = v_u_1.LocalPlayer:GetAttribute("Matches")
                v_u_1142 = type(v1219) ~= "number" and 0 or v1219
            else
                v_u_1145 = nil
                v_u_1141 = nil
                v_u_1148 = nil
                v_u_1144 = nil
                v_u_1143 = nil
                v_u_1142 = nil
            end
            v_u_1147 = nil
            v_u_1146 = nil
        end
        if v_u_23.phase == "intro" and (v_u_23.round ~= v_u_1202 or v_u_1203 ~= p_u_1209) then
            v_u_25.play("found")
            if v1210 == 0 or v_u_23.go then
                v_u_692("GO!", 1.2)
            else
                local v1220 = v_u_6.Duel.IntroTime + v_u_15.introExtra(v_u_23.twist)
                local v_u_1221 = v_u_23.round
                local v1222 = v_u_47.introInfo()
                v1222.twist = v_u_23.twist
                v1222.started = v_u_23.roundStart - v1220
                v1222.length = v1220
                function v1222.alive()
                    -- upvalues: (ref) v_u_23, (copy) p_u_1209, (copy) v_u_1221
                    local v1223 = v_u_23.isMyMatch(p_u_1209)
                    if v1223 then
                        if v_u_23.round == v_u_1221 then
                            v1223 = v_u_23.phase == "intro"
                        else
                            v1223 = false
                        end
                    end
                    return v1223
                end
                v_u_472.play(v1222)
            end
        elseif v_u_1203 == p_u_1209 and (v1210 ~= 0 and (v1210 == v_u_1204 and (v1211 and v1212 ~= v_u_1205))) then
            if v1211.kind == "human" then
                if v_u_1205 == "bot" then
                    v_u_704((("%* took over the bot!"):format(v1211.name or "A player")))
                end
            elseif v1212 ~= "guise" then
                v_u_704((("%* left"):format(v_u_1206)))
            end
        end
        v_u_1202 = v_u_23.round
        v_u_1203 = p_u_1209
        v_u_1204 = v1210
        v_u_1205 = v1212
        v_u_1206 = v1211 and (v1211.name or "?") or ""
    end)
    local v_u_1224 = nil
    v_u_23.on("hold", function(p1225)
        -- upvalues: (ref) v_u_1224, (ref) v_u_1140, (copy) v_u_461, (ref) v_u_27, (copy) v_u_462, (copy) v_u_474
        local v1226 = v_u_1224
        if v1226 and p1225.ball == v1226.ball then
            v_u_1224 = nil
            if v1226.token == v_u_1140 then
                if not v_u_461.Visible then
                    return
                end
                v_u_1140 = v_u_1140 + 1
                local v_u_1227 = v_u_1140
                v_u_27.close(v_u_462, v_u_474, function()
                    -- upvalues: (copy) v_u_1227, (ref) v_u_1140, (ref) v_u_461
                    if v_u_1227 == v_u_1140 then
                        v_u_461.Visible = false
                    end
                end)
            end
        end
    end)
    local function v_u_1244(p_u_1228, p_u_1229) -- name: sayMiss
        -- upvalues: (ref) v_u_9, (ref) v_u_23, (ref) v_u_8, (ref) v_u_25, (copy) v_u_692, (ref) v_u_6, (ref) v_u_1140, (ref) v_u_1224
        local v_u_1230 = p_u_1228.plan
        if v_u_1230 and v_u_9.isMissPlan(v_u_1230) then
            local v1231 = v_u_23.seatOf(p_u_1228.target)
            local v1232 = p_u_1228.ending
            local v_u_1233
            if type(v1232) == "string" then
                v_u_1233 = p_u_1228.ending
            elseif v1231 then
                v_u_1233 = v_u_9.ending(v1231, v_u_1230)
            else
                v_u_1233 = nil
            end
            local v_u_1234
            if v_u_1233 then
                v_u_1234 = v_u_9.word(v_u_1233)
            else
                v_u_1234 = nil
            end
            if v_u_1234 then
                local v1235 = task.delay
                local v1236 = v_u_8.arrival(v_u_1230) - workspace:GetServerTimeNow()
                v1235(math.max(v1236, 0), function()
                    -- upvalues: (ref) v_u_23, (copy) p_u_1228, (copy) p_u_1229, (copy) v_u_1230, (copy) v_u_1233, (ref) v_u_25, (ref) v_u_692, (copy) v_u_1234, (ref) v_u_6, (ref) v_u_1140, (ref) v_u_1224
                    local v1237 = v_u_23.balls[p_u_1228.ball]
                    if v_u_23.isMyMatch(p_u_1229) and (v_u_23.phase ~= "over" and (v1237 and (v1237.plan and v1237.plan.id == v_u_1230.id))) then
                        if (v1237.phase == "flight" or v1237.phase == "missed") and not v_u_23.caught[v_u_1230.id] then
                            local v1238 = v_u_1233 == "post" and true or v_u_1233 == "bar"
                            if not v1238 then
                                v_u_25.play("miss")
                            end
                            local v1239 = v_u_692
                            local v1240 = v_u_1234
                            local v1241 = v_u_6.Miss.SayHold
                            local v1242
                            if v1238 then
                                v1242 = v_u_6.Colours.Woodwork
                            else
                                v1242 = nil
                            end
                            v1239(v1240, v1241, v1242)
                            local v_u_1243 = {
                                ["ball"] = p_u_1228.ball,
                                ["token"] = v_u_1140
                            }
                            v_u_1224 = v_u_1243
                            task.delay(v_u_6.Shot.MissPause * 0.5, function()
                                -- upvalues: (ref) v_u_1224, (copy) v_u_1243
                                if v_u_1224 == v_u_1243 then
                                    v_u_1224 = nil
                                end
                            end)
                        end
                    else
                        return
                    end
                end)
            end
        else
            return
        end
    end
    v_u_23.on("kick", function(p1245, p1246)
        -- upvalues: (ref) v_u_23, (ref) v_u_25, (copy) v_u_1244
        if v_u_23.isMyMatch(p1246) then
            v_u_25.play("kick", {
                ["heat"] = p1245.heat,
                ["power"] = p1245.power,
                ["mine"] = v_u_23.isMine(p1245.shooter)
            })
            v_u_1244(p1245, p1246)
        end
    end)
    v_u_23.on("windup", function(_, p1247)
        -- upvalues: (ref) v_u_23, (ref) v_u_25
        if v_u_23.isMyMatch(p1247) then
            v_u_25.play("windup")
        end
    end)
    v_u_23.on("fakeEnd", function(p1248, p1249)
        -- upvalues: (ref) v_u_23, (ref) v_u_25
        if v_u_23.isMyMatch(p1249) and not p1248.clock then
            v_u_25.play(p1248.cancel and "cancel" or "fake", {
                ["heat"] = p1248.heat
            })
        end
    end)
    local v_u_1250 = {
        ["ANKLES!"] = true,
        ["POST AND IN!"] = true
    }
    local v_u_1251 = nil
    local v_u_1252 = false
    local v_u_1253 = nil
    v_u_23.on("goal", function(p1254, p1255)
        -- upvalues: (ref) v_u_23, (ref) v_u_25, (ref) v_u_49, (ref) v_u_6, (ref) v_u_50, (copy) v_u_581, (copy) v_u_637, (copy) v_u_645, (copy) v_u_646, (ref) v_u_1253, (ref) v_u_7, (ref) v_u_1251, (ref) v_u_1252, (copy) v_u_692, (copy) v_u_704, (ref) v_u_44
        if v_u_23.isMyMatch(p1255) then
            v_u_25.play(v_u_23.onMySide(p1254.conceder) and "conceded" or "goal")
            v_u_49 = os.clock()
            local v1256
            if require(script.Parent.GoalCam).on(p1255) then
                v1256 = v_u_6.GoalCam.Hold
            else
                v1256 = v_u_6.StrikeFx.GoalHudHide
            end
            v_u_50 = workspace:GetServerTimeNow() + v1256
            v_u_581()
            v_u_637()
            v_u_645()
            task.delay(v1256 + 0.02, v_u_646)
            if v_u_23.onMySide(p1254.scorer) then
                local v1257 = v_u_23.balls[p1254.ball]
                local v1258
                if v1257 then
                    v1258 = v_u_7.colour(v1257.heat)
                else
                    v1258 = nil
                end
                v_u_1253 = v1258
                v_u_1251 = nil
                v_u_1252 = true
                task.wait()
                v_u_1252 = false
                local v1259 = v_u_1251 or "GOAL!"
                local v1260 = v_u_692
                local v1261 = 0.8
                local v1262
                if v1259 == "POST AND IN!" then
                    v1262 = v_u_6.Colours.Woodwork
                else
                    v1262 = v_u_1253
                end
                v1260(v1259, v1261, v1262, true)
            elseif v_u_23.onMySide(p1254.conceder) then
                v_u_692("CONCEDED", 0.8)
            end
            local v1263 = p1254.worth
            if type(v1263) == "number" and (p1254.worth >= 2 and (v_u_23.onMySide(p1254.scorer) or v_u_23.onMySide(p1254.conceder))) then
                v_u_704(("Counts %*!"):format(p1254.worth), v_u_44.volt, 1.2)
            end
        end
    end)
    v_u_23.on("bite", function(_, p1264)
        -- upvalues: (ref) v_u_23, (ref) v_u_25
        if v_u_23.isMyMatch(p1264) then
            v_u_25.play("bite")
        end
    end)
    v_u_23.on("golden", function(_, p1265)
        -- upvalues: (ref) v_u_23, (ref) v_u_25, (copy) v_u_692, (ref) v_u_6
        if v_u_23.isMyMatch(p1265) then
            v_u_25.play("overtime")
            v_u_692("GOLDEN GOAL!", v_u_6.Duel.GoldenPause)
        end
    end)
    local v_u_1266 = {
        ["ANKLES!"] = "ankles",
        ["READ!"] = "read",
        ["PERFECT!"] = "perfect",
        ["POST!"] = "none",
        ["CROSSBAR!"] = "none",
        ["POST AND IN!"] = "none",
        ["VOLLEY!"] = "volley"
    }
    v_u_23.on("callout", function(p1267, p1268)
        -- upvalues: (ref) v_u_23, (ref) v_u_25, (copy) v_u_1266, (copy) v_u_1250, (ref) v_u_1252, (ref) v_u_1251, (copy) v_u_692, (ref) v_u_6, (ref) v_u_1253
        if v_u_23.isMyMatch(p1268) then
            v_u_25.play(v_u_1266[p1267.word] or "read")
            if v_u_23.isMine(p1267.keeper) then
                if v_u_1250[p1267.word] then
                    if v_u_1252 then
                        if v_u_1251 ~= "ANKLES!" then
                            v_u_1251 = p1267.word
                            return
                        end
                    else
                        local v1269 = v_u_692
                        local v1270 = p1267.word
                        local v1271 = 0.8
                        local v1272
                        if p1267.word == "POST AND IN!" then
                            v1272 = v_u_6.Colours.Woodwork
                        else
                            v1272 = v_u_1253
                        end
                        v1269(v1270, v1271, v1272, true)
                    end
                end
            end
        else
            return
        end
    end)
    v_u_23.on("over", function(p1273, p_u_1274)
        -- upvalues: (ref) v_u_23, (ref) v_u_49, (ref) v_u_25, (copy) v_u_1058
        if v_u_23.isMyMatch(p_u_1274) then
            local v1275 = os.clock() - v_u_49 < 0.5
            if v1275 then
                task.delay(0.6, function()
                    -- upvalues: (ref) v_u_23, (copy) p_u_1274, (ref) v_u_25
                    if v_u_23.isMyMatch(p_u_1274) and v_u_23.phase == "over" then
                        v_u_25.play("over")
                    end
                end)
            else
                v_u_25.play("over")
            end
            v_u_1058(v_u_23.onMySide(p1273.winner), v1275 and 0.75 or 0)
        end
    end)
    game:GetService("Players").LocalPlayer:GetAttributeChangedSignal("WinRun"):Connect(v_u_646)
    v_u_646()
end
return v_u_47
