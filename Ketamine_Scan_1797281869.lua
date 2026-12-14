local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Shop)
local v_u_32 = {
    ["season"] = function(p3) -- name: season
        -- upvalues: (copy) v_u_1
        local v4 = v_u_1.KeeperPass.Season
        if v_u_1.KeeperPass.On == true and (v4.Starts <= p3 and p3 < v4.Ends) then
            return v4
        else
            return nil
        end
    end,
    ["left"] = function(p5) -- name: left
        -- upvalues: (copy) v_u_1, (copy) v_u_32
        local v6 = v_u_1.KeeperPass.Season
        return not v_u_32.season(p5) and 0 or v6.Ends - p5
    end,
    ["leftWords"] = function(p7) -- name: leftWords
        -- upvalues: (copy) v_u_32
        local v8 = v_u_32.left(p7)
        if v8 <= 0 then
            return "Ended"
        end
        if v8 >= 172800 then
            local v9 = v8 / 86400
            return ("%* days left"):format((math.floor(v9)))
        end
        if v8 >= 7200 then
            local v10 = v8 / 3600
            return ("%* h left"):format((math.floor(v10)))
        end
        local v11 = v8 / 60
        local v12 = math.floor(v11)
        return ("%* min left"):format((math.max(1, v12)))
    end,
    ["newSave"] = function() -- name: newSave
        -- upvalues: (copy) v_u_1
        return {
            ["Season"] = nil,
            ["Tier"] = 0,
            ["Day"] = -1,
            ["Free"] = 0,
            ["Paid"] = 0,
            ["Premium"] = false,
            ["Seen"] = 0,
            ["Season"] = v_u_1.KeeperPass.Season.Id
        }
    end,
    ["clean"] = function(p13) -- name: clean
        -- upvalues: (copy) v_u_1, (copy) v_u_32
        if type(p13) ~= "table" or p13.Season ~= v_u_1.KeeperPass.Season.Id then
            return v_u_32.newSave()
        end
        local v14 = v_u_1.KeeperPass.Tiers
        local v15 = {
            ["Season"] = p13.Season
        }
        local v16 = p13.Tier
        local v17 = (type(v16) ~= "number" or v16 ~= v16) and 0 or v16
        local v18 = math.floor(v17)
        v15.Tier = math.clamp(v18, 0, v14)
        local v19 = p13.Day
        v15.Day = (type(v19) ~= "number" or v19 ~= v19) and -1 or v19
        local v20 = p13.Free
        local v21 = (type(v20) ~= "number" or v20 ~= v20) and 0 or v20
        local v22 = math.floor(v21)
        v15.Free = math.clamp(v22, 0, v14)
        local v23 = p13.Paid
        local v24 = (type(v23) ~= "number" or v23 ~= v23) and 0 or v23
        local v25 = math.floor(v24)
        v15.Paid = math.clamp(v25, 0, v14)
        v15.Premium = p13.Premium == true
        local v26 = p13.Seen
        local v27 = (type(v26) ~= "number" or v26 ~= v26) and 0 or v26
        local v28 = math.floor(v27)
        v15.Seen = math.clamp(v28, 0, v14)
        return v15
    end,
    ["reward"] = function(p29, p30) -- name: reward
        -- upvalues: (copy) v_u_1
        local v31
        if p29 == "free" then
            v31 = v_u_1.KeeperPass.Free
        else
            v31 = v_u_1.KeeperPass.Premium
        end
        return v31[p30]
    end
}
local function v_u_48(p33, p34, p35) -- name: pay
    -- upvalues: (copy) v_u_32, (copy) v_u_2, (copy) v_u_1
    local v36 = v_u_32.reward(p34, p35) or {}
    local v37 = {
        ["tier"] = nil,
        ["track"] = nil,
        ["coins"] = 0,
        ["tier"] = p35,
        ["track"] = p34
    }
    if v36.item and v_u_2.item(v36.item) then
        local v38, v39 = v_u_2.reward(p33, v36.item)
        v37.item = v36.item
        v37.swapped = not v38
        v37.coins = v39
    end
    if v36.spin and p34 == "free" then
        local v40 = v_u_1.Jobs
        local v41 = p33.Jobs
        if type(v41) == "table" then
            local v42 = p33.Jobs.Spins
            local v43 = (type(v42) ~= "number" or v42 ~= v42) and 0 or v42
            local v44 = p33.Jobs
            local v45 = v40.MaxSpins
            local v46 = v43 + v36.spin
            v44.Spins = math.min(v45, v46)
            v37.spin = p33.Jobs.Spins - v43
        end
    end
    if v36.coins then
        v37.coins = v37.coins + v36.coins
    end
    local v47 = p33.Coins
    p33.Coins = ((type(v47) ~= "number" or v47 ~= v47) and 0 or v47) + v37.coins
    return v37
