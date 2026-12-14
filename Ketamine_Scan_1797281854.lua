local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("TweenService")
local v4 = v_u_2:WaitForChild("Shared")
local v_u_5 = require(v4.Config)
local v_u_6 = require(v4.Arena)
local v_u_7 = require(script.Parent.State)
local v_u_8 = require(script.Parent.View)
local v_u_9 = require(script.Parent.Sfx)
local v_u_10 = require(script.Parent.RealFx)
local v_u_11 = v_u_5.GoalKnock
local v_u_12 = v_u_11.Boom
local function v_u_23(p13, p14) -- name: boomAt
    -- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_12
    local v15 = v_u_5.Arena
    local v16 = v15.GoalHeight / 2
    local v17
    if p14 then
        local v18, v19 = v_u_6.toLocal(p13, p14)
        local v20 = -(p13.goalHalfWidth - 1)
        local v21 = p13.goalHalfWidth - 1
        v17 = math.clamp(v18, v20, v21)
        local v22 = v15.GoalHeight - 1
        v16 = math.clamp(v19, 1, v22)
    else
        v17 = 0
    end
    return v_u_6.toWorld(p13, v17, v16, v_u_12.Front)
end
local v_u_24 = nil
local function v_u_28() -- name: getBurst
    -- upvalues: (ref) v_u_24, (copy) v_u_2
    if v_u_24 then
        return v_u_24
    end
    local v25 = v_u_2:FindFirstChild("Assets")
    if v25 then
        v25 = v25:FindFirstChild("GoalBurst")
    end
    if not v25 then
        return nil
    end
    local v26 = v25:Clone()
    v26.Name = "GoalKnockBurst"
    for _, v27 in v26:GetDescendants() do
        if not v27:IsA("ParticleEmitter") then
            continue
        end
        v27.Enabled = false
    end
    v26.Parent = workspace
    v_u_24 = v26
    return v26
end
local v_u_29 = {
    ["Fireball"] = {
        ["texture"] = "rbxasset://textures/particles/explosion01_core_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 4,
        ["light"] = 1,
        ["alpha"] = nil,
        ["heat"] = true,
        ["spin"] = 90,
        ["size"] = { 5, 13 },
        ["life"] = { 0.35, 0.55 },
        ["speed"] = { 3, 9 },
        ["alpha"] = { 0, 1 }
    },
    ["Fire"] = {
        ["texture"] = "rbxasset://textures/particles/fire_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 6,
        ["light"] = 0.8,
        ["alpha"] = nil,
        ["heat"] = true,
        ["spin"] = 120,
        ["size"] = { 3, 8 },
        ["life"] = { 0.4, 0.7 },
        ["speed"] = { 18, 34 },
        ["alpha"] = { 0, 1 }
    },
    ["Smoke"] = {
        ["texture"] = "rbxasset://textures/particles/explosion01_smoke_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 3,
        ["light"] = 0,
        ["alpha"] = nil,
        ["colour"] = nil,
        ["spin"] = 40,
        ["size"] = { 5, 13 },
        ["life"] = { 0.8, 1.3 },
        ["speed"] = { 6, 14 },
        ["alpha"] = { 0.25, 1 },
        ["colour"] = Color3.fromRGB(60, 56, 62)
    },
    ["Shock"] = {
        ["texture"] = "rbxasset://textures/particles/explosion01_shockwave_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 0,
        ["light"] = 1,
        ["alpha"] = nil,
        ["colour"] = nil,
        ["flat"] = true,
        ["size"] = { 3, 26 },
        ["life"] = { 0.3, 0.3 },
        ["speed"] = { 0, 0 },
        ["alpha"] = { 0, 1 },
        ["colour"] = Color3.new(1, 1, 1)
    },
    ["Sparks"] = {
        ["texture"] = "rbxasset://textures/particles/fire_sparks_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 2,
        ["light"] = 1,
        ["alpha"] = nil,
        ["heat"] = true,
        ["size"] = { 1.2, 0.3 },
        ["life"] = { 0.4, 0.8 },
        ["speed"] = { 30, 55 },
        ["alpha"] = { 0, 1 }
    }
}
local v_u_30 = nil
local v_u_31 = {}
local function v_u_36() -- name: fxHolder
    -- upvalues: (ref) v_u_30, (copy) v_u_29, (copy) v_u_31
    if v_u_30 then
        return v_u_30
    end
    local v32 = Instance.new("Part")
    v32.Name = "GoalKnockFx"
    v32.Size = Vector3.new(1, 1, 1)
    v32.Transparency = 1
    v32.Anchored = true
    v32.CanCollide = false
    v32.CanQuery = false
    v32.CanTouch = false
    v32.CastShadow = false
    for v33, v34 in v_u_29 do
        local v35 = Instance.new("ParticleEmitter")
        v35.Name = v33
        v35.Enabled = false
        v35.Texture = v34.texture
        v35.Size = NumberSequence.new(v34.size[1], v34.size[2])
        v35.Lifetime = NumberRange.new(v34.life[1], v34.life[2])
        v35.Speed = NumberRange.new(v34.speed[1], v34.speed[2])
        v35.Drag = v34.drag
        v35.LightEmission = v34.light
        v35.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v34.alpha[1]), NumberSequenceKeypoint.new(0.6, v34.alpha[1] + (v34.alpha[2] - v34.alpha[1]) * 0.4), NumberSequenceKeypoint.new(1, v34.alpha[2]) })
        v35.SpreadAngle = Vector2.new(180, 180)
        v35.Rotation = NumberRange.new(0, 360)
        v35.RotSpeed = NumberRange.new(-(v34.spin or 0), v34.spin or 0)
        v35.Color = ColorSequence.new(v34.colour or Color3.new(1, 1, 1))
        if v34.flat then
            v35.Orientation = Enum.ParticleOrientation.FacingCamera
            v35.Rotation = NumberRange.new(0, 0)
        end
        v35.Parent = v32
        v_u_31[v33] = v35
    end
    v32.Parent = workspace
    v_u_30 = v32
    return v32
