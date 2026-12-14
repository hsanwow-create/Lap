local script = game:GetService("Players")["1_jek2"]
local v1 = time()
local v_u_2
if game:IsLoaded() then
    v_u_2 = v1
else
    v_u_2 = nil
end
if not v_u_2 then
    game.Loaded:Once(function()
        -- upvalues: (ref) v_u_2
        v_u_2 = time()
    end)
end
game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui").ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor
local v_u_3 = game:GetService("ReplicatedStorage")
local v_u_4 = require(v_u_3:WaitForChild("Shared"):WaitForChild("Net"))
local v_u_5 = script.Parent
v_u_4.DuelInput:FireServer("hello", {
    ["t"] = v1,
    ["platform"] = (function() -- name: platform
        local v6 = game:GetService("UserInputService")
        if not v6.TouchEnabled or v6.KeyboardEnabled then
            return v6.GamepadEnabled and not (v6.KeyboardEnabled or v6.MouseEnabled) and "Console" or "PC"
        end
        local v7 = workspace.CurrentCamera
        local v8
        if v7 then
            v8 = v7.ViewportSize
        else
            v8 = Vector2.new(1000, 1000)
        end
        local v9 = v8.X
        local v10 = v8.Y
        return math.min(v9, v10) < 600 and "Phone" or "Tablet"
    end)()
})
require(v_u_5.Pad).start()
require(v_u_5.State).start()
local v11 = require(v_u_5.Camera)
local v12 = require(v_u_5.View)
local v13 = require(v_u_5.Control)
v11.beforeFrame = v13.beforeCamera
v11.afterFrame = v13.afterCamera
v11.viewTurn = v13.viewTurn
v11.start()
require(v_u_5.ArenaLight).start()
require(v_u_5.ArenaReady).start()
v12.aimInfo = v13.aimInfo
v12.reticleOn = v13.reticleOn
v12.reticlePoint = v13.reticlePoint
v12.shotState = v13.shotState
v12.start()
v13.start()
require(v_u_5.FirstCard).start()
require(v_u_5.Hud).start()
require(v_u_5.Lineup).start()
require(v_u_5.PadMenus).start()
require(v_u_5.LeaveConfirm).start()
require(v_u_5.CatchFx).start()
require(v_u_5.StrikeFx).start()
require(v_u_5.GoalCam).start()
require(v_u_5.VolleyFx).start()
require(v_u_5.PowerFx).start()
require(v_u_5.Sfx).start()
v_u_4.DuelInput:FireServer("ready", {})
local v14 = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen")
if v14 then
    v14:SetAttribute("Ready", true)
end
pcall(function()
    -- upvalues: (copy) v_u_4
    local v_u_15 = game:GetService("Players").LocalPlayer
    local v_u_16
    if v_u_15.GameplayPaused then
        v_u_16 = time()
    else
        v_u_16 = nil
    end
    v_u_15:GetPropertyChangedSignal("GameplayPaused"):Connect(function()
        -- upvalues: (copy) v_u_15, (ref) v_u_16, (ref) v_u_4
        if v_u_15.GameplayPaused then
            v_u_16 = time()
        elseif v_u_16 then
            v_u_4.DuelInput:FireServer("paused", {
                ["s"] = time() - v_u_16
            })
            v_u_16 = nil
        end
    end)
end)
task.spawn(function()
    -- upvalues: (copy) v_u_3, (ref) v_u_2, (copy) v_u_4
    local v17 = game:GetService("ContentProvider")
    local v18 = require(v_u_3.Shared.Config).Analytics
    local v19 = v17.RequestQueueSize
    local v20 = time()
    local v21 = 0
    local v22 = -1
    while time() - v20 < v18.AssetWait do
        if v17.RequestQueueSize == 0 then
            v21 = v21 + 1
            if v21 >= 3 then
                v22 = time() - 0.5
                break
            end
        else
            v21 = 0
        end
        task.wait(0.25)
    end
    if not (v_u_2 or game:IsLoaded()) then
        game.Loaded:Wait()
    end
    v_u_4.DuelInput:FireServer("loadInfo", {
        ["game"] = v_u_2 or time(),
        ["assets"] = v22,
        ["queue"] = v19
    })
end)
local v23 = game:GetService("Players")
local v24 = game:GetService("UserInputService")
local v_u_25 = false
v23.LocalPlayer.Idled:Connect(function()
    -- upvalues: (ref) v_u_25, (copy) v_u_4
    if not v_u_25 then
        v_u_25 = true
        v_u_4.DuelInput:FireServer("idle", {})
    end
end)
v24.InputBegan:Connect(function()
    -- upvalues: (ref) v_u_25, (copy) v_u_4
    if v_u_25 then
        v_u_25 = false
        v_u_4.DuelInput:FireServer("active", {})
    end
end)
require(v_u_5.ProgressHud).start()
require(v_u_5.Skins).start()
require(v_u_5.TierFx).start()
require(v_u_5.Locker).start()
require(v_u_5.Dance).start()
require(v_u_5.PartyMark).start()
require(v_u_5.AdHud).start()
require(v_u_5.LimitedShout).start()
require(v_u_5.SocialAsks).start()
require(v_u_5.StreakCard).start()
require(v_u_5.WinterGift).start()
require(v_u_5.AdventCard).start()
require(v_u_5.WinterSnow).start()
require(v_u_5.FanGift).start()
require(v_u_5.FriendInvite).start()
require(v_u_5.UpdateBanner).start()
require(v_u_5.Challenge).start()
require(v_u_5.JobsCard).start()
require(v_u_5.Queue).start()
require(v_u_5.Passes).start()
require(v_u_5.Showcase).start()
require(v_u_5.IdeasBox).start()
require(v_u_5.EventBoard).start()
require(v_u_5.PlazaProps).start()
require(v_u_5.EdgeMark).start()
local v26, v27 = pcall(function()
    -- upvalues: (copy) v_u_5
    require(v_u_5.Admin).start()
    require(v_u_5.ArtTest).start()
    require(v_u_5.GlassPreview).start()
    require(v_u_5.RigLineup).start()
end)
if not v26 then
    warn("[Admin]", v27)
end
local v28, v29 = pcall(function()
    -- upvalues: (copy) v_u_5
    require(v_u_5.Tutorial).start()
    require(v_u_5.FirstIntro).start()
end)
if not v28 then
    warn("[Tutorial]", v29)
end
