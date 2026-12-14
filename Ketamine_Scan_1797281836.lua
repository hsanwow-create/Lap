local v_u_1 = game:GetService("ContentProvider")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_3 = require(v2.Config)
local v_u_4 = require(v2.KeeperAnims)
local v_u_5 = require(v2.BallPath)
local v_u_6 = require(v2.Reach)
require(v2.Shot)
local v_u_7 = require(script.Parent.State)
local v_u_8 = v_u_3.Keeper
local v_u_9 = {
    "Ready",
    "ShuffleLeft",
    "ShuffleRight",
    "DiveLeft",
    "DiveRight",
    "DiveHighLeft",
    "DiveHighRight",
    "DiveLowLeft",
    "DiveLowRight",
    "GetUpLeft",
    "GetUpRight",
    "JumpSave",
    "Catch",
    "CatchHangLeft",
    "CatchHangRight",
    "CatchLowLeft",
    "CatchLowRight",
    "Hold",
    "WindUp",
    "Strike",
    "VolleyScissor",
    "VolleyWaist",
    "VolleyKnee",
    "PowerShot"
}
local v_u_10 = {}
for _, v11 in v_u_9 do
    local v12 = v_u_4[v11]
    local v13 = Instance.new("Animation")
    v13.Name = v12.name
    v13.AnimationId = v12.assetId
    v_u_10[v11] = v13
end
task.spawn(function()
    -- upvalues: (copy) v_u_10, (copy) v_u_1
    local v_u_14 = {}
    for _, v15 in v_u_10 do
        table.insert(v_u_14, v15)
    end
    local function v16()
        -- upvalues: (ref) v_u_1, (copy) v_u_14
        v_u_1:PreloadAsync(v_u_14)
    end
    pcall(v16)
end)
local v_u_17 = {}
v_u_17.__index = v_u_17
v_u_17.FakeFade = 0.2
local v_u_18 = false
local v_u_19 = { 5, 15, 35 }
local v_u_20 = false
local v_u_21 = nil
local v_u_22 = (-1 / 0)
local function v_u_30() -- name: refetch
    -- upvalues: (ref) v_u_21, (ref) v_u_22, (copy) v_u_10, (copy) v_u_1
    if v_u_21 and os.clock() - v_u_22 < 4 then
        return v_u_21
    end
    local v23 = {}
    local v_u_24 = {}
    for v25, v26 in v_u_10 do
        local v27 = Instance.new("Animation")
        v27.Name = v26.Name
        v27.AnimationId = v26.AnimationId
        v23[v25] = v27
        table.insert(v_u_24, v27)
    end
    local v28 = os.clock()
    v_u_21 = v23
    v_u_22 = v28
    local function v29()
        -- upvalues: (ref) v_u_1, (copy) v_u_24
        v_u_1:PreloadAsync(v_u_24)
    end
    pcall(v29)
    return v23
