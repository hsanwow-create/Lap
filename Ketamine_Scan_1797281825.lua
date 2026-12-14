local v1 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v2 = require(v1.Config)
local v_u_3 = require(script.Parent.RealFx)
local v4 = v2.RealHits
local v5 = v4.Volley
local v6 = v4.Catch
v_u_3.define("hitCatch", v6.Pieces, {
    ["Width"] = v6.Width,
    ["Cap"] = v6.Cap
})
local v7 = v4.Fake
v_u_3.define("hitFake", v7.Pieces, {
    ["Width"] = v7.Width,
    ["Cap"] = v7.Cap
})
local v8 = v4.Wood
v_u_3.define("hitWood", v8.Pieces, {
    ["Width"] = v8.Width,
    ["Cap"] = v8.Cap
})
local v9 = v5.Base
local v10 = v5.High
local v11 = table.clone(v9)
local function v18(p12) -- name: mirrored
    local v13 = {}
    for v14, v15 in p12 do
        local v16 = v15.Dir
        if v16 and v16[3] then
            local v17 = table.clone(v15)
            v17.Dir = { v16[1], v16[2], -v16[3] }
            v13[v14] = v17
        else
            v13[v14] = v15
        end
    end
    return v13
end
local v19 = {}
for _, v20 in v10 do
    table.insert(v11, v20)
end
v_u_3.define("hitHigh", v11 or v5.Pieces, {
    ["Width"] = v5.Width,
    ["Cap"] = v5.Cap
})
local v21 = v5.Base
local v22 = v18(v5.High)
local v23 = table.clone(v21)
for _, v24 in v22 do
    table.insert(v23, v24)
end
v_u_3.define("hitHighFlip", v23 or v5.Pieces, {
    ["Width"] = v5.Width,
    ["Cap"] = v5.Cap
})
local v25 = v5.Base
local v26 = v5.Low
local v27 = table.clone(v25)
for _, v28 in v26 do
    table.insert(v27, v28)
end
v_u_3.define("hitLow", v27 or v5.Pieces, {
    ["Width"] = v5.Width,
    ["Cap"] = v5.Cap
})
local v29 = v5.Base
local v30 = v5.Knee
local v31 = table.clone(v29)
for _, v32 in v30 do
    table.insert(v31, v32)
end
v_u_3.define("hitKnee", v31 or v5.Pieces, {
    ["Width"] = v5.Width,
    ["Cap"] = v5.Cap
})
local v33 = v4.Dust
v_u_3.define("hitDust", v33.Pieces, {
    ["Width"] = v33.Width,
    ["Cap"] = v33.Cap
})
local v_u_34 = {
    ["catch"] = "hitCatch",
    ["fake"] = "hitFake",
    ["wood"] = "hitWood",
    ["high"] = "hitHigh",
    ["low"] = "hitLow",
    ["knee"] = "hitKnee",
    ["dust"] = "hitDust"
}
local v_u_35 = {
    ["wood"] = true,
    ["dust"] = true
}
function v19.play(p36, p37, p38, p39) -- name: play
    -- upvalues: (copy) v_u_34, (copy) v_u_35, (copy) v_u_3
    local v40 = p39 or {}
    local v41 = v_u_34[p36]
    local v42 = p36 == "high" and math.random() < 0.5 and "hitHighFlip" or v41
    local v43 = (v40.scale or 1) * (v_u_35[p36] and 1 or v_u_3.tierScale(p38))
    v_u_3.play(v42, p37, v40.dir or Vector3.new(0, 0, 0), v_u_35[p36] and 0 or p38, v43)
end
function v19.preload() -- name: preload
    -- upvalues: (copy) v_u_34, (copy) v_u_3
    local v44 = {}
    for _, v45 in v_u_34 do
        table.insert(v44, v45)
    end
    table.insert(v44, "hitHighFlip")
    v_u_3.preload(v44)
end
return v19
