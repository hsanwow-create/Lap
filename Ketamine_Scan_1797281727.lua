local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("UserInputService")
local v_u_4 = game:GetService("ContextActionService")
local v_u_5 = game:GetService("GuiService")
local v6 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_7 = require(v6.Config)
local v_u_8 = require(v6.Powers)
local v_u_9 = require(v6.PowerList)
local v_u_10 = require(v6.BallPath)
local v_u_11 = require(v6.Arena)
local v_u_12 = require(v6.Net)
local v_u_13 = require(v6.PartyView)
local v_u_14 = require(script.Parent.State)
local v_u_15 = require(script.Parent.Sfx)
local v_u_16 = require(script.Parent.UpdateBanner)
local v_u_17 = require(v6.Aim)
local v_u_18 = require(v6.Shot)
local v_u_19 = require(v6.Reach)
local v_u_20 = require(v6.VolleyRange)
local v_u_21 = require(v6.LagCredit)
local v22 = require(v6.Dev)
local v_u_23 = require(script.Parent.Anim)
local v_u_24 = require(script.Parent.UIKit)
local v_u_25 = require(script.Parent.Pad)
local v_u_26 = require(script.Parent.LeaveConfirm)
local v_u_27 = require(script.Parent.ReachDebug)
local v_u_28 = require(script.Parent.ArenaReady)
local v_u_29 = v_u_7.Keeper
local v_u_30 = v_u_7.Shot
local v_u_31 = v_u_1.LocalPlayer
local v_u_32 = nil
local v_u_33 = {}
local function v_u_34() -- name: now
    return workspace:GetServerTimeNow()
end
local v_u_35 = nil
local v_u_36 = (-1 / 0)
local v_u_37 = false
local v_u_38 = 0
local v_u_39 = (-1 / 0)
local v_u_40 = {}
local v_u_41 = {}
local function v_u_42() -- name: myExtra
    -- upvalues: (copy) v_u_19, (copy) v_u_31
    return v_u_19.person(v_u_31:GetAttribute("CatchReach"))
end
local v_u_43 = 0
local v_u_44 = 0
local v_u_45 = 2.5
local v_u_46 = -1
local v_u_47 = nil
local v_u_48 = nil
local v_u_49 = nil
local v_u_50 = nil
local v_u_51 = nil
local v_u_52 = {}
local v_u_53 = 0
local v_u_54 = 0
local v_u_55 = Vector2.zero
local v_u_56 = false
local v_u_57 = ""
local v_u_58 = Vector3.new(0, 0, -1)
function v_u_33.isHolding() -- name: isHolding
    -- upvalues: (copy) v_u_14
    return v_u_14.myBall() ~= nil
end
function v_u_33.aim() -- name: aim
    -- upvalues: (copy) v_u_14, (ref) v_u_43, (ref) v_u_44, (ref) v_u_45
    local v59 = v_u_14.myBall()
    if v59 and (v59.phase == "hold" and (v_u_43 ~= 0 and v_u_43 == v_u_14.opponent())) then
        return v_u_43, v_u_44, v_u_45
    else
        return nil, 0, 0
    end
end
function v_u_33.aimInfo() -- name: aimInfo
    -- upvalues: (ref) v_u_49, (copy) v_u_14, (copy) v_u_11, (ref) v_u_50, (ref) v_u_43, (copy) v_u_33, (ref) v_u_47, (ref) v_u_44, (ref) v_u_45
    local v60 = v_u_49
    if v60 and not v60.done then
        local v61 = v_u_14.seatOf(v60.target)
        return v61 and {
            ["point"] = v_u_11.toWorld(v61, v60.x, v60.y, 0),
            ["look"] = v61.look,
            ["ending"] = v60.ending
        } or nil
    end
    local v62 = v_u_50
    if v62 then
        local v63 = v_u_14.seatOf(v62.target)
        return v63 and {
            ["point"] = v_u_11.toWorld(v63, v62.x, v62.y, 0),
            ["look"] = v63.look,
            ["ending"] = v62.ending
        } or nil
    end
    local v64 = v_u_14.myBall()
    local v65
    if v_u_43 == 0 then
        v65 = false
    else
        v65 = v_u_14.seatOf(v_u_43)
    end
    local v66 = not v64
    if v66 then
        v66 = v_u_33.volleyComing()
    end
    return (v66 or v64 and v64.phase == "hold") and (v65 and v_u_47) and {
        ["point"] = v_u_11.toWorld(v65, v_u_44, v_u_45, 0),
        ["look"] = v65.look,
        ["ending"] = v_u_47
    } or nil
end
function v_u_33.viewTurn() -- name: viewTurn
    -- upvalues: (ref) v_u_53, (ref) v_u_54
    return v_u_53, v_u_54
end
function v_u_33.reticleOn() -- name: reticleOn
    -- upvalues: (copy) v_u_14, (ref) v_u_49, (ref) v_u_50, (copy) v_u_33
    local v67 = v_u_14.myBall()
    local v68
    if v_u_49 == nil and (v_u_50 == nil and (not v67 or v67.phase ~= "hold")) then
        local v69 = not v67
        if v69 then
            v69 = v_u_33.volleyComing()
        end
        v68 = not v69
    else
        v68 = false
    end
    return not v68
end
function v_u_33.reticlePoint() -- name: reticlePoint
    -- upvalues: (copy) v_u_17
    local v70 = workspace.CurrentCamera.CFrame
    return v70.Position + v_u_17.crossDirection(v70.LookVector) * 50
end
local function v_u_85(p71, p72) -- name: holdHeading
    local v73 = p71.AssemblyAngularVelocity
    local v74 = v73.Y
    if math.abs(v74) > 0.0001 then
        local v75 = v73.X
        local v76 = v73.Z
        p71.AssemblyAngularVelocity = Vector3.new(v75, 0, v76)
    end
    local v77 = p72.look.X
    local v78 = p72.look.Z
    local v79 = Vector3.new(v77, 0, v78)
    local v80 = CFrame.lookAt(Vector3.new(0, 0, 0), v79.Magnitude <= 1e-6 and Vector3.new(0, 0, -1) or v79.Unit)
    local v81 = p71.CFrame.LookVector
    local v82 = v81.X
    local v83 = v81.Z
    local v84 = Vector3.new(v82, 0, v83)
    if v84.Magnitude < 0.001 or v84.Unit:Dot(v80.LookVector) < 0.9999619230641713 then
        p71.CFrame = CFrame.new(p71.Position) * v80
    end
end
local function v_u_94(p86) -- name: endMove
    -- upvalues: (copy) v_u_31, (ref) v_u_35
    local v87 = v_u_31.Character
    local v88, v89
    if v87 then
        v88 = v87:FindFirstChild("HumanoidRootPart")
        v89 = v87:FindFirstChildOfClass("Humanoid")
    else
        v88 = nil
        v89 = nil
    end
    if v_u_35 and (v88 and v89) then
        if p86 ~= false then
            local v90 = v88.Position.X
            local v91 = v_u_35.p0.Y
            local v92 = v88.Position.Z
            local v93 = Vector3.new(v90, v91, v92)
            v88.CFrame = CFrame.new(v93) * v_u_35.rot
        end
        v88.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        v88.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        v89.PlatformStand = false
    end
    v_u_35 = nil
end
local function v_u_103(p95) -- name: ballComing
    -- upvalues: (copy) v_u_14, (copy) v_u_11, (copy) v_u_10, (copy) v_u_19, (copy) v_u_42, (copy) v_u_29
    local v96 = false
    for _, v97 in v_u_14.balls do
        if not v_u_14.onMySide(v97.target) then
            continue
        end
        local v98 = nil
        local v99 = v97.plan
        if v97.phase == "flight" and (v99 and (v97.planKind == "kick" and not v_u_14.caught[v99.id])) then
            local v100 = v_u_11.judgeU(p95, v99.from, v99.to)
            v98 = v_u_10.positionAt(v99, v99.t0 + v100 * v99.flight)
        elseif v97.phase == "windup" and (v97.windup and (v97.windup.from and v97.windup.to)) then
            local v101 = v97.windup
            v98 = v101.from:Lerp(v101.to, v_u_11.judgeU(p95, v101.from, v101.to))
        end
        if not v98 then
            continue
        end
        local _, v102 = v_u_11.toLocal(p95, v98)
        if v_u_19.diveTop(v_u_42()) < v102 then
            return true, false
        end
        if v102 >= v_u_29.LowCatch then
            continue
        end
        v96 = true
    end
    return false, v96
end
local function v_u_116(p104, p105, p106) -- name: flightAlong
    -- upvalues: (copy) v_u_11, (copy) v_u_14, (copy) v_u_10
    local v107, _, v108 = v_u_11.toLocal(p104, p105)
    local v109 = workspace:GetServerTimeNow()
    local v110 = (1 / 0)
    local v111 = nil
    for _, v112 in v_u_14.balls do
        local v113 = v112.plan
        if v112.phase ~= "flight" or (not v113 or (v112.planKind ~= "kick" or (not v_u_14.onMySide(v112.target) or v_u_14.caught[v113.id]))) then
            continue
        end
        local v114 = v113.t0 + v_u_11.crossing(p104, v113.from, v113.to, v108) * v113.flight
        if v109 >= v114 or v114 >= v110 then
            continue
        end
        local v115 = (v_u_11.toLocal(p104, v_u_10.positionAt(v113, v114)) - v107) * p106
        if v115 <= 0 then
            continue
        end
        v111 = v115
        v110 = v114
    end
    return v111
