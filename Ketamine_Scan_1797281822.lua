local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.BotAim)
local v_u_3 = require(script.Parent.Heat)
local v_u_4 = require(script.Parent.Shot)
local v_u_5 = v_u_1.StandIn.Mirror
local v_u_154 = {
    ["tally"] = function() -- name: tally
        return {
            ["aSum"] = 0,
            ["aN"] = 0,
            ["kSum"] = 0,
            ["kN"] = 0,
            ["placeSum"] = 0,
            ["placeN"] = 0,
            ["bites"] = 0,
            ["faked"] = 0
        }
    end,
    ["hardness"] = function(p6, p7, p8) -- name: hardness
        -- upvalues: (copy) v_u_2, (copy) v_u_5
        local v9 = p6 - p7
        local v10 = math.abs(v9) / v_u_2.cover(p8)
        local v11 = v_u_5.ReadTop
        return math.clamp(v10, 0, v11)
    end,
    ["shot"] = function(p12, p13, p14, p15, p16) -- name: shot
        -- upvalues: (copy) v_u_4, (copy) v_u_154, (copy) v_u_5
        local v17
        if v_u_4.scores(p16) then
            local v18 = v_u_154.hardness
            local v19 = -v_u_5.KeeperFrom
            local v20 = v_u_5.KeeperFrom
            v17 = v18(p13, math.clamp(p14, v19, v20), p15)
        else
            v17 = 0
        end
        p12.aSum = p12.aSum + v17
        p12.aN = p12.aN + 1
    end,
    ["expected"] = function(p21, p22, p23) -- name: expected
        -- upvalues: (copy) v_u_5, (copy) v_u_3
        local v24 = v_u_5.Expect
        local v25 = p21 - p22
        local v26 = math.abs(v25)
        local v27 = v24.Save[#v24.Save]
        for v28, v29 in v24.Upto do
            if v26 > v29 then
                continue
            end
            v27 = v24.Save[v28]
        end
        if v_u_3.flight(p23) < v24.FastUnder then
            v27 = v27 * v24.Fast
        end
        return v27
    end,
    ["faced"] = function(p30, p31, p32, p33, p34, p35, p36) -- name: faced
        -- upvalues: (copy) v_u_154
        local v37 = v_u_154.expected(p31, p32, p33)
        p30.kSum = p30.kSum + ((p34 and 1 or 0) - v37)
        p30.kN = p30.kN + 1
        p30.placeSum = p30.placeSum + math.abs(p32)
        p30.placeN = p30.placeN + 1
        if p35 then
            p30.faked = p30.faked + 1
            if p36 then
                p30.bites = p30.bites + 1
            end
        end
    end,
    ["fresh"] = function() -- name: fresh
        -- upvalues: (copy) v_u_5
        local v38 = v_u_5.Prior
        return {
            ["A"] = nil,
            ["K"] = nil,
            ["place"] = nil,
            ["bite"] = nil,
            ["nA"] = nil,
            ["nK"] = nil,
            ["nP"] = nil,
            ["nB"] = nil,
            ["adj"] = 0,
            ["reads"] = 0,
            ["A"] = v38.A,
            ["K"] = v38.K,
            ["place"] = v38.place,
            ["bite"] = v38.bite,
            ["nA"] = v38.n,
            ["nK"] = v38.n,
            ["nP"] = v38.n,
            ["nB"] = v38.n
        }
    end,
    ["clean"] = function(p39) -- name: clean
        -- upvalues: (copy) v_u_154
        local v40 = v_u_154.fresh()
        if type(p39) ~= "table" then
            return v40
        end
        for v41, _ in v40 do
            local v42 = p39[v41]
            if type(v42) ~= "number" or v42 ~= v42 then
                continue
            end
            v40[v41] = v42
        end
        return v40
    end,
    ["cleanLast"] = function(p43) -- name: cleanLast
        -- upvalues: (copy) v_u_5
        local v44 = {}
        if type(p43) == "table" then
            for _, v45 in p43 do
                if type(v45) ~= "table" then
                    continue
                end
                local v46 = v45.won
                if type(v46) ~= "boolean" then
                    continue
                end
                local v47 = v45.target
                if type(v47) ~= "number" then
                    continue
                end
                local v48 = {
                    ["won"] = v45.won,
                    ["target"] = v45.target
                }
                table.insert(v44, v48)
            end
        end
        while #v44 > v_u_5.Last.Keep do
            table.remove(v44, 1)
        end
        return v44
    end,
    ["apply"] = function(p49, p50, p51) -- name: apply
        -- upvalues: (copy) v_u_5
        local v52 = not p51 and 1 or v_u_5.StandInWeight
        local v53 = v_u_5.Range
        local v54 = table.clone(p49)
        if p50.aN > 0 then
            local v55 = p49.A
            local v56 = p49.nA
            local v57 = p50.aSum / p50.aN
            local v58 = p50.aN * v52
            local v59 = v53.A
            if v58 > 0 then
                local v60 = v_u_5.Cap
                local v61 = math.min(v56, v60)
                local v62 = v58 / (v61 + v58)
                local v63 = v55 + (v57 - v55) * v62
                local v64 = v59[1]
                local v65 = v59[2]
                v55 = math.clamp(v63, v64, v65)
                local v66 = v61 + v58
                local v67 = v_u_5.Cap
                v56 = math.min(v66, v67)
            end
            v54.A = v55
            v54.nA = v56
        end
        if p50.kN > 0 then
            local v68 = p49.K
            local v69 = p49.nK
            local v70 = p50.kSum / p50.kN + 0.5
            local v71 = p50.kN * v52
            local v72 = v53.K
            if v71 > 0 then
                local v73 = v_u_5.Cap
                local v74 = math.min(v69, v73)
                local v75 = v71 / (v74 + v71)
                local v76 = v68 + (v70 - v68) * v75
                local v77 = v72[1]
                local v78 = v72[2]
                v68 = math.clamp(v76, v77, v78)
                local v79 = v74 + v71
                local v80 = v_u_5.Cap
                v69 = math.min(v79, v80)
            end
            v54.K = v68
            v54.nK = v69
        end
        if p50.placeN > 0 then
            local v81 = p49.place
            local v82 = p49.nP
            local v83 = p50.placeSum / p50.placeN
            local v84 = p50.placeN * v52
            local v85 = v53.place
            if v84 > 0 then
                local v86 = v_u_5.Cap
                local v87 = math.min(v82, v86)
                local v88 = v84 / (v87 + v84)
                local v89 = v81 + (v83 - v81) * v88
                local v90 = v85[1]
                local v91 = v85[2]
                v81 = math.clamp(v89, v90, v91)
                local v92 = v87 + v84
                local v93 = v_u_5.Cap
                v82 = math.min(v92, v93)
            end
            v54.place = v81
            v54.nP = v82
        end
        if p50.faked > 0 then
            local v94 = p49.bite
            local v95 = p49.nB
            local v96 = p50.bites / p50.faked
            local v97 = p50.faked * v52
            local v98 = v53.bite
            if v97 > 0 then
                local v99 = v_u_5.Cap
                local v100 = math.min(v95, v99)
                local v101 = v97 / (v100 + v97)
                local v102 = v94 + (v96 - v94) * v101
                local v103 = v98[1]
                local v104 = v98[2]
                v94 = math.clamp(v102, v103, v104)
                local v105 = v100 + v97
                local v106 = v_u_5.Cap
                v95 = math.min(v105, v106)
            end
            v54.bite = v94
            v54.nB = v95
        end
        if p50.aN + p50.kN > 0 then
            v54.reads = v54.reads + 1
        end
        return v54
    end,
    ["even"] = function(p107) -- name: even
        -- upvalues: (copy) v_u_5
        local v108 = v_u_5.Even
        local v109 = v108.From + v108.A * (p107.A - v108.A0) + v108.K * (p107.K - v108.K0)
        local v110 = v108.Top
        return math.clamp(v109, 0, v110)
    end,
    ["live"] = function(p111) -- name: live
        -- upvalues: (copy) v_u_5, (copy) v_u_1
        local v112 = v_u_5.Live
        local v113 = v_u_1.StandIn.TopLevel
        if not v112.On then
            return math.clamp(p111, 0, v113)
        end
        local v114 = v_u_1.Fair
        local v115 = v114.Map and v114.Map.NoPool
        if v115 then
            local v116 = v_u_1.Powers.On
            if v116 then
                v116 = v_u_1.Powers.Pool.On
            end
            v115 = not v116
        end
        local v117
        if v114.On and v114.Map then
            if v115 then
                v117 = v114.Map.NoPool
            else
                v117 = v114.Map.Points
            end
        else
            v117 = v112.Points
        end
        local v118 = v117[1][1]
        local v119 = math.max(p111, v118)
        for v120 = 2, #v117 do
            local v121 = v117[v120 - 1]
            local v122 = v117[v120]
            if v119 > v122[1] and v120 ~= #v117 then
                continue
            end
            local v123 = v121[2] + (v122[2] - v121[2]) * (v119 - v121[1]) / (v122[1] - v121[1])
            return math.clamp(v123, 0, v113)
        end
        local v124 = v117[1][2]
        return math.clamp(v124, 0, v113)
    end,
    ["target"] = function(p125, p126, p127) -- name: target
        -- upvalues: (copy) v_u_5
        local v128 = v_u_5.Ramp
        local v129 = math.floor(p125) + 1
        local v130 = #v128
        local v131 = v128[math.clamp(v129, 1, v130)]
        if p127 then
            return math.max(v131, p127)
        end
        if (p126 or 0) >= v_u_5.Cushion.Losses then
            local v132 = v_u_5.Cushion.Target
            v131 = math.max(v131, v132)
        end
        return v131
    end,
    ["handicap"] = function(p133) -- name: handicap
        -- upvalues: (copy) v_u_5
        local v134 = v_u_5.Handicap
        if p133 <= v134[1][1] then
            return v134[1][2]
        end
        for v135 = 2, #v134 do
            local v136 = v134[v135 - 1]
            local v137 = v134[v135]
            if p133 > v137[1] then
                continue
            end
            return v136[2] + (v137[2] - v136[2]) * (p133 - v136[1]) / (v137[1] - v136[1])
        end
        return v134[#v134][2]
    end,
    ["correct"] = function(p138, p139) -- name: correct
        -- upvalues: (copy) v_u_5
        local v140 = v_u_5.Last
        local v141 = 0
        for _, v142 in p139 do
            v141 = v141 + ((v142.won and 1 or 0) - v142.target)
        end
        if v140.Over <= v141 then
            local v143 = p138 + v140.Step
            local v144 = -v140.Max
            local v145 = v140.Max
            return math.clamp(v143, v144, v145), {}
        end
        if v141 > -v140.Over then
            return p138, p139
        end
        local v146 = p138 - v140.Step
        local v147 = -v140.Max
        local v148 = v140.Max
        return math.clamp(v146, v147, v148), {}
    end,
    ["record"] = function(p149, p150, p151, p152) -- name: record
        -- upvalues: (copy) v_u_5, (copy) v_u_154
        local v153 = table.clone(p150)
        table.insert(v153, {
            ["won"] = p151,
            ["target"] = p152
        })
        while #v153 > v_u_5.Last.Keep do
            table.remove(v153, 1)
        end
        return v_u_154.correct(p149, v153)
    end
}
local function v_u_160(p155) -- name: liveScale
    -- upvalues: (copy) v_u_5
    local v156 = v_u_5.Live.Scale
    if p155 <= v156[1][1] then
        return v156[1][2]
    end
    for v157 = 2, #v156 do
        local v158 = v156[v157 - 1]
        local v159 = v156[v157]
        if p155 > v159[1] then
            continue
        end
        return v158[2] + (v159[2] - v158[2]) * (p155 - v158[1]) / (v159[1] - v158[1])
    end
    return v156[#v156][2]
end
function v_u_154.level(p161, p162, p163, p164) -- name: level
    -- upvalues: (copy) v_u_154, (copy) v_u_1, (copy) v_u_5, (copy) v_u_160
    local v165 = v_u_154.target(p162, p163, p164)
    local v166 = v_u_1.StandIn.TopLevel
    if v_u_5.Live.On then
        local v167 = v_u_154.live(v_u_154.even(p161))
        local v168 = v167 + v_u_154.handicap(v165) * v_u_160(v167) + p161.adj
        return math.clamp(v168, 0, v166), v165
    else
        local v169 = v_u_154.even(p161)
        local v170 = math.min(v169, 1) + v_u_154.handicap(v165) + p161.adj
        return math.clamp(v170, 0, v166), v165
    end
end
function v_u_154.mateLevel(p171) -- name: mateLevel
    -- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_154
    local v172 = v_u_1.StandIn.TopLevel
    if v_u_5.Live.On then
        local v173 = v_u_154.live(v_u_154.even(p171)) + p171.adj
        return math.clamp(v173, 0, v172)
    end
    local v174 = v_u_154.even(p171)
    local v175 = math.min(v174, 1) + p171.adj
    return math.clamp(v175, 0, v172)
end
function v_u_154.nudge(p176, p177, p178, p179, p180) -- name: nudge
    -- upvalues: (copy) v_u_5, (copy) v_u_154, (copy) v_u_1
    local v181 = v_u_5.Nudge
    if p178.aN + p178.kN < v181.From then
        return p176
    end
    local v182 = v_u_154.apply(p177, p178, p179)
    local v183 = (v_u_154.even(v182) - v_u_154.even(p177)) * v181.Rate + (p180 or 0) * v181.Noise
    local v184 = -v181.Max
    local v185 = v181.Max
    local v186 = p176 + math.clamp(v183, v184, v185)
    local v187 = v_u_1.StandIn.TopLevel
    return math.clamp(v186, 0, v187)
end
return v_u_154
