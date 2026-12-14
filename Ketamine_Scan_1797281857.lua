local v_u_1 = require(script.Parent.Config)
require(script.Parent.Shop)
local v_u_2 = require(script.Parent.Streak)
local v_u_26 = {
    ["on"] = function() -- name: on
        -- upvalues: (copy) v_u_1
        return v_u_1.Jobs.On == true
    end,
    ["def"] = function(p3) -- name: def
        -- upvalues: (copy) v_u_1
        for _, v4 in v_u_1.Jobs.List do
            if v4.id ~= p3 then
                continue
            end
            return v4
        end
        return nil
    end,
    ["newSave"] = function() -- name: newSave
        return {
            ["Day"] = -1,
            ["Paid"] = 0,
            ["Count"] = 0,
            ["Done"] = 0,
            ["Spins"] = 0,
            ["List"] = nil,
            ["List"] = {}
        }
    end,
    ["clean"] = function(p5) -- name: clean
        -- upvalues: (copy) v_u_26, (copy) v_u_1
        local v6 = v_u_26.newSave()
        if type(p5) ~= "table" then
            return v6
        end
        local v7 = p5.Day
        v6.Day = (type(v7) ~= "number" or v7 ~= v7) and -1 or v7
        local v8 = p5.Paid
        local v9 = (type(v8) ~= "number" or v8 ~= v8) and 0 or v8
        v6.Paid = math.max(0, v9)
        local v10 = p5.Count
        local v11 = (type(v10) ~= "number" or v10 ~= v10) and 0 or v10
        v6.Count = math.max(0, v11)
        local v12 = p5.Done
        local v13 = (type(v12) ~= "number" or v12 ~= v12) and 0 or v12
        v6.Done = math.max(0, v13)
        local v14 = p5.Spins
        local v15 = (type(v14) ~= "number" or v14 ~= v14) and 0 or v14
        local v16 = v_u_1.Jobs.MaxSpins
        v6.Spins = math.clamp(v15, 0, v16)
        local v17 = p5.List
        if type(v17) == "table" then
            for _, v18 in p5.List do
                if type(v18) ~= "table" then
                    continue
                end
                local v19 = v18.id
                if type(v19) ~= "string" or not v_u_26.def(v18.id) then
                    continue
                end
                local v20 = v6.List
                local v21 = {
                    ["id"] = v18.id
                }
                local v22 = v18.have
                local v23 = (type(v22) ~= "number" or v22 ~= v22) and 0 or v22
                v21.have = math.max(0, v23)
                local v24 = v18.played
                local v25 = (type(v24) ~= "number" or v24 ~= v24) and 0 or v24
                v21.played = math.max(0, v25)
                table.insert(v20, v21)
            end
        end
        return v6
    end
}
local function v_u_36(p27, p28, p29) -- name: draw
    -- upvalues: (copy) v_u_1
    local v30 = {}
    for _, v31 in v_u_1.Jobs.List do
        if v31.slot ~= p27 or p28[v31.id] or v31.powers and v_u_1.Powers.On ~= true then
            continue
        end
        local v32 = v31.id
        table.insert(v30, v32)
    end
    if #v30 == 0 then
        return nil
    end
    local v33 = p29() * #v30
    local v34 = math.floor(v33) + 1
    local v35 = #v30
    return v30[math.clamp(v34, 1, v35)]