end
local function v_u_121(p117) -- name: iced
    -- upvalues: (copy) v_u_14, (copy) v_u_9
    for _, v118 in v_u_14.balls do
        local v119 = v118.plan
        if not v118.powerId or (v118.phase ~= "flight" or not (v119 and v_u_14.onMySide(v118.target))) then
            continue
        end
        local v120 = v_u_9.iceUntil(v118.powerId, v119)
        if not v120 or (v119.t0 > p117 or p117 >= v120) then
            continue
        end
        return true
    end
    return false
end
local function v_u_144(p122, p123) -- name: startMove
    -- upvalues: (copy) v_u_31, (copy) v_u_14, (copy) v_u_29, (copy) v_u_103, (copy) v_u_11, (copy) v_u_19, (copy) v_u_116, (ref) v_u_36, (ref) v_u_37, (ref) v_u_35, (ref) v_u_32, (copy) v_u_12
    local v124 = v_u_31.Character
    local v125, v126
    if v124 then
        v125 = v124:FindFirstChild("HumanoidRootPart")
        v126 = v124:FindFirstChildOfClass("Humanoid")
    else
        v125 = nil
        v126 = nil
    end
    local v127 = v_u_14.seatOf(v_u_14.myId)
    if v125 and (v126 and v127) then
        local v128 = workspace:GetServerTimeNow()
        local v129 = v125.Position
        local v130 = v128 + v_u_29.JumpTime
        local v131, v132
        if p122 == "dive" then
            v131, v132 = v_u_103(v127)
        else
            v132 = false
            v131 = false
        end
        local v133 = v_u_29.DiveDistance
        local v134
        if p122 == "dive" then
            v134 = v_u_11.clampWorld(v127, v129 + p123 * v_u_29.DiveDistance)
            v130 = v128 + v_u_29.DiveTime + v_u_29.DownTime
            local v135 = v_u_19.diveStop
            local v136 = v_u_116
            local v137 = p123:Dot(v127.right)
            v133 = v135(v136(v127, v129, (math.sign(v137))), v131)
        else
            v_u_36 = v128
            v_u_37 = false
            v134 = v129
        end
        local v138 = {
            ["kind"] = p122,
            ["t0"] = v128,
            ["p0"] = v129,
            ["p1"] = v134,
            ["stop"] = v133,
            ["dir"] = p123
        }
        local v139 = v127.look.X
        local v140 = v127.look.Z
        local v141 = Vector3.new(v139, 0, v140)
        v138.rot = CFrame.lookAt(Vector3.new(0, 0, 0), v141.Magnitude <= 1e-6 and Vector3.new(0, 0, -1) or v141.Unit)
        v138.endAt = v130
        v138.high = v131
        v_u_35 = v138
        v126.PlatformStand = true
        if v_u_32 then
            if p122 == "dive" then
                v_u_32:dive(p123:Dot(v125.CFrame.RightVector) < 0 and -1 or 1, v128, v131, v132)
            else
                v_u_32:jump(v128)
            end
        end
        local v142 = p123:Dot(v127.right)
        local v143 = math.abs(v142) < 0.2 and 0 or math.sign(v142)
        v_u_12.DuelInput:FireServer("save", {
            ["kind"] = p122,
            ["dirX"] = v143,
            ["t"] = v128
        })
    end
end
local v_u_145 = 0
function v_u_33.lockedUntil() -- name: lockedUntil
    -- upvalues: (ref) v_u_145
    return v_u_145
end
function v_u_33.fakeOpen(p146) -- name: fakeOpen
    -- upvalues: (copy) v_u_14, (copy) v_u_18, (copy) v_u_7
    local v147 = v_u_14.myBall()
    if not v147 or v147.phase ~= "hold" and v147.phase ~= "windup" then
        return true
    end
    local v148 = p146 or v_u_18.fakeEnds(workspace:GetServerTimeNow(), v_u_7.LagCredit.Cap)
    return v_u_18.fakeOpen(v148, v147.holdStart, v147.clock, 0.1)
end
local v_u_149 = nil
local v_u_150 = nil
local v_u_151 = 0
function v_u_33.press(p152, p153) -- name: press
    -- upvalues: (ref) v_u_49, (ref) v_u_145, (ref) v_u_39, (copy) v_u_33, (copy) v_u_14, (ref) v_u_150, (ref) v_u_151, (copy) v_u_7, (copy) v_u_12, (copy) v_u_21, (copy) v_u_1, (copy) v_u_18
    local v154
    if v_u_49 == nil or v_u_49.done ~= nil then
        v154 = false
    else
        v154 = v_u_49.cancelled == nil
    end
    if v154 or v_u_49 and (v_u_49.cancelled and not v_u_49.done) then
        return
    else
        local v155 = workspace:GetServerTimeNow()
        if v155 < v_u_145 then
            return
        elseif v155 - v_u_39 < 0.6 then
            return
        elseif p153 and not v_u_33.fakeOpen() then
            return
        elseif p153 or not v_u_14.tutorialNoKick then
            if p152 and p152.UserInputType == Enum.UserInputType.Touch then
                local v156 = v_u_14.myBall()
                if v156 and v156.holdStart ~= v_u_150 then
                    v_u_150 = v156.holdStart
                    v_u_151 = workspace:GetServerTimeNow()
                end
                if workspace:GetServerTimeNow() - v_u_151 < v_u_7.Shot.CatchGuard then
                    return
                end
            end
            local v157, v158, v159 = v_u_33.aim()
            local v160
            if v157 then
                v160 = v_u_14.seatOf(v157)
            else
                v160 = v157
            end
            local v161 = v_u_14.myBall()
            if v157 and (v160 and (v161 and v161.phase == "hold")) then
                v_u_12.DuelInput:FireServer(p153 and "fake" or "kick", {
                    ["target"] = v157,
                    ["x"] = v158,
                    ["y"] = v159
                })
                if not p152 or p152.UserInputType ~= Enum.UserInputType.Touch then
                    p152 = nil
                end
                local v162 = {
                    ["ball"] = nil,
                    ["t0"] = nil,
                    ["credit"] = nil,
                    ["button"] = nil,
                    ["fake"] = nil,
                    ["cancelled"] = nil,
                    ["target"] = nil,
                    ["baseX"] = nil,
                    ["baseY"] = nil,
                    ["half"] = nil,
                    ["side"] = nil,
                    ["held"] = nil,
                    ["done"] = nil,
                    ["kicked"] = false,
                    ["seen"] = false,
                    ["stick"] = nil,
                    ["mouse"] = nil,
                    ["touch"] = nil,
                    ["n"] = nil,
                    ["thumb"] = nil,
                    ["thumbFrom"] = nil,
                    ["x"] = nil,
                    ["y"] = nil,
                    ["ending"] = nil,
                    ["sentAt"] = nil,
                    ["sentN"] = nil,
                    ["ball"] = v161,
                    ["t0"] = v155
                }
                local v163 = v_u_14.keepers[v157]
                v162.credit = (not v163 or (v163.kind ~= "human" or not v163.userId)) and 0 or v_u_21.of(v_u_1:GetPlayerByUserId(v163.userId))
                v162.button = p153 and "fake" or "kick"
                v162.fake = p153 == true
                v162.target = v157
                v162.baseX = v158
                v162.baseY = v159
                v162.half = v160.goalHalfWidth
                v162.side = v_u_18.viewSide(workspace.CurrentCamera.CFrame.RightVector, v160)
                v162.stick = Vector2.zero
                v162.mouse = Vector2.zero
                v162.touch = Vector2.zero
                v162.n = Vector2.zero
                v162.thumb = p152
                local v164
                if p152 then
                    v164 = Vector2.new(p152.Position.X, p152.Position.Y)
                else
                    v164 = nil
                end
                v162.thumbFrom = v164
                v162.x = v158
                v162.y = v159
                v162.ending = v_u_18.ending(v158, v159, v160.goalHalfWidth)
                v162.sentAt = v155
                v162.sentN = Vector2.zero
                v_u_49 = v162
            end
        else
            v_u_14.tutorialKickTried = os.clock()
            return
        end
    end
end
function v_u_33.powerOpen() -- name: powerOpen
    -- upvalues: (copy) v_u_14, (ref) v_u_145, (ref) v_u_39, (ref) v_u_49, (copy) v_u_8, (copy) v_u_9
    local v165 = v_u_14.myBall()
    if not v165 or (v165.phase ~= "hold" or (v_u_14.role ~= "keeper" or v_u_14.phase ~= "play")) then
        return false
    end
    local v166 = workspace:GetServerTimeNow()
    if v166 >= v_u_145 and v166 - v_u_39 >= 0.6 then
        local v167
        if v_u_49 == nil or v_u_49.done ~= nil then
            v167 = false
        else
            v167 = v_u_49.cancelled == nil
        end
        if not v167 and v_u_8.full(v_u_14.chargeOf(v_u_14.myId, v166)) then
            local v168 = v_u_14.drawnOf(v_u_14.myId)
            if v168 and not v_u_9.isShot(v168) then
                return false
            end
            local v169 = v165.clock
            if v169 then
                if v165.clock > 0 then
                    v169 = v165.holdStart + v165.clock <= v166
                else
                    v169 = false
                end
            end
            return not v169
        end
    end
    return false