end
local function v_u_40(p37) -- name: ember
    local v38 = p37:Lerp(Color3.new(1, 0.95, 0.8), 0.45)
    local v39 = p37:Lerp(Color3.new(0.12, 0.04, 0.02), 0.75)
    return ColorSequence.new({ ColorSequenceKeypoint.new(0, v38), ColorSequenceKeypoint.new(0.5, p37), ColorSequenceKeypoint.new(1, v39) })
end
local function v_u_50(p41, p42, p43) -- name: fireBoom
    -- upvalues: (copy) v_u_36, (copy) v_u_31, (copy) v_u_29, (copy) v_u_40, (copy) v_u_12, (copy) v_u_28
    v_u_36().CFrame = CFrame.new(p41)
    for v44, v45 in v_u_31 do
        if v_u_29[v44].heat then
            v45.Color = v_u_40(p43)
        end
        local v46 = v_u_12.FireCount[v44]
        if not v46 or v46 <= 0 then
            continue
        end
        v45:Emit(v46)
    end
    local v47 = v_u_28()
    if v47 and v47.PrimaryPart then
        v47:PivotTo(CFrame.fromMatrix(p41, -p42.look, Vector3.new(0, 1, 0)))
        for _, v48 in v47:GetDescendants() do
            local v49 = v48:IsA("ParticleEmitter")
            if v49 then
                v49 = v_u_12.FireCount[v48.Name]
            end
            if not v49 then
                continue
            end
            if v48:GetAttribute("Heat") == true then
                v48.Color = ColorSequence.new(p43)
            end
            v48:Emit(v49)
        end
    end
end
local v_u_51 = nil
local function v_u_55() -- name: screenFlash
    -- upvalues: (copy) v_u_12, (ref) v_u_51, (copy) v_u_1, (copy) v_u_3
    if v_u_12.Flash > 0 then
        if not v_u_51 then
            local v52 = Instance.new("ScreenGui")
            v52.Name = "GoalKnockFlash"
            v52.IgnoreGuiInset = true
            v52.ResetOnSpawn = false
            v52.DisplayOrder = 40
            local v53 = Instance.new("Frame")
            v53.Name = "White"
            v53.Size = UDim2.fromScale(1, 1)
            v53.BackgroundColor3 = Color3.new(1, 1, 1)
            v53.BackgroundTransparency = 1
            v53.BorderSizePixel = 0
            v53.Parent = v52
            v52.Parent = v_u_1.LocalPlayer:WaitForChild("PlayerGui")
            v_u_51 = v52
        end
        local v54 = v_u_51:FindFirstChild("White")
        v54.BackgroundTransparency = 1 - v_u_12.Flash
        v_u_3:Create(v54, TweenInfo.new(v_u_12.FlashTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ["BackgroundTransparency"] = 1
        }):Play()
    end