end
function v_u_17.new(p_u_31) -- name: new
    -- upvalues: (copy) v_u_9, (copy) v_u_4, (copy) v_u_10, (copy) v_u_19, (copy) v_u_30, (ref) v_u_18, (ref) v_u_20, (copy) v_u_17
    local v32 = p_u_31:FindFirstChildOfClass("Humanoid")
    local v33 = p_u_31:WaitForChild("HumanoidRootPart", 10)
    if not v32 then
        return nil, "no Humanoid"
    end
    if not (v33 and v33:IsA("BasePart")) then
        return nil, "no HumanoidRootPart"
    end
    if v32.RigType ~= Enum.HumanoidRigType.R15 then
        return nil, "the rig is not R15"
    end
    local v_u_34 = v32:WaitForChild("Animator", 5)
    if not (v_u_34 and v_u_34:IsA("Animator")) then
        return nil, "no Animator"
    end
    local v_u_35 = {}
    for _, v36 in v_u_9 do
        local v37 = v_u_4[v36]
        local v38 = v_u_34:LoadAnimation(v_u_10[v36])
        v38.Priority = Enum.AnimationPriority[v37.priority]
        v38.Looped = v37.loops
        v_u_35[v36] = v38
    end
    local v_u_39 = nil
    task.spawn(function()
        -- upvalues: (ref) v_u_19, (copy) v_u_35, (copy) p_u_31, (copy) v_u_34, (ref) v_u_30, (ref) v_u_9, (ref) v_u_4, (ref) v_u_39, (ref) v_u_18, (ref) v_u_20
        local v40 = os.clock()
        local v41 = 0
        for _, v42 in v_u_19 do
            local v43 = task.wait
            local v44 = v42 - (os.clock() - v40)
            v43((math.max(0, v44)))
            if v_u_35.Ready.Length > 0 or not (p_u_31:IsDescendantOf(workspace) and v_u_34.Parent) then
                break
            end
            v41 = v41 + 1
            local v_u_45 = v_u_30()
            if not (p_u_31:IsDescendantOf(workspace) and v_u_34.Parent) then
                return
            end
            for _, v_u_46 in v_u_9 do
                local v47 = v_u_35[v_u_46]
                if not v47 or v47.Length ~= 0 then
                    continue
                end
                local v48 = v_u_4[v_u_46]
                local function v49()
                    -- upvalues: (ref) v_u_34, (copy) v_u_45, (copy) v_u_46
                    return v_u_34:LoadAnimation(v_u_45[v_u_46])
                end
                local v50, v51 = pcall(v49)
                if not (v50 and v51) then
                    continue
                end
                v51.Priority = Enum.AnimationPriority[v48.priority]
                v51.Looped = v48.loops
                v_u_35[v_u_46] = v51
                local v52 = v47.IsPlaying
                if not v52 then
                    if v_u_46 == "Ready" and v_u_39 ~= nil then
                        v52 = v_u_39.active
                    else
                        v52 = false
                    end
                end
                v47:Stop(0)
                v47:Destroy()
                if not v52 then
                    continue
                end
                v51:Play(0.1)
            end
            task.wait(2)
        end
        if v41 ~= 0 and p_u_31:IsDescendantOf(workspace) then
            if v_u_35.Ready.Length == 0 then
                if not v_u_18 then
                    v_u_18 = true
                    warn((("[Anim] keeper clips didn\'t load (KeeperReady has no length), not after %* retries either: the clips failed to download on this device"):format(v41)))
                    return
                end
            elseif not v_u_20 then
                v_u_20 = true
                warn((("[Anim] keeper clips loaded on retry %* (KeeperReady had no length at first)"):format(v41)))
            end
        end
    end)
    local v53 = v_u_17
    v_u_39 = setmetatable({
        ["root"] = nil,
        ["tracks"] = nil,
        ["active"] = false,
        ["shuffleDir"] = 0,
        ["shuffleSpeed"] = 1,
        ["move"] = nil,
        ["ball"] = "none",
        ["ballId"] = nil,
        ["windFrozen"] = false,
        ["power"] = false,
        ["strikeHold"] = nil,
        ["catchAt"] = (-1 / 0),
        ["lowCatch"] = false,
        ["caughtAt"] = nil,
        ["incoming"] = nil,
        ["volley"] = nil,
        ["cutT0"] = nil,
        ["root"] = v33,
        ["tracks"] = v_u_35
    }, v53)
    return v_u_39
end
function v_u_17.setActive(p54, p55) -- name: setActive
    if p54.active == p55 then
        return
    else
        p54.active = p55
        if p55 then
            p54.tracks.Ready:Play(0.1)
        else
            for _, v56 in p54.tracks do
                v56:Stop(0.1)
            end
            p54.shuffleDir = 0
            p54.move = nil
            p54.ball = "none"
            p54.ballId = nil
            p54.volley = nil
        end
    end
end
function v_u_17.shuffle(p57, p58, p59) -- name: shuffle
    if p57.active then
        local v60 = p57.move and 0 or p58
        if v60 == p57.shuffleDir then
            if v60 ~= 0 then
                local v61 = p59 / 10
                local v62 = math.clamp(v61, 0.4, 2)
                local v63 = v62 - p57.shuffleSpeed
                if math.abs(v63) > 0.1 then
                    p57.shuffleSpeed = v62
                    p57.tracks[v60 < 0 and "ShuffleLeft" or "ShuffleRight"]:AdjustSpeed(v62)
                end
            end
        else
            if p57.shuffleDir ~= 0 then
                p57.tracks[p57.shuffleDir < 0 and "ShuffleLeft" or "ShuffleRight"]:Stop(0.1)
            end
            p57.shuffleDir = v60
            if v60 ~= 0 then
                local v64 = p59 / 10
                p57.shuffleSpeed = math.clamp(v64, 0.4, 2)
                p57.tracks[v60 < 0 and "ShuffleLeft" or "ShuffleRight"]:Play(0.1, 1, p57.shuffleSpeed)
                return
            end
        end
    end