end
function v_u_33.power() -- name: power
    -- upvalues: (copy) v_u_33, (ref) v_u_39, (copy) v_u_12, (copy) v_u_9, (copy) v_u_14
    if v_u_33.powerOpen() then
        local v170, v171, v172 = v_u_33.aim()
        if v170 then
            v_u_39 = workspace:GetServerTimeNow()
            local v173 = v_u_12.DuelInput
            local v174 = "power"
            local v175 = {
                ["target"] = v170,
                ["x"] = v171
            }
            if not v_u_9.aimed(v_u_14.drawnOf(v_u_14.myId)) then
                v172 = nil
            end
            v175.y = v172
            v173:FireServer(v174, v175)
        end
    else
        return
    end
end
function v_u_33.release(p176) -- name: release
    -- upvalues: (ref) v_u_49, (ref) v_u_50, (copy) v_u_7, (copy) v_u_18, (copy) v_u_12
    local v177 = v_u_49
    local v178 = v_u_50
    if v177 and not v177.done or (not v178 or (v178.held or p176 ~= nil and p176 ~= "kick")) then
        if v177 and (not v177.held and (not v177.done and (not v177.cancelled and (not p176 or v177.button == p176)))) then
            if v_u_7.Shot.FullPower then
                v_u_12.DuelInput:FireServer("release", {
                    ["held"] = v_u_18.StrikeMax,
                    ["x"] = v177.n.X * v177.side,
                    ["y"] = v177.n.Y
                })
            else
                local v179 = workspace:GetServerTimeNow() - v177.t0
                local v180 = v_u_18.StrikeMax
                v177.held = math.min(v179, v180)
                v_u_12.DuelInput:FireServer("release", {
                    ["held"] = v177.held,
                    ["x"] = v177.n.X * v177.side,
                    ["y"] = v177.n.Y
                })
            end
        else
            return
        end
    else
        local v181
        if v_u_7.Shot.FullPower then
            v181 = v_u_18.StrikeMax
        else
            local v182 = workspace:GetServerTimeNow() - v178.t0
            local v183 = v_u_18.StrikeMax
            v181 = math.min(v182, v183)
        end
        v178.held = v181
        v_u_12.DuelInput:FireServer("release", {
            ["held"] = v178.held
        })
        return
    end
end
function v_u_33.cancel() -- name: cancel
    -- upvalues: (ref) v_u_49, (copy) v_u_18, (copy) v_u_33, (copy) v_u_12
    local v184 = v_u_49
    if not v184 or (v184.done or v184.cancelled) then
        return false
    end
    local v185 = workspace:GetServerTimeNow()
    local v186
    if v184.held then
        v186 = v184.t0 + v184.credit + v_u_18.strikeAt(v184.held)
    else
        v186 = v184.t0 + v184.credit + v_u_18.StrikeMax
        if v186 > workspace:GetServerTimeNow() then
            v186 = nil
        end
    end
    if v186 and v186 <= v185 then
        return false
    end
    if not v_u_33.fakeOpen(v185) then
        return false
    end
    v184.cancelled = v185
    v_u_12.DuelInput:FireServer("cancel", {})
    return true
end
local function v_u_212(p187) -- name: trackPress
    -- upvalues: (ref) v_u_49, (copy) v_u_14, (ref) v_u_145, (copy) v_u_30, (ref) v_u_149, (copy) v_u_17, (copy) v_u_25, (copy) v_u_18, (copy) v_u_12
    local v188 = v_u_49
    if v188 then
        local v189 = workspace:GetServerTimeNow()
        if v188.done then
            if v189 - v188.done > 1 then
                v_u_49 = nil
            end
            return
        else
            local v190 = v188.ball
            if v_u_14.balls[v190.id] == v190 then
                if v190.phase == "windup" then
                    v188.seen = true
                    if v190.windup then
                        v188.credit = v190.windup.credit or 0
                    end
                elseif v188.seen or v189 - v188.t0 > 0.7 then
                    v188.done = v189
                    local v191 = v188.seen
                    if v191 then
                        v191 = v190.phase ~= "hold"
                    end
                    v188.kicked = v191
                    local v192 = v188.seen and not v188.kicked
                    if v192 then
                        v192 = v188.cancelled ~= nil and true or v188.button == "fake"
                    end
                    v188.fake = v192
                    if v188.kicked then
                        v188.cancelled = nil
                    elseif v188.fake then
                        v_u_145 = v189 + v_u_30.FakeLockout
                    end
                end
                if not v188.cancelled then
                    local v193 = not v_u_149 and Vector3.new(0, 0, 0) or v_u_149:GetMoveVector()
                    local v194 = Vector2.new(v193.X, -v193.Z) + v_u_17.stickAmount(v_u_25.rightStick())
                    if v194.Magnitude > 1 then
                        v194 = v194.Unit
                    end
                    local v195 = v188.stick
                    local v196 = v194 - v188.stick
                    local v197 = -p187 / 0.08
                    v188.stick = v195 + v196 * (1 - math.exp(v197))
                    local v198 = v188.stick + v188.mouse + v188.touch
                    local v199 = v188.thumb
                    if v199 and v188.thumbFrom then
                        local v200 = Vector2.new(v199.Position.X, v199.Position.Y) - v188.thumbFrom
                        local v201 = v200.Magnitude
                        if v201 > 10 then
                            local v202 = v200.Unit * (v201 - 10) / 50
                            v198 = v198 + Vector2.new(v202.X, -v202.Y)
                        end
                    end
                    if v198.Magnitude > 1 then
                        v198 = v198.Unit
                    end
                    v188.n = v198
                    local v203 = v_u_18.nudged
                    local v204 = v188.baseX
                    local v205 = v188.baseY
                    local v206 = v198.X * v188.side
                    local v207 = v198.Y
                    local v208
                    if v188.held then
                        v208 = v_u_18.power(v188.held)
                    else
                        v208 = v_u_18.power((workspace:GetServerTimeNow() - v188.t0) * v_u_18.StrikeMax / (v_u_18.StrikeMax + v188.credit))
                    end
                    local v209, v210 = v203(v204, v205, v206, v207, v208, v188.half)
                    local v211 = v_u_18.ending(v209, v210, v188.half)
                    v188.x = v209
                    v188.y = v210
                    v188.ending = v211
                    if v189 - v188.sentAt >= v_u_30.NudgeEvery and ((v198 - v188.sentN).Magnitude > 0.02 or v198.Magnitude > 0.02 and not v188.held) then
                        v188.sentAt = v189
                        v188.sentN = v198
                        v_u_12.DuelInput:FireServer("nudge", {
                            ["x"] = v198.X * v188.side,
                            ["y"] = v198.Y
                        })
                    end
                end
            else
                v188.done = v189
                return
            end
        end
    else
        return
    end
end
function v_u_33.shotState() -- name: shotState
    -- upvalues: (ref) v_u_49, (ref) v_u_50, (copy) v_u_18, (copy) v_u_14
    local v213 = v_u_49
    local v214 = v_u_50
    if not v213 and v214 then
        local v215 = {
            ["t0"] = nil,
            ["fake"] = false,
            ["cancelled"] = nil,
            ["power"] = nil,
            ["n"] = nil,
            ["kickAt"] = nil,
            ["done"] = nil,
            ["kicked"] = nil,
            ["seen"] = true,
            ["ending"] = nil,
            ["to"] = nil,
            ["bend"] = nil,
            ["t0"] = v214.t0
        }
        local v216 = v_u_18.power
        local v217 = v214.held
        if not v217 then
            local v218 = workspace:GetServerTimeNow() - v214.t0
            local v219 = v_u_18.StrikeMax
            v217 = math.min(v218, v219)
        end
        v215.power = v216(v217)
        v215.n = Vector2.zero
        v215.kickAt = v214.kickAt
        v215.kicked = v214.kickAt ~= nil
        v215.ending = v214.ending
        return v215
    end
    if not v213 then
        return nil
    end
    local v220 = v_u_14.seatOf(v213.target)
    local v221 = {}
    local v222
    if v220 then
        v222 = v_u_18.endPoint(v220, v213.x, v213.y, v213.ending)
    else
        v222 = nil
    end
    v221.to = v222
    local v223
    if v220 then
        v223 = v_u_18.bend(v220, v213.baseX, v213.baseY, v213.x, v213.y)
    else
        v223 = nil
    end
    v221.bend = v223
    v221.t0 = v213.t0
    v221.fake = v213.fake
    v221.cancelled = v213.cancelled
    local v224
    if v213.held then
        v224 = v_u_18.power(v213.held)
    else
        v224 = v_u_18.power((workspace:GetServerTimeNow() - v213.t0) * v_u_18.StrikeMax / (v_u_18.StrikeMax + v213.credit))
    end
    v221.power = v224
    v221.n = v213.n
    local v225
    if v213.held then
        v225 = v213.t0 + v213.credit + v_u_18.strikeAt(v213.held)
    else
        v225 = v213.t0 + v213.credit + v_u_18.StrikeMax
        if v225 > workspace:GetServerTimeNow() then
            v225 = nil
        end
    end
    v221.kickAt = v225
    v221.done = v213.done
    v221.kicked = v213.kicked
    v221.seen = v213.seen
    v221.ending = v213.ending
    return v221
end
function v_u_33.fake(p226) -- name: fake
    -- upvalues: (copy) v_u_14, (ref) v_u_49, (copy) v_u_33
    if v_u_14.myId == 0 or v_u_14.myBall() == nil then
        return
    else
        local v227
        if v_u_49 == nil or v_u_49.done ~= nil then
            v227 = false
        else
            v227 = v_u_49.cancelled == nil
        end
        if v227 and (v_u_49 and v_u_49.button == "kick") then
            v_u_33.cancel()
        else
            v_u_33.press(p226, true)
        end
    end