end
local function v_u_68(p56, p57) -- name: trail
    -- upvalues: (copy) v_u_12
    if v_u_12.Trail <= 0 then
        return
    else
        local v_u_58 = p56:FindFirstChild("UpperTorso") or (p56:FindFirstChild("Torso") or p56:FindFirstChild("HumanoidRootPart"))
        if v_u_58 then
            local function v67(p59, p60, p61) -- name: ribbon
                -- upvalues: (copy) v_u_58, (ref) v_u_12
                local v62 = Instance.new("Attachment")
                local v63 = p59 / 2
                v62.Position = Vector3.new(0, v63, 0)
                v62.Parent = v_u_58
                local v64 = Instance.new("Attachment")
                local v65 = -p59 / 2
                v64.Position = Vector3.new(0, v65, 0)
                v64.Parent = v_u_58
                local v66 = Instance.new("Trail")
                v66.Attachment0 = v62
                v66.Attachment1 = v64
                v66.Lifetime = v_u_12.Trail
                v66.Color = ColorSequence.new(p60)
                v66.Transparency = NumberSequence.new(p61, 1)
                v66.LightEmission = 1
                v66.FaceCamera = true
                v66.WidthScale = NumberSequence.new(1, 0.2)
                v66.Parent = v_u_58
            end
            v67(v_u_12.TrailWidth, p57, 0.1)
            v67(v_u_12.TrailWidth / 3, Color3.new(1, 1, 1), 0)
        end
    end
end
local v_u_69 = {}
local v_u_70 = {}
local function v_u_74(p71, p72) -- name: hide
    -- upvalues: (copy) v_u_8
    if p71.userId == nil then
        v_u_8.blown[p71.id] = true
    else
        for _, v73 in p72:GetDescendants() do
            if not (v73:IsA("BasePart") or v73:IsA("Decal")) then
                continue
            end
            if p71.saved[v73] == nil then
                p71.saved[v73] = v73.LocalTransparencyModifier
            end
            v73.LocalTransparencyModifier = 1
        end
    end
end
local function v_u_86(p_u_75) -- name: ragdollOf
    -- upvalues: (copy) v_u_11
    local v76 = p_u_75.Archivable
    p_u_75.Archivable = true
    local v77, v78 = pcall(function()
        -- upvalues: (copy) p_u_75
        return p_u_75:Clone()
    end)
    p_u_75.Archivable = v76
    if not (v77 and v78) then
        return nil
    end
    v78.Name = "GoalKnock"
    for _, v79 in v78:GetDescendants() do
        if v79:IsA("BaseScript") or (v79:IsA("ModuleScript") or (v79:IsA("ForceField") or (v79:IsA("BillboardGui") or (v79:IsA("Sound") or v79:IsA("Animator"))))) then
            v79:Destroy()
        else
            if not v79:IsA("BasePart") then
                continue
            end
            v79.Anchored = false
            v79.CanCollide = false
            v79.CanQuery = false
            v79.CanTouch = false
            v79.LocalTransparencyModifier = 0
        end
    end
    for _, v80 in v78:GetDescendants() do
        if v80:IsA("Motor6D") and (v80.Name ~= "Root" and (v80.Part0 and v80.Part1)) then
            local v81 = Instance.new("Attachment")
            v81.Name = "KnockA"
            v81.CFrame = v80.C0
            v81.Parent = v80.Part0
            local v82 = Instance.new("Attachment")
            v82.Name = "KnockB"
            v82.CFrame = v80.C1
            v82.Parent = v80.Part1
            local v83 = Instance.new("BallSocketConstraint")
            v83.Attachment0 = v81
            v83.Attachment1 = v82
            v83.LimitsEnabled = true
            v83.UpperAngle = v_u_11.Limp
            v83.TwistLimitsEnabled = true
            v83.TwistLowerAngle = -v_u_11.Limp / 2
            v83.TwistUpperAngle = v_u_11.Limp / 2
            v83.Parent = v80.Part1
            v80:Destroy()
        else
            if not (v80:IsA("AnimationConstraint") and (v80.Attachment0 and v80.Attachment1)) then
                continue
            end
            local v84 = Instance.new("BallSocketConstraint")
            v84.Attachment0 = v80.Attachment0
            v84.Attachment1 = v80.Attachment1
            v84.LimitsEnabled = true
            v84.UpperAngle = v_u_11.Limp
            v84.Parent = v80.Parent
            v80.Enabled = false
        end
    end
    local v_u_85 = v78:FindFirstChildOfClass("Humanoid")
    if v_u_85 then
        v_u_85.RequiresNeck = false
        v_u_85.BreakJointsOnDeath = false
        v_u_85.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        v_u_85.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        pcall(function()
            -- upvalues: (copy) v_u_85
            v_u_85.EvaluateStateMachine = false
        end)
        v_u_85.PlatformStand = true
    end
    return v78