end
function v_u_17.stopMove(p65, p66) -- name: stopMove
    local v67 = p65.move
    if v67 then
        p65.move = nil
        if v67.kind == "dive" then
            p65.tracks[v67.clip]:Stop(p66)
            p65.tracks[v67.side < 0 and "GetUpLeft" or "GetUpRight"]:Stop(p66)
            return
        elseif v67.kind == "catch" or v67.kind == "volley" then
            p65.tracks[v67.clip]:Stop(p66)
        else
            p65.tracks.JumpSave:Stop(p66)
        end
    else
        return
    end
end
local function v_u_82(p68, p69) -- name: updateVolley
    -- upvalues: (copy) v_u_6, (copy) v_u_4
    local v70 = p68.volley
    if v70 then
        local v71 = p68.move
        local v72
        if v71 == nil then
            v72 = false
        else
            v72 = v71.kind == "volley"
        end
        if v70.name and not v72 then
            if v70.phase ~= "coil" then
                p68.volley = nil
                return
            end
            v70.name = nil
            v70.phase = nil
            v70.speed = nil
        end
        if v71 and v71.kind == "dive" then
            p68.cutT0 = v70.t0
            p68.volley = nil
            return
        elseif v70.kind then
            local v73, v74, v75 = v_u_6.volleyClip(v70.kind, v70.t0, v70.strikeAt, p69)
            if v73 == "wait" or v73 == "coil" and (v71 and not v72) then
                return
            else
                local v76 = v70.kind == "high" and "VolleyScissor" or (v70.kind == "knee" and "VolleyKnee" or "VolleyWaist")
                local v77 = v_u_4[v76]
                local v78 = v70.strikeAt + v77.length - v77.markers.Contact
                local v79 = p68.tracks[v76]
                if v70.name == v76 then
                    if v73 ~= v70.phase or v75 == 0 then
                        v70.phase = v73
                        local v80 = v77.length * 0.95
                        v79.TimePosition = math.clamp(v74, 0, v80)
                    end
                    if v75 ~= v70.speed then
                        v70.speed = v75
                        v79:AdjustSpeed(v75)
                    end
                    if v71 then
                        v71.endT = v78
                    end
                else
                    p68:shuffle(0, 0)
                    p68:stopMove(v72 and 0.1 or 0)
                    v79:Play(0.05, 1, v75)
                    local v81 = v77.length * 0.95
                    v79.TimePosition = math.clamp(v74, 0, v81)
                    v70.name = v76
                    v70.phase = v73
                    v70.speed = v75
                    p68.move = {
                        ["kind"] = "volley",
                        ["side"] = 0,
                        ["t0"] = nil,
                        ["up"] = false,
                        ["clip"] = nil,
                        ["endT"] = nil,
                        ["t0"] = v70.t0,
                        ["clip"] = v76,
                        ["endT"] = v78
                    }
                end
            end
        else
            if v70.name then
                p68:stopMove(0.2)
                v70.name = nil
                v70.phase = nil
                v70.speed = nil
            end
            return
        end
    else
        return
    end
end
function v_u_17.dive(p83, p84, p85, p86, p87) -- name: dive
    -- upvalues: (copy) v_u_4, (copy) v_u_8
    if p83.active then
        p83:shuffle(0, 0)
        p83:stopMove(0)
        local v88 = (p86 and "DiveHigh" or (p87 and "DiveLow" or "Dive")) .. (p84 < 0 and "Left" or "Right")
        local v89 = v_u_4[v88].length / v_u_8.DiveTime
        p83.tracks[v88]:Play(0.05, 1, v89)
        local v90 = workspace:GetServerTimeNow() - p85
        if v90 > 0.02 then
            local v91 = p83.tracks[v88]
            local v92 = v90 * v89
            local v93 = v_u_4[v88].length * 0.95
            v91.TimePosition = math.clamp(v92, 0, v93)
        end
        p83.move = {
            ["kind"] = "dive",
            ["side"] = nil,
            ["t0"] = nil,
            ["up"] = false,
            ["clip"] = nil,
            ["side"] = p84,
            ["t0"] = p85,
            ["clip"] = v88
        }
    end