end
function v_u_33.save(p228) -- name: save
    -- upvalues: (copy) v_u_14, (copy) v_u_33, (ref) v_u_35, (ref) v_u_38, (copy) v_u_121, (copy) v_u_34, (copy) v_u_31, (copy) v_u_29, (copy) v_u_144
    if v_u_14.myId == 0 then
        return
    elseif v_u_14.myBall() ~= nil then
        v_u_33.fake(p228)
        return
    elseif v_u_14.role == "keeper" and (not v_u_35 and (workspace:GetServerTimeNow() >= v_u_38 and not v_u_121(v_u_34()))) then
        local v229 = v_u_31.Character
        local v230
        if v229 then
            v229:FindFirstChild("HumanoidRootPart")
            v230 = v229:FindFirstChildOfClass("Humanoid")
        else
            v230 = nil
        end
        if v230 then
            local v231 = v_u_14.seatOf(v_u_14.myId)
            if v231 then
                local v232 = v230.MoveDirection
                local v233 = v232.X
                local v234 = v232.Z
                local v235 = Vector3.new(v233, 0, v234):Dot(v231.right)
                if math.abs(v235) > v_u_29.MoveDeadZone then
                    v_u_144("dive", v231.right * math.sign(v235))
                else
                    v_u_144("jump", Vector3.new(0, 0, 0))
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end
function v_u_33.kick(p236) -- name: kick
    -- upvalues: (copy) v_u_14, (copy) v_u_33
    if v_u_14.myBall() ~= nil or not v_u_33.volley(p236) then
        v_u_33.press(p236)
    end
end
function v_u_33.volleyComing() -- name: volleyComing
    -- upvalues: (copy) v_u_14, (ref) v_u_35, (ref) v_u_38
    local v237 = v_u_14.tutorial
    if v237 then
        v237 = not v_u_14.tutorialVolley
    end
    local v238 = not v237
    if v238 then
        if v_u_14.volleyBall() == nil then
            v238 = false
        else
            local v239 = v_u_35
            if v239 then
                v239 = v_u_35.kind == "dive"
            end
            v238 = not v239
            if v238 then
                v238 = v_u_38 <= workspace:GetServerTimeNow()
            end
        end
    end
    return v238
end
function v_u_33.canVolley() -- name: canVolley
    -- upvalues: (copy) v_u_14, (copy) v_u_33, (ref) v_u_51
    local v240 = v_u_14.volleyBall()
    local v241 = v_u_33.volleyComing() and (v_u_51 ~= nil and v_u_51.volley)
    if v241 then
        if v240 == nil then
            v241 = false
        else
            v241 = v_u_51.ball == v240.id
        end
    end
    return v241
end
function v_u_33.volleyRange() -- name: volleyRange
    -- upvalues: (ref) v_u_51
    return v_u_51
end
function v_u_33.volley(p242) -- name: volley
    -- upvalues: (copy) v_u_14, (copy) v_u_33, (ref) v_u_43, (ref) v_u_50, (copy) v_u_31, (copy) v_u_12, (ref) v_u_44, (ref) v_u_45, (ref) v_u_47, (copy) v_u_18, (ref) v_u_48
    local v243 = v_u_14.volleyBall()
    if not v243 or (not v_u_33.canVolley() or (v_u_43 == 0 or v_u_43 ~= v_u_14.opponent())) then
        return false
    end
    if v_u_50 and v_u_50.kickAt == nil then
        return true
    end
    local v244 = v_u_31.Character
    local v245
    if v244 then
        v245 = v244:FindFirstChild("HumanoidRootPart")
        v244:FindFirstChildOfClass("Humanoid")
    else
        v245 = nil
    end
    local v246 = v_u_12.DuelInput
    local v247 = "volley"
    local v248 = {
        ["x"] = v_u_44,
        ["y"] = v_u_45
    }
    local v249
    if v245 then
        v249 = v245.Position
    else
        v249 = nil
    end
    v248.pos = v249
    v246:FireServer(v247, v248)
    local v250 = {
        ["t0"] = nil,
        ["ballId"] = nil,
        ["thumb"] = nil,
        ["held"] = nil,
        ["target"] = nil,
        ["x"] = nil,
        ["y"] = nil,
        ["ending"] = nil,
        ["kickAt"] = nil,
        ["t0"] = workspace:GetServerTimeNow(),
        ["ballId"] = v243.id
    }
    if not p242 or p242.UserInputType ~= Enum.UserInputType.Touch then
        p242 = nil
    end
    v250.thumb = p242
    v250.target = v_u_43
    v250.x = v_u_44
    v250.y = v_u_45
    v250.ending = v_u_47 or v_u_18.ending(v_u_44, v_u_45, v_u_48)
    v_u_50 = v250
    return true
end
local function v_u_255() -- name: trackVolley
    -- upvalues: (ref) v_u_50, (copy) v_u_14, (copy) v_u_30
    local v251 = v_u_50
    if v251 then
        local v252 = workspace:GetServerTimeNow()
        if v251.kickAt then
            if v251.kickAt + 1 < v252 then
                v_u_50 = nil
            end
            return
        else
            local v253 = v_u_14.balls[v251.ballId]
            local v254 = v_u_14.volleyOffAt[v_u_14.myId]
            if v253 and (not v254 or v251.t0 > v254) and (v253.phase ~= "hold" and (v253.phase ~= "scored" and (v253.phase ~= "missed" and v252 - v251.t0 <= 4))) then
                if v253.phase == "flight" and (v253.planKind == "kick" and (v253.plan and (v253.plan.t0 > v251.t0 and not v_u_14.onMySide(v253.target)))) then
                    v251.kickAt = v253.plan.t0 - v_u_30.Freeze
                end
            else
                v_u_50 = nil
            end
        end
    else
        return
    end
end
function v_u_33.volleyHeld() -- name: volleyHeld
    -- upvalues: (copy) v_u_255, (ref) v_u_50
    v_u_255()
    local v256
    if v_u_50 == nil then
        v256 = false
    else
        v256 = v_u_50.kickAt == nil
    end
    return v256
end
local function v_u_267() -- name: aimAt
    -- upvalues: (copy) v_u_14, (ref) v_u_43, (ref) v_u_47, (copy) v_u_17, (copy) v_u_18, (ref) v_u_48, (ref) v_u_44, (ref) v_u_45
    if v_u_14.myBall() ~= nil or v_u_14.volleyBall() then
        local v257 = v_u_14.opponent()
        local v258 = v_u_14.seatOf(v257)
        if v_u_14.frameOf(v_u_14.myId) and v258 then
            local v259 = workspace.CurrentCamera.CFrame
            local v260 = v259.Position
            local v261 = v_u_17.crossDirection(v259.LookVector)
            local v262, v263, v264 = v_u_18.resolve(v260, v261, {
                {
                    ["id"] = v257,
                    ["seat"] = v258
                }
            })
            if v262 == 0 then
                v_u_43 = 0
                v_u_47 = nil
            else
                v_u_48 = v258.goalHalfWidth
                local v265, v266 = v_u_18.clamp(v263, v264, v_u_48)
                v_u_43 = v262
                v_u_44 = v265
                v_u_45 = v266
                v_u_47 = v_u_18.ending(v265, v266, v_u_48)
            end
        else
            v_u_43 = 0
            v_u_47 = nil
            return
        end
    else
        return
    end
end
function v_u_33.beforeCamera(p268) -- name: beforeCamera
    -- upvalues: (ref) v_u_58, (ref) v_u_56, (copy) v_u_3, (ref) v_u_55, (copy) v_u_14, (ref) v_u_57, (ref) v_u_53, (ref) v_u_54, (copy) v_u_17, (copy) v_u_11, (copy) v_u_7, (ref) v_u_49, (copy) v_u_18, (copy) v_u_212, (copy) v_u_255, (ref) v_u_47, (copy) v_u_25
    local v269 = workspace.CurrentCamera.CFrame.LookVector
    local v270 = v269.X
    local v271 = v269.Z
    local v272 = Vector3.new(v270, 0, v271)
    if v272.Magnitude > 0.001 then
        v_u_58 = v272.Unit
    end
    local v273
    if v_u_56 then
        v273 = v_u_3:GetMouseDelta()
    else
        v273 = Vector2.zero
    end
    local v274 = v_u_55
    v_u_55 = Vector2.zero
    local v275
    if v_u_14.myId == 0 or v_u_14.role == "watch" then
        v275 = false
    else
        v275 = v_u_14.frameOf(v_u_14.myId) ~= nil
    end
    local v276
    if v275 then
        v276 = v_u_14.frameOf(v_u_14.myId)
    else
        v276 = nil
    end
    local v277
    if v276 then
        local v278 = v_u_14.layoutVersion
        v277 = tostring(v278)
    else
        v277 = ""
    end
    if v277 ~= v_u_57 then
        v_u_57 = v277
        v_u_53 = 0
        v_u_54 = 0
        local v279
        if v276 then
            v279 = v_u_14.otherGoal()
        else
            v279 = nil
        end
        if v276 and v279 then
            v_u_53 = v_u_17.homeYaw(v276, v_u_11.homePosition(v276, 0), v279)
        end
    end
    local v280 = v_u_7.Aim
    local v281 = v_u_49
    if v281 and not v281.done then
        local v282 = (not v_u_18.scores(v281.ending) and 1 or v280.Sticky) / 90
        local v283 = v281.mouse + Vector2.new(v273.X, -v273.Y) * v282
        if v283.Magnitude > 1 then
            v283 = v283.Unit
        end
        v281.mouse = v283
        local v284 = v281.touch + Vector2.new(v274.X, -v274.Y) / 50
        if v284.Magnitude > 1 then
            v284 = v284.Unit
        end
        v281.touch = v284
        v_u_212(p268)
        v_u_255()
    else
        v_u_212(p268)
        v_u_255()
        local v285 = v_u_14.myBall()
        local v286
        if v285 == nil then
            v286 = false
        else
            v286 = v285.phase == "hold"
        end
        local v287
        if v286 then
            if v_u_47 == nil then
                v287 = false
            else
                v287 = v_u_18.scores(v_u_47)
            end
        else
            v287 = v286
        end
        local v288, v289 = v_u_17.handTurn(v273, v274, v286, v287)
        local v290, v291 = v_u_17.stickTurn(v_u_25.rightStick(), p268, v286, v287)
        local v292 = v288 + v290
        local v293 = v289 + v291
        if v276 and (v292 ~= 0 or v293 ~= 0) then
            local v294, v295 = v_u_17.turnStep(v_u_53, v_u_54, v292, v293, p268)
            v_u_53 = v294
            v_u_54 = v295
        end
    end