end
function v_u_26.ensure(p37, p38, p39) -- name: ensure
    -- upvalues: (copy) v_u_26, (copy) v_u_1, (copy) v_u_36
    if p37.Day ~= p38 then
        p37.Day = p38
        p37.Paid = 0
    end
    local v40 = {}
    for _, v41 in p37.List do
        local v42 = v_u_26.def(v41.id)
        if not v42 or v42.powers and v_u_1.Powers.On ~= true then
            continue
        end
        v40[v42.slot] = v40[v42.slot] or v41
    end
    local v43
    if #p37.List == 0 then
        v43 = p37.Done == 0
    else
        v43 = false
    end
    p37.List = {}
    for _, v44 in v_u_1.Jobs.Slots do
        if not v40[v44] then
            continue
        end
        local v45 = p37.List
        local v46 = v40[v44]
        table.insert(v45, v46)
    end
    for _, v47 in v_u_1.Jobs.Slots do
        if v40[v47] then
            continue
        end
        local v48 = nil
        if v43 then
            for _, v49 in v_u_1.Jobs.Starter do
                local v50 = v_u_26.def(v49)
                if not v50 or v50.slot ~= v47 or v50.powers and v_u_1.Powers.On ~= true then
                    continue
                end
                v48 = v49
            end
        end
        if not v48 then
            local v51 = v_u_36
            local v52 = {}
            for _, v53 in p37.List do
                v52[v53.id] = true
            end
            v48 = v51(v47, v52, p39)
        end
        if not v48 then
            continue
        end
        local v54 = p37.List
        table.insert(v54, {
            ["id"] = nil,
            ["have"] = 0,
            ["played"] = 0,
            ["id"] = v48
        })
    end
    local v_u_55 = {}
    for v56, v57 in v_u_1.Jobs.Slots do
        v_u_55[v57] = v56
    end
    table.sort(p37.List, function(p58, p59)
        -- upvalues: (copy) v_u_55, (ref) v_u_26
        return (v_u_55[v_u_26.def(p58.id).slot] or 0) < (v_u_55[v_u_26.def(p59.id).slot] or 0)
    end)
    return p37
end
function v_u_26.facts(p60, p61, p62) -- name: facts
    local v63 = type(p60) ~= "table" and {} or p60
    local v64 = {
        ["played"] = 1,
        ["won"] = nil,
        ["saves"] = nil,
        ["goals"] = nil,
        ["fakes"] = nil,
        ["ankles"] = nil,
        ["volleyed"] = nil,
        ["powerGoals"] = nil,
        ["won"] = p62 and 1 or 0,
        ["saves"] = p61
    }
    local v65 = v63.netted
    v64.goals = (type(v65) ~= "number" or v65 ~= v65) and 0 or v65
    local v66 = v63.fakes
    v64.fakes = (type(v66) ~= "number" or v66 ~= v66) and 0 or v66
    local v67 = v63.ankles
    v64.ankles = (type(v67) ~= "number" or v67 ~= v67) and 0 or v67
    local v68 = v63.volleyed
    v64.volleyed = (type(v68) ~= "number" or v68 ~= v68) and 0 or v68
    local v69 = v63.powerGoals
    v64.powerGoals = (type(v69) ~= "number" or v69 ~= v69) and 0 or v69
    return v64
end
function v_u_26.payNow(p70, p71) -- name: payNow
    -- upvalues: (copy) v_u_1
    if p70.Paid < v_u_1.Jobs.Daily then
        return p71.coins
    else
        return v_u_1.Jobs.Flat
    end
