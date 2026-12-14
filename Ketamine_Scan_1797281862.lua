local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Heat)
local v_u_93 = {
    ["VERBS"] = {
        ["heat"] = true,
        ["hold"] = true,
        ["hide"] = true,
        ["reach"] = true,
        ["cool"] = true,
        ["dive"] = true
    },
    ["rows"] = function() -- name: rows
        -- upvalues: (copy) v_u_1
        return v_u_1.Powers.Pool.List
    end,
    ["get"] = function(p3) -- name: get
        -- upvalues: (copy) v_u_1
        if type(p3) ~= "string" then
            return nil
        end
        for _, v4 in v_u_1.Powers.Pool.List do
            if v4.id ~= p3 then
                continue
            end
            return v4
        end
        return nil
    end,
    ["starter"] = function() -- name: starter
        -- upvalues: (copy) v_u_1
        return v_u_1.Powers.Pool.Starter
    end,
    ["isShot"] = function(p5) -- name: isShot
        -- upvalues: (copy) v_u_93
        local v6 = v_u_93.get(p5)
        local v7
        if v6 == nil then
            v7 = false
        else
            v7 = v6.kind == "shot"
        end
        return v7
    end,
    ["isSave"] = function(p8) -- name: isSave
        -- upvalues: (copy) v_u_93
        local v9 = v_u_93.get(p8)
        local v10
        if v9 == nil then
            v10 = false
        else
            v10 = v9.kind == "save"
        end
        return v10
    end,
    ["aimed"] = function(p11) -- name: aimed
        -- upvalues: (copy) v_u_93
        local v12 = v_u_93.get(p11)
        local v13
        if v12 == nil or v12.kind ~= "shot" then
            v13 = false
        else
            v13 = v12.shape == "aimed"
        end
        return v13
    end,
    ["earned"] = function(p14, p15) -- name: earned
        -- upvalues: (copy) v_u_1
        local v16 = {}
        for _, v17 in v_u_1.Powers.Pool.List do
            local v18 = v17.earn or {}
            local v19 = not (v17.held or v17.sold)
            if v19 then
                if v18.level == nil or (p14 or 0) >= v18.level then
                    v19 = v18.trophies == nil and true or (p15 or 0) >= v18.trophies
                else
                    v19 = false
                end
            end
            if not v19 and v17.id ~= v_u_1.Powers.Pool.Starter then
                continue
            end
            local v20 = v17.id
            table.insert(v16, v20)
        end
        return v16
    end,
    ["owned"] = function(p21, p22, p23) -- name: owned
        -- upvalues: (copy) v_u_93, (copy) v_u_1
        local v24 = {}
        if type(p21) == "table" then
            for _, v25 in p21 do
                if type(v25) ~= "string" then
                    continue
                end
                v24[v25] = true
            end
        end
        for _, v26 in v_u_93.earned(p22, p23) do
            v24[v26] = true
        end
        local v27 = {}
        for _, v28 in v_u_1.Powers.Pool.List do
            if not v24[v28.id] then
                continue
            end
            local v29 = v28.id
            table.insert(v27, v29)
        end
        return v27
    end,
    ["forSale"] = function(p30) -- name: forSale
        -- upvalues: (copy) v_u_93
        local v31 = v_u_93.get(p30)
        local v32
        if v31 == nil or v31.sold ~= true then
            v32 = false
        else
            v32 = not v31.held
        end
        return v32
    end,
    ["shown"] = function() -- name: shown
        -- upvalues: (copy) v_u_1
        local v33 = {}
        for _, v34 in v_u_1.Powers.Pool.List do
            if v34.held then
                continue
            end
            table.insert(v33, v34)
        end
        return v33
    end,
    ["all"] = function() -- name: all
        -- upvalues: (copy) v_u_1
        local v35 = {}
        for _, v36 in v_u_1.Powers.Pool.List do
            local v37 = v36.id
            table.insert(v35, v37)
        end
        return v35
    end,
    ["standIn"] = function(p38, p39, p40, p41) -- name: standIn
        -- upvalues: (copy) v_u_1, (copy) v_u_93
        local v42 = v_u_1.Powers.Pool.StandInShop
        if v42 and (v42.Every >= 1 and ((p39 or 0) >= v42.Level and (p41 == nil or p41 >= v42.Level))) then
            local v43 = {}
            for _, v44 in v_u_1.Powers.Pool.List do
                if not v44.sold or v44.held then
                    continue
                end
                local v45 = v44.id
                table.insert(v43, v45)
            end
            local v46 = math.floor(p38 or 0)
            local v47 = ((math.abs(v46) + 104729) % 2147483646 + 1) * 48271 % 2147483647 * 48271 % 2147483647
            if #v43 == 0 or v47 % v42.Every ~= 0 then
                return v_u_93.owned(nil, p39, p40)
            else
                return v_u_93.owned({ v43[v47 // v42.Every % #v43 + 1] }, p39, p40)
            end
        else
            return v_u_93.owned(nil, p39, p40)
        end
    end,
    ["wire"] = function(p48) -- name: wire
        return table.concat(p48, ",")
    end,
    ["parse"] = function(p49) -- name: parse
        -- upvalues: (copy) v_u_93
        local v50 = {}
        if type(p49) ~= "string" then
            return v50
        end
        for v51 in string.gmatch(p49, "[^,]+") do
            if not v_u_93.get(v51) or table.find(v50, v51) then
                continue
            end
            table.insert(v50, v51)
        end
        return v50
    end,
    ["draw"] = function(p52, p53, p54) -- name: draw
        -- upvalues: (copy) v_u_93
        local v55 = {}
        for _, v56 in p52 do
            if v56 == p53 or not v_u_93.get(v56) then
                continue
            end
            table.insert(v55, v56)
        end
        local v57 = v_u_93.get(p53)
        local v58
        if v57 then
            v58 = {}
            for _, v59 in v55 do
                if v_u_93.get(v59).kind == v57.kind then
                    continue
                end
                table.insert(v58, v59)
            end
            if #v58 <= 0 then
                v58 = v55
            end
        else
            v58 = v55
        end
        if #v58 == 0 then
            if #p52 > 0 and v_u_93.get(p52[1]) then
                return p52[1]
            else
                return nil
            end
        else
            local v60
            if p54 then
                v60 = p54(#v58)
            else
                v60 = math.random(#v58)
            end
            local v61 = #v58
            return v58[math.clamp(v60, 1, v61)]
        end
    end,
    ["heatAfter"] = function(p62, p63) -- name: heatAfter
        -- upvalues: (copy) v_u_93, (copy) v_u_2
        local v64 = v_u_93.get(p62)
        if v64 then
            v64 = v64.verbs.heat
        end
        if v64 == "cap" then
            return v_u_2.cap()
        end
        if type(v64) ~= "number" then
            return p63
        end
        local v65 = p63 + v64
        local v66 = v_u_2.cap
        return math.clamp(v65, 0, v66())
    end,
    ["cooled"] = function(p67, p68) -- name: cooled
        -- upvalues: (copy) v_u_93
        local v69 = v_u_93.get(p67)
        if v69 then
            v69 = v69.verbs.cool
        end
        if type(v69) ~= "number" then
            return p68
        end
        local v70 = p68 - v69
        return math.max(v70, 0)
    end,
    ["reachOf"] = function(p71) -- name: reachOf
        -- upvalues: (copy) v_u_93
        local v72 = v_u_93.get(p71)
        return v72 and v72.verbs.reach or nil
    end,
    ["plus"] = function(p73, p74) -- name: plus
        -- upvalues: (copy) v_u_93
        local v75 = v_u_93.reachOf(p74)
        return v75 and {
            ["Side"] = (not p73 and 0 or p73.Side) + v75.Side,
            ["Up"] = (not p73 and 0 or p73.Up) + v75.Up
        } or p73
    end,
    ["iceUntil"] = function(p76, p77) -- name: iceUntil
        -- upvalues: (copy) v_u_93
        local v78 = v_u_93.get(p76)
        if v78 then
            v78 = v78.verbs.hold
        end
        if type(v78) == "number" and type(p77) == "table" then
            local v79 = p77.t0
            if type(v79) == "number" then
                return p77.t0 + v78
            end
        end
        return nil
    end,
    ["hidden"] = function(p80, p81, p82) -- name: hidden
        -- upvalues: (copy) v_u_93
        local v83 = v_u_93.get(p80)
        if v83 then
            v83 = v83.verbs.hide
        end
        if v83 and type(p81) == "table" then
            local v84 = p81.t0
            if type(v84) == "number" then
                local v85 = p81.flight
                if type(v85) == "number" and p81.flight > 0 then
                    local v86 = (p82 - p81.t0) / p81.flight
                    local v87 = v83.Ramp
                    local v88 = math.max(v87, 0.001)
                    local v89 = (v86 - v83.From) / v88
                    local v90 = math.clamp(v89, 0, 1)
                    local v91 = (v83.To - v86) / v88
                    local v92 = math.clamp(v91, 0, 1)
                    return math.min(v90, v92)
                end
            end
        end
        return 0
    end
}
return v_u_93