end
local v_u_296 = nil
local v_u_297 = {}
local v_u_298 = v_u_2:IsStudio() or v22.allowed(v_u_31)
function v_u_33.afterCamera() -- name: afterCamera
    -- upvalues: (copy) v_u_14, (ref) v_u_49, (copy) v_u_267, (copy) v_u_3, (copy) v_u_24, (ref) v_u_56, (copy) v_u_298, (ref) v_u_296, (copy) v_u_297, (ref) v_u_53, (copy) v_u_31, (ref) v_u_58
    local v299
    if v_u_14.myId == 0 or v_u_14.role == "watch" then
        v299 = false
    else
        v299 = v_u_14.frameOf(v_u_14.myId) ~= nil
    end
    local v300
    if v299 then
        v300 = v_u_14.frameOf(v_u_14.myId)
    else
        v300 = nil
    end
    local v301 = v_u_14.myBall()
    local v302
    if v301 then
        if v301.phase == "hold" then
            local v303
            if v_u_49 == nil or v_u_49.done ~= nil then
                v303 = false
            else
                v303 = v_u_49.cancelled == nil
            end
            v302 = not v303
        else
            v302 = false
        end
    else
        v302 = v_u_14.volleyBall() ~= nil
    end
    if v300 and v302 then
        v_u_267()
    end
    if v_u_3.MouseEnabled and (v300 ~= nil and not v_u_24.mouseFree()) then
        v_u_3.MouseBehavior = Enum.MouseBehavior.LockCenter
        v_u_3.MouseIconEnabled = false
        v_u_56 = true
    elseif v_u_56 then
        v_u_3.MouseBehavior = Enum.MouseBehavior.Default
        v_u_3.MouseIconEnabled = true
        v_u_56 = false
    end
    if v_u_298 and (v300 ~= nil and (v_u_14.phase ~= "over" and v_u_24.mouseFree())) then
        local v304 = os.clock()
        v_u_296 = v_u_296 or v304
        local v305 = v_u_24.mouseFreeBy()
        if v304 - v_u_296 > 10 and not v_u_297[v305] then
            v_u_297[v305] = true
            warn((("[Control] the mouse has been free for %* s on a pitch (no mouse aim, no pad RT / A): freed by %*"):format(10, v305)))
        end
    else
        v_u_296 = nil
    end
    if v300 and v_u_53 ~= 0 then
        local v306 = v_u_31.Character
        local v307
        if v306 then
            v306:FindFirstChild("HumanoidRootPart")
            v307 = v306:FindFirstChildOfClass("Humanoid")
        else
            v307 = nil
        end
        if v307 then
            local v308 = v307.MoveDirection
            local v309 = -v_u_58.Z
            local v310 = v_u_58.X
            local v311 = Vector3.new(v309, 0, v310)
            v307:Move(v300.right * v308:Dot(v311) + v300.look * v308:Dot(v_u_58), false)
        end
    end
end
local function v_u_338(p312, p313) -- name: reportCatch
    -- upvalues: (ref) v_u_35, (ref) v_u_36, (copy) v_u_29, (ref) v_u_37, (ref) v_u_38, (copy) v_u_14, (copy) v_u_12, (copy) v_u_94, (copy) v_u_7, (copy) v_u_15, (copy) v_u_31, (copy) v_u_19, (ref) v_u_32, (copy) v_u_10
    local v314
    if v_u_35 == nil or (v_u_35.kind ~= "jump" or v_u_36 - 0.02 > p313) then
        v314 = false
    else
        v314 = p313 - v_u_36 <= v_u_29.BraceWindow
    end
    local v315
    if v_u_35 == nil then
        v315 = false
    else
        v315 = v_u_35.kind == "dive"
    end
    v_u_37 = true
    v_u_38 = 0
    v_u_14.caught[p312.id] = true
    v_u_12.DuelInput:FireServer("catch", {
        ["id"] = p312.id,
        ["t"] = p313,
        ["perfect"] = v314
    })
    local v316 = v_u_14.myVolley()
    local v317
    if v316 and (v316.plan and v316.plan.id == p312.id) then
        v317 = v316.volley.kind
    else
        v317 = nil
    end
    if v317 then
        v_u_14.volleyMet = {
            ["id"] = p312.id,
            ["t"] = p313,
            ["kind"] = v317
        }
        if v_u_35 then
            v_u_94()
        end
        if v317 == "high" then
            local v318 = v316.volley.strikeAt or p313
            v_u_38 = math.max(p313, v318) + v_u_7.Shot.Freeze + v_u_7.Volley.ScissorDown
        end
        v_u_15.play("volleyMeet")
    else
        local v319 = v_u_31.Character
        local v320
        if v319 then
            v320 = v319:FindFirstChild("HumanoidRootPart")
            v319:FindFirstChildOfClass("Humanoid")
        else
            v320 = nil
        end
        local v321 = v_u_35
        if v321 and (v321.kind == "dive" and (v321.high and (v320 and v320.Position.Y > v321.p0.Y + 0.01))) then
            local v322 = workspace:GetServerTimeNow()
            local v323 = v320.Position.X
            local v324 = v321.p0.Y
            local v325 = v320.Position.Z
            local v326 = Vector3.new(v323, v324, v325)
            local v327 = v_u_19.liftSettle(v322 - v321.t0)
            local v328 = {
                ["kind"] = "settle",
                ["t0"] = nil,
                ["p0"] = nil,
                ["p1"] = nil,
                ["stop"] = 0,
                ["dir"] = Vector3.new(0, 0, 0),
                ["rot"] = nil,
                ["endAt"] = nil,
                ["high"] = false,
                ["lift"] = nil,
                ["over"] = nil,
                ["t0"] = v322,
                ["p0"] = v326,
                ["p1"] = v326,
                ["rot"] = v321.rot,
                ["endAt"] = v322 + v327,
                ["lift"] = v320.Position.Y - v321.p0.Y
            }
            if v327 >= v_u_19.LiftSettle then
                v327 = nil
            end
            v328.over = v327
            v_u_35 = v328
        elseif v321 and (v321.kind == "jump" and (v320 and v320.Position.Y > v321.p0.Y + 0.01)) then
            local v329 = workspace:GetServerTimeNow()
            local v330 = v320.Position.X
            local v331 = v321.p0.Y
            local v332 = v320.Position.Z
            local v333 = Vector3.new(v330, v331, v332)
            v_u_35 = {
                ["kind"] = "settle",
                ["t0"] = nil,
                ["p0"] = nil,
                ["p1"] = nil,
                ["stop"] = 0,
                ["dir"] = Vector3.new(0, 0, 0),
                ["rot"] = nil,
                ["endAt"] = nil,
                ["high"] = false,
                ["lift"] = nil,
                ["over"] = nil,
                ["t0"] = v329,
                ["p0"] = v333,
                ["p1"] = v333,
                ["rot"] = v321.rot,
                ["endAt"] = v329 + v_u_29.JumpCatchSettle,
                ["lift"] = v320.Position.Y - v321.p0.Y,
                ["over"] = v_u_29.JumpCatchSettle
            }
        elseif v321 then
            v_u_94()
        end
        if v_u_32 then
            local v334 = v_u_14.frameOf(v_u_14.myId)
            local v335 = not v334 and 0 or v334.origin.Y
            v_u_32:catch(v_u_10.positionAt(p312, p313).Y - v335 < v_u_29.LowCatch)
        end
        local v336 = 0
        for _, v337 in v_u_14.balls do
            if not v337.plan or v337.plan.id ~= p312.id then
                continue
            end
            v336 = v337.heat or 0
        end
        v_u_15.play("catch", {
            ["heat"] = v336,
            ["dive"] = v315
        })
    end
end
local function v_u_342(p339, p340) -- name: reach
    -- upvalues: (copy) v_u_9, (copy) v_u_19, (copy) v_u_31, (ref) v_u_35, (copy) v_u_14
    local v341 = v_u_9.plus(v_u_19.person(v_u_31:GetAttribute("CatchReach")), p340)
    if v_u_35 and v_u_35.kind == "dive" then
        return v_u_19.dive(p339 - v_u_35.t0, v_u_35.high, v341)
    elseif v_u_35 and v_u_35.kind == "jump" then
        return v_u_19.jump(v341)
    elseif v_u_14.myVolley() then
        return v_u_19.jump(v341)
    else
        return v_u_19.standing(v341)
    end
