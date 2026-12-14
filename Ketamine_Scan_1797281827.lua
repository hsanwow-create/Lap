local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Arena)
local v_u_3 = v_u_1.Arena
local v_u_4 = {
    ["R"] = v_u_1.Ball.Size / 2
}
local v_u_5 = v_u_3.GoalHeight - v_u_4.R
local v_u_6 = v_u_3.GoalHeight + v_u_3.PostThickness + v_u_4.R
function v_u_4.clamp(p7, p8, p9) -- name: clamp
    -- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_4
    local v10 = (p9 or v_u_3.GoalHalfWidth) + v_u_1.Shot.MissRange
    local v11 = -v10
    local v12 = math.clamp(p7, v11, v10)
    local v13 = v_u_4.R
    local v14 = v_u_3.GoalHeight + v_u_1.Shot.MissRange
    return v12, math.clamp(p8, v13, v14)
end
function v_u_4.ending(p15, p16, p17) -- name: ending
    -- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
    local v18 = p17 or v_u_3.GoalHalfWidth
    local v19 = v18 - v_u_4.R
    local v20 = v18 + v_u_3.PostThickness + v_u_4.R
    local v21 = math.abs(p15)
    return v21 <= v19 and p16 <= v_u_5 and "in" or (v21 <= v20 and p16 <= v_u_6 and (v21 <= v18 and p16 <= v_u_3.GoalHeight and "woodIn" or (v_u_3.GoalHeight < p16 and v21 <= v18 + v_u_3.PostThickness and "bar" or "post")) or (v_u_6 < p16 and v21 <= v20 and "over" or "wide"))
end
function v_u_4.scores(p22) -- name: scores
    return p22 == "in" and true or p22 == "woodIn"
end
function v_u_4.woodwork(p23) -- name: woodwork
    return (p23 == "post" or p23 == "bar") and true or p23 == "woodIn"
end
function v_u_4.endPoint(p24, p25, p26, p27) -- name: endPoint
    -- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2
    local v28 = v_u_3.PostThickness / 2 + v_u_4.R
    if p27 ~= "post" then
        if p27 ~= "bar" then
            return v_u_2.toWorld(p24, p25, p26, 0)
        end
        local v29 = v_u_2.toWorld
        local v30 = v_u_3.GoalHeight
        local v31 = v_u_3.GoalHeight + v_u_3.PostThickness
        return v29(p24, p25, math.clamp(p26, v30, v31), v28)
    end
    local v32 = p25 < 0 and -1 or 1
    local v33 = p24.goalHalfWidth
    local v34 = v_u_2.toWorld
    local v35 = math.abs(p25)
    local v36 = v33 + v_u_3.PostThickness
    return v34(p24, v32 * math.clamp(v35, v33, v36), p26, v28)
end
function v_u_4.rebound(p37, p38, p39) -- name: rebound
    if p39 == "bar" then
        return p37.look * 7 + Vector3.new(0, 5, 0)
    end
    local v40 = p38 < 0 and -1 or 1
    return p37.look * 8 + p37.right * (v40 * 3) + Vector3.new(0, 3, 0)
end
local v_u_41 = v_u_1.Shot
v_u_4.StrikeMin = v_u_41.WindUp - v_u_41.Freeze
v_u_4.StrikeMax = v_u_41.MaxHold - v_u_41.Freeze
function v_u_4.strikeAt(p42) -- name: strikeAt
    -- upvalues: (copy) v_u_4
    local v43 = p42 or v_u_4.StrikeMax
    local v44 = v_u_4.StrikeMin
    local v45 = v_u_4.StrikeMax
    return math.clamp(v43, v44, v45)
end
function v_u_4.fakeOpen(p46, p47, p48, p49) -- name: fakeOpen
    -- upvalues: (copy) v_u_41
    return (not p47 or (not p48 or p48 <= 0)) and true or p46 + v_u_41.FakeLockout + (p49 or 0) <= p47 + p48
