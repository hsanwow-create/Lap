local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("TeleportService")
local v_u_4 = game:GetService("ContentProvider")
local v5 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_6 = require(v5.Config)
local v_u_7 = require(v5.Net)
local v_u_8 = require(script.Parent.UIKit)
local v_u_9 = require(script.Parent.State)
local v_u_10 = require(script.Parent.Sfx)
local v_u_11 = require(script.Parent.TeamFaces)
local v_u_12 = v_u_8.C
local v_u_13 = v_u_8.G
local v_u_14 = v_u_6.Queue
local v15 = {}
local v_u_16 = Color3.new(1, 1, 1)
function v15.start() -- name: start
    -- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_8, (copy) v_u_13, (copy) v_u_12, (copy) v_u_16, (copy) v_u_11, (copy) v_u_6, (copy) v_u_10, (copy) v_u_7, (copy) v_u_9, (copy) v_u_3, (copy) v_u_2, (copy) v_u_14
    local v_u_17 = v_u_1.LocalPlayer
    task.spawn(function()
        -- upvalues: (ref) v_u_4
        local v18 = v_u_4.PreloadAsync
        local v19 = v_u_4
        pcall(v18, v19, { "rbxassetid://131526303808384" })
    end)
    local v_u_20, v_u_21, v_u_22 = v_u_8.screen("Queue", 2, "safe", v_u_17:WaitForChild("PlayerGui"))
    v_u_20.Enabled = false
    local v_u_23 = v_u_8.box(v_u_21, UDim2.fromScale(1, 1), UDim2.new(), nil)
    local function v29(p24) -- name: plate
        -- upvalues: (ref) v_u_8, (copy) v_u_23, (ref) v_u_13, (ref) v_u_12
        local v25 = v_u_8.glass(v_u_23, 208, 66, UDim2.new(), Vector2.new(p24, 0), "glass", v_u_13.radius)
        local v26 = v_u_8.text(v25.face, "", 23)
        v26.Size = UDim2.fromOffset(176, 23)
        v26.Position = UDim2.fromOffset(16, 10)
        v26.TextXAlignment = Enum.TextXAlignment.Left
        v26.TextTruncate = Enum.TextTruncate.AtEnd
        local v27 = v_u_8.icon(v25.face, "cup", 21)
        v27.Position = UDim2.fromOffset(16, 39)
        local v28 = v_u_8.text(v25.face, "", 22, {
            ["font"] = v_u_8.BODY,
            ["colour"] = v_u_12.cup
        })
        v28.Size = UDim2.fromOffset(120, 22)
        v28.Position = UDim2.fromOffset(44, 39)
        v28.TextXAlignment = Enum.TextXAlignment.Left
        return v25.holder, v25.face, v26, v28, v27
    end
    local v_u_30, _, v31, v_u_32 = v29(1)
    v31.Text = "You"
    v31.TextColor3 = v_u_12.volt
    local v_u_33, v_u_34, v_u_35, v_u_36, v_u_37 = v29(0)
    local v_u_38 = Instance.new("UIScale")
    v_u_38.Parent = v_u_33
    local v_u_39 = v_u_8.box(v_u_34, UDim2.fromOffset(176, 24), UDim2.fromOffset(16, 21), nil)
    v_u_39.ClipsDescendants = true
    v_u_39.ZIndex = 2
    local v_u_40 = v_u_8.box(v_u_39, UDim2.fromOffset(176, 144), UDim2.new(), nil)
    for v41 = 0, 5 do
        local v42 = ({
            110,
            80,
            130,
            95,
            70,
            120
        })[v41 + 1]
        local v43 = v_u_8.box(v_u_40, UDim2.fromOffset(v42, 12), UDim2.fromOffset(0, v41 * 24 + 6), nil, v_u_16)
        v43.BackgroundTransparency = 0.75
        v43.ZIndex = 2
        local v44 = Instance.new("UICorner")
        v44.CornerRadius = UDim.new(1, 0)
        v44.Parent = v43
    end
    local v_u_45 = v_u_8.slam(v_u_23, "VS", 46, v_u_12.volt)
    local v_u_46 = v_u_8.slam(v_u_23, "Found!", 44, v_u_12.volt)
    local v_u_47 = v_u_8.chip(v_u_23, 30, UDim2.new(), Vector2.new(0.5, 0), 20, {
        ["font"] = nil,
        ["shadow"] = 0,
        ["font"] = v_u_8.BODY
    }, 14)
    v_u_47.text.RichText = true
    local v_u_48 = v_u_8.glass(v_u_23, 200, 56, UDim2.new(), Vector2.new(0.5, 0), "chip", 28)
    v_u_48.holder.Visible = false
    local v_u_49 = Instance.new("UIScale")
    v_u_49.Parent = v_u_48.holder
    local v_u_50 = v_u_8.slam(v_u_48.face, "VS", 26, v_u_12.volt)
    v_u_50.frame.Position = UDim2.fromScale(0.5, 0.5)
    local v_u_51 = {
        ["mine"] = {},
        ["theirs"] = {}
    }
    local v_u_52 = 0
    local function v_u_69(p53) -- name: buildSeats
        -- upvalues: (ref) v_u_52, (copy) v_u_51, (copy) v_u_48, (ref) v_u_11
        if p53 ~= v_u_52 then
            v_u_52 = p53
            for _, v54 in { v_u_51.mine, v_u_51.theirs } do
                for _, v55 in v54 do
                    v55.face.frame:Destroy()
                end
                table.clear(v54)
            end
            local v56 = (p53 * 38 + 12 + (p53 - 1) * 8 + 26) * 2
            v_u_48.holder.Size = UDim2.fromOffset(v56, 56)
            for v57 = 1, 2 do
                for v58 = 1, p53 do
                    local v59 = (v58 - 1) * 46 + 45
                    local v60 = v57 == 2 and "them" or (v58 == 1 and "you" or "mate")
                    local v61 = v_u_11.face
                    local v62 = v_u_48.face
                    local v63 = 38
                    local v64 = UDim2.new
                    local v65 = 0.5
                    if v57 == 1 then
                        v59 = -v59
                    end
                    local v66 = v61(v62, v63, v60, v64(v65, v59, 0.5, 0), Vector2.new(0.5, 0.5))
                    v66.frame.ZIndex = 2
                    local v67 = Instance.new("UIScale")
                    v67.Parent = v66.frame
                    local v68
                    if v57 == 1 then
                        v68 = v_u_51.mine
                    else
                        v68 = v_u_51.theirs
                    end
                    table.insert(v68, {
                        ["face"] = nil,
                        ["scale"] = nil,
                        ["id"] = nil,
                        ["face"] = v66,
                        ["scale"] = v67
                    })
                end
            end
        end
    end
    local function v_u_83(p70, p71) -- name: fillSeats
        -- upvalues: (copy) v_u_69, (ref) v_u_6, (copy) v_u_51, (copy) v_u_17, (ref) v_u_11, (ref) v_u_8
        if p71 then
            v_u_69(v_u_6.Queue.Team.Per)
            for v72, v73 in v_u_51.mine do
                local v74
                if v72 == 1 then
                    v74 = v_u_17.UserId
                else
                    v74 = nil
                end
                if v73.id == v74 then
                    continue
                end
                v73.id = v74
                if v74 then
                    v73.face.user(v74)
                else
                    v73.face.set(nil)
                end
            end
            for _, v75 in v_u_51.theirs do
                if v75.id == nil then
                    continue
                end
                v75.id = nil
                v75.face.set(nil)
            end
        else
            local v76, v77, v78 = v_u_11.sides()
            v_u_69(v78)
            for _, v79 in {
                { v_u_51.mine, v76 },
                { v_u_51.theirs, v77 }
            } do
                for v80, v81 in v79[1] do
                    local v82 = v79[2][v80]
                    if v81.id == v82 then
                        continue
                    end
                    v81.id = v82
                    v81.face.set(v82)
                    if not (v82 and p70) then
                        continue
                    end
                    v_u_8.pop(v81.scale, 0.6, 1.12, 0.3)
                end
            end
        end
    end
    local v_u_84 = v_u_8.glassButton(v_u_23, 44, 44, UDim2.new(), Vector2.new(0, 0.5), "disc", function()
        -- upvalues: (ref) v_u_10, (ref) v_u_7
        v_u_10.play("tap")
        v_u_7.DuelInput:FireServer("leave", {})
    end)
    v_u_84.hit.Visible = false
    for _, v85 in { 45, -45 } do
        local v86 = v_u_8.box(v_u_84.face, UDim2.fromOffset(20, 4), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5), v_u_16, true)
        v86.Rotation = v85
        v86.ZIndex = 2
    end
    local v_u_87 = ""
    local function v_u_95() -- name: place
        -- upvalues: (ref) v_u_8, (copy) v_u_21, (copy) v_u_22, (ref) v_u_9, (ref) v_u_87, (copy) v_u_30, (copy) v_u_33, (copy) v_u_45, (copy) v_u_48, (copy) v_u_84, (copy) v_u_46, (copy) v_u_47
        local _, _, v88 = v_u_8.topbar(v_u_21, v_u_22())
        local v89 = math.max(v88, 0) + 6 + (v_u_9.myKey and 0 or 58)
        local v90 = v_u_87 == "taway"
        v_u_8.setHome(v_u_30, UDim2.new(0.5, -42, 0, v89))
        local v91 = v_u_8.setHome
        local v92 = v_u_33
        local v93
        if v90 then
            v93 = UDim2.new(0.5, -104, 0, v89)
        else
            v93 = UDim2.new(0.5, 42, 0, v89)
        end
        v91(v92, v93)
        v_u_45.frame.Position = UDim2.new(0.5, 0, 0, v89 + 33)
        local v94 = (v_u_87 == "tsearch" or v_u_87 == "tfound") and true or v_u_87 == "lseek"
        v_u_8.setHome(v_u_48.holder, UDim2.new(0.5, 0, 0, v89))
        v_u_84.hit.Position = UDim2.new(0.5, v_u_48.holder.Size.X.Offset / 2 + 10, 0, v89 + 28)
        v_u_46.frame.Position = UDim2.new(0.5, 0, 0, v89 + (v94 and 88 or 96))
        v_u_47.holder.Position = UDim2.new(0.5, 0, 0, v89 + (v94 and 64 or ((v_u_87 == "away" or v90) and 128 or 76)))
    end
    v_u_21:GetPropertyChangedSignal("AbsoluteSize"):Connect(v_u_95)
    local v_u_96 = 0
    local v_u_97 = nil
    local v_u_98 = v_u_12.volt:ToHex()
    local v_u_99 = ""
    local v_u_100 = ""
    local v_u_101 = 0
    v_u_9.on("leftAgain", function(p102, p103)
        -- upvalues: (ref) v_u_100, (copy) v_u_98, (ref) v_u_101, (ref) v_u_6
        if p103 == "you" and type(p102) == "table" then
            local v104 = p102.name
            v_u_100 = ("%* left again \194\183 <font color=\"#%*\">No rewards</font>"):format((type(v104) ~= "string" or (utf8.len(v104) or 99) > 12) and "They" or v104, v_u_98)
            v_u_101 = os.clock() + v_u_6.Duel.LeftAgainSay
        end
    end)
    v_u_9.on("moveOff", function(p105, p106)
        -- upvalues: (ref) v_u_100, (copy) v_u_98, (ref) v_u_101, (ref) v_u_6
        if p106 == "you" and type(p105) == "table" then
            local v107 = p105.name
            local v108 = (type(v107) ~= "string" or (utf8.len(v107) or 99) > 12) and "They" or v107
            v_u_100 = ("Couldn\'t join %* \194\183 <font color=\"#%*\">Searching again</font>"):format(v108 == "They" and "them" or v108, v_u_98)
            v_u_101 = os.clock() + v_u_6.Queue.MoveOffSay
        end
    end)
    local function v_u_132() -- name: frame
        -- upvalues: (ref) v_u_87, (ref) v_u_9, (copy) v_u_83, (ref) v_u_101, (ref) v_u_99, (copy) v_u_47, (ref) v_u_100, (copy) v_u_98, (copy) v_u_40
        local v109 = workspace:GetServerTimeNow()
        if v_u_87 == "tsearch" or v_u_87 == "lseek" then
            local v110 = v_u_87 == "lseek"
            local v111 = v_u_9.gather
            local v112 = v_u_9.team
            v_u_83(true, v110)
            local v113
            if v110 then
                if v112 then
                    local v114 = v112.since
                    if type(v114) == "number" and v112.since > 0 then
                        v113 = v112.since
                    else
                        v113 = v109
                    end
                else
                    v113 = v109
                end
            elseif v111 then
                v113 = v111.t0
            else
                v113 = v109
            end
            local v115 = v109 - v113
            local v116 = math.max(v115, 0)
            local v117 = math.floor(v116)
            local v118 = "t" .. tostring(v117)
            local v119
            if v_u_101 <= os.clock() then
                v119 = false
            elseif v_u_99 == "say" then
                v119 = true
            else
                v_u_99 = "say"
                v_u_47.text.Text = v_u_100
                v119 = true
            end
            if not v119 and v_u_99 ~= v118 then
                v_u_99 = v118
                v_u_47.text.Text = ("Finding keepers  <font color=\"#%*\">%*:%*</font>"):format(v_u_98, v117 // 60, (string.format("%02d", v117 % 60)))
                return
            end
        elseif v_u_87 == "away" or v_u_87 == "taway" then
            local v120 = string.rep
            local v121 = v109 * 2
            local v122 = v120(".", math.floor(v121) % 4)
            if v_u_99 ~= "j" .. v122 then
                v_u_99 = "j" .. v122
                v_u_47.text.Text = ("Joining their server%*"):format(v122)
                return
            end
        else
            if v_u_87 == "search" then
                local v123 = v109 - v_u_9.practice
                local v124 = math.max(v123, 0)
                local v125
                if v_u_101 <= os.clock() then
                    v125 = false
                elseif v_u_99 == "say" then
                    v125 = true
                else
                    v_u_99 = "say"
                    v_u_47.text.Text = v_u_100
                    v125 = true
                end
                if not v125 then
                    local v126 = math.floor(v124)
                    local v127 = tostring(v126)
                    if v_u_99 ~= v127 then
                        v_u_99 = v127
                        local v128 = ("%*:%*"):format(v126 // 60, (string.format("%02d", v126 % 60)))
                        v_u_47.text.Text = ("Finding a keeper  <font color=\"#%*\">%*</font>"):format(v_u_98, v128)
                    end
                end
                v_u_40.Position = UDim2.fromOffset(0, -(v124 * 7 * 24 % 72))
                return
            end
            if v_u_87 == "coming" then
                local v129 = string.rep
                local v130 = v109 * 2
                local v131 = v129(".", math.floor(v130) % 4)
                if v_u_99 ~= v131 then
                    v_u_99 = v131
                    v_u_47.text.Text = ("On the way%*"):format(v131)
                end
            end
        end
    end
    local function v_u_143(p133) -- name: teleportCard
        -- upvalues: (ref) v_u_13, (ref) v_u_8, (ref) v_u_12, (ref) v_u_3
        local v_u_134 = Instance.new("ScreenGui")
        v_u_134.Name = "CrossTeleport"
        v_u_134.IgnoreGuiInset = true
        v_u_134.ScreenInsets = Enum.ScreenInsets.None
        v_u_134.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        local v135 = Instance.new("Frame")
        v135.Size = UDim2.fromScale(1, 1)
        v135.BackgroundColor3 = v_u_13.ink
        v135.BorderSizePixel = 0
        v135.Parent = v_u_134
        local v136 = Instance.new("ImageLabel")
        v136.BackgroundTransparency = 1
        v136.Size = UDim2.fromScale(1, 1)
        v136.Image = "rbxassetid://131526303808384"
        v136.ScaleType = Enum.ScaleType.Crop
        v136.Parent = v135
        local v137 = Instance.new("Frame")
        v137.Size = UDim2.fromScale(1, 1)
        v137.BackgroundColor3 = v_u_13.ink
        v137.BackgroundTransparency = 0.45
        v137.BorderSizePixel = 0
        v137.Parent = v135
        local v138 = v_u_8.text(v135, "Found!", 60, {
            ["colour"] = v_u_12.volt,
            ["stroke"] = v_u_13.slam.stroke,
            ["strokeColour"] = v_u_13.ink,
            ["shadow"] = v_u_13.slam.drop
        })
        v138.AnchorPoint = Vector2.new(0.5, 0.5)
        v138.Position = UDim2.fromScale(0.5, 0.34)
        v138.Size = UDim2.new(0.9, 0, 0, 64)
        local v139 = v_u_8.glass(v135, 340, 60, UDim2.fromScale(0.5, 0.52), Vector2.new(0.5, 0.5))
        local v140 = v_u_8.text(v139.face, p133, 26, {
            ["font"] = v_u_8.HEAD
        })
        v140.AnchorPoint = Vector2.new(0.5, 0.5)
        v140.Position = UDim2.fromScale(0.5, 0.5)
        v140.Size = UDim2.new(1, -24, 0, 28)
        v140.TextTruncate = Enum.TextTruncate.AtEnd
        local v141 = v_u_8.chip(v135, 32, UDim2.fromScale(0.5, 0.64), Vector2.new(0.5, 0.5), 20, {
            ["font"] = v_u_8.BODY,
            ["colour"] = v_u_13.sub
        }, 14)
        v141.text.Text = "Heading to the match"
        v141.holder.Size = UDim2.fromOffset(250, 32)
        local function v142()
            -- upvalues: (ref) v_u_3, (copy) v_u_134
            v_u_3:SetTeleportGui(v_u_134)
        end
        pcall(v142)
    end
    local function v_u_169(p144) -- name: set
        -- upvalues: (ref) v_u_87, (ref) v_u_3, (ref) v_u_99, (copy) v_u_20, (copy) v_u_84, (ref) v_u_97, (copy) v_u_95, (copy) v_u_30, (copy) v_u_33, (copy) v_u_45, (copy) v_u_48, (copy) v_u_32, (copy) v_u_17, (ref) v_u_9, (copy) v_u_39, (copy) v_u_35, (copy) v_u_36, (ref) v_u_12, (copy) v_u_37, (ref) v_u_8, (copy) v_u_34, (copy) v_u_38, (ref) v_u_16, (ref) v_u_10, (copy) v_u_47, (copy) v_u_46, (copy) v_u_143, (ref) v_u_2, (copy) v_u_132, (copy) v_u_51, (copy) v_u_83, (ref) v_u_13, (copy) v_u_50, (copy) v_u_49, (ref) v_u_1
        if p144 == v_u_87 then
            return
        else
            if v_u_87 == "away" or v_u_87 == "taway" then
                local function v145()
                    -- upvalues: (ref) v_u_3
                    v_u_3:SetTeleportGui(nil)
                end
                pcall(v145)
            end
            v_u_87 = p144
            v_u_99 = ""
            v_u_20.Enabled = p144 ~= ""
            v_u_84.hit.Visible = p144 == "lseek"
            if v_u_97 then
                v_u_97:Disconnect()
                v_u_97 = nil
            end
            if p144 == "" then
                return
            else
                v_u_95()
                local v146 = (p144 == "tsearch" or p144 == "tfound") and true or p144 == "lseek"
                local v147 = v_u_30
                local v148 = not v146
                if v148 then
                    v148 = p144 ~= "taway"
                end
                v147.Visible = v148
                v_u_33.Visible = not v146
                local v149 = v_u_45.frame
                local v150 = not v146
                if v150 then
                    v150 = p144 ~= "taway"
                end
                v149.Visible = v150
                v_u_48.holder.Visible = v146
                local v151 = v_u_32
                local v152 = v_u_17
                if v152 then
                    v152 = v152:GetAttribute("Trophies")
                end
                if type(v152) ~= "number" then
                    v152 = nil
                end
                v151.Text = tostring(v152 or 0)
                if p144 == "coming" or (p144 == "away" or p144 == "taway") then
                    local v153
                    if p144 == "taway" then
                        v153 = v_u_9.team
                    else
                        v153 = v_u_9.cross
                    end
                    local v154 = v153 or {}
                    local v155 = v154.name
                    local v156 = type(v155) ~= "string" and "?" or v154.name
                    if p144 == "taway" then
                        v_u_39.Visible = false
                        v_u_35.Text = v156
                        v_u_36.Text = ""
                        v_u_36.TextColor3 = v_u_12.cup
                        v_u_37.Visible = false
                        v_u_8.rimColour(v_u_34, v_u_12.volt, 0)
                        v_u_8.pop(v_u_38, 0.6, 1.1, 0.3)
                        v_u_36.Text = "2v2"
                        v_u_36.TextColor3 = v_u_16
                    else
                        local v157 = v154.trophies
                        local v158
                        if type(v157) == "number" then
                            v158 = v154.trophies
                        else
                            v158 = nil
                        end
                        v_u_39.Visible = false
                        v_u_35.Text = v156
                        v_u_36.Text = not v158 and "" or tostring(v158)
                        v_u_36.TextColor3 = v_u_12.cup
                        v_u_37.Visible = v158 ~= nil
                        v_u_8.rimColour(v_u_34, v_u_12.volt, 0)
                        v_u_8.pop(v_u_38, 0.6, 1.1, 0.3)
                    end
                    v_u_10.play("found")
                    v_u_47.holder.Visible = true
                    v_u_46.frame.Visible = p144 ~= "coming"
                    if p144 ~= "coming" then
                        v_u_46.play()
                        local v159 = v_u_143
                        local v160
                        if p144 == "taway" then
                            v160 = ("%*\'s match"):format(v156)
                        else
                            v160 = ("You  vs  %*"):format(v156)
                        end
                        v159(v160)
                    end
                    v_u_97 = v_u_2.RenderStepped:Connect(v_u_132)
                    v_u_132()
                    return
                elseif p144 == "tsearch" or p144 == "lseek" then
                    for _, v161 in { v_u_51.mine, v_u_51.theirs } do
                        for _, v162 in v161 do
                            v162.id = -1
                        end
                    end
                    v_u_83(false, p144 == "lseek")
                    v_u_95()
                    v_u_8.rimColour(v_u_48.face, v_u_16, v_u_13.rimClear)
                    v_u_47.holder.Visible = true
                    v_u_46.frame.Visible = false
                    v_u_8.dropIn(v_u_48.holder)
                    v_u_50.play(0.1)
                    v_u_97 = v_u_2.RenderStepped:Connect(v_u_132)
                    v_u_132()
                    return
                elseif p144 == "tfound" then
                    v_u_83(true)
                    v_u_8.settle(v_u_48.holder)
                    v_u_8.rimColour(v_u_48.face, v_u_12.volt, 0)
                    v_u_8.pop(v_u_49, 0.6, 1.06, 0.3)
                    v_u_47.holder.Visible = false
                    v_u_46.frame.Visible = true
                    v_u_46.play()
                    v_u_10.play("found")
                    return
                elseif p144 == "search" then
                    v_u_39.Visible = true
                    v_u_35.Text = ""
                    v_u_36.Text = ""
                    v_u_37.Visible = false
                    v_u_8.rimColour(v_u_34, v_u_16, v_u_13.rimClear)
                    v_u_47.holder.Visible = true
                    v_u_46.frame.Visible = false
                    v_u_8.dropIn(v_u_30)
                    v_u_8.dropIn(v_u_33, 0.08)
                    v_u_45.play(0.12)
                    v_u_97 = v_u_2.RenderStepped:Connect(v_u_132)
                    v_u_132()
                else
                    local v163 = v_u_9.keepers[v_u_9.opponent()]
                    local v164
                    if v163 then
                        v164 = v_u_1:GetPlayerByUserId(v163.userId or 0)
                    else
                        v164 = v163
                    end
                    local v165
                    if v163 then
                        local v166 = v163.guise
                        if type(v166) == "table" then
                            v165 = v163.guise
                        else
                            v165 = nil
                        end
                    else
                        v165 = nil
                    end
                    if v165 then
                        local v167 = v165.trophies
                        v164 = type(v167) ~= "number" and 0 or v165.trophies
                    else
                        if v164 then
                            v164 = v164:GetAttribute("Trophies")
                        end
                        if type(v164) ~= "number" then
                            v164 = nil
                        end
                    end
                    local v168 = not v163 and "?" or string.gsub(v163.name or "?", "^BOT ", "Bot ")
                    v_u_39.Visible = false
                    v_u_35.Text = v168
                    v_u_36.Text = not v164 and "" or tostring(v164)
                    v_u_36.TextColor3 = v_u_12.cup
                    v_u_37.Visible = v164 ~= nil
                    v_u_8.rimColour(v_u_34, v_u_12.volt, 0)
                    v_u_8.pop(v_u_38, 0.6, 1.1, 0.3)
                    v_u_47.holder.Visible = false
                    v_u_46.frame.Visible = true
                    v_u_46.play()
                    v_u_10.play("found")
                end
            end
        end
    end
    v_u_2.Heartbeat:Connect(function()
        -- upvalues: (ref) v_u_11, (ref) v_u_9, (ref) v_u_14, (ref) v_u_96, (ref) v_u_87, (copy) v_u_169
        local v170 = ""
        local v171 = v_u_11.team()
        local v172 = v_u_9.team
        local v173
        if type(v172) == "table" then
            v173 = v172.state == "trip"
        else
            v173 = false
        end
        local v174
        if v173 then
            local v175 = v172.name
            if type(v175) == "string" then
                v170 = "taway"
                v_u_169(v170)
            else
                if v_u_9.myKey or (type(v172) ~= "table" or v172.state ~= "seek" and not v173) then
                    if v_u_9.myKey and (v171 and (v_u_9.gather and v_u_9.phase == "waiting")) then
                        v170 = "tsearch"
                    elseif v_u_9.myKey and (v_u_9.practice ~= 0 and v_u_9.phase == "play") then
                        v174 = v_u_9.cross
                        v170 = type(v174) == "table" and (v174.role == "guest" and "away" or "coming") or "search"
                    elseif v_u_9.myKey and (v_u_9.foundAt ~= 0 and (v_u_9.phase == "intro" and workspace:GetServerTimeNow() < v_u_9.foundAt + v_u_14.FoundLead)) then
                        v170 = v171 and "tfound" or "found"
                        if v_u_96 ~= v_u_9.foundAt and v_u_87 == v170 then
                            v_u_87 = ""
                        end
                        v_u_96 = v_u_9.foundAt
                    end
                else
                    v170 = "lseek"
                end
                v_u_169(v170)
            end
        else
            if v_u_9.myKey or (type(v172) ~= "table" or v172.state ~= "seek" and not v173) then
                if v_u_9.myKey and (v171 and (v_u_9.gather and v_u_9.phase == "waiting")) then
                    v170 = "tsearch"
                elseif v_u_9.myKey and (v_u_9.practice ~= 0 and v_u_9.phase == "play") then
                    v174 = v_u_9.cross
                    v170 = type(v174) == "table" and (v174.role == "guest" and "away" or "coming") or "search"
                elseif v_u_9.myKey and (v_u_9.foundAt ~= 0 and (v_u_9.phase == "intro" and workspace:GetServerTimeNow() < v_u_9.foundAt + v_u_14.FoundLead)) then
                    v170 = v171 and "tfound" or "found"
                    if v_u_96 ~= v_u_9.foundAt and v_u_87 == v170 then
                        v_u_87 = ""
                    end
                    v_u_96 = v_u_9.foundAt
                end
            else
                v170 = "lseek"
            end
            v_u_169(v170)
            return
        end
    end)
end
return v15