end
local function v_u_348(p343, p344) -- name: doing
    -- upvalues: (ref) v_u_35, (copy) v_u_29, (copy) v_u_14, (ref) v_u_50, (ref) v_u_32
    if v_u_35 and v_u_35.kind == "dive" then
        return p344 - v_u_35.t0 < v_u_29.DiveTime + 0.05 and "Diving" or "Down"
    end
    if v_u_35 and v_u_35.kind == "jump" then
        return "Jumping"
    end
    if v_u_14.myVolley() or v_u_50 ~= nil and v_u_50.kickAt == nil then
        return "Volley"
    end
    if v_u_32 and v_u_32:isDown() then
        return "Down"
    end
    local v345 = p343.AssemblyLinearVelocity
    local v346 = v345.X
    local v347 = v345.Z
    return Vector3.new(v346, 0, v347).Magnitude > 1 and "Walking" or "Standing"
end
local function v_u_370(p349, p350, p351, p352, p353, p354) -- name: reachGap
    -- upvalues: (copy) v_u_10
    local _, v355 = v_u_10.closestXZ(p349, p350, p351)
    local v356 = p349
    local v357 = (1 / 0)
    local v358 = 0
    local v359 = 0
    for v360 = 1, 3 do
        local v361 = p349:Lerp(p350, v360 ~= 1 and (v360 == 2 and 0 or 1) or v355)
        local v362 = v361.X - p351.X
        local v363 = v361.Z - p351.Z
        local v364 = Vector3.new(v362, 0, v363).Magnitude - p353
        local v365 = math.max(v364, 0)
        local v366 = v361.Y - p352 - p354
        local v367 = math.max(v366, 0)
        local v368 = v365 * v365 + v367 * v367
        local v369 = math.sqrt(v368)
        if v369 >= v357 then
            continue
        end
        v356 = v361
        v359 = v367
        v358 = v365
        v357 = v369
    end
    return v357, v358, v359, v356
end
local v_u_371 = v_u_7.Ball.Size / 2
local function v_u_386(p372, p373, p374) -- name: partGap
    -- upvalues: (copy) v_u_371
    local v375 = p374.Position
    local v376 = p373 - p372
    local v377 = v376:Dot(v376)
    local v378
    if v377 < 1e-9 then
        v378 = 0
    else
        local v379 = (v375 - p372):Dot(v376) / v377
        v378 = math.clamp(v379, 0, 1)
    end
    local v380 = p374.Size
    local v381 = (p372 + v376 * v378 - v375).Magnitude - v_u_371
    local v382 = v380.X
    local v383 = v380.Y
    local v384 = v380.Z
    local v385 = v381 - math.min(v382, v383, v384) / 2
    return math.max(v385, 0)
end
local v_u_387 = { "Head", "LeftHand", "RightHand" }
local function v_u_407(p388, p389, p390, p391, p392, p393, p394, p395) -- name: noteNear
    -- upvalues: (copy) v_u_41, (copy) v_u_370, (copy) v_u_348, (copy) v_u_387, (copy) v_u_386
    local v396 = v_u_41[p388.id]
    if not v396 then
        v396 = {
            ["gap"] = (1 / 0),
            ["side"] = 0,
            ["up"] = 0,
            ["at"] = nil,
            ["doing"] = "Standing",
            ["part"] = "Hand",
            ["partGap"] = (1 / 0),
            ["at"] = p389
        }
        v_u_41[p388.id] = v396
    end
    local v397, v398, v399, v400 = v_u_370(p389, p390, p391.Position, p392, p393, p394)
    if v397 < v396.gap then
        local v401 = v_u_348(p391, p395)
        v396.gap = v397
        v396.side = v398
        v396.up = v399
        v396.at = v400
        v396.doing = v401
    end
    local v402 = p391.Parent
    if v402 then
        for _, v403 in v_u_387 do
            local v404 = v402:FindFirstChild(v403)
            if not (v404 and v404:IsA("BasePart")) then
                continue
            end
            local v405 = v_u_386(p389, p390, v404)
            if v405 >= v396.partGap then
                continue
            end
            local v406 = v403 == "Head" and "Head" or "Hand"
            v396.partGap = v405
            v396.part = v406
        end
    end
end
local function v_u_412(p408) -- name: sendNear
    -- upvalues: (copy) v_u_41, (copy) v_u_12, (copy) v_u_27
    local v409 = v_u_41[p408.id]
    v_u_41[p408.id] = nil
    if v409 and v409.gap ~= (1 / 0) then
        local v410 = v409.partGap == (1 / 0) and 99 or v409.partGap
        v_u_12.DuelInput:FireServer("near", {
            ["id"] = p408.id,
            ["gap"] = v409.gap,
            ["side"] = v409.side,
            ["up"] = v409.up,
            ["doing"] = v409.doing,
            ["part"] = v409.part,
            ["partGap"] = v410
        })
        local v411 = v409.side > 0 and v409.up > 0 and "WIDE AND OVER" or (v409.up > 0 and "OVER" or "WIDE")
        v_u_27.passed(v409.at, string.format("%s BY %.2f  %s  %s %.2f", v411, v409.gap, string.upper(v409.doing), string.upper(v409.part), v410))
    end
end
local function v_u_428(p413, p414) -- name: checkCatch
    -- upvalues: (copy) v_u_14, (copy) v_u_40, (copy) v_u_10, (copy) v_u_7, (copy) v_u_342, (copy) v_u_20, (copy) v_u_41, (copy) v_u_338, (copy) v_u_407, (copy) v_u_412
    local v415 = v_u_14.frameOf(v_u_14.myId)
    local v416 = not v415 and 0 or v415.origin.Y
    for _, v417 in v_u_14.balls do
        local v418 = v417.plan
        if v417.phase ~= "flight" or (not v418 or (v417.planKind ~= "kick" or (not v_u_14.onMySide(v417.target) or v_u_14.caught[v418.id]))) then
            continue
        end
        local v419 = v_u_40[v418.id] or v418.t0
        local v420 = v_u_10.arrival(v418) + v_u_7.Net.CatchSlack
        local v421 = math.min(p414, v420)
        if v419 >= v421 then
            continue
        end
        local v422 = v_u_10.positionAt(v418, v419)
        local v423 = v_u_10.positionAt(v418, v421)
        local v424, v425 = v_u_342(p414, v417.guard)
        local v426, v427 = v_u_20.touch(v422, v423, p413.Position, v416, v424, v425)
        if v426 then
            v_u_41[v418.id] = nil
            v_u_338(v418, v419 + v427 * (v421 - v419))
            return
        end
        v_u_407(v418, v422, v423, p413, v416, v424, v425, p414)
        v_u_40[v418.id] = v421
        if v420 > v421 then
            continue
        end
        v_u_412(v418)
    end
end
local function v_u_434(p429, p430) -- name: incoming
    -- upvalues: (copy) v_u_14, (copy) v_u_20, (copy) v_u_10, (copy) v_u_7
    for _, v431 in v_u_14.balls do
        if not v_u_14.onMySide(v431.target) then
            continue
        end
        local v432 = v431.windup
        if v431.phase == "windup" and (v432 and (v432.from and (v432.to and not v_u_14.isMine(v431.holder)))) then
            local v433 = v_u_20.meetLine(p430, v432.from, v432.to, v432.t0 or p429, v431.heat or 0)
            return v431, v_u_20.line(v432.from, v432.to, v432.bend), v433.Y
        else
            if v431.phase ~= "flight" or (v431.planKind ~= "kick" or (not v431.plan or (v_u_14.caught[v431.plan.id] or p429 > v_u_10.arrival(v431.plan) + v_u_7.Net.CatchSlack))) then
                continue
            end
            return v431, v_u_20.planFrom(v431.plan, p429), v_u_20.meetPlan(p430, v431.plan).Y
        end
    end
    return nil, nil, 0
end
local function v_u_448(p435, p436, p437) -- name: updateRange
    -- upvalues: (copy) v_u_434, (ref) v_u_35, (ref) v_u_51, (copy) v_u_19, (copy) v_u_31, (copy) v_u_20, (copy) v_u_14, (copy) v_u_52, (copy) v_u_12
    local v438, v439, v440 = v_u_434(p437, p436)
    if v438 and (v439 and (not v_u_35 or v_u_35.kind ~= "dive")) then
        local v441 = p436.origin.Y
        local v442 = p435.Position
        local v443 = v_u_19.person(v_u_31:GetAttribute("CatchReach"))
        local v444 = v_u_20.lit(v439, v442, v441, v443)
        local v445 = {
            ["ball"] = v438.id,
            ["lit"] = v444
        }
        if v444 then
            v444 = v_u_20.connects(v439, v440 - v441, v442, v441, v443)
        end
        v445.volley = v444
        v_u_51 = v445
        local v446 = v438.volley
        if v446 and (v_u_14.isMine(v446.keeper) and (v446.kind and (v446.strikeAt and (v438.phase == "flight" and (v438.plan and (not v_u_52[v446.t0] and v_u_19.volleyClip(v446.kind, v446.t0, v446.strikeAt, p437 + 0.05) == "swing")))))) then
            local v447 = v_u_20.meetPlan(p436, v438.plan)
            if not v_u_20.connects(v439, v447.Y - v441, v442, v441, v443) then
                v_u_52[v446.t0] = true
                v_u_14.volleyOffAt[v_u_14.myId] = p437
                v438.volley = nil
                v_u_12.DuelInput:FireServer("volleyOff", {
                    ["ball"] = v438.id
                })
            end
        end
    else
        v_u_51 = nil
    end
