local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_3 = require(v2.BallPath)
local v_u_4 = require(v2.Config)
local v_u_5 = require(v2.Arena)
local v_u_6 = require(v2.Net)
local v_u_7 = require(v2.Powers)
local v_u_8 = require(v2.PartyView)
local v_u_9 = {
    ["myId"] = 0,
    ["myKey"] = nil,
    ["myPitch"] = 0,
    ["role"] = "watch",
    ["phase"] = "none",
    ["ring"] = {},
    ["keepers"] = {},
    ["balls"] = {},
    ["bots"] = {},
    ["matches"] = {},
    ["roundStart"] = 0,
    ["endsAt"] = 0,
    ["golden"] = false,
    ["overtime"] = false,
    ["twist"] = "",
    ["hot"] = "",
    ["hotFor"] = 0,
    ["friendly"] = false,
    ["tutorial"] = false,
    ["tutorialVolley"] = false,
    ["tutorialPlant"] = false,
    ["tutorialNoKick"] = false,
    ["tutorialKickTried"] = 0,
    ["tutorialButtons"] = nil,
    ["practice"] = 0,
    ["foundAt"] = 0,
    ["waitGo"] = false,
    ["gather"] = nil,
    ["vsBot"] = false,
    ["go"] = false,
    ["cross"] = nil,
    ["round"] = 0,
    ["layoutVersion"] = 0,
    ["winner"] = 0,
    ["winnerName"] = "",
    ["stats"] = {},
    ["nextAt"] = 0,
    ["overAt"] = 0,
    ["rematchUntil"] = 0,
    ["waitingSince"] = 0,
    ["caught"] = {},
    ["menuOpen"] = false,
    ["sideDrawer"] = nil,
    ["guide"] = false,
    ["guidePlay"] = false,
    ["guideHold"] = false,
    ["playButton"] = nil,
    ["playBar"] = nil,
    ["party"] = nil,
    ["partyPreview"] = nil,
    ["team"] = nil,
    ["nextUp"] = nil
}
local v_u_10 = {}
function v_u_9.on(p11, p12) -- name: on
    -- upvalues: (copy) v_u_10
    v_u_10[p11] = v_u_10[p11] or {}
    local v13 = v_u_10[p11]
    table.insert(v13, p12)
end
function v_u_9.isMine(p14) -- name: isMine
    -- upvalues: (copy) v_u_9
    local v15
    if p14 == 0 then
        v15 = false
    else
        v15 = p14 == v_u_9.myId
    end
    return v15
end
function v_u_9.onMySide(p16) -- name: onMySide
    -- upvalues: (copy) v_u_9
    if p16 == 0 or v_u_9.myId == 0 then
        return false
    end
    if p16 == v_u_9.myId then
        return true
    end
    local v17 = v_u_9.keepers[v_u_9.myId]
    local v18 = v_u_9.keepers[p16]
    local v19
    if v17 == nil or (v18 == nil or (v17.pitch == nil or (v17.pitch ~= v18.pitch or (v17.seat or 0) <= 0))) then
        v19 = false
    else
        v19 = v17.seat == v18.seat
    end
    return v19
end
function v_u_9.seatOf(p20) -- name: seatOf
    -- upvalues: (copy) v_u_9, (copy) v_u_5
    local v21 = v_u_9.keepers[p20]
    if v21 and (v21.seat and (v21.seat >= 1 and (v21.seat <= 2 and v21.pitch))) then
        return v_u_5.pitchSeat(v21.pitch, v21.seat)
    else
        return nil
    end
end
v_u_9.frameOf = v_u_9.seatOf
function v_u_9.myChoices() -- name: myChoices
    -- upvalues: (copy) v_u_9
    local v22 = v_u_9.myKey
    if v22 then
        v22 = v_u_9.matches[v_u_9.myKey]
    end
    return v22 and v22.choices or {}