end
function v_u_32.settle(p49) -- name: settle
    -- upvalues: (copy) v_u_32, (copy) v_u_48
    local v50 = v_u_32.clean(p49.Pass)
    p49.Pass = v50
    local v51 = {}
    for v52 = v50.Free + 1, v50.Tier do
        local v53 = v_u_48(p49, "free", v52)
        table.insert(v51, v53)
    end
    local v54 = v50.Free
    local v55 = v50.Tier
    v50.Free = math.max(v54, v55)
    if v50.Premium then
        for v56 = v50.Paid + 1, v50.Tier do
            local v57 = v_u_48(p49, "premium", v56)
            table.insert(v51, v57)
        end
        local v58 = v50.Paid
        local v59 = v50.Tier
        v50.Paid = math.max(v58, v59)
    end
    table.sort(v51, function(p60, p61)
        if p60.tier ~= p61.tier then
            return p60.tier < p61.tier
        end
        local v62
        if p60.track == "free" then
            v62 = p61.track == "premium"
        else
            v62 = false
        end
        return v62
    end)
    return v51
end
function v_u_32.join(p63, p64) -- name: join
    -- upvalues: (copy) v_u_32
    if not v_u_32.season(p64) then
        return {}
    end
    local v65 = v_u_32.clean(p63.Pass)
    p63.Pass = v65
    if v65.Tier < 1 then
        v65.Tier = 1
    end
    return v_u_32.settle(p63)
end
function v_u_32.afterJobs(p66, p67, p68) -- name: afterJobs
    -- upvalues: (copy) v_u_32, (copy) v_u_1
    if v_u_32.season(p67) then
        local v69 = p66.Jobs
        if type(v69) == "table" then
            local v70 = v_u_32.clean(p66.Pass)
            p66.Pass = v70
            local v71 = p66.Jobs
            if v70.Tier < 1 then
                v70.Tier = 1
            end
            local v72 = nil
            local v73 = v71.Day
            if ((type(v73) ~= "number" or v73 ~= v73) and -1 or v73) == p68 then
                local v74 = v71.Paid
                if ((type(v74) ~= "number" or v74 ~= v74) and 0 or v74) >= v_u_1.Jobs.Daily and (v70.Day ~= p68 and v70.Tier < v_u_1.KeeperPass.Tiers) then
                    v70.Tier = v70.Tier + 1
                    v70.Day = p68
                    v72 = v70.Tier
                end
            end
            return v72, v_u_32.settle(p66)
        end
    end
    return nil, {}
end
function v_u_32.premium(p75, p76) -- name: premium
    -- upvalues: (copy) v_u_32
    local v77 = v_u_32.clean(p75.Pass)
    p75.Pass = v77
    if v77.Premium then
        return {}
    end
    v77.Premium = true
    if v_u_32.season(p76) and v77.Tier < 1 then
        v77.Tier = 1
    end
    return v_u_32.settle(p75)
end
function v_u_32.seen(p78) -- name: seen
    -- upvalues: (copy) v_u_32
    local v79 = v_u_32.clean(p78.Pass)
    p78.Pass = v79
    v79.Seen = v79.Tier
end
function v_u_32.wire(p80, p81, p82) -- name: wire
    -- upvalues: (copy) v_u_32, (copy) v_u_1
    local v83 = v_u_32.season(p81)
    if not v83 then
        return nil
    end
    local v84 = v_u_32.clean(p80.Pass)
    local v85 = p80.Jobs
    local v86
    if type(v85) == "table" then
        local v87 = v85.Day
        if ((type(v87) ~= "number" or v87 ~= v87) and -1 or v87) == p82 then
            local v88 = v85.Paid
            v86 = (type(v88) ~= "number" or v88 ~= v88) and 0 or v88
        else
            v86 = 0
        end
    else
        v86 = 0
    end
    local v89 = {
        ["name"] = v83.Name,
        ["ends"] = v83.Ends,
        ["tier"] = v84.Tier,
        ["tiers"] = v_u_1.KeeperPass.Tiers,
        ["premium"] = v84.Premium
    }
    local v90 = v84.Tier - v84.Seen
    v89.new = math.max(0, v90)
    local v91 = v_u_1.Jobs.Daily
    v89.today = math.min(v86, v91)
    v89.daily = v_u_1.Jobs.Daily
    v89.doneToday = v84.Day == p82
    v89.free = v_u_1.KeeperPass.Free
    v89.paid = v_u_1.KeeperPass.Premium
    return v89
end
function v_u_32.words(p92) -- name: words
    -- upvalues: (copy) v_u_2
    if p92 then
        if p92.item then
            local v93 = v_u_2.item(p92.item)
            if v93 then
                return v93.name
            else
                return p92.item
            end
        else
            return p92.spin and "Spin" or ("+%*"):format(p92.coins or 0)
        end
    else
        return ""
    end
end
return v_u_32