end
local function v_u_470(p449, p450) -- name: keepInBox
    -- upvalues: (copy) v_u_11, (copy) v_u_14, (copy) v_u_28
    local v451 = p449.Position
    local v452, _, v453 = v_u_11.toLocal(p450, v451)
    local v454, v455, v456, v457 = v_u_11.box(p450)
    if v454 - 0.001 <= v452 and (v452 <= v455 + 0.001 and (v456 - 0.001 <= v453 and v453 <= v457 + 0.001)) then
        return
    else
        local v458 = v_u_11.clampWorld(p450, v451)
        local v459 = v458.X - v451.X
        local v460 = math.abs(v459)
        local v461 = v458.Z - v451.Z
        if v460 + math.abs(v461) > 3 then
            local v462 = v_u_14.keepers[v_u_14.myId]
            local v463 = v_u_28.ready
            if v462 then
                v462 = v462.pitch
            end
            if v463(v462) then
                local v464 = v_u_11.homePosition(p450, v451.Y - p450.origin.Y)
                p449.CFrame = CFrame.lookAt(v464, v464 + p450.look)
                p449.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            end
        else
            p449.CFrame = CFrame.new(v458.X, v451.Y, v458.Z) * p449.CFrame.Rotation
            local v465 = p449.AssemblyLinearVelocity
            local v466 = v451.X - v458.X
            local v467 = v451.Z - v458.Z
            local v468 = Vector3.new(v466, 0, v467).Unit
            local v469 = v465:Dot(v468)
            if v469 > 0 then
                p449.AssemblyLinearVelocity = v465 - v468 * v469
            end
            return
        end
    end
end
local function v_u_509() -- name: step
    -- upvalues: (copy) v_u_14, (ref) v_u_150, (ref) v_u_151, (copy) v_u_31, (ref) v_u_35, (ref) v_u_32, (copy) v_u_23, (copy) v_u_29, (copy) v_u_19, (copy) v_u_94, (ref) v_u_37, (ref) v_u_38, (copy) v_u_15, (copy) v_u_470, (copy) v_u_85, (copy) v_u_428, (copy) v_u_448, (copy) v_u_27, (copy) v_u_342, (ref) v_u_51, (ref) v_u_46, (ref) v_u_43, (ref) v_u_44, (ref) v_u_45, (ref) v_u_47, (copy) v_u_267, (copy) v_u_121, (ref) v_u_39, (ref) v_u_49, (ref) v_u_50
    local v471 = v_u_14.myBall()
    if v471 and v471.holdStart ~= v_u_150 then
        v_u_150 = v471.holdStart
        v_u_151 = workspace:GetServerTimeNow()
    end
    local v472 = v_u_31.Character
    local v473, v474
    if v472 then
        v473 = v472:FindFirstChild("HumanoidRootPart")
        v474 = v472:FindFirstChildOfClass("Humanoid")
    else
        v473 = nil
        v474 = nil
    end
    if v473 and (v474 and (v_u_14.myId ~= 0 and v_u_14.role ~= "watch")) then
        if v474.AutoRotate then
            v474.AutoRotate = false
        end
        local v475 = workspace:GetServerTimeNow()
        local v476 = v_u_14.frameOf(v_u_14.myId)
        if v476 then
            local v477 = v_u_32
            if v477 then
                v477:setActive(true)
                v_u_23.driveBall(v477, v_u_14.myId)
                local v478 = v473.AssemblyLinearVelocity:Dot(v473.CFrame.RightVector)
                v477:shuffle((v_u_35 or math.abs(v478) < 1) and 0 or math.sign(v478), (math.abs(v478)))
                v477:update(v475)
            end
            if v_u_35 then
                local v479
                if v_u_35.kind == "dive" then
                    local v480 = (v475 - v_u_35.t0) / v_u_29.DiveTime
                    local v481 = math.clamp(v480, 0, 1)
                    local v482 = v_u_19.slide(v481)
                    local v483 = v_u_35.p1 - v_u_35.p0
                    local v484 = v483.Magnitude
                    if v484 > 1e-6 then
                        local v485 = v_u_35.p0
                        local v486 = v484 * v482
                        local v487 = v_u_35.stop
                        v479 = v485 + v483 * (math.min(v486, v487) / v484)
                    else
                        v479 = v_u_35.p0
                    end
                    if v_u_35.high then
                        local v488 = v_u_19.highLift(v475 - v_u_35.t0)
                        v479 = v479 + Vector3.new(0, v488, 0)
                    end
                elseif v_u_35.kind == "settle" then
                    if not v_u_35.over and (v_u_32 and not v_u_32:isDown()) then
                        local v489 = v_u_19.liftAfterCatch(v_u_35.lift or 0, v475 - v_u_35.t0)
                        local v490 = v_u_35
                        local v491 = v_u_35
                        v_u_35.t0 = v475
                        v490.lift = v489
                        v491.over = 0.25
                        v_u_35.endAt = v475 + 0.25
                    end
                    local v492 = v_u_35.p0
                    local v493 = v_u_19.liftAfterCatch(v_u_35.lift or 0, v475 - v_u_35.t0, v_u_35.over)
                    v479 = v492 + Vector3.new(0, v493, 0)
                else
                    local v494 = (v475 - v_u_35.t0) / v_u_29.JumpTime
                    local v495 = math.clamp(v494, 0, 1)
                    local v496 = v_u_35.p0
                    local v497 = v_u_29.JumpHeight
                    local v498 = 3.141592653589793 * v495
                    local v499 = v497 * math.sin(v498)
                    v479 = v496 + Vector3.new(0, v499, 0)
                end
                v473.CFrame = CFrame.new(v479) * v_u_35.rot
                v473.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                v473.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                if v_u_35.endAt <= v475 then
                    local v500 = v_u_35.kind == "jump"
                    v_u_94()
                    if v500 and not v_u_37 then
                        v_u_38 = v475 + v_u_29.WhiffFreeze
                        v_u_15.play("whiff")
                    end
                end
            else
                v_u_470(v473, v476)
                v_u_85(v473, v476)
            end
            if v_u_14.role == "keeper" then
                v_u_428(v473, v475)
                v_u_448(v473, v476, v475)
                if v_u_27.on then
                    local v501, v502 = v_u_342(v475)
                    v_u_27.frame(v473.Position, v476.origin.Y, v501, v502)
                end
            else
                v_u_51 = nil
                v_u_27.frame(nil, 0, 0, 0)
            end
            local v503 = v_u_14.myBall()
            if v503 and v_u_46 ~= v503.holdStart then
                v_u_46 = v503.holdStart
                v_u_43 = 0
                v_u_44 = 0
                v_u_45 = 2.5
                v_u_47 = nil
                v_u_267()
            end
            local v504 = v475 < v_u_38 or v_u_121(v475)
            if not v504 then
                if (v503 == nil or (v503.phase ~= "hold" or v475 - v_u_39 >= 0.6)) and (v_u_35 == nil and (v503 == nil or v503.phase ~= "windup")) then
                    local v505
                    if v_u_49 == nil or v_u_49.done ~= nil then
                        v505 = false
                    else
                        v505 = v_u_49.cancelled == nil
                    end
                    v504 = v505 or (v_u_50 ~= nil and v_u_50.kickAt == nil or (v_u_14.tutorialVolley or v_u_14.tutorialPlant))
                    if not v504 then
                        if v_u_32 == nil then
                            v504 = false
                        else
                            v504 = v_u_32:isDown()
                        end
                    end
                else
                    v504 = true
                end
            end
            v474.WalkSpeed = v504 and 0 or v_u_29.WalkSpeed
        end
    else
        local v506 = v_u_31.Character
        local v507, v508
        if v506 then
            v507 = v506:FindFirstChild("HumanoidRootPart")
            v508 = v506:FindFirstChildOfClass("Humanoid")
        else
            v507 = nil
            v508 = nil
        end
        if v_u_35 and (v507 and v508) then
            v507.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            v507.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            v508.PlatformStand = false
        end
        v_u_35 = nil
        if v_u_32 then
            v_u_32:setActive(false)
        end
        if v474 and not v474.AutoRotate then
            v474.AutoRotate = true
            v474.WalkSpeed = 12
        end
        return
    end
end
local function v_u_514(p510) -- name: setUpHumanoid
    -- upvalues: (ref) v_u_32, (copy) v_u_23, (copy) v_u_31
    local v511 = p510:WaitForChild("Humanoid", 10)
    if v511 then
        v511.UseJumpPower = true
        v511.JumpPower = 0
        v511.AutoRotate = false
    end
    v_u_32 = nil
    local v512, v513 = v_u_23.new(p510)
    if v_u_31.Character == p510 then
        v_u_32 = v512
        if not v512 then
            warn((("[Anim] no keeper clips on your character: %*"):format(v513)))
        end
    end
end
function v_u_33.leave() -- name: leave
    -- upvalues: (copy) v_u_14, (copy) v_u_26, (copy) v_u_12
    if v_u_14.myKey then
        v_u_26.ask(function()
            -- upvalues: (ref) v_u_14, (ref) v_u_12
            if v_u_14.myKey then
                v_u_12.DuelInput:FireServer("leave", {})
            end
        end)
    end
