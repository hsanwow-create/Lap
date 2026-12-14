local v_u_1 = require(script.Parent.Config)
local v_u_25 = {
    ["on"] = function() -- name: on
        -- upvalues: (copy) v_u_1
        return v_u_1.Fair.On == true
    end,
    ["protects"] = function() -- name: protects
        -- upvalues: (copy) v_u_1
        return v_u_1.Fair.On == true
    end,
    ["isNew"] = function(p2) -- name: isNew
        -- upvalues: (copy) v_u_1
        return type(p2) ~= "number" and true or p2 < v_u_1.Fair.Protect.Matches
    end,
    ["mayPair"] = function(p3, p4, p5) -- name: mayPair
        -- upvalues: (copy) v_u_25, (copy) v_u_1
        if not v_u_25.protects() then
            return true
        end
        local v6 = v_u_1.Fair.Protect.HubWait
        return p5 and (v6 and v6 <= p5) and true or v_u_25.isNew(p3) == v_u_25.isNew(p4)
    end,
    ["botMayPower"] = function(p7, p8, p9) -- name: botMayPower
        -- upvalues: (copy) v_u_25, (copy) v_u_1
        if v_u_25.on() then
            local v10 = v_u_1.Fair.BotPower
            if v10.PerMatch and v10.PerMatch <= p7 then
                return false
            else
                return (not v10.AheadBy or p8 - p9 < v10.AheadBy) and true or false
            end
        else
            return true
        end
    end,
    ["softShare"] = function() -- name: softShare
        -- upvalues: (copy) v_u_25, (copy) v_u_1
        return v_u_25.on() and (v_u_1.Fair.BotPower.Soft.Share or 0) or 0
    end,
    ["softInset"] = function(p11) -- name: softInset
        -- upvalues: (copy) v_u_25, (copy) v_u_1
        local v12 = v_u_25.softShare()
        if v12 <= 0 or v12 <= p11 then
            return nil
        end
        local v13 = v_u_1.Fair.BotPower.Soft
        return {
            ["In"] = v13.In,
            ["Down"] = v13.Down
        }
    end,
    ["mirrorReadsPower"] = function() -- name: mirrorReadsPower
        -- upvalues: (copy) v_u_25, (copy) v_u_1
        local v14 = v_u_25.on()
        if v14 then
            v14 = v_u_1.Fair.MirrorSkipsPower
        end
        return not v14
    end,
    ["word"] = function(p15, p16) -- name: word
        -- upvalues: (copy) v_u_25
        local v17 = v_u_25.isNew(p15) and "New" or "Open"
        if v_u_25.protects() then
            if p16 then
                return ("%* (kept apart)"):format(v17)
            else
                return v17
            end
        else
            return ("%* (rule off)"):format(v17)
        end
    end,
    ["scoreWord"] = function(p18, p19) -- name: scoreWord
        local v20 = p18 - p19
        return v20 > 0 and "Ahead" or (v20 == 0 and "Level" or (v20 == -1 and "Behind 1" or "Behind 2+"))
    end,
    ["clockWord"] = function(p21, p22) -- name: clockWord
        -- upvalues: (copy) v_u_1
        local v23 = p22 or v_u_1.Duel.MatchTime
        if p21 <= 0 then
            return "Intro"
        end
        if v23 <= p21 then
            return "Golden goal"
        end
        local v24 = v23 / 3
        return p21 < v24 and "First third" or (p21 < 2 * v24 and "Middle third" or "Last third")
    end
}
return v_u_25