end
function v_u_26.apply(p72, p73, p74, p75) -- name: apply
    -- upvalues: (copy) v_u_26, (copy) v_u_1, (copy) v_u_36
    local v76 = v_u_26.clean(p72.Jobs)
    p72.Jobs = v76
    v_u_26.ensure(v76, p74, p75)
    local v77 = {
        ["done"] = nil,
        ["swapped"] = nil,
        ["counted"] = false,
        ["done"] = {},
        ["swapped"] = {}
    }
    local v78 = p72.Matches
    if ((type(v78) ~= "number" or v78 ~= v78) and 0 or v78) <= 0 then
        return v77
    end
    v77.counted = true
    local v79 = v_u_1.Jobs
    for v80, v81 in v76.List do
        local v82 = v_u_26.def(v81.id)
        local v83 = v82.need
        local v84 = v81.have
        local v85 = p73[v82.stat] or 0
        local v86 = v84 + math.max(0, v85)
        v81.have = math.min(v83, v86)
        v81.played = v81.played + 1
        local v87 = nil
        local v88 = false
        if v81.have >= v82.need then
            v88 = true
            local v89 = v76.Paid < v79.Daily
            local v90
            if v89 then
                v90 = v82.coins
            else
                v90 = v79.Flat
            end
            local v91 = false
            if v89 then
                v76.Paid = v76.Paid + 1
                v76.Count = v76.Count + 1
                if v76.Count % v79.SpinEvery == 0 and v76.Spins < v79.MaxSpins then
                    v76.Spins = v76.Spins + 1
                    v91 = true
                end
            end
            v76.Done = v76.Done + 1
            local v92 = p72.Coins
            p72.Coins = ((type(v92) ~= "number" or v92 ~= v92) and 0 or v92) + v90
            local v93 = v77.done
            local v94 = {
                ["id"] = v81.id,
                ["coins"] = v90,
                ["spin"] = v91,
                ["matches"] = v81.played
            }
            table.insert(v93, v94)
            local v95 = v_u_36
            local v96 = v82.slot
            local v97 = {}
            for _, v98 in v76.List do
                v97[v98.id] = true
            end
            v87 = v95(v96, v97, p75)
        elseif v81.played >= v79.Swap and v81.have * 2 < v82.need then
            local v99 = v77.swapped
            local v100 = {
                ["id"] = v81.id,
                ["matches"] = v81.played
            }
            table.insert(v99, v100)
            local v101 = v_u_36
            local v102 = v82.slot
            local v103 = {}
            v88 = true
            for _, v104 in v76.List do
                v103[v104.id] = true
            end
            v87 = v101(v102, v103, p75)
        end
        if not v88 then
            continue
        end
        v76.List[v80] = {
            ["id"] = nil,
            ["have"] = 0,
            ["played"] = 0,
            ["id"] = v87 or v81.id
        }
    end
    return v77
end
function v_u_26.matchesLeft(p105) -- name: matchesLeft
    -- upvalues: (copy) v_u_26
    local v106 = v_u_26.def(p105.id)
    if not v106 then
        return (1 / 0)
    end
    local v107 = v106.need - p105.have
    if v107 <= 0 then
        return 0
    end
    local v108 = v106.per
    local v109 = v107 / math.max(v108, 0.001)
    return math.ceil(v109)
end
function v_u_26.leftWords(p110) -- name: leftWords
    -- upvalues: (copy) v_u_26
    local v111 = v_u_26.def(p110.id)
    local v112 = v111.need - p110.have
    local v113 = math.max(0, v112)
    if v111.need == 1 then
        return ("1 %*"):format(v111.noun[1])
    end
    local v114 = "%* more %*"
    local v115
    if v113 == 1 then
        v115 = v111.noun[1]
    else
        v115 = v111.noun[2]
    end
    return v114:format(v113, v115)
end
function v_u_26.nearest(p116) -- name: nearest
    -- upvalues: (copy) v_u_26
    local v117 = nil
    for _, v118 in p116.List do
        if v117 then
            local v119 = v_u_26.matchesLeft(v118)
            local v120 = v_u_26.matchesLeft(v117)
            if v119 >= v120 and (v119 ~= v120 or v_u_26.def(v118.id).coins <= v_u_26.def(v117.id).coins) then
                continue
            end
            v117 = v118
        else
            v117 = v118
        end
    end
    return v117