end
function v_u_17.jump(p94, p95) -- name: jump
    -- upvalues: (copy) v_u_4, (copy) v_u_8
    if p94.active then
        p94:shuffle(0, 0)
        p94:stopMove(0)
        local v96 = v_u_4.JumpSave.length / v_u_8.JumpTime
        p94.tracks.JumpSave:Play(0.03, 1, v96)
        local v97 = workspace:GetServerTimeNow() - p95
        if v97 > 0.02 then
            local v98 = p94.tracks.JumpSave
            local v99 = v97 * v96
            local v100 = v_u_4.JumpSave.length * 0.95
            v98.TimePosition = math.clamp(v99, 0, v100)
        end
        p94.move = {
            ["kind"] = "jump",
            ["side"] = 0,
            ["t0"] = nil,
            ["up"] = false,
            ["t0"] = p95
        }
    end
end
function v_u_17.catch(p101, p102, p103) -- name: catch
    -- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_8
    if not p101.active then
        return 0
    end
    local v104 = os.clock()
    if v104 - p101.catchAt < 0.5 then
        return 0
    end
    p101.catchAt = v104
    local v105 = p101.move
    local v106 = workspace:GetServerTimeNow()
    local v107 = math.min(p103 or v106, v106)
    local v108
    if v105 and v105.kind == "dive" then
        v108 = v_u_6.diveCatch(v107 - v105.t0, p102 and 0 or (1 / 0))
    else
        v108 = nil
    end
    local v109
    if v108 then
        v109 = (v108 == "hang" and "CatchHang" or "CatchLow") .. (v105.side < 0 and "Left" or "Right")
    else
        v109 = nil
    end
    local v110
    if v109 then
        v110 = p101.tracks[v109]
    else
        v110 = nil
    end
    if not v105 or (not v108 or (not v110 or v110.Length <= 0)) then
        p101:stopMove(v105 and v105.kind == "dive" and 0.2 or (v105 and v105.kind == "jump" and 0.1 or 0.05))
        p101.tracks.Catch:Play(0.05)
        return 0
    end
    local v111 = v_u_4[v109]
    local v112
    if v108 == "hang" then
        v112 = v_u_8.CatchHangTime
    else
        v112 = v_u_8.CatchLowTime
    end
    local v113 = v111.length / v112
    local v114 = v_u_6.catchDown(v107 - v105.t0, p102 and 0 or (1 / 0))
    p101:stopMove(0.08)
    v110:Play(0.08, 1, v113)
    local v115 = v111.length - (v114 - (v106 - v107)) * v113
    local v116 = v111.length
    v110.TimePosition = math.clamp(v115, 0, v116)
    p101.move = {
        ["kind"] = "catch",
        ["side"] = nil,
        ["t0"] = nil,
        ["up"] = true,
        ["clip"] = nil,
        ["endT"] = nil,
        ["side"] = v105.side,
        ["t0"] = v107,
        ["clip"] = v109,
        ["endT"] = v107 + v114
    }
    local v117 = v107 + v114 - v106
    return math.max(v117, 0)
