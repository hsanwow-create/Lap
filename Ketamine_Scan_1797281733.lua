local v1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v3 = { "DuelEvent", "DuelInput", "ShopEvent" }
local v4 = { "ShopRequest" }
local v_u_5 = {}
local v6
if v1:IsServer() then
    v6 = Instance.new("Folder")
    v6.Name = "Remotes"
    for _, v7 in v3 do
        local v8 = Instance.new("RemoteEvent")
        v8.Name = v7
        v8.Parent = v6
    end
    for _, v9 in v4 do
        local v10 = Instance.new("RemoteFunction")
        v10.Name = v9
        v10.Parent = v6
    end
    v6.Parent = v2
else
    v6 = v2:WaitForChild("Remotes")
end
v_u_5.DuelEvent = v6:WaitForChild("DuelEvent")
v_u_5.DuelInput = v6:WaitForChild("DuelInput")
v_u_5.ShopEvent = v6:WaitForChild("ShopEvent")
v_u_5.ShopRequest = v6:WaitForChild("ShopRequest")
function v_u_5.castTo(p11, p12, p13, p14) -- name: castTo
    -- upvalues: (copy) v_u_5
    for _, v15 in p11 do
        v_u_5.DuelEvent:FireClient(v15, p12, p13, p14)
    end
end
return v_u_5
