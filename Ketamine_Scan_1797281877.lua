local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.KeeperAnims)
local v_u_3 = v_u_1.Keeper
local v_u_92 = {
    ["person"] = function(p4) -- name: person
        -- upvalues: (copy) v_u_3
        local v5 = v_u_3.PersonReaches
        local v6
        if type(p4) == "string" and v5[p4] then
            v6 = v5[p4]
        else
            v6 = v5[v_u_3.PersonReach]
        end
        return v6 or v5.NOW
    end,
    ["standing"] = function(p7) -- name: standing
        -- upvalues: (copy) v_u_3
        return v_u_3.CatchRadius + (not p7 and 0 or p7.Side), v_u_3.StandReach + (not p7 and 0 or p7.Up)
    end,
    ["jump"] = function(p8) -- name: jump
        -- upvalues: (copy) v_u_3
        return v_u_3.CatchRadius + (not p8 and 0 or p8.Side), v_u_3.JumpReach
    end,
    ["diveTop"] = function(p9) -- name: diveTop
        -- upvalues: (copy) v_u_3
        return v_u_3.DiveReach + (not p9 and 0 or p9.Up)
    end,
    ["volleyKind"] = function(p10) -- name: volleyKind
        -- upvalues: (copy) v_u_1
        local v11 = v_u_1.Volley
        return v11.Top >= p10 and (p10 < v11.KneeTop and "knee" or (p10 < v11.LowTop and "low" or "high")) or nil
    end,
    ["volleyClip"] = function(p12, p13, p14, p15) -- name: volleyClip
        -- upvalues: (copy) v_u_2, (copy) v_u_1
        local v16
        if p12 == "high" then
            v16 = v_u_2.VolleyScissor
        elseif p12 == "knee" then
            v16 = v_u_2.VolleyKnee
        else
            v16 = v_u_2.VolleyWaist
        end
        local v17 = v16.markers.Contact
        if p14 <= p15 then
            local v18 = v17 + (p15 - p14)
            local v19 = v16.length
            return "swing", math.min(v18, v19), 1
        else
            local v20 = v_u_1.Volley.Coil[p12] or v17
            local v21 = math.min(v20, v17)
            if p14 - (v17 - v21) <= p15 then
                return "swing", v17 - (p14 - p15), 1
            elseif p15 < p13 then
                return "wait", 0, 0
            else
                local v22 = p15 - p13
                local v23 = math.min(v22, v21)
                local v24 = "coil"
                if v23 < v21 then
                    return v24, v23, 1
                else
                    return v24, v23, 0
                end
            end
        end
    end,
    ["volleySwingAt"] = function(p25, p26) -- name: volleySwingAt
        -- upvalues: (copy) v_u_2, (copy) v_u_1
        local v27
        if p25 == "high" then
            v27 = v_u_2.VolleyScissor
        elseif p25 == "knee" then
            v27 = v_u_2.VolleyKnee
        else
            v27 = v_u_2.VolleyWaist
        end
        local v28 = v27.markers.Contact
        local v29 = v_u_1.Volley.Coil[p25] or v28
        return p26 - (v28 - math.min(v29, v28))
    end,
    ["dive"] = function(p30, p31, p32) -- name: dive
        -- upvalues: (copy) v_u_3
        if p30 < v_u_3.DiveTime + 0.05 then
            local v33 = v_u_3.DiveCatchRadius + (not p32 and 0 or p32.Side)
            if p31 then
                return v33, v_u_3.HighDiveReach
            else
                return v33, v_u_3.DiveReach + (not p32 and 0 or p32.Up)
            end
        else
            local v34 = (p30 - v_u_3.DiveTime - v_u_3.DownLie) / (v_u_3.DownTime - v_u_3.DownLie)
            local v35 = math.clamp(v34, 0, 1)
            return v_u_3.DownCatchRadius + (not p32 and 0 or p32.Side), v_u_3.DownReach + (not p32 and 0 or p32.Up) + (v_u_3.StandReach - v_u_3.DownReach) * v35
        end
    end,
    ["slide"] = function(p36) -- name: slide
        local v37 = math.clamp(p36, 0, 1)
        return 1 - (1 - v37) * (1 - v37)
    end,
    ["segX"] = function(p38, p39) -- name: segX
        -- upvalues: (copy) v_u_92
        if p39 < p38.t0 and p38.pre then
            return v_u_92.segX(p38.pre, p39)
        end
        if p38.pose == "path" then
            return v_u_92.pathX(p38.pts, p39)
        end
        if p38.dur <= 0 then
            return p38.x1
        end
        local v40 = (p39 - p38.t0) / p38.dur
        local v41 = math.clamp(v40, 0, 1)
        if p38.pose == "dive" then
            v41 = v_u_92.slide(v41)
        end
        return p38.x0 + (p38.x1 - p38.x0) * v41
    end,
    ["pathX"] = function(p42, p43) -- name: pathX
        local v44 = #p42
        if v44 < 2 then
            return 0
        end
        if p43 <= p42[1] then
            return p42[2]
        end
        for v45 = 3, v44 - 1, 2 do
            local v46 = p42[v45]
            if p43 >= v46 then
                continue
            end
            local v47 = p42[v45 - 2]
            local v48 = p42[v45 - 1]
            local v49 = p42[v45 + 1]
            local v50 = v47 >= v46 and 1 or (p43 - v47) / (v46 - v47)
            return v48 + (v49 - v48) * v50
        end
        return p42[v44]
    end,
    ["pathSpeed"] = function(p51) -- name: pathSpeed
        local v52 = 0
        for v53 = 3, #p51 - 1, 2 do
            local v54 = p51[v53] - p51[v53 - 2]
            if v54 <= 0 then
                continue
            end
            local v55 = p51[v53 + 1] - p51[v53 - 1]
            local v56 = math.abs(v55) / v54
            v52 = math.max(v52, v56)
        end
        return v52
    end,
    ["slideTime"] = function(p57) -- name: slideTime
        -- upvalues: (copy) v_u_3
        local v58 = p57 / v_u_3.DiveDistance
        local v59 = math.clamp(v58, 0, 1)
        local v60 = v_u_3.DiveTime
        local v61 = 1 - v59
        return v60 * (1 - math.sqrt(v61))
    end,
    ["highLift"] = function(p62) -- name: highLift
        -- upvalues: (copy) v_u_3
        local v63 = p62 / v_u_3.DiveTime
        local v64 = math.clamp(v63, 0, 1)
        local v65 = v_u_3.HighDiveLift
        local v66 = 3.141592653589793 * v64
        return v65 * math.sin(v66)
    end,
    ["LiftSettle"] = v_u_2.CatchHangLeft.markers.Landed * v_u_3.CatchHangTime / v_u_2.CatchHangLeft.length,
    ["liftSettle"] = function(p67) -- name: liftSettle
        -- upvalues: (copy) v_u_3, (copy) v_u_92
        if p67 < v_u_3.HangBy then
            return v_u_92.LiftSettle
        end
        local v68 = v_u_3.DiveTime - p67
        return math.max(v68, 0.08)
    end,
    ["liftAfterCatch"] = function(p69, p70, p71) -- name: liftAfterCatch
        -- upvalues: (copy) v_u_92
        local v72 = p70 / (p71 or v_u_92.LiftSettle)
        local v73 = math.clamp(v72, 0, 1)
        return p69 * (1 - v73 * v73 * (3 - v73 * 2))
    end,
    ["jumpLift"] = function(p74) -- name: jumpLift
        -- upvalues: (copy) v_u_3
        local v75 = p74 / v_u_3.JumpTime
        local v76 = math.clamp(v75, 0, 1)
        local v77 = v_u_3.JumpHeight
        local v78 = 3.141592653589793 * v76
        return v77 * math.sin(v78)
    end,
    ["diveStop"] = function(p79, p80) -- name: diveStop
        -- upvalues: (copy) v_u_3
        if p79 == nil or p79 <= 0 then
            return v_u_3.DiveDistance
        end
        local v81
        if p80 then
            v81 = v_u_3.HighDiveHands
        else
            v81 = v_u_3.DiveHands
        end
        local v82 = p79 - v81
        local v83 = v_u_3.DiveMin
        local v84 = v_u_3.DiveDistance
        return math.clamp(v82, v83, v84)
    end,
    ["saveLands"] = function(p85) -- name: saveLands
        -- upvalues: (copy) v_u_2
        if p85 == "hang" then
            return v_u_2.CatchHangLeft.markers.Landed
        else
            return p85 ~= "low" and 0 or v_u_2.CatchLowLeft.markers.Landed
        end
    end,
    ["diveCatch"] = function(p86, p87) -- name: diveCatch
        -- upvalues: (copy) v_u_3
        return p86 < v_u_3.HangBy and (p87 < v_u_3.LowCatch and "low" or "hang") or (p86 < v_u_3.DiveTime + 0.05 and "low" or (p86 < v_u_3.DiveTime + v_u_3.DownLie and "lying" or nil))
    end,
    ["catchDown"] = function(p88, p89) -- name: catchDown
        -- upvalues: (copy) v_u_92, (copy) v_u_3, (copy) v_u_2
        local v90 = v_u_92.diveCatch(p88, p89)
        if not v90 then
            return 0
        end
        if v90 == "hang" then
            return v_u_3.CatchHangTime
        end
        local v91 = v_u_2.CatchLowLeft
        return v_u_3.CatchLowTime * (1 - (v90 ~= "lying" and 0 or v91.markers.Landed / v91.length))
    end
}
return v_u_92