end
function v_u_9.isMyMatch(p23) -- name: isMyMatch
    -- upvalues: (copy) v_u_9
    local v24
    if p23 == nil then
        v24 = false
    else
        v24 = p23 == v_u_9.myKey
    end
    return v24
end
function v_u_9.opponent() -- name: opponent
    -- upvalues: (copy) v_u_9
    for _, v25 in v_u_9.ring do
        if v_u_9.onMySide(v25) or not v_u_9.seatOf(v25) then
            continue
        end
        return v25
    end
    return 0
end
function v_u_9.otherGoal() -- name: otherGoal
    -- upvalues: (copy) v_u_9, (copy) v_u_5
    local v26 = v_u_9.keepers[v_u_9.myId]
    if v26 and (v26.pitch and v_u_9.myKey ~= nil) then
        return v_u_5.pitchSeat(v26.pitch, v26.seat == 1 and 2 or 1)
    else
        return nil
    end
end
function v_u_9.pitchStatus(p27) -- name: pitchStatus
    -- upvalues: (copy) v_u_9
    local v28 = v_u_9.matches[("pitch%*"):format(p27)]
    if not v28 or #v28.ring == 0 then
        return "free"
    end
    local v29 = false
    local v30 = false
    for _, v31 in v28.ring do
        local v32 = v_u_9.keepers[v31]
        if v32 and v32.kind == "bot" then
            local v33 = v32.guise
            if type(v33) == "table" then
                if not v32 then
                    continue
                end
                v30 = true
            else
                v29 = true
            end
        else
            if not v32 then
                continue
            end
            v30 = true
        end
    end
    return v29 and not v30 and "free" or (#v28.ring == 1 and "waiting" or (v29 and "bot" or "full"))
end
function v_u_9.myBall() -- name: myBall
    -- upvalues: (copy) v_u_9
    for _, v34 in v_u_9.balls do
        if not v_u_9.isMine(v34.holder) or v34.phase ~= "hold" and v34.phase ~= "windup" then
            continue
        end
        return v34
    end
    return nil
end
function v_u_9.chargeOf(p35, p36) -- name: chargeOf
    -- upvalues: (copy) v_u_9, (copy) v_u_7
    local v37 = v_u_9.keepers[p35]
    if v37 then
        local v38 = v37.charge
        if type(v38) == "number" then
            local v39 = v37.match
            if v39 then
                v39 = v_u_9.matches[v37.match]
            end
            return v_u_7.charge(v37.charge, v37.chargeFrom, not v39 and 0 or v39.roundStart, p36)
        end
    end
    return 0
end
function v_u_9.drawnOf(p40) -- name: drawnOf
    -- upvalues: (copy) v_u_9
    local v41 = v_u_9.keepers[p40]
    if v41 then
        local v42 = v41.drawn
        if type(v42) == "string" then
            return v41.drawn
        end
    end
    return nil
end
function v_u_9.ballHeldBy(p43) -- name: ballHeldBy
    -- upvalues: (copy) v_u_9
    for _, v44 in v_u_9.balls do
        if v44.holder ~= p43 or v44.phase ~= "hold" and v44.phase ~= "windup" then
            continue
        end
        return v44
    end
    return nil
end
v_u_9.endBusyUntil = 0
function v_u_9.endBusy() -- name: endBusy
    -- upvalues: (copy) v_u_9
    local v45
    if v_u_9.phase == "over" and v_u_9.myKey ~= nil then
        v45 = os.clock() < v_u_9.endBusyUntil
    else
        v45 = false
    end
    return v45
end
v_u_9.volleyMet = nil
v_u_9.volleyOffAt = {}
function v_u_9.volleyBall() -- name: volleyBall
    -- upvalues: (copy) v_u_9
    if v_u_9.myId == 0 or v_u_9.role ~= "keeper" then
        return nil
    end
    for _, v46 in v_u_9.balls do
        if v46.volley or not v_u_9.onMySide(v46.target) then
            continue
        end
        if v46.phase == "windup" and not v_u_9.onMySide(v46.holder) then
            return v46
        end
        if v46.phase ~= "flight" or (v46.planKind ~= "kick" or (not v46.plan or v_u_9.caught[v46.plan.id])) then
            continue
        end
        return v46
    end
    return nil
end
function v_u_9.myVolley() -- name: myVolley
    -- upvalues: (copy) v_u_9
    for _, v47 in v_u_9.balls do
        if not (v47.volley and v_u_9.isMine(v47.volley.keeper)) then
            continue
        end
        return v47
    end
    return nil
end
local function v_u_51(p48) -- name: matchOf
    -- upvalues: (copy) v_u_9
    local v49 = v_u_9.matches[p48]
    if not v49 then
        local v50 = string.match
        v49 = {
            ["key"] = nil,
            ["pitch"] = nil,
            ["phase"] = "waiting",
            ["round"] = 0,
            ["ring"] = nil,
            ["roundStart"] = 0,
            ["endsAt"] = 0,
            ["golden"] = false,
            ["overtime"] = false,
            ["twist"] = "",
            ["hot"] = "",
            ["hotFor"] = 0,
            ["tutorial"] = false,
            ["practice"] = 0,
            ["friendly"] = false,
            ["foundAt"] = 0,
            ["waitGo"] = false,
            ["gather"] = nil,
            ["vsBot"] = false,
            ["go"] = false,
            ["cross"] = nil,
            ["winner"] = 0,
            ["winnerName"] = "",
            ["stats"] = nil,
            ["nextAt"] = 0,
            ["overAt"] = 0,
            ["rematchUntil"] = 0,
            ["key"] = p48,
            ["pitch"] = tonumber(v50(p48, "^pitch(%d+)$")) or 0,
            ["ring"] = {},
            ["stats"] = {}
        }
        v_u_9.matches[p48] = v49
    end
    return v49
end
local function v_u_55() -- name: findMe
    -- upvalues: (copy) v_u_1, (copy) v_u_9
    local v52 = v_u_1.LocalPlayer.UserId
    for v53, v54 in v_u_9.keepers do
        if v54.kind ~= "human" or (v54.userId ~= v52 or (not v54.seat or v54.seat <= 0)) then
            continue
        end
        return v54.match, v53
    end
    return nil, 0
end
local function v_u_60() -- name: mirror
    -- upvalues: (copy) v_u_55, (copy) v_u_9
    local v56, v57 = v_u_55()
    local v58 = ("%*:%*"):format(v_u_9.myKey or "", v_u_9.myId)
    v_u_9.myKey = v56
    v_u_9.myId = v57
    v_u_9.role = v56 and "keeper" or "watch"
    if v56 then
        v56 = v_u_9.matches[v56]
    end
    if v56 then
        v_u_9.myPitch = v56.pitch
        v_u_9.phase = v56.phase
        v_u_9.round = v56.round
        v_u_9.ring = v56.ring
        v_u_9.roundStart = v56.roundStart
        v_u_9.endsAt = v56.endsAt
        v_u_9.golden = v56.golden
        v_u_9.overtime = v56.overtime
        v_u_9.twist = v56.twist
        v_u_9.hot = v56.hot
        v_u_9.hotFor = v56.hotFor
        v_u_9.friendly = v56.friendly == true
        v_u_9.tutorial = v56.tutorial == true
        v_u_9.practice = v56.practice
        v_u_9.foundAt = v56.foundAt
        v_u_9.waitGo = v56.waitGo
        v_u_9.gather = v56.gather
        v_u_9.vsBot = v56.vsBot
        v_u_9.go = v56.go
        v_u_9.cross = v56.cross
        v_u_9.winner = v56.winner
        v_u_9.winnerName = v56.winnerName
        v_u_9.stats = v56.stats
        v_u_9.nextAt = v56.nextAt
        v_u_9.overAt = v56.overAt
        v_u_9.rematchUntil = v56.rematchUntil
    else
        v_u_9.myPitch = 0
        v_u_9.phase = "none"
        v_u_9.round = 0
        v_u_9.ring = {}
        v_u_9.roundStart = 0
        v_u_9.endsAt = 0
        v_u_9.golden = false
        v_u_9.overtime = false
        v_u_9.twist = ""
        v_u_9.hot = ""
        v_u_9.hotFor = 0
        v_u_9.friendly = false
        v_u_9.tutorial = false
        v_u_9.practice = 0
        v_u_9.foundAt = 0
        v_u_9.waitGo = false
        v_u_9.gather = nil
        v_u_9.vsBot = false
        v_u_9.go = false
        v_u_9.cross = nil
        v_u_9.winner = 0
        v_u_9.winnerName = ""
        v_u_9.stats = {}
        v_u_9.nextAt = 0
        v_u_9.overAt = 0
        v_u_9.rematchUntil = 0
    end
    if v58 ~= ("%*:%*"):format(v_u_9.myKey or "", v_u_9.myId) then
        local v59 = v_u_9
        v59.layoutVersion = v59.layoutVersion + 1
    end
end
local function v_u_137(p61, p62, p63) -- name: apply
    -- upvalues: (copy) v_u_9, (copy) v_u_60, (copy) v_u_51, (copy) v_u_4, (copy) v_u_3
    if type(p61) == "string" and (string.match(p61, "^pitch%d+$") and type(p63) == "table") then
        if p62 == "forget" then
            v_u_9.matches[p61] = nil
            for v64, v65 in v_u_9.keepers do
                if v65.match ~= p61 then
                    continue
                end
                v_u_9.keepers[v64] = nil
                v_u_9.bots[v64] = nil
            end
            for v66, v67 in v_u_9.balls do
                if v67.match ~= p61 then
                    continue
                end
                v_u_9.balls[v66] = nil
            end
            if p61 == v_u_9.myKey then
                v_u_60()
            end
            return
        else
            local v68 = workspace:GetServerTimeNow()
            local v69 = v_u_51(p61)
            if p62 == "snapshot" then
                local v70 = v69.round
                local v71 = v69.phase
                v69.pitch = p63.pitch or v69.pitch
                v69.phase = p63.phase
                v69.round = p63.round
                v69.ring = p63.ring or {}
                v69.roundStart = p63.roundStart or 0
                v69.endsAt = p63.endsAt or 0
                v69.golden = p63.golden == true
                v69.overtime = p63.overtime == true
                local v72 = p63.twist
                v69.twist = type(v72) ~= "string" and "" or p63.twist
                v69.hot = p63.hot ~= "Ball" and p63.hot ~= "Double" and "" or p63.hot
                local v73 = p63.hotFor
                v69.hotFor = type(v73) ~= "number" and 0 or p63.hotFor
                v69.tutorial = p63.tutorial == true
                local v74 = p63.practice
                v69.practice = type(v74) ~= "number" and 0 or p63.practice
                v69.friendly = p63.friendly == true
                local v75 = p63.foundAt
                v69.foundAt = type(v75) ~= "number" and 0 or p63.foundAt
                v69.waitGo = p63.waitGo == true
                local v76 = p63.gather
                local v77
                if type(v76) == "table" then
                    local v78 = v76.t0
                    if type(v78) == "number" then
                        v77 = {}
                        local v79 = v76.mode
                        v77.mode = tostring(v79)
                        v77.t0 = v76.t0
                        local v80 = v76.at
                        local v81
                        if type(v80) == "number" then
                            v81 = v76.at
                        else
                            v81 = v76.t0
                        end
                        v77.at = v81
                    else
                        v77 = nil
                    end
                else
                    v77 = nil
                end
                v69.gather = v77
                v69.vsBot = p63.vsBot == true
                v69.go = p63.go == true
                local v82 = p63.cross
                local v83
                if type(v82) == "table" then
                    v83 = p63.cross
                else
                    v83 = nil
                end
                v69.cross = v83
                if p63.phase ~= "over" then
                    v69.winner = 0
                    v69.winnerName = ""
                    v69.stats = {}
                    v69.nextAt = 0
                    v69.overAt = 0
                    v69.rematchUntil = 0
                    v69.choices = {}
                    if v_u_9.nextUp and v_u_9.nextUp.key == p61 then
                        v_u_9.nextUp = nil
                    end
                end
                for v84, v85 in v_u_9.keepers do
                    if v85.match ~= p61 then
                        continue
                    end
                    v_u_9.keepers[v84] = nil
                    v_u_9.bots[v84] = nil
                end
                for _, v86 in p63.keepers or {} do
                    v86.match = p61
                    v86.pitch = v69.pitch
                    v_u_9.keepers[v86.id] = v86
                end
                local v87 = {}
                for _, v88 in p63.balls or {} do
                    v87[v88.id] = true
                    local v89 = v88.id
                    local v90 = v_u_9.balls[v89]
                    if not v90 then
                        v90 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v89,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v89] = v90
                    end
                    v90.match = p61
                    v90.phase = v88.phase
                    v90.heat = v88.heat
                    v90.holder = v88.holder
                    v90.target = v88.target
                    v90.holdStart = v88.holdStart
                    v90.clock = v88.clock
                    v90.windup = v88.windup
                    if v90.windup and not v90.windup.credit then
                        v90.windup.credit = 0
                    end
                    local v91
                    if v88.plan then
                        v91 = v_u_3.fromWire(v88.plan)
                    else
                        v91 = nil
                    end
                    v90.plan = v91
                    v90.planKind = v88.planKind
                    v90.frozen = nil
                end
                for v92, v93 in v_u_9.balls do
                    if v93.match ~= p61 or v87[v92] then
                        continue
                    end
                    v_u_9.balls[v92] = nil
                end
                for _, v94 in p63.bots or {} do
                    v_u_9.bots[v94.keeper] = v94
                end
                local v95 = v_u_9.layoutVersion
                v_u_60()
                if v_u_9.myKey == p61 then
                    if v_u_9.layoutVersion == v95 and (v69.phase == "intro" and v69.round ~= v70) then
                        local v96 = v_u_9
                        v96.layoutVersion = v96.layoutVersion + 1
                    end
                    local v97 = v_u_9.layoutVersion ~= v95
                    if v69.phase == "waiting" and (v97 or v71 ~= "waiting") then
                        v_u_9.waitingSince = v68
                    end
                end
            else
                if p62 == "launch" then
                    v69.phase = "play"
                    local v98 = p63.ball
                    local v99 = v_u_9.balls[v98]
                    if not v99 then
                        v99 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v98,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v98] = v99
                    end
                    v99.phase = "launch"
                    v99.plan = v_u_3.fromWire(p63.plan)
                    v99.planKind = "launch"
                    v99.target = p63.target
                    v99.holder = 0
                    v99.windup = nil
                    v99.frozen = nil
                elseif p62 == "hold" then
                    local v100 = p63.ball
                    local v101 = v_u_9.balls[v100]
                    if not v101 then
                        v101 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v100,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v100] = v101
                    end
                    v101.phase = "hold"
                    v101.volley = nil
                    v101.holder = p63.keeper
                    v101.heat = p63.heat
                    v101.holdStart = p63.t0
                    v101.clock = p63.clock
                    v101.windup = nil
                    v101.fakeLine = nil
                    v101.plan = nil
                    v101.target = 0
                elseif p62 == "windup" then
                    local v102 = p63.ball
                    local v103 = v_u_9.balls[v102]
                    if not v103 then
                        v103 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v102,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v102] = v103
                    end
                    local v104
                    if v103.volley == nil then
                        v104 = false
                    else
                        v104 = v103.volley.keeper == p63.keeper
                    end
                    v103.phase = "windup"
                    v103.holder = p63.keeper
                    v103.volley = nil
                    v103.windup = {
                        ["t0"] = p63.t0,
                        ["credit"] = p63.credit or 0,
                        ["from"] = p63.from,
                        ["to"] = p63.to,
                        ["target"] = p63.target,
                        ["volley"] = v104,
                        ["power"] = p63.power == true
                    }
                    v103.target = p63.target or 0
                elseif p62 == "line" then
                    local v105 = p63.ball
                    local v106 = v_u_9.balls[v105]
                    if not v106 then
                        v106 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v105,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v105] = v106
                    end
                    local v107 = v106.windup
                    if v107 and v106.phase == "windup" then
                        v107.to = p63.to or v107.to
                        v107.bend = p63.bend
                        v107.held = p63.held
                    end
                elseif p62 == "fakeEnd" then
                    local v108 = p63.ball
                    local v109 = v_u_9.balls[v108]
                    if not v109 then
                        v109 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v108,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v108] = v109
                    end
                    local v110 = v109.windup
                    v109.fakeLine = v110 and (v110.from and v110.to) and {
                        ["from"] = v110.from,
                        ["to"] = v110.to,
                        ["bend"] = v110.bend,
                        ["target"] = v110.target,
                        ["t0"] = v68
                    } or nil
                    v109.phase = "hold"
                    v109.heat = p63.heat
                    v109.windup = nil
                    v109.target = 0
                    v109.fakeAt = v68
                elseif p62 == "volley" then
                    local v111 = p63.ball
                    local v112 = v_u_9.balls[v111]
                    if not v112 then
                        v112 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v111,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v111] = v112
                    end
                    v112.volley = {
                        ["keeper"] = p63.keeper,
                        ["t0"] = p63.t0,
                        ["from"] = p63.from,
                        ["to"] = p63.to,
                        ["target"] = p63.target,
                        ["heat"] = p63.heat,
                        ["strikeAt"] = p63.strikeAt,
                        ["kind"] = p63.kind
                    }
                elseif p62 == "volleyOff" then
                    local v113 = p63.ball
                    local v114 = v_u_9.balls[v113]
                    if not v114 then
                        v114 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v113,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v113] = v114
                    end
                    v114.volley = nil
                    v_u_9.volleyOffAt[p63.keeper] = v68
                elseif p62 == "kick" then
                    local v115 = p63.ball
                    local v116 = v_u_9.balls[v115]
                    if not v116 then
                        v116 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v115,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v115] = v116
                    end
                    v116.phase = "flight"
                    v116.volley = nil
                    v116.plan = v_u_3.fromWire(p63.plan)
                    v116.planKind = "kick"
                    v116.target = p63.target
                    v116.heat = p63.heat
                    v116.power = p63.power or 1
                    v116.style = p63.style
                    v116.powerId = p63.powerId
                    v116.guard = p63.guard
                    v116.holder = 0
                    v116.windup = nil
                elseif p62 == "replan" then
                    local v117 = p63.ball
                    local v118 = v_u_9.balls[v117]
                    if not v118 then
                        v118 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v117,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v117] = v118
                    end
                    if v118.phase == "flight" and v118.planKind == "kick" then
                        v118.plan = v_u_3.fromWire(p63.plan)
                    end
                elseif p62 == "miss" then
                    local v119 = p63.ball
                    local v120 = v_u_9.balls[v119]
                    if not v120 then
                        v120 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v119,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v119] = v120
                    end
                    v120.volley = nil
                    v120.phase = "missed"
                    v120.target = p63.target
                    v120.heat = p63.heat
                elseif p62 == "goal" then
                    local v121 = p63.ball
                    local v122 = v_u_9.balls[v121]
                    if not v122 then
                        v122 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v121,
                            ["match"] = p61,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v121] = v122
                    end
                    v122.phase = "scored"
                    v122.volley = nil
                    v122.target = p63.conceder
                    for _, v123 in p63.score or {} do
                        local v124 = v_u_9.keepers[v123.id]
                        if not v124 then
                            continue
                        end
                        v124.goals = v123.goals
                    end
                elseif p62 == "golden" then
                    v69.golden = true
                    v69.overtime = true
                    for v125, v126 in v_u_9.balls do
                        if v126.match ~= p61 then
                            continue
                        end
                        v_u_9.balls[v125] = nil
                    end
                elseif p62 == "over" then
                    v69.phase = "over"
                    v69.winner = p63.winner or 0
                    v69.winnerName = p63.name or ""
                    v69.stats = p63.stats or {}
                    local v127 = p63.nextAt
                    v69.nextAt = type(v127) ~= "number" and 0 or p63.nextAt
                    local v128 = p63.overAt
                    local v129
                    if type(v128) == "number" then
                        v129 = p63.overAt
                    else
                        v129 = workspace:GetServerTimeNow()
                    end
                    v69.overAt = v129
                    local v130 = p63.rematchUntil
                    v69.rematchUntil = type(v130) ~= "number" and 0 or p63.rematchUntil
                    v69.choices = {}
                    for v131, v132 in v_u_9.balls do
                        if v132.match ~= p61 then
                            continue
                        end
                        v_u_9.balls[v131] = nil
                    end
                elseif p62 == "choice" then
                    v69.choices = v69.choices or {}
                    local v133 = v69.choices
                    local v134 = p63.keeper
                    local v135
                    if p63.pick == "rematch" or p63.pick == "next" then
                        v135 = p63.pick
                    else
                        v135 = nil
                    end
                    v133[v134] = v135
                elseif p62 == "nextUp" then
                    v_u_9.nextUp = {
                        ["key"] = p61,
                        ["kind"] = p63.kind,
                        ["name"] = p63.name or "",
                        ["pitch"] = p63.pitch or 0,
                        ["nextAt"] = p63.nextAt or 0
                    }
                elseif p62 == "bot" then
                    v_u_9.bots[p63.keeper] = p63
                elseif p62 == "charge" then
                    local v136 = v_u_9.keepers[p63.keeper]
                    if v136 then
                        v136.charge = p63.charge
                        v136.chargeFrom = p63.from
                        v136.drawn = p63.drawn
                        v136.spent = p63.spent
                    end
                end
                if p61 == v_u_9.myKey then
                    v_u_60()
                end
            end
        end
    else
        return
    end
