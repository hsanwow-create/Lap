local v1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Shop)
local v_u_3 = v1.Streak
local v_u_48 = {
    ["newSave"] = function() -- name: newSave
        return {
            ["Count"] = 0,
            ["Last"] = -1,
            ["SaveDay"] = -1,
            ["Best"] = 0,
            ["Fixes"] = 0,
            ["Credit"] = 0,
            ["SpinDay"] = -1,
            ["SpinScale"] = 0,
            ["BonusDay"] = -1
        }
    end,
    ["reconcile"] = function(p4) -- name: reconcile
        -- upvalues: (copy) v_u_48
        local v5 = p4.Streak
        if type(v5) == "table" then
            local v6 = v5.Count
            local v7 = (type(v6) ~= "number" or v6 ~= v6) and 0 or v6
            local v8 = math.floor(v7)
            v5.Count = math.max(0, v8)
            local v9 = v5.Last
            v5.Last = (type(v9) ~= "number" or v9 ~= v9) and -1 or v9
            local v10 = v5.SaveDay
            v5.SaveDay = (type(v10) ~= "number" or v10 ~= v10) and -1 or v10
            local v11 = v5.Best
            local v12 = (type(v11) ~= "number" or v11 ~= v11) and 0 or v11
            local v13 = v5.Count
            v5.Best = math.max(v12, v13)
            local v14 = v5.Fixes
            v5.Fixes = (type(v14) ~= "number" or v14 ~= v14) and 0 or v14
            local v15 = v5.Credit
            local v16 = (type(v15) ~= "number" or v15 ~= v15) and 0 or v15
            v5.Credit = math.max(0, v16)
            local v17 = v5.SpinDay
            v5.SpinDay = (type(v17) ~= "number" or v17 ~= v17) and -1 or v17
            local v18 = v5.SpinScale
            local v19 = (type(v18) ~= "number" or v18 ~= v18) and 0 or v18
            v5.SpinScale = math.max(0, v19)
            local v20 = v5.BonusDay
            v5.BonusDay = (type(v20) ~= "number" or v20 ~= v20) and -1 or v20
        else
            p4.Streak = v_u_48.newSave()
        end
    end,
    ["saveFree"] = function(p21, p22) -- name: saveFree
        -- upvalues: (copy) v_u_3
        return p21.SaveDay < 0 and true or p22 - p21.SaveDay >= v_u_3.SaveEvery
    end,
    ["state"] = function(p23, p24) -- name: state
        -- upvalues: (copy) v_u_48, (copy) v_u_3
        if p23.Last < 0 or p23.Count <= 0 then
            return {
                ["kind"] = "new",
                ["count"] = 0,
                ["next"] = 1,
                ["missed"] = 0,
                ["fixLeft"] = 0
            }
        end
        local v25 = p24 - p23.Last
        if v25 <= 0 then
            return {
                ["kind"] = "claimed",
                ["count"] = nil,
                ["next"] = nil,
                ["missed"] = 0,
                ["fixLeft"] = 0,
                ["count"] = p23.Count,
                ["next"] = p23.Count + 1
            }
        end
        local v26 = v25 - 1
        return v26 == 0 and {
            ["kind"] = "ready",
            ["count"] = nil,
            ["next"] = nil,
            ["missed"] = 0,
            ["fixLeft"] = 0,
            ["count"] = p23.Count,
            ["next"] = p23.Count + 1
        } or (v26 == 1 and v_u_48.saveFree(p23, p24) and {
            ["kind"] = "saved",
            ["count"] = nil,
            ["next"] = nil,
            ["missed"] = 1,
            ["fixLeft"] = 0,
            ["count"] = p23.Count,
            ["next"] = p23.Count + 1
        } or (p23.Count >= v_u_3.FixMin and v26 <= v_u_3.FixDays + 1 and {
            ["kind"] = "broken",
            ["count"] = nil,
            ["next"] = nil,
            ["missed"] = nil,
            ["fixLeft"] = nil,
            ["count"] = p23.Count,
            ["next"] = p23.Count + 1,
            ["missed"] = v26,
            ["fixLeft"] = v_u_3.FixDays + 2 - v26
        } or {
            ["kind"] = "lost",
            ["count"] = nil,
            ["next"] = 1,
            ["missed"] = nil,
            ["fixLeft"] = 0,
            ["count"] = p23.Count,
            ["missed"] = v26
        }))
    end,
    ["weekDay"] = function(p27) -- name: weekDay
        return (p27 - 1) % 7 + 1, (p27 - 1) // 7
    end,
    ["flame"] = function(p28) -- name: flame
        -- upvalues: (copy) v_u_3
        for _, v29 in v_u_3.Flame do
            if p28 > v29.upTo then
                continue
            end
            return v29.colour
        end
        return v_u_3.Flame[#v_u_3.Flame].colour
    end,
    ["flameTones"] = function(p30, p31) -- name: flameTones
        -- upvalues: (copy) v_u_3
        if p31 then
            return v_u_3.FlameOut.colour, v_u_3.FlameOut.tongue, nil
        end
        local v32 = v_u_3.Flame[#v_u_3.Flame]
        for _, v33 in v_u_3.Flame do
            if p30 > v33.upTo then
                continue
            end
            v32 = v33
        end
        return v32.colour, v32.tongue, v32.core
    end,
    ["prizeFor"] = function(p34, p35, p36) -- name: prizeFor
        -- upvalues: (copy) v_u_48, (copy) v_u_3, (copy) v_u_2
        local v37, v38 = v_u_48.weekDay(p34)
        local v39 = v_u_3.Prizes[v37]
        local v40 = v39.spin or v39.coins
        if not v40 then
            if v39.pack then
                local v41 = v_u_2.pack(v39.pack)
                return v41 and (not v_u_2.packComplete(v41, p35) and (not p36 or v_u_2.packReady(v41, p36))) and {
                    ["coins"] = 0,
                    ["pack"] = nil,
                    ["pack"] = v39.pack
                } or {
                    ["coins"] = v_u_3.PackCoins
                }
            end
            for _, v42 in v_u_3.Day7Items do
                if not v_u_2.item(v42) or p35[v42] then
                    continue
                end
                return {
                    ["coins"] = 0,
                    ["item"] = nil,
                    ["item"] = v42
                }
            end
            for _, v43 in v_u_2.Extras do
                if v43.only ~= "gift" or p35[v43.id] then
                    continue
                end
                return {
                    ["coins"] = 0,
                    ["item"] = nil,
                    ["item"] = v43.id
                }
            end
            return {
                ["coins"] = v_u_3.Day7Coins
            }
        end
        local v44 = v_u_3.WeekCoins
        local v45 = v_u_3.MaxWeeks
        local v46 = v40 * (1 + v44 * math.min(v38, v45)) / 5 + 0.5
        local v47 = math.floor(v46) * 5
        return v39.spin and v_u_3.Spin.On and {
            ["coins"] = 0,
            ["spin"] = nil,
            ["spin"] = v47
        } or {
            ["coins"] = v47
        }
    end
}
local v_u_49 = v_u_3.Spin
local v_u_50 = v1.Shop.Packs
function v_u_48.spinPool(p51, p52) -- name: spinPool
    -- upvalues: (copy) v_u_50, (copy) v_u_2
    local v53 = {}
    for _, v54 in v_u_50.List do
        local v55 = v_u_2.pack(v54.id)
        if not v55 then
            continue
        end
        for _, v56 in v_u_2.packPool(v55) do
            if v56.rarity ~= p51 or p52 ~= nil and not p52(v56) then
                continue
            end
            table.insert(v53, v56)
        end
    end
    return v53
end
function v_u_48.spinOdds(p57, p58, p59) -- name: spinOdds
    -- upvalues: (copy) v_u_49, (copy) v_u_48, (copy) v_u_50
    local v60 = {}
    for _, v61 in v_u_49.Coins do
        local v62 = {
            ["rarity"] = "Coins",
            ["pct"] = nil,
            ["coins"] = nil,
            ["pct"] = v61[2]
        }
        local v63 = p57 * v61[1] / 5 + 0.5
        local v64 = math.floor(v63) * 5
        v62.coins = math.max(5, v64)
        table.insert(v60, v62)
    end
    for _, v65 in v_u_49.Items do
        local v66 = v65[1]
        local v67 = {}
        for _, v68 in v_u_48.spinPool(v66, p59) do
            if p58[v68.id] then
                continue
            end
            local v69 = v68.id
            table.insert(v67, v69)
        end
        if #v67 > 0 then
            local v70 = {
                ["rarity"] = nil,
                ["pct"] = nil,
                ["coins"] = 0,
                ["items"] = nil,
                ["rarity"] = v66,
                ["pct"] = v65[2],
                ["items"] = v67
            }
            table.insert(v60, v70)
        else
            local v71 = true
            for _, v72 in v_u_48.spinPool(v66) do
                if not v71 then
                    continue
                end
                v71 = p58[v72.id] == true
            end
            if v71 then
                local v73 = {
                    ["rarity"] = nil,
                    ["pct"] = nil,
                    ["coins"] = nil,
                    ["done"] = true,
                    ["rarity"] = v66,
                    ["pct"] = v65[2],
                    ["coins"] = v_u_50.Payout[v66]
                }
                table.insert(v60, v73)
            else
                local v74 = {
                    ["rarity"] = "Coins",
                    ["pct"] = nil,
                    ["coins"] = nil,
                    ["pct"] = v65[2]
                }
                local v75 = p57 * 1 / 5 + 0.5
                local v76 = math.floor(v75) * 5
                v74.coins = math.max(5, v76)
                table.insert(v60, v74)
            end
        end
    end
    return v60
end
function v_u_48.spinRoll(p77, p78, p79, p80) -- name: spinRoll
    -- upvalues: (copy) v_u_48
    local v81 = v_u_48.spinOdds(p77, p78, p80)
    local v82 = p79() * 100
    local v83 = v81[#v81]
    for _, v84 in v81 do
        if v82 < v84.pct then
            v83 = v84
            break
        end
        v82 = v82 - v84.pct
    end
    local v85 = v83.items
    if v83.rarity == "Coins" or (not v85 or #v85 == 0) then
        return {
            ["rarity"] = v83.rarity,
            ["coins"] = v83.coins
        }
    end
    local v86 = p79() * #v85
    local v87 = math.floor(v86) + 1
    local v88 = #v85
    local v89 = math.clamp(v87, 1, v88)
    return {
        ["rarity"] = nil,
        ["item"] = nil,
        ["coins"] = 0,
        ["rarity"] = v83.rarity,
        ["item"] = v85[v89]
    }
end
function v_u_48.bonusDue(p90, p91) -- name: bonusDue
    -- upvalues: (copy) v_u_49
    local v92 = v_u_49.On
    if v92 then
        if p90.SpinDay == p91 then
            v92 = p90.BonusDay ~= p91
        else
            v92 = false
        end
    end
    return v92
end
function v_u_48.bonusPay(p93, p94) -- name: bonusPay
    -- upvalues: (copy) v_u_48, (copy) v_u_49
    local v95 = p93.Streak
    local v96 = v_u_48.bonusDue(v95, p94)
    p93.Coins = p93.Coins + v_u_49.Bought
    if v96 then
        v95.BonusDay = p94
    end
    return v_u_49.Bought
end
function v_u_48.prizeWords(p97) -- name: prizeWords
    -- upvalues: (copy) v_u_2
    if p97.spin and (p97.coins == 0 and not p97.item) then
        return "free spin"
    end
    if p97.pack then
        local v98 = v_u_2.pack(p97.pack)
        return "free " .. (not v98 and "pack" or v98.name)
    end
    if not p97.item then
        return ("%* coins"):format(p97.coins)
    end
    local v99 = v_u_2.item(p97.item)
    return not v99 and "prize" or v99.name
end
function v_u_48.claim(p100, p101, p102, p103, p104) -- name: claim
    -- upvalues: (copy) v_u_48, (copy) v_u_2
    local v105 = p100.Streak
    local v106 = v_u_48.state(v105, p101)
    if v106.kind == "claimed" then
        return nil, "claimed"
    end
    local v107 = false
    local v108 = false
    if v106.kind == "broken" then
        if p102 then
            v105.Count = 0
        else
            if v105.Credit <= 0 then
                return nil, "broken"
            end
            v105.Credit = v105.Credit - 1
            v108 = true
        end
    elseif v106.kind == "saved" then
        v105.SaveDay = p101
        v107 = true
    elseif v106.kind == "new" or v106.kind == "lost" then
        v105.Count = 0
    end
    v105.Count = v105.Count + 1
    v105.Last = p101
    local v109 = v105.Best
    local v110 = v105.Count
    v105.Best = math.max(v109, v110)
    local v111 = v_u_48.prizeFor(v105.Count, p100.Owned, p104)
    local v112 = nil
    local v113
    if v111.spin then
        v113 = v_u_48.spinRoll(v111.spin, p100.Owned, p103, p104)
        local v114 = v111.spin
        v105.SpinDay = p101
        v105.SpinScale = v114
        v111 = {
            ["coins"] = v113.coins,
            ["item"] = v113.item,
            ["spin"] = v111.spin
        }
    else
        v113 = nil
    end
    if v111.pack then
        local v115 = v_u_2.pack(v111.pack)
        if v115 then
            v112 = v_u_2.packOpen(p100, v115, 1, p103, false)
        end
    elseif v111.item then
        p100.Owned[v111.item] = true
    end
    p100.Coins = p100.Coins + v111.coins
    return {
        ["day"] = v105.Count,
        ["saved"] = v107,
        ["fixed"] = v108,
        ["prize"] = v111,
        ["rolls"] = v112,
        ["spin"] = v113
    }, nil
end
function v_u_48.fix(p116, p117) -- name: fix
    -- upvalues: (copy) v_u_48
    p116.Fixes = p116.Fixes + 1
    if v_u_48.state(p116, p117).kind == "broken" then
        p116.Last = p117 - 1
        return "fixed"
    else
        p116.Credit = p116.Credit + 1
        return "credit"
    end
end
function v_u_48.untilNext(p118) -- name: untilNext
    -- upvalues: (copy) v_u_2
    return v_u_2.dayLeft(p118)
end
return v_u_48