end
function v_u_17.setBall(p118, p119, p120, p121, p122, p123, p124) -- name: setBall
    -- upvalues: (copy) v_u_4, (copy) v_u_3
    if p118.active and p119 ~= p118.ball then
        local v125 = p118.ball
        p118.ball = p119
        if p118.move and p118.move.kind == "volley" then
            if p119 ~= "hold" then
                if p119 == "none" then
                    p118.tracks.Hold:Stop(0.1)
                end
                return
            end
            p118:stopMove(0.05)
            p118.volley = nil
        end
        local v126 = p118.tracks
        local v127 = p118.power
        if p119 ~= "windup" then
            p118.power = false
        end
        if v127 and (v125 == "windup" and (p119 == "hold" or not p120)) then
            v126.PowerShot:Stop(0.1)
        end
        if p119 == "hold" then
            if v125 == "windup" then
                if not v127 then
                    v126.WindUp:Stop(0.2)
                end
            else
                p118:catch(p118.lowCatch, p118.caughtAt)
            end
            if not v126.Hold.IsPlaying then
                v126.Hold:Play(0.05)
                return
            end
        else
            if p119 == "windup" then
                if p118.move and p118.move.kind == "catch" then
                    p118:stopMove(0.25)
                end
                if not v126.Hold.IsPlaying then
                    v126.Hold:Play(0)
                end
                if p124 then
                    p118.power = true
                    p118.windFrozen = true
                    local v128 = v_u_4.PowerShot
                    local v129 = v128.markers.Contact / (v128.markers.Contact + (p123 or 0))
                    v126.PowerShot:Play(0.05, 1, v129)
                    if p121 then
                        local v130 = (workspace:GetServerTimeNow() - p121) * v129
                        local v131 = v126.PowerShot
                        local v132 = v128.length * 0.9
                        v131.TimePosition = math.clamp(v130, 0, v132)
                    end
                else
                    local v133 = v_u_4.WindUp.length / (v_u_3.Shot.WindUp + (p123 or 0))
                    v126.WindUp:Play(0.03, 1, v133)
                    if p121 then
                        local v134 = (workspace:GetServerTimeNow() - p121) * v133
                        local v135 = v126.WindUp
                        local v136 = v_u_4.WindUp.length * 0.9
                        v135.TimePosition = math.clamp(v134, 0, v136)
                    end
                    p118.windFrozen = false
                end
            end
            v126.Hold:Stop(0.1)
            if v125 == "windup" and v127 then
                if p120 then
                    v126.PowerShot:AdjustSpeed(1)
                    return
                end
            elseif v125 == "windup" then
                if p120 then
                    local v137 = v_u_4.Strike.markers.Contact
                    local v138 = workspace:GetServerTimeNow()
                    v126.Strike:Play(0.05)
                    v126.WindUp:Stop(0.05)
                    if p122 and v138 < p122 then
                        v126.Strike.TimePosition = v137
                        v126.Strike:AdjustSpeed(0)
                        p118.strikeHold = p122
                    else
                        local v139 = not p122 and 0 or v138 - p122
                        local v140 = v126.Strike
                        local v141 = v137 + v139
                        local v142 = v_u_4.Strike.length * 0.9
                        v140.TimePosition = math.clamp(v141, v137, v142)
                    end
                end
                v126.WindUp:Stop(0.1)
            end
        end
    end
end
function v_u_17.isDown(p143) -- name: isDown
    local v144
    if p143.move == nil then
        v144 = false
    else
        v144 = p143.move.kind == "catch"
    end
    return v144
end
function v_u_17.update(p145, p146) -- name: update
    -- upvalues: (copy) v_u_4, (copy) v_u_82, (copy) v_u_8
    if p145.active then
        if p145.strikeHold and p145.strikeHold <= p146 then
            p145.strikeHold = nil
            p145.tracks.Strike:AdjustSpeed(1)
        end
        if p145.ball == "windup" and not p145.windFrozen then
            local v147 = p145.tracks.WindUp
            if v147.TimePosition >= v_u_4.WindUp.length * 0.8 then
                p145.windFrozen = true
                v147:AdjustSpeed(0)
            end
        end
        v_u_82(p145, p146)
        local v148 = p145.move
        if v148 then
            if v148.kind == "dive" then
                if not v148.up and v148.t0 + v_u_8.DiveTime - 0.02 <= p146 then
                    v148.up = true
                    local v149 = v148.side < 0 and "GetUpLeft" or "GetUpRight"
                    local v150 = v_u_4[v149].length / v_u_8.DownTime
                    p145.tracks[v149]:Play(0, 1, v150)
                    local v151 = p146 - (v148.t0 + v_u_8.DiveTime - 0.02)
                    if v151 > 0.02 then
                        local v152 = p145.tracks[v149]
                        local v153 = v151 * v150
                        local v154 = v_u_4[v149].length * 0.95
                        v152.TimePosition = math.clamp(v153, 0, v154)
                    end
                    p145.tracks[v148.clip]:Stop(0)
                    return
                end
                if v148.up and v148.t0 + v_u_8.DiveTime + v_u_8.DownTime <= p146 then
                    p145.move = nil
                    return
                end
            elseif v148.kind == "catch" then
                if v148.endT <= p146 then
                    p145.move = nil
                    return
                end
            elseif v148.kind == "volley" then
                if v148.endT <= p146 then
                    p145.move = nil
                    p145.volley = nil
                    return
                end
            elseif v148.t0 + v_u_8.JumpTime <= p146 then
                p145.move = nil
            end
        end
    else
        return
    end
