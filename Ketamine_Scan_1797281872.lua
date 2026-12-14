local v_u_56 = {
    ["Arc"] = {
        ["Big"] = 96,
        ["BigR"] = 12,
        ["BigB"] = 22,
        ["Small"] = 64,
        ["SmallR"] = 26,
        ["SmallB"] = 145
    },
    ["Pad"] = 24,
    ["StickRight"] = 0.3,
    ["StickTop"] = 0.7,
    ["Margin"] = 26,
    ["zones"] = function(p1, p2, p3) -- name: zones
        -- upvalues: (copy) v_u_56
        local v4 = v_u_56.Arc
        local v5 = v_u_56.Pad
        local v6 = p2.x1 - v4.BigR * p3
        local _ = p2.y1 - v4.BigB * p3
        local v7 = p2.x1 - v4.SmallR * p3
        local v8 = p2.y1 - v4.SmallB * p3
        local v9 = v6 - v4.Big * p3
        local v10 = v7 - v4.Small * p3
        return {
            {
                ["x0"] = math.min(v9, v10) - v5,
                ["y0"] = v8 - v4.Small * p3 - v5,
                ["x1"] = p1.X,
                ["y1"] = p1.Y
            },
            {
                ["x0"] = 0,
                ["y0"] = nil,
                ["x1"] = nil,
                ["y1"] = nil,
                ["y0"] = p1.Y * v_u_56.StickTop,
                ["x1"] = p1.X * v_u_56.StickRight,
                ["y1"] = p1.Y
            }
        }
    end,
    ["save"] = function(p11, p12) -- name: save
        -- upvalues: (copy) v_u_56
        local v13 = v_u_56.Arc
        local v14 = p11.x1 - v13.BigR * p12
        local v15 = p11.y1 - v13.BigB * p12
        return {
            ["x0"] = v14 - v13.Big * p12,
            ["y0"] = v15 - v13.Big * p12,
            ["x1"] = v14,
            ["y1"] = v15
        }
    end,
    ["inside"] = function(p16, p17) -- name: inside
        local v18
        if p17.X >= p16.x0 and (p17.X <= p16.x1 and p17.Y >= p16.y0) then
            v18 = p17.Y <= p16.y1
        else
            v18 = false
        end
        return v18
    end,
    ["hidden"] = function(p19, p20, p21, p22) -- name: hidden
        -- upvalues: (copy) v_u_56
        if p20 or (p19.X < 0 or (p19.Y < 0 or (p19.X > p21.X or p19.Y > p21.Y))) then
            return true
        end
        for _, v23 in p22 do
            if not v_u_56.inside(v23, p19) then
                continue
            end
            return true
        end
        return false
    end,
    ["place"] = function(p24, p25, p26, p27) -- name: place
        -- upvalues: (copy) v_u_56
        if v_u_56.hidden(p24, p25, p26, p27) then
            local v28 = p26 / 2
            if p25 then
                p24 = v28 - (p24 - v28) * 1000
            end
            local v29 = v_u_56.Margin
            local v30 = Vector2.new
            local v31 = p24.X
            local v32 = p26.X - v29
            local v33 = math.clamp(v31, v29, v32)
            local v34 = p24.Y
            local v35 = p26.Y - v29
            local v36 = v30(v33, (math.clamp(v34, v29, v35)))
            for _, v37 in p27 do
                if not v_u_56.inside(v37, v36) then
                    continue
                end
                if v37.x1 >= p26.X then
                    v36 = Vector2.new(v37.x0 - v29, v36.Y)
                else
                    v36 = Vector2.new(v37.x1 + v29, v36.Y)
                end
            end
            local v38 = p24 - v36
            if v38.Magnitude > 0.001 then
                return v36, v38.Unit
            else
                return v36, Vector2.new(0, 1)
            end
        else
            return nil, nil
        end
    end,
    ["project"] = function(p39, p40, p41, p42, p43) -- name: project
        local v44 = p40.Unit
        local v45 = v44:Cross(Vector3.new(0, 1, 0)).Unit
        local v46 = v45:Cross(v44)
        local v47 = p43 - p39
        local v48 = v47:Dot(v44)
        local v49 = p41 / 2
        local v50 = math.rad(v49)
        local v51 = math.tan(v50)
        local v52 = p42.X / p42.Y
        local v53 = math.abs(v48) < 1e-6 and 1e-6 or v48
        local v54 = v47:Dot(v45) / (v53 * v51 * v52)
        local v55 = v47:Dot(v46) / (v53 * v51)
        return Vector2.new(p42.X / 2 * (1 + v54), p42.Y / 2 * (1 - v55)), v48 <= 0
    end
}
return v_u_56