end
local function v_u_102(p87, p88, p89, p90, p91) -- name: launch
    -- upvalues: (copy) v_u_6, (copy) v_u_11
    local v92 = p87:FindFirstChild("HumanoidRootPart")
    local v93
    if v92 then
        v93 = v92.Position
    else
        v93 = p87:GetPivot().Position
    end
    if not p90 then
        local v94 = v_u_6.toLocal(p88, v93) - v_u_6.toLocal(p88, p89)
        if math.abs(v94) > 1 then
            p90 = math.sign(v94)
        else
            p90 = math.random() < 0.5 and -1 or 1
        end
    end
    local v95 = p88.look * v_u_11.Out + Vector3.new(0, 1, 0) * (v_u_11.Up * (p91 or 1)) + p88.right * (p90 * v_u_11.Side)
    local v96 = (p88.right * -1 + p88.look * p90 * 0.6).Unit * v_u_11.Spin
    local v97 = workspace.Gravity * (1 - v_u_11.Gravity)
    for _, v98 in p87:GetDescendants() do
        if not v98:IsA("BasePart") then
            continue
        end
        v98.AssemblyLinearVelocity = v95 + v96:Cross(v98.Position - v93)
        v98.AssemblyAngularVelocity = v96
    end
    if v97 > 0 then
        for _, v99 in p87:GetDescendants() do
            if not v99:IsA("BasePart") or v99.AssemblyRootPart ~= v99 then
                continue
            end
            local v100 = Instance.new("Attachment")
            v100.Name = "KnockLift"
            v100.Parent = v99
            local v101 = Instance.new("VectorForce")
            v101.Attachment0 = v100
            v101.RelativeTo = Enum.ActuatorRelativeTo.World
            v101.ApplyAtCenterOfMass = true
            v101.Force = Vector3.new(0, 1, 0) * (v99.AssemblyMass * v97)
            v101.Parent = v99
        end
    end
end
function v_u_69.stop() -- name: stop
    -- upvalues: (ref) v_u_70, (copy) v_u_8
    local v103 = v_u_70
    if #v103 ~= 0 then
        v_u_70 = {}
        for _, v104 in v103 do
            v104.gone = true
            if v104.model then
                v104.model:Destroy()
            end
            for v105, v106 in v104.saved do
                v105.LocalTransparencyModifier = v106
            end
            local v107 = v104.saved
            table.clear(v107)
            v_u_8.blown[v104.id] = nil
        end
    end
end
local function v_u_113(p108) -- name: sideOf
    -- upvalues: (copy) v_u_7
    local v109 = { p108 }
    local v110 = v_u_7.keepers[p108]
    if not v110 or (not v110.match or (not v110.seat or v110.seat < 1)) then
        return v109
    end
    for v111, v112 in v_u_7.keepers do
        if v111 == p108 or (v112.match ~= v110.match or v112.seat ~= v110.seat) then
            continue
        end
        table.insert(v109, v111)
    end
    return v109