end
function v_u_17.driveBall(p155, p156) -- name: driveBall
    -- upvalues: (copy) v_u_7, (copy) v_u_5, (copy) v_u_8
    local v157 = nil
    for _, v158 in v_u_7.balls do
        if not v158.volley or (v158.volley.keeper ~= p156 or not v158.volley.strikeAt) then
            continue
        end
        v157 = v158.volley
    end
    local v159 = p155.volley
    if v157 then
        if v159 and v159.t0 == v157.t0 then
            if v159.phase ~= "swing" then
                local v160 = v157.strikeAt
                local v161 = v157.kind
                v159.strikeAt = v160
                v159.kind = v161
            end
        elseif p155.cutT0 ~= v157.t0 then
            p155.volley = {
                ["t0"] = v157.t0,
                ["strikeAt"] = v157.strikeAt,
                ["kind"] = v157.kind
            }
        end
    elseif v159 and v159.phase ~= "swing" then
        local v162 = v_u_7.volleyOffAt[p156]
        if v162 and v159.t0 <= v162 or workspace:GetServerTimeNow() > v159.strikeAt + 1 then
            if v159.name and (p155.move and p155.move.kind == "volley") then
                p155:stopMove(0.2)
            end
            p155.volley = nil
        end
    end
    local v163 = v_u_7.ballHeldBy(p156)
    if not v163 and v_u_7.isMine(p156) then
        local v164 = v_u_7.volleyMet
        for _, v165 in v_u_7.balls do
            if v165.phase ~= "flight" or (not v165.plan or (not v_u_7.caught[v165.plan.id] or v164 and v164.id == v165.plan.id)) then
                continue
            end
            v163 = v165
        end
    end
    local v166 = v163 and (v163.phase == "windup" and "windup" or "hold") or "none"
    local v167, v168
    if v163 or not p155.ballId then
        v167 = false
        v168 = nil
    else
        local v169 = v_u_7.balls[p155.ballId]
        if v169 == nil or v169.phase ~= "flight" then
            v167 = false
        else
            v167 = v169.planKind == "kick"
        end
        if v167 and v169.plan then
            v168 = v_u_5.leftAt(v169.plan)
        else
            v168 = nil
        end
    end
    if not v163 then
        for _, v170 in v_u_7.balls do
            if v170.phase ~= "flight" or (not v170.plan or (v170.planKind ~= "kick" or v170.target ~= p156)) then
                continue
            end
            p155.incoming = v170.plan
        end
    end
    if v163 then
        if p155.ball == "none" then
            local v171 = p155.incoming
            local v172 = v_u_7.frameOf(p156)
            p155.lowCatch = false
            if v171 and v172 then
                local v173
                if v163.phase == "flight" then
                    v173 = workspace:GetServerTimeNow()
                else
                    v173 = v163.holdStart
                end
                local v174 = v_u_5.positionAt
                local v175 = v_u_5.arrival
                p155.lowCatch = v174(v171, (math.min(v173, v175(v171)))).Y - v172.origin.Y < v_u_8.LowCatch
            end
            local v176
            if v163.phase == "flight" then
                v176 = nil
            else
                v176 = v163.holdStart
            end
            p155.caughtAt = v176
            p155.incoming = nil
        end
        p155.ballId = v163.id
    elseif p155.ball == "none" then
        p155.ballId = nil
    end
    if v163 then
        v163 = v163.windup
    end
    local v177
    if v163 then
        v177 = v163.t0
    else
        v177 = nil
    end
    local v178
    if v163 then
        v178 = v163.credit
    else
        v178 = nil
    end
    local v179
    if v163 == nil then
        v179 = false
    else
        v179 = v163.power == true
    end
    p155:setBall(v166, v167, v177, v168, v178, v179)
end
return v_u_17