end
function v_u_26.line(p121, p122) -- name: line
    -- upvalues: (copy) v_u_26, (copy) v_u_1
    if not p122.counted then
        return nil
    end
    if #p122.done <= 0 then
        local v123 = v_u_26.nearest(p121)
        if not v123 or (p121.Paid >= v_u_1.Jobs.Daily or v_u_26.matchesLeft(v123) > 1) then
            return nil
        end
        local v124 = v_u_26.def(v123.id)
        return {
            ["kind"] = "near",
            ["text"] = nil,
            ["coins"] = nil,
            ["spin"] = false,
            ["text"] = ("%* \194\183 +%*"):format(v_u_26.leftWords(v123), v124.coins),
            ["coins"] = v124.coins
        }
    end
    local v125 = 0
    local v126 = false
    for _, v127 in p122.done do
        v125 = v125 + v127.coins
        v126 = v126 or v127.spin
    end
    local v128 = #p122.done == 1 and "Job done!" or ("%* jobs done!"):format(#p122.done)
    local v129 = {
        ["kind"] = "done",
        ["text"] = nil,
        ["coins"] = nil,
        ["spin"] = nil
    }
    local v130
    if v126 then
        v130 = ("%* +1 spin"):format(v128)
    else
        v130 = ("%* +%*"):format(v128, v125)
    end
    v129.text = v130
    v129.coins = v125
    v129.spin = v126
    return v129
end
function v_u_26.state(p131, p132) -- name: state
    -- upvalues: (copy) v_u_1, (copy) v_u_26
    if #p132.done > 0 then
        return "Done"
    end
    if p131.Paid >= v_u_1.Jobs.Daily then
        return "Capped"
    end
    local v133 = v_u_26.nearest(p131)
    return v133 and v_u_26.matchesLeft(v133) <= 1 and "Near" or "Far"
end
function v_u_26.wire(p134, p135) -- name: wire
    -- upvalues: (copy) v_u_1, (copy) v_u_26
    local v136 = v_u_1.Jobs
    local v137 = p135 ~= nil and p134.Day ~= p135 and 0 or p134.Paid
    local v138 = {}
    for _, v139 in p134.List do
        local v140 = v_u_26.def(v139.id)
        local v141 = {
            ["id"] = v139.id,
            ["words"] = v140.words,
            ["have"] = v139.have,
            ["need"] = v140.need
        }
        local v142
        if v137 < v136.Daily then
            v142 = v140.coins
        else
            v142 = v136.Flat
        end
        v141.coins = v142
        table.insert(v138, v141)
    end
    return {
        ["list"] = v138,
        ["paid"] = v137,
        ["daily"] = v136.Daily,
        ["flat"] = v136.Flat,
        ["spins"] = p134.Spins,
        ["toSpin"] = v136.SpinEvery - p134.Count % v136.SpinEvery
    }
end
function v_u_26.claimSpin(p143, p144, p145) -- name: claimSpin
    -- upvalues: (copy) v_u_26, (copy) v_u_2, (copy) v_u_1
    local v146 = v_u_26.clean(p143.Jobs)
    p143.Jobs = v146
    if v146.Spins <= 0 then
        return nil
    end
    v146.Spins = v146.Spins - 1
    local v147 = v_u_2.spinRoll(v_u_1.Jobs.SpinScale, p143.Owned, p144, p145)
    if v147.item then
        p143.Owned[v147.item] = true
    end
    local v148 = p143.Coins
    p143.Coins = ((type(v148) ~= "number" or v148 ~= v148) and 0 or v148) + v147.coins
    return v147
end
function v_u_26.finishOne(p149, p150, p151) -- name: finishOne
    -- upvalues: (copy) v_u_26
    local v152 = v_u_26.clean(p149.Jobs)
    p149.Jobs = v152
    v_u_26.ensure(v152, p150, p151)
    local v153 = v_u_26.nearest(v152)
    local v154 = {}
    local v155 = {}
    if v153 then
        local v156 = v_u_26.def(v153.id)
        v154[v156.stat] = v156.need - v153.have
    end
    for _, v157 in v152.List do
        v155[v157.id] = v157.played
        v157.played = 0
    end
    local v158 = p149.Matches
    local v159 = (type(v158) ~= "number" or v158 ~= v158) and 0 or v158
    p149.Matches = math.max(v159, 1)
    local v160 = v_u_26.apply(p149, v154, p150, p151)
    p149.Matches = v158
    for _, v161 in p149.Jobs.List do
        if not v155[v161.id] then
            continue
        end
        v161.played = v155[v161.id]
    end
    return v160
end
return v_u_26