end
v_u_9._apply = v_u_137
function v_u_9.teamBusy() -- name: teamBusy
    -- upvalues: (copy) v_u_9
    local v138 = v_u_9.team
    if type(v138) ~= "table" or v138.state ~= "seek" and v138.state ~= "trip" then
        return false
    end
    local v139 = game:GetService("Players").LocalPlayer:GetAttribute("PlayMode")
    local v140
    if v139 == nil or v139 == "2v2" then
        v140 = true
    elseif v138.state == "trip" then
        v140 = v138.name ~= nil
    else
        v140 = false
    end
    return v140
end
function v_u_9.partyNow() -- name: partyNow
    -- upvalues: (copy) v_u_9
    return v_u_9.partyPreview or v_u_9.party
end
function v_u_9.start() -- name: start
    -- upvalues: (copy) v_u_6, (copy) v_u_9, (copy) v_u_8, (copy) v_u_137, (copy) v_u_10
    v_u_6.DuelEvent.OnClientEvent:Connect(function(p141, p142, p143)
        -- upvalues: (ref) v_u_9, (ref) v_u_8, (ref) v_u_137, (ref) v_u_10
        if p141 == "you" and p142 == "party" then
            v_u_9.party = v_u_8.read(p143)
        elseif p141 == "you" and p142 == "team" then
            local v144 = v_u_9
            local v145
            if type(p143) == "table" and p143.on == true then
                v145 = p143
            else
                v145 = nil
            end
            v144.team = v145
        end
        v_u_137(p141, p142, p143)
        local v146 = v_u_10[p142]
        if v146 then
            for _, v147 in v146 do
                task.spawn(v147, p143, p141)
            end
        end
    end)
end
return v_u_9