end
function v_u_33.play() -- name: play
    -- upvalues: (copy) v_u_14, (copy) v_u_16, (copy) v_u_13, (copy) v_u_12
    if v_u_14.myKey or v_u_14.menuOpen then
        return
    elseif v_u_14.guideHold or v_u_14.guide and not v_u_14.guidePlay then
        return
    elseif v_u_16.closing() then
        v_u_16.rejoin("Play")
        return
    elseif not v_u_14.teamBusy() then
        local v515 = v_u_14.partyNow()
        if v515 then
            local v516 = v_u_13.play(v515, workspace:GetServerTimeNow())
            if v515.preview or v516.press == "none" then
                return
            end
            if v516.press == "cancel" then
                v_u_12.DuelInput:FireServer("play", {
                    ["cancel"] = true
                })
                return
            end
        end
        v_u_12.DuelInput:FireServer("play", {})
    end
end
function v_u_33.start() -- name: start
    -- upvalues: (copy) v_u_4, (copy) v_u_14, (copy) v_u_33, (copy) v_u_24, (copy) v_u_5, (copy) v_u_25, (copy) v_u_3, (ref) v_u_55, (ref) v_u_49, (ref) v_u_50, (copy) v_u_31, (ref) v_u_149, (copy) v_u_2, (copy) v_u_509, (ref) v_u_35, (ref) v_u_32, (ref) v_u_38, (ref) v_u_43, (ref) v_u_47, (copy) v_u_40, (copy) v_u_41, (copy) v_u_514
    v_u_4:BindAction("HussPlay", function(_, p517)
        -- upvalues: (ref) v_u_14, (ref) v_u_33
        if v_u_14.myKey then
            return Enum.ContextActionResult.Pass
        end
        if p517 == Enum.UserInputState.Begin then
            v_u_33.play()
        end
        return Enum.ContextActionResult.Sink
    end, false, Enum.KeyCode.Return)
    v_u_4:BindActionAtPriority("HussSave", function(_, p518, p519)
        -- upvalues: (ref) v_u_14, (ref) v_u_24, (ref) v_u_5, (ref) v_u_33
        if p519.KeyCode == Enum.KeyCode.ButtonA then
            local v520
            if v_u_14.myId == 0 or v_u_14.role == "watch" then
                v520 = false
            else
                v520 = v_u_14.frameOf(v_u_14.myId) ~= nil
            end
            local v521 = v520 and (v_u_14.phase ~= "over" and not v_u_24.mouseFree())
            if v521 then
                v521 = v_u_5.SelectedObject == nil
            end
            if not v521 then
                return Enum.ContextActionResult.Pass
            end
        end
        if p518 == Enum.UserInputState.Begin then
            v_u_33.save()
        elseif p518 == Enum.UserInputState.End then
            v_u_33.release("fake")
        end
        return Enum.ContextActionResult.Sink
    end, false, Enum.ContextActionPriority.High.Value + 10, Enum.KeyCode.Space, Enum.KeyCode.ButtonA)
    v_u_4:BindAction("HussLeave", function(_, p522)
        -- upvalues: (ref) v_u_14, (ref) v_u_33
        if not v_u_14.myKey then
            return Enum.ContextActionResult.Pass
        end
        if p522 == Enum.UserInputState.Begin then
            v_u_33.leave()
        end
        return Enum.ContextActionResult.Sink
    end, false, Enum.KeyCode.Q, Enum.KeyCode.ButtonB)
    v_u_4:BindAction("HussPower", function(_, p523)
        -- upvalues: (ref) v_u_14, (ref) v_u_33
        local v524 = v_u_14.keepers[v_u_14.myId]
        if v_u_14.myKey and (v_u_14.myBall() ~= nil and v524) then
            local v525 = v524.charge
            if type(v525) == "number" then
                if p523 == Enum.UserInputState.Begin then
                    v_u_33.power()
                end
                return Enum.ContextActionResult.Sink
            end
        end
        return Enum.ContextActionResult.Pass
    end, false, Enum.KeyCode.E, Enum.KeyCode.ButtonY)
    v_u_25.onTrigger(function(p526, p527)
        -- upvalues: (ref) v_u_33, (ref) v_u_14, (ref) v_u_24, (ref) v_u_5
        local v528 = p526 == Enum.KeyCode.ButtonR2
        if p527 then
            local v529
            if v_u_14.myId == 0 or v_u_14.role == "watch" then
                v529 = false
            else
                v529 = v_u_14.frameOf(v_u_14.myId) ~= nil
            end
            local v530 = v529 and (v_u_14.phase ~= "over" and not v_u_24.mouseFree())
            if v530 then
                v530 = v_u_5.SelectedObject == nil
            end
            if v530 then
                if v528 then
                    v_u_33.kick()
                    return
                end
                v_u_33.fake()
            end
        else
            v_u_33.release(v528 and "kick" or "fake")
        end
    end)
    local v_u_531 = nil
    local v_u_532 = Vector2.zero
    v_u_3.InputBegan:Connect(function(p533, p534)
        -- upvalues: (ref) v_u_33, (ref) v_u_14, (ref) v_u_531, (ref) v_u_532
        if p534 then
            return
        else
            local v535 = Vector2.new(p533.Position.X, p533.Position.Y)
            if p533.UserInputType == Enum.UserInputType.MouseButton1 then
                v_u_33.kick(p533)
            elseif p533.UserInputType == Enum.UserInputType.MouseButton2 then
                if v_u_14.myBall() ~= nil then
                    v_u_33.save()
                    return
                end
            elseif p533.UserInputType == Enum.UserInputType.Touch and v535.X > workspace.CurrentCamera.ViewportSize.X * 0.4 then
                v_u_531 = p533
                v_u_532 = v535
            end
        end
    end)
    v_u_3.TouchMoved:Connect(function(p536)
        -- upvalues: (ref) v_u_531, (ref) v_u_55, (ref) v_u_532
        if p536 == v_u_531 then
            local v537 = Vector2.new(p536.Position.X, p536.Position.Y)
            v_u_55 = v_u_55 + (v537 - v_u_532)
            v_u_532 = v537
        end
    end)
    v_u_3.TouchEnded:Connect(function(p538)
        -- upvalues: (ref) v_u_531, (ref) v_u_49, (ref) v_u_50, (ref) v_u_33
        if p538 == v_u_531 then
            v_u_531 = nil
        end
        if v_u_49 and p538 == v_u_49.thumb or v_u_50 and p538 == v_u_50.thumb then
            v_u_33.release()
        end
    end)
    v_u_3.InputEnded:Connect(function(p539)
        -- upvalues: (ref) v_u_33
        if p539.UserInputType == Enum.UserInputType.MouseButton1 then
            v_u_33.release("kick")
        elseif p539.UserInputType == Enum.UserInputType.MouseButton2 then
            v_u_33.release("fake")
        end
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_31, (ref) v_u_149
        local v_u_540 = v_u_31:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 30)
        if v_u_540 then
            local v541, v542 = pcall(function()
                -- upvalues: (copy) v_u_540
                return require(v_u_540):GetControls()
            end)
            if v541 then
                v_u_149 = v542
                return
            end
            warn((("[Control] no ControlModule: the stick won\'t curve shots (%*)"):format(v542)))
        end
    end)
    v_u_2.PreSimulation:Connect(v_u_509)
    local v_u_543 = v_u_14.layoutVersion
    v_u_14.on("snapshot", function()
        -- upvalues: (ref) v_u_14, (ref) v_u_543, (ref) v_u_35, (ref) v_u_31, (ref) v_u_32, (ref) v_u_38, (ref) v_u_49, (ref) v_u_50, (ref) v_u_43, (ref) v_u_47, (ref) v_u_40, (ref) v_u_41
        if v_u_14.layoutVersion ~= v_u_543 then
            v_u_543 = v_u_14.layoutVersion
            if v_u_35 then
                local v544 = v_u_31.Character
                local v545, v546
                if v544 then
                    v545 = v544:FindFirstChild("HumanoidRootPart")
                    v546 = v544:FindFirstChildOfClass("Humanoid")
                else
                    v545 = nil
                    v546 = nil
                end
                if v_u_35 and (v545 and v546) then
                    v545.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    v545.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                    v546.PlatformStand = false
                end
                v_u_35 = nil
            end
            local v547 = v_u_31.Character
            local v548
            if v547 then
                v548 = v547:FindFirstChild("HumanoidRootPart")
                v547:FindFirstChildOfClass("Humanoid")
            else
                v548 = nil
            end
            local v549 = v_u_14.frameOf(v_u_14.myId)
            if v548 and v549 then
                local v550 = v548.Position
                v548.CFrame = CFrame.lookAt(v550, v550 + v549.look)
            end
            if v_u_32 then
                v_u_32:stopMove(0.05)
            end
            v_u_38 = 0
            v_u_49 = nil
            v_u_50 = nil
            v_u_43 = 0
            v_u_47 = nil
            local v551 = v_u_40
            table.clear(v551)
            local v552 = v_u_41
            table.clear(v552)
        end
    end)
    v_u_31.CharacterAdded:Connect(function(p553)
        -- upvalues: (ref) v_u_35, (ref) v_u_38, (ref) v_u_514
        v_u_35 = nil
        v_u_38 = 0
        v_u_514(p553)
    end)
    if v_u_31.Character then
        task.spawn(v_u_514, v_u_31.Character)
    end
end
return v_u_33
