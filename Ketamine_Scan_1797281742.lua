local v_u_1 = game:GetService("MarketplaceService")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_3 = require(v2.Net)
local v4 = {}
local v_u_5 = false
local v_u_6 = 0
local v_u_7 = false
local function v_u_12() -- name: hook
    -- upvalues: (ref) v_u_7, (ref) v_u_5, (copy) v_u_3, (copy) v_u_1
    if not v_u_7 then
        v_u_7 = true
        local function v11() -- name: done
            -- upvalues: (ref) v_u_5, (ref) v_u_3
            if v_u_5 ~= false then
                v_u_5 = false
                local v_u_8 = false
                local function v10()
                    -- upvalues: (ref) v_u_3, (copy) v_u_8
                    local v9 = {
                        ["on"] = v_u_8
                    }
                    v_u_3.DuelInput:FireServer("partyBusy", v9)
                end
                pcall(v10)
            end
        end
        v_u_1.PromptProductPurchaseFinished:Connect(v11)
        v_u_1.PromptGamePassPurchaseFinished:Connect(v11)
        v_u_1.PromptPurchaseFinished:Connect(v11)
    end
end
function v4.done() -- name: done
    -- upvalues: (ref) v_u_6, (ref) v_u_5, (copy) v_u_3
    v_u_6 = 0
    if v_u_5 ~= false then
        v_u_5 = false
        local v_u_13 = false
        local function v15()
            -- upvalues: (ref) v_u_3, (copy) v_u_13
            local v14 = {
                ["on"] = v_u_13
            }
            v_u_3.DuelInput:FireServer("partyBusy", v14)
        end
        pcall(v15)
    end
end
function v4.prompt() -- name: prompt
    -- upvalues: (copy) v_u_12, (ref) v_u_5, (copy) v_u_3, (ref) v_u_6
    v_u_12()
    if v_u_5 ~= true then
        v_u_5 = true
        local v_u_16 = true
        local function v18()
            -- upvalues: (ref) v_u_3, (copy) v_u_16
            local v17 = {
                ["on"] = v_u_16
            }
            v_u_3.DuelInput:FireServer("partyBusy", v17)
        end
        pcall(v18)
    end
    v_u_6 = os.clock()
    local v_u_19 = v_u_6
    task.delay(90, function()
        -- upvalues: (ref) v_u_6, (copy) v_u_19, (ref) v_u_5, (ref) v_u_3
        if v_u_6 == v_u_19 then
            if v_u_5 == false then
                return
            end
            v_u_5 = false
            local v_u_20 = false
            local function v22()
                -- upvalues: (ref) v_u_3, (copy) v_u_20
                local v21 = {
                    ["on"] = v_u_20
                }
                v_u_3.DuelInput:FireServer("partyBusy", v21)
            end
            pcall(v22)
        end
    end)
end
return v4