end
function v_u_4.fakeEnds(p50, p51) -- name: fakeEnds
    -- upvalues: (copy) v_u_4
    return p50 + (p51 or 0) + v_u_4.StrikeMax
end
function v_u_4.leaveAt(p52) -- name: leaveAt
    -- upvalues: (copy) v_u_4, (copy) v_u_41
    return v_u_4.strikeAt(p52) + v_u_41.Freeze
end
function v_u_4.power(p53) -- name: power
    -- upvalues: (copy) v_u_4
    local v54 = p53 / v_u_4.StrikeMax
    return math.clamp(v54, 0, 1)
end
function v_u_4.flight(p55, p56) -- name: flight
    -- upvalues: (copy) v_u_41
    return p55 * (1 + v_u_41.SoftSlow * (1 - p56))
end
function v_u_4.curveScale(p57) -- name: curveScale
    -- upvalues: (copy) v_u_41
    return v_u_41.CurveSoft + (v_u_41.CurveFull - v_u_41.CurveSoft) * p57
end
function v_u_4.disc(p58, p59) -- name: disc
    if p58 == p58 and p59 == p59 then
        local v60 = p58 * p58 + p59 * p59
        local v61 = math.sqrt(v60)
        if v61 == v61 and v61 ~= (1 / 0) then
            if v61 > 1 then
                return p58 / v61, p59 / v61
            else
                return p58, p59
            end
        else
            return 0, 0
        end
    else
        return 0, 0
    end
end
function v_u_4.nudged(p62, p63, p64, p65, p66, p67) -- name: nudged
    -- upvalues: (copy) v_u_4, (copy) v_u_41
    local v68, v69 = v_u_4.disc(p64, p65)
    local v70 = v_u_41.CurveReach * v_u_4.curveScale(p66)
    local v71 = v_u_4.clamp
    local v72 = p62 + v68 * v70
    local v73 = p63 + v69 * v70 * v_u_41.CurveUp
    local v74 = v_u_4.R
    return v71(v72, math.max(v73, v74), p67)
end
function v_u_4.viewSide(p75, p76) -- name: viewSide
    return p75:Dot(p76.right) < 0 and -1 or 1
end
function v_u_4.bend(p77, p78, p79, p80, p81) -- name: bend
    -- upvalues: (copy) v_u_4
    local v82 = p78 - p80
    if math.abs(v82) < 0.001 then
        local v83 = p79 - p81
        if math.abs(v83) < 0.001 then
            return nil
        end
    end
    local v84 = p77.goalHalfWidth
    return v_u_4.endPoint(p77, p78, p79, v_u_4.ending(p78, p79, v84)) - v_u_4.endPoint(p77, p80, p81, v_u_4.ending(p80, p81, v84))
end
function v_u_4.resolve(p85, p86, p87) -- name: resolve
    -- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_3
    local v88 = (1 / 0)
    local v89 = 0
    local v90 = 0
    local v91 = 0
    for _, v92 in p87 do
        local v93 = v92.seat
        local v94 = p86:Dot(v93.look)
        if v94 >= -0.0001 then
            continue
        end
        local v95 = (v93.origin - p85):Dot(v93.look) / v94
        if v95 <= 0 then
            continue
        end
        local v96, v97 = v_u_2.toLocal(v93, p85 + p86 * v95)
        local v98 = v_u_4.R
        local v99 = math.max(v97, v98)
        local v100 = math.abs(v96) - v93.goalHalfWidth
        local v101 = math.max(0, v100)
        local v102 = v99 - v_u_3.GoalHeight
        local v103 = v101 + math.max(0, v102) + v95 * 0.002
        if v103 >= v88 then
            continue
        end
        v89 = v92.id
        v91 = v99
        v90 = v96
        v88 = v103
    end
    return v89, v90, v91
end
return v_u_4