end
function v_u_69.blow(p114, p_u_115, p116, p_u_117) -- name: blow
    -- upvalues: (copy) v_u_69, (copy) v_u_11, (copy) v_u_5, (copy) v_u_113, (ref) v_u_70, (copy) v_u_23, (copy) v_u_6, (copy) v_u_7, (copy) v_u_1, (copy) v_u_8, (copy) v_u_9, (copy) v_u_55, (copy) v_u_50, (copy) v_u_10, (copy) v_u_86, (copy) v_u_74, (copy) v_u_68, (copy) v_u_102
    v_u_69.stop()
    if v_u_11.On and (p114 and p114 ~= 0) then
        local v_u_118 = p116 or v_u_5.Heat.Colours[2]
        local v_u_119 = {}
        for _, v120 in v_u_113(p114) do
            table.insert(v_u_119, {
                ["id"] = nil,
                ["model"] = nil,
                ["userId"] = nil,
                ["saved"] = nil,
                ["gone"] = false,
                ["id"] = v120,
                ["saved"] = {}
            })
        end
        v_u_70 = v_u_119
        task.delay(v_u_11.At, function()
            -- upvalues: (ref) v_u_70, (copy) v_u_119, (ref) v_u_23, (copy) p_u_115, (copy) p_u_117, (ref) v_u_6, (ref) v_u_7, (ref) v_u_1, (ref) v_u_8, (copy) v_u_118, (ref) v_u_9, (ref) v_u_55, (ref) v_u_50, (ref) v_u_10, (ref) v_u_86, (ref) v_u_74, (ref) v_u_68, (ref) v_u_102, (ref) v_u_11, (ref) v_u_69
            if v_u_70 == v_u_119 then
                local v121 = v_u_23(p_u_115, p_u_117)
                local v_u_122 = v_u_6.toLocal(p_u_115, v121)
                local v123 = {}
                for _, v124 in v_u_119 do
                    local v125 = v124.id
                    local v126 = v_u_7.keepers[v125]
                    local v127, v128
                    if v126 then
                        if v126.kind == "bot" or not v126.userId then
                            v127 = v_u_8.rigOf(v125)
                            v128 = nil
                        else
                            v127 = v_u_1:GetPlayerByUserId(v126.userId)
                            if v127 then
                                v127 = v127.Character
                            end
                            v128 = v126.userId
                        end
                    else
                        v127 = nil
                        v128 = nil
                    end
                    local v129
                    if v127 then
                        v129 = v127:FindFirstChild("HumanoidRootPart")
                    else
                        v129 = v127
                    end
                    if not (v127 and v127.Parent) then
                        continue
                    end
                    local v130
                    if v129 then
                        v130 = v129.Position
                    else
                        v130 = v127:GetPivot().Position
                    end
                    local v131 = {
                        ["f"] = v124,
                        ["body"] = v127,
                        ["userId"] = v128,
                        ["x"] = v_u_6.toLocal(p_u_115, v130),
                        ["root"] = v129
                    }
                    table.insert(v123, v131)
                end
                table.sort(v123, function(p132, p133)
                    -- upvalues: (copy) v_u_122
                    local v134 = p132.x - v_u_122
                    local v135 = math.abs(v134)
                    local v136 = p133.x - v_u_122
                    return v135 < math.abs(v136)
                end)
                local v137 = v123[1]
                if v137 then
                    v137 = v123[1].root
                end
                local v138
                if v137 then
                    v138 = v137.Position
                else
                    v138 = v_u_6.homePosition(p_u_115, 3)
                end
                local v139 = p_u_115
                local v140 = v_u_118
                v_u_9.play("knockout")
                v_u_55()
                v_u_50(v138, v139, v140)
                v_u_10.play("goal", v121, v139.look, v_u_10.heatOf(v140))
                local v141 = #v_u_119 > 1
                local v142 = 0
                for _, v143 in v123 do
                    v142 = v142 + v143.x / #v123
                end
                for v144, v145 in v123 do
                    local v146 = v_u_86(v145.body)
                    if not v146 then
                        continue
                    end
                    local v147 = v145.f
                    v147.userId = v145.userId
                    v147.model = v146
                    v_u_74(v147, v145.body)
                    v_u_68(v146, v_u_118)
                    v146.Parent = workspace
                    if v141 then
                        local v148 = v145.x - v_u_122
                        local v149
                        if math.abs(v148) > 1 then
                            local v150 = v145.x - v_u_122
                            v149 = math.sign(v150)
                        else
                            local v151 = v145.x - v142
                            if math.abs(v151) > 1 then
                                local v152 = v145.x - v142
                                v149 = math.sign(v152)
                            else
                                v149 = nil
                            end
                        end
                        v_u_102(v146, p_u_115, v121, v149, 1 - v_u_11.TeamUpStep * (v144 - 1))
                    else
                        v_u_102(v146, p_u_115, v121)
                    end
                end
                task.delay(v_u_11.Life, function()
                    -- upvalues: (ref) v_u_70, (ref) v_u_119, (ref) v_u_69
                    if v_u_70 == v_u_119 then
                        v_u_69.stop()
                    end
                end)
            end
        end)
    end
end
function v_u_69.preload() -- name: preload
    -- upvalues: (copy) v_u_36, (copy) v_u_2, (copy) v_u_28
    local v_u_153 = v_u_36()
    task.spawn(function()
        -- upvalues: (copy) v_u_153, (ref) v_u_2, (ref) v_u_28
        local v_u_154 = v_u_153:GetDescendants()
        local v155 = v_u_2:WaitForChild("Assets", 30)
        if v155 then
            v155 = v155:WaitForChild("GoalBurst", 30)
        end
        if v155 then
            v155 = v_u_28()
        end
        if v155 then
            for _, v156 in v155:GetDescendants() do
                table.insert(v_u_154, v156)
            end
        end
        pcall(function()
            -- upvalues: (copy) v_u_154
            game:GetService("ContentProvider"):PreloadAsync(v_u_154)
        end)
    end)
end
return v_u_69
