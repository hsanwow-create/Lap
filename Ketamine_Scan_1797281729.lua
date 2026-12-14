local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.CrossQueue)
local v_u_3 = require(script.Parent.CrossTeam)
local v4 = {}
local v_u_5 = v_u_2.key
function v4.new(p_u_6) -- name: new
    -- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_1, (copy) v_u_2
    local v_u_7 = {}
    local v_u_8 = {}
    local v_u_9 = {}
    local v_u_10 = {}
    local v_u_11 = {}
    local v_u_12 = {}
    local v_u_13 = {}
    local v_u_14 = {}
    local v_u_15 = {}
    local v_u_16 = {}
    local v_u_17 = (-1 / 0)
    local v_u_18 = (-1 / 0)
    local v_u_19 = 0
    v_u_7.wake = false
    v_u_7.gaths = v_u_8
    v_u_7.trips = v_u_9
    local function v_u_24(p20) -- name: skipList
        -- upvalues: (copy) v_u_15, (copy) p_u_6
        local v21 = nil
        for v22, v23 in v_u_15[p20] or {} do
            if p_u_6.now() < v23 then
                v21 = v21 or {}
                table.insert(v21, v22)
            else
                v_u_15[p20][v22] = nil
            end
        end
        return v21
    end
    function v_u_7.onWay(p25) -- name: onWay
        -- upvalues: (copy) v_u_8, (ref) v_u_3
        local v26 = 0
        for v27, v28 in v_u_8 do
            if v27 == p25 or not v_u_3.isGathering(v28.last) then
                continue
            end
            v26 = v26 + v_u_3.onWay(v28.last)
        end
        return v26
    end
    function v_u_7.coming() -- name: coming
        -- upvalues: (copy) p_u_6, (copy) v_u_8, (ref) v_u_3
        local v29 = {}
        for _, v30 in p_u_6.players() do
            v29[v30.UserId] = v30
        end
        local v31 = 0
        for _, v32 in v_u_8 do
            if not v_u_3.isGathering(v32.last) then
                continue
            end
            for _, v33 in v32.last.taken do
                if type(v33) ~= "table" or (v33.cancel or v29[v33.u] ~= nil) then
                    continue
                end
                v31 = v31 + (v33.party or 1)
            end
        end
        return v31
    end
    local function v_u_45(p34, p35) -- name: ticketOf
        -- upvalues: (copy) p_u_6, (copy) v_u_7, (ref) v_u_1, (copy) v_u_24
        local v36
        if p34.fake then
            local v37 = p34.fake
            v36 = {
                ["u"] = nil,
                ["nm"] = nil,
                ["tr"] = nil,
                ["friend"] = false,
                ["cc"] = "",
                ["home"] = nil,
                ["u"] = v37.u,
                ["nm"] = v37.nm,
                ["tr"] = v37.tr,
                ["home"] = p35.rg
            }
        else
            local v38 = p_u_6.info(p34.player)
            v36 = {
                ["u"] = v38.u,
                ["nm"] = v38.nm,
                ["tr"] = v38.tr,
                ["friend"] = v38.friend,
                ["cc"] = v38.cc,
                ["home"] = v38.home or p35.rg,
                ["new"] = v38.new,
                ["ping"] = v38.ping,
                ["lvl"] = v38.lvl
            }
        end
        local v39 = (p34.mates and #p34.mates or 0) + 1
        v36.job = p_u_6.job
        v36.ver = p_u_6.ver
        v36.since = p34.since
        v36.at = p_u_6.now()
        v36.n = p35.n
        v36.room = p35.room - ((not p_u_6.others and 0 or p_u_6.others()) + v_u_7.onWay(nil))
        v36.host = false
        v36.rg = p35.rg
        v36.mm = p35.mm
        v36.mode = v_u_1.Queue.Team.Mode
        v36.party = v39
        if p34.mates and #p34.mates > 0 then
            local v40 = { v36.u }
            local v41 = v36.tr
            for _, v42 in p34.mates do
                local v43 = p_u_6.info(v42)
                local v44 = v43.u
                table.insert(v40, v44)
                v41 = v41 + v43.tr
                v36.friend = v36.friend or v43.friend
            end
            v36.us = v40
            v36.tr = v41 / v39
        end
        v36.skip = v_u_24(v36.u)
        return v36
    end
    local function v_u_49(p46, p47) -- name: mayOverwrite
        -- upvalues: (copy) p_u_6, (ref) v_u_1, (ref) v_u_3, (copy) v_u_9, (copy) v_u_8
        if type(p46) == "table" then
            if p46.job == p_u_6.job then
                local v48 = p46.claim
                if type(v48) == "table" and v_u_9[p46.claim.id] then
                    return false
                else
                    return (not v_u_3.isGathering(p46) or (not v_u_8[p46.u] or (p46.closed or p46.started))) and true or false
                end
            else
                return (p47 - (p46.at or (-1 / 0)) > v_u_1.Queue.Global.TicketLife or p46.claim == nil and (not v_u_3.isGathering(p46) or (p46.closed or p46.started))) and true or false
            end
        else
            return true
        end
    end
    local function v_u_60(p_u_50) -- name: post
        -- upvalues: (copy) p_u_6, (ref) v_u_5, (copy) v_u_49, (ref) v_u_1, (copy) v_u_10, (ref) v_u_3
        local v_u_51 = p_u_6.now()
        local v_u_52 = nil
        local v_u_53 = nil
        if p_u_6.map.update(v_u_5(p_u_50.u), function(p54)
            -- upvalues: (ref) v_u_52, (ref) v_u_53, (ref) v_u_49, (copy) v_u_51, (ref) p_u_6, (copy) p_u_50
            v_u_52 = nil
            v_u_53 = nil
            if not v_u_49(p54, v_u_51) then
                return nil
            end
            if type(p54) == "table" and p54.job == p_u_6.job then
                local v55 = p54.claim
                if type(v55) == "table" and not p54.claim.cancel then
                    v_u_53 = p54.claim
                end
            end
            v_u_52 = p_u_50
            return p_u_50
        end, v_u_1.Queue.Global.TicketLife) == false or v_u_52 == nil then
            return nil
        end
        v_u_10[p_u_50.u] = true
        if v_u_53 then
            local v56 = v_u_53.hostU
            if type(v56) == "number" then
                local v57 = v_u_53.id
                if type(v57) == "string" then
                    local v_u_58 = v_u_53.id
                    p_u_6.map.update(v_u_5(v_u_53.hostU), function(p59)
                        -- upvalues: (ref) v_u_3, (copy) v_u_58
                        return v_u_3.seatOff(p59, v_u_58, "left")
                    end, v_u_1.Queue.Global.ClaimLife)
                end
            end
        end
        return v_u_52
    end
    local function v_u_69(p61, p62) -- name: unpost
        -- upvalues: (copy) v_u_10, (copy) p_u_6, (ref) v_u_5, (ref) v_u_3, (copy) v_u_9, (ref) v_u_1
        if v_u_10[p61] then
            local v63, v64 = p_u_6.map.get(v_u_5(p61))
            if v64 ~= false then
                v_u_10[p61] = nil
                if type(v63) == "table" and (v63.job == p_u_6.job and not v_u_3.isGathering(v63)) then
                    if not p62 then
                        local v65 = v63.claim
                        if type(v65) == "table" and not v_u_9[v63.claim.id] then
                            local v66 = v63.claim.hostU
                            if type(v66) == "number" then
                                local v_u_67 = v63.claim.id
                                p_u_6.map.update(v_u_5(v63.claim.hostU), function(p68)
                                    -- upvalues: (ref) v_u_3, (copy) v_u_67
                                    return v_u_3.seatOff(p68, v_u_67, "left")
                                end, v_u_1.Queue.Global.ClaimLife)
                            end
                        end
                    end
                    p_u_6.map.remove(v_u_5(p61))
                end
            end
        else
            return
        end
    end
    local function v_u_82(p70, p_u_71, p72) -- name: tripOff
        -- upvalues: (copy) v_u_9, (copy) p_u_6, (ref) v_u_5, (ref) v_u_3, (ref) v_u_1, (copy) v_u_15, (copy) v_u_16, (copy) v_u_10
        v_u_9[p70.id] = nil
        local v_u_73 = p70.id
        p_u_6.map.update(v_u_5(p70.hostU), function(p74)
            -- upvalues: (ref) v_u_3, (copy) v_u_73, (copy) p_u_71
            return v_u_3.seatOff(p74, v_u_73, p_u_71)
        end, v_u_1.Queue.Global.ClaimLife)
        p_u_6.map.update(v_u_5(p70.u), function(p75)
            -- upvalues: (ref) v_u_3, (copy) v_u_73
            return v_u_3.unclaim(p75, v_u_73)
        end, v_u_1.Queue.Global.TicketLife)
        v_u_15[p70.u] = v_u_15[p70.u] or {}
        v_u_15[p70.u][p70.hostU] = p_u_6.now() + v_u_3.skipFor(p_u_71)
        local v76 = p_u_6.duel
        if p70.fake then
            v_u_16[p70.u] = nil
            v_u_10[p70.u] = nil
            p_u_6.map.remove(v_u_5(p70.u))
        elseif v76 then
            local v77 = {}
            for _, v78 in p70.kids do
                if v76.holding(v78) ~= v_u_73 then
                    continue
                end
                table.insert(v77, v78)
            end
            if #v77 > 0 then
                v76.drop(v77, p_u_71, p72)
            end
        end
        local v79 = p70.kids[1]
        local v80 = p72 or "Cancelled"
        local v81 = p_u_6.now() - p70.at
        if p_u_6.log and v79 ~= nil then
            p_u_6.log(v79, v80, p_u_71, v81)
        end
    end
    local function v_u_88(p83) -- name: beat
        -- upvalues: (copy) p_u_6, (ref) v_u_5, (ref) v_u_3, (ref) v_u_1
        local v_u_84 = p83.id
        local v_u_85 = p_u_6.now()
        local v_u_86 = p83.sent
        p_u_6.map.update(v_u_5(p83.hostU), function(p87)
            -- upvalues: (ref) v_u_3, (copy) v_u_84, (copy) v_u_85, (copy) v_u_86
            return v_u_3.beatSeat(p87, v_u_84, v_u_85, v_u_86)
        end, v_u_1.Queue.Global.ClaimLife)
    end
    local function v_u_121(p89, p90) -- name: stepTrip
        -- upvalues: (copy) p_u_6, (copy) v_u_82, (ref) v_u_5, (ref) v_u_3, (copy) v_u_88, (copy) v_u_14, (copy) v_u_9, (copy) v_u_16, (copy) v_u_10, (ref) v_u_1
        local v91 = p_u_6.duel
        local v92 = p_u_6.now()
        local v93 = p89.id
        local v94 = true
        local v95 = true
        for _, v96 in p89.kids do
            if not table.find(p_u_6.players(), v96) then
                v94 = false
            end
            if v91.holding(v96) == v93 then
                continue
            end
            v95 = false
        end
        if p89.sent and (p89.retryAt and #p89.kids > 0) then
            local v97 = {}
            for _, v98 in p89.kids do
                if not table.find(p_u_6.players(), v98) then
                    continue
                end
                table.insert(v97, v98)
            end
            if #v97 == 0 then
                p89.retryAt = nil
            else
                for _, v99 in v97 do
                    if v91.holding(v99) == v93 then
                        continue
                    end
                    v_u_82(p89, "left")
                    return
                end
                local v100, v101 = p_u_6.map.get(v_u_5(p89.hostU))
                if v101 ~= false then
                    local v102, v103 = v_u_3.guestState(v100, p89.claim, v92)
                    if v102 == "off" then
                        v_u_82(p89, v103, "Failed")
                        return
                    end
                end
                if p89.retryAt <= v92 then
                    p89.retryAt = nil
                    p89.tries = p89.tries + 1
                    p89.sent = v92
                    v_u_88(p89)
                    local v104, v105 = p_u_6.teleport(v97, p89.hostJob, {
                        ["team"] = v93
                    })
                    if not v104 then
                        v_u_14[v97[1]] = v105 or "Failure"
                        return
                    end
                else
                    v_u_88(p89)
                end
            end
        elseif p89.sent then
            if v94 and #p89.kids ~= 0 then
                if v92 - p89.sent > v_u_1.Queue.Global.TeleportGiveUp then
                    v_u_82(p89, "Stuck", "Failed")
                end
            else
                v_u_88(p89)
                v_u_9[v93] = nil
                if p89.fake then
                    v_u_16[p89.u] = nil
                end
                if not p89.founder then
                    local v106 = p89.u
                    if not v_u_10[v106] then
                        return
                    end
                    local v107, v108 = p_u_6.map.get(v_u_5(v106))
                    if v108 == false then
                        return
                    end
                    v_u_10[v106] = nil
                    if type(v107) == "table" and (v107.job == p_u_6.job and not v_u_3.isGathering(v107)) then
                        p_u_6.map.remove(v_u_5(v106))
                    end
                end
            end
        elseif v94 and v95 then
            if p90 then
                v_u_82(p89, "update")
                return
            else
                local v109, v110 = p_u_6.map.get(v_u_5(p89.hostU))
                if v110 == false then
                    return
                else
                    local v111, v112 = v_u_3.guestState(v109, p89.claim, v92)
                    local v113, v114 = p_u_6.map.get(v_u_5(p89.u))
                    if v114 ~= false and type(v113) == "table" then
                        local v115 = v113.claim
                        if type(v115) == "table" and (v113.claim.id == v93 and v113.claim.cancel) then
                            v112 = v113.claim.why or "by them"
                            v111 = "off"
                        end
                    end
                    if v111 == "off" then
                        v_u_82(p89, v112)
                        return
                    else
                        if v111 == "go" and not p89.acked then
                            p89.acked = true
                            p89.goAt = v92 + v_u_1.Queue.FoundLead
                            if not p89.fake and v91.reveal then
                                v91.reveal(p89.kids, v93, p89.at + v_u_1.Queue.Team.LandGrace)
                            end
                        end
                        if p89.acked then
                            if p89.goAt <= v92 then
                                if p89.fake and p89.fake.mode == "cancel" then
                                    v_u_82(p89, "by them")
                                    return
                                else
                                    p89.sent = v92
                                    p89.tries = 1
                                    v_u_88(p89)
                                    if not p89.fake then
                                        for _, v116 in p89.kids do
                                            v91.waitEnd(v116, "Moved")
                                        end
                                        local v117 = p89.kids[1]
                                        local v118 = v92 - p89.at
                                        if p_u_6.log and v117 ~= nil then
                                            p_u_6.log(v117, "Moved", nil, v118)
                                        end
                                        local v119, v120 = p_u_6.teleport(p89.kids, p89.hostJob, {
                                            ["team"] = v93
                                        })
                                        if not v119 then
                                            v_u_14[p89.kids[1]] = v120 or "Failure"
                                        end
                                    end
                                end
                            else
                                v_u_88(p89)
                                return
                            end
                        else
                            return
                        end
                    end
                end
            end
        else
            v_u_82(p89, "left")
            return
        end
    end
    local function v_u_134(p122, p123, p124, p125, p126) -- name: claimSeat
        -- upvalues: (copy) p_u_6, (ref) v_u_3, (copy) v_u_9, (ref) v_u_1, (ref) v_u_5
        local v127 = p_u_6.now()
        local v_u_128 = p_u_6.guid()
        local v129, _, _ = v_u_3.seatClaim(p_u_6.map, p123, p122, v127, v_u_128)
        if not v129 then
            return false
        end
        v_u_9[v_u_128] = {
            ["id"] = nil,
            ["u"] = nil,
            ["kids"] = nil,
            ["hostU"] = nil,
            ["hostJob"] = nil,
            ["gid"] = nil,
            ["claim"] = nil,
            ["at"] = nil,
            ["acked"] = false,
            ["goAt"] = (1 / 0),
            ["sent"] = nil,
            ["tries"] = 0,
            ["retryAt"] = nil,
            ["founder"] = nil,
            ["fake"] = nil,
            ["id"] = v_u_128,
            ["u"] = p122.u,
            ["kids"] = p124,
            ["hostU"] = p123.u,
            ["hostJob"] = p123.job,
            ["gid"] = p123.gid,
            ["claim"] = v129,
            ["at"] = v127,
            ["founder"] = p126,
            ["fake"] = p125
        }
        local v130 = p_u_6.duel
        if not p125 then
            if not v130.hold(p124, {
                ["id"] = nil,
                ["role"] = "guest",
                ["name"] = nil,
                ["userId"] = nil,
                ["gid"] = nil,
                ["untilAt"] = nil,
                ["quiet"] = true,
                ["id"] = v_u_128,
                ["name"] = p123.nm,
                ["userId"] = p123.u,
                ["gid"] = p123.gid,
                ["untilAt"] = v127 + v_u_1.Queue.Team.LandGrace
            }) then
                v_u_9[v_u_128] = nil
                p_u_6.map.update(v_u_5(p123.u), function(p131)
                    -- upvalues: (ref) v_u_3, (copy) v_u_128
                    return v_u_3.unseat(p131, v_u_128)
                end, v_u_1.Queue.Global.ClaimLife)
                p_u_6.map.update(v_u_5(p122.u), function(p132)
                    -- upvalues: (ref) v_u_3, (copy) v_u_128
                    return v_u_3.unclaim(p132, v_u_128)
                end, v_u_1.Queue.Global.TicketLife)
                return false
            end
            local v133 = p124[1]
            if p_u_6.log and v133 ~= nil then
                p_u_6.log(v133, "Found", nil, nil)
            end
        end
        p_u_6.publish(p123.job, {
            ["team"] = v_u_128,
            ["u"] = p123.u
        })
        return true
    end
    local function v_u_140(p135) -- name: lineupOf
        local v136 = {
            ["sides"] = {
                {},
                {}
            },
            ["standIns"] = { p135.seats[1], p135.seats[2] },
            ["late"] = {}
        }
        for _, v137 in p135.ppl do
            local v138 = v136.sides[v137.side]
            local v139 = v137.u
            table.insert(v138, v139)
        end
        return v136
    end
    local function v_u_192(p_u_141, p_u_142, p_u_143, p_u_144) -- name: stepGath
        -- upvalues: (copy) p_u_6, (ref) v_u_5, (ref) v_u_3, (copy) v_u_140, (copy) v_u_7, (ref) v_u_17, (copy) v_u_24, (ref) v_u_1, (copy) v_u_8, (copy) v_u_13, (copy) v_u_12
        local v_u_145 = p_u_6.duel
        local v_u_146 = p_u_6.now()
        local v_u_147 = p_u_141.gid
        local function v_u_155(p148) -- name: hereOf
            -- upvalues: (copy) p_u_144, (copy) v_u_145, (copy) v_u_147
            local v149 = {}
            for _, v150 in p148.ppl do
                local v151 = p_u_144[v150.u]
                local v152 = v150.u
                local v153
                if v151 == nil then
                    v153 = false
                else
                    v153 = v_u_145.inside(v151, v_u_147)
                end
                v149[v152] = v153
            end
            for _, v154 in p148.taken do
                if type(v154) ~= "table" then
                    continue
                end
                v149[v154.u] = p_u_144[v154.u] ~= nil
            end
            return v149
        end
        local v_u_156 = {}
        local v_u_157 = nil
        local v_u_158 = nil
        local v_u_159 = {}
        local v_u_160 = nil
        if p_u_6.map.update(v_u_5(p_u_141.u), function(p161)
            -- upvalues: (ref) v_u_156, (ref) v_u_157, (ref) v_u_158, (ref) v_u_159, (ref) v_u_160, (ref) v_u_3, (ref) p_u_6, (copy) v_u_147, (ref) v_u_140, (copy) p_u_142, (copy) p_u_141, (ref) v_u_7, (copy) v_u_155, (ref) v_u_17, (copy) p_u_143, (copy) v_u_146, (ref) v_u_24
            v_u_156 = {}
            v_u_157 = nil
            v_u_158 = nil
            v_u_159 = {}
            v_u_160 = nil
            if v_u_3.isGathering(p161) and (p161.job == p_u_6.job and p161.gid == v_u_147) then
                for _, v162 in p161.taken do
                    if type(v162) ~= "table" then
                        continue
                    end
                    local v163 = v162.id
                    if type(v163) ~= "string" then
                        continue
                    end
                    v_u_159[v162.id] = v162.job
                end
                if p161.started then
                    local v164 = v_u_140(p161)
                    v_u_158 = "started"
                    v_u_157 = v164
                    return nil
                end
                if p161.closed then
                    v_u_158 = "closed"
                    return nil
                end
            elseif v_u_3.isGathering(p161) and p161.job == p_u_6.job then
                v_u_156 = {
                    {
                        ["what"] = "lost"
                    }
                }
                return nil
            end
            local v165 = {
                ["job"] = p_u_6.job,
                ["room"] = p_u_142.room
            }
            local v166 = p_u_141.u
            v165.others = (not p_u_6.others and 0 or p_u_6.others()) + v_u_7.onWay(v166)
            v165.here = not v_u_3.isGathering(p161) and {} or v_u_155(p161)
            v165.n = p_u_142.n
            local v167 = p_u_142.host
            if v167 then
                local v168 = p_u_6.now() < v_u_17
                v167 = not v168
            end
            v165.host = v167
            v165.closing = p_u_143
            local v169, v170 = v_u_3.tick(p161, v_u_146, v165)
            v_u_156 = v170
            if v169 == nil then
                return nil
            end
            v169.skip = v_u_24(p_u_141.u)
            if not v_u_3.due(v169, v_u_146) then
                v_u_160 = v169
                return v169
            end
            local v171, v172 = v_u_3.start(v169, v_u_146)
            v_u_157 = v172
            return v171
        end, v_u_1.Queue.Global.TicketLife) == false then
            return
        else
            local v173 = v_u_158 == "closed"
            local v174 = v_u_160
            local v175 = v_u_157
            local v176 = v_u_159
            local v177 = false
            for _, v178 in v_u_156 do
                if v178.what == "off" then
                    if v178.call then
                        local v179 = v178.u
                        local v_u_180 = v178.id
                        local v_u_181 = v178.why
                        p_u_6.map.update(v_u_5(v179), function(p182)
                            -- upvalues: (copy) v_u_180, (copy) v_u_181
                            if type(p182) == "table" then
                                local v183 = p182.claim
                                if type(v183) == "table" and (p182.claim.id == v_u_180 and not p182.claim.cancel) then
                                    p182.claim.cancel = true
                                    p182.claim.why = v_u_181
                                    return p182
                                end
                            end
                            return nil
                        end, v_u_1.Queue.Global.ClaimLife)
                    end
                    local v184 = v176[v178.id]
                    if v184 then
                        p_u_6.publish(v184, {
                            ["team"] = v178.id
                        })
                    end
                    if v178.why ~= "Unauthorized" then
                        continue
                    end
                    v_u_17 = v_u_146 + v_u_1.Queue.Global.RefusedFor
                elseif v178.what == "ack" then
                    local v185 = v176[v178.id]
                    if not v185 then
                        continue
                    end
                    p_u_6.publish(v185, {
                        ["team"] = v178.id
                    })
                elseif v178.what == "close" then
                    v173 = true
                else
                    if v178.what ~= "lost" then
                        continue
                    end
                    v177 = true
                end
            end
            if v177 then
                v_u_8[p_u_141.u] = nil
                local v186 = p_u_6.duel
                if v186 then
                    v186.release(v_u_147, "lost")
                end
                return
            elseif v175 then
                for _, v187 in v175.late do
                    v_u_13[v187] = true
                end
                v_u_8[p_u_141.u] = nil
                p_u_6.map.remove(v_u_5(p_u_141.u))
                v_u_145.start(v_u_147, v175)
                return
            elseif v173 then
                p_u_6.map.remove(v_u_5(p_u_141.u))
                v_u_8[p_u_141.u] = nil
                local v188 = p_u_6.duel
                if v188 then
                    v188.release(v_u_147, "closed")
                end
            elseif v174 then
                p_u_141.last = v174
                for _, v189 in v174.taken do
                    if type(v189) ~= "table" or v189.cancel then
                        continue
                    end
                    v_u_12[v189.u] = {
                        ["gid"] = v_u_147,
                        ["id"] = v189.id,
                        ["untilAt"] = v189.at + v_u_1.Queue.Global.ArriveWithin + v_u_1.Queue.Global.TeleportGiveUp
                    }
                end
                local v190 = v_u_3.pips(v174)
                local v191 = ("%*:%*"):format(v190[1], v190[2])
                if v_u_145.pips and v191 ~= p_u_141.pips then
                    p_u_141.pips = v191
                    v_u_145.pips(v_u_147, v190)
                end
            end
        end
    end
    local function v_u_219(p193, p194) -- name: press
        -- upvalues: (copy) p_u_6, (copy) v_u_8, (ref) v_u_3, (copy) v_u_45, (copy) v_u_7, (ref) v_u_17, (ref) v_u_5, (ref) v_u_1, (copy) v_u_69, (copy) v_u_49, (copy) v_u_10, (copy) v_u_60
        local v195 = p_u_6.duel
        local v_u_196 = p_u_6.now()
        local v197 = {}
        for _, v198 in v_u_8 do
            if not v_u_3.isGathering(v198.last) then
                continue
            end
            local v199 = v198.last
            table.insert(v197, v199)
        end
        local v200 = (p193.mates and #p193.mates or 0) + 1
        local v201 = {
            ["tr"] = 0,
            ["party"] = nil,
            ["party"] = v200
        }
        local v_u_202 = v_u_45(p193, p194)
        v201.tr = v_u_202.tr
        local v203 = {
            ["public"] = p194.host,
            ["arenas"] = p193.fake and 0 or v195.arenas(),
            ["room"] = p194.room - ((not p_u_6.others and 0 or p_u_6.others()) + v_u_7.onWay(nil)),
            ["refusing"] = p_u_6.now() < v_u_17
        }
        local v204, v205 = v_u_3.how(v203, v201, v197)
        local v206 = v200 > 1 and v204 ~= "seek" and "seek" or v204
        if v206 == "join" and (v205 and not p193.fake) then
            local v_u_207 = nil
            local v_u_208 = nil
            local v_u_209 = v205.gid
            if p_u_6.map.update(v_u_5(v205.u), function(p210)
                -- upvalues: (ref) v_u_207, (ref) v_u_208, (ref) p_u_6, (copy) v_u_209, (ref) v_u_3, (copy) v_u_202
                v_u_207 = nil
                v_u_208 = nil
                if type(p210) ~= "table" or (p210.job ~= p_u_6.job or p210.gid ~= v_u_209) then
                    return nil
                end
                local v211, v212 = v_u_3.join(p210, v_u_202.u, v_u_202.tr)
                v_u_207 = v212
                v_u_208 = v211
                return v211
            end, v_u_1.Queue.Global.TicketLife) ~= false and v_u_207 then
                v_u_69(v_u_202.u)
                local v213 = v_u_8[v205.u]
                if v213 then
                    v213.last = v_u_208
                end
                v195.seat(p193.player, v_u_209, v_u_207, false)
                return nil
            end
        elseif v206 == "open" and not p193.fake then
            local v214 = p_u_6.guid()
            local v215 = table.clone(v_u_202)
            v215.host = v_u_3.hosts({
                ["public"] = p194.host,
                ["arenas"] = v203.arenas,
                ["refusing"] = p_u_6.now() < v_u_17
            })
            local v_u_216 = v_u_3.open(v215)
            v_u_216.gid = v214
            local v_u_217 = false
            if p_u_6.map.update(v_u_5(v_u_202.u), function(p218)
                -- upvalues: (ref) v_u_217, (ref) v_u_49, (copy) v_u_196, (copy) v_u_216
                v_u_217 = false
                if not v_u_49(p218, v_u_196) then
                    return nil
                end
                v_u_217 = true
                return v_u_216
            end, v_u_1.Queue.Global.TicketLife) ~= false and v_u_217 then
                v_u_10[v_u_202.u] = nil
                if v195.open(p193.player, v214) then
                    v_u_8[v_u_202.u] = {
                        ["gid"] = v214,
                        ["u"] = v_u_202.u,
                        ["last"] = v_u_216
                    }
                    return nil
                end
                p_u_6.map.remove(v_u_5(v_u_202.u))
            end
        end
        return v_u_60(v_u_202)
    end
    function v_u_7.arrived(p220) -- name: arrived
        -- upvalues: (copy) v_u_11, (copy) p_u_6, (copy) v_u_7
        v_u_11[p220] = {
            ["at"] = p_u_6.now()
        }
        v_u_7.wake = true
    end
    function v_u_7.teleportFailed(p221, p222) -- name: teleportFailed
        -- upvalues: (copy) v_u_14, (copy) v_u_7
        v_u_14[p221] = p222
        v_u_7.wake = true
    end
    function v_u_7.message(_) -- name: message
        -- upvalues: (copy) v_u_7
        v_u_7.wake = true
    end
    function v_u_7.poke() -- name: poke
        -- upvalues: (copy) v_u_7
        v_u_7.wake = true
    end
    function v_u_7.nudge(p223) -- name: nudge
        -- upvalues: (copy) v_u_11, (copy) v_u_7
        if v_u_11[p223] then
            v_u_7.wake = true
        end
    end
    function v_u_7.fake(p224, p225) -- name: fake
        -- upvalues: (copy) v_u_16, (copy) p_u_6, (copy) v_u_7
        local v226 = 1
        while v_u_16[-(p224 * 100 + v226)] do
            v226 = v226 + 1
        end
        local v227 = -(p224 * 100 + v226)
        v_u_16[v227] = {
            ["u"] = v227,
            ["tr"] = p225.tr,
            ["nm"] = p225.nm or "Fake",
            ["mode"] = p225.mode == "cancel" and "cancel" or "noshow",
            ["since"] = p_u_6.now()
        }
        v_u_7.wake = true
        return v227
    end
    v_u_7.fakes = v_u_16
    function v_u_7.close() -- name: close
        -- upvalues: (copy) p_u_6, (copy) v_u_8, (ref) v_u_5, (ref) v_u_3, (ref) v_u_1, (copy) v_u_9, (copy) v_u_82, (copy) v_u_10, (copy) v_u_69
        if p_u_6.duel ~= nil then
            for v228, v229 in v_u_8 do
                local v230, v231 = p_u_6.map.get(v_u_5(v228))
                local v232
                if v231 == false or (not v_u_3.isGathering(v230) or v230.gid ~= v229.gid) then
                    v232 = v229.last
                else
                    v232 = v230
                end
                for _, v233 in v_u_3.closeOff(v232) do
                    local v234 = v233.u
                    local v_u_235 = v233.id
                    local v_u_236 = "closing"
                    p_u_6.map.update(v_u_5(v234), function(p237)
                        -- upvalues: (copy) v_u_235, (copy) v_u_236
                        if type(p237) == "table" then
                            local v238 = p237.claim
                            if type(v238) == "table" and (p237.claim.id == v_u_235 and not p237.claim.cancel) then
                                p237.claim.cancel = true
                                p237.claim.why = v_u_236
                                return p237
                            end
                        end
                        return nil
                    end, v_u_1.Queue.Global.ClaimLife)
                end
                if v231 == false or v_u_3.isGathering(v230) and v230.gid == v229.gid then
                    p_u_6.map.remove(v_u_5(v228))
                end
                v_u_8[v228] = nil
            end
            for v239, v240 in v_u_9 do
                if v240.sent then
                    v_u_9[v239] = nil
                else
                    v_u_82(v240, "closing")
                end
            end
            for v241 in v_u_10 do
                v_u_69(v241)
            end
        end
    end
    function v_u_7.step() -- name: step
        -- upvalues: (copy) v_u_7, (copy) p_u_6, (copy) v_u_12, (copy) v_u_14, (copy) v_u_9, (ref) v_u_2, (ref) v_u_1, (copy) v_u_82, (copy) v_u_11, (copy) v_u_8, (ref) v_u_3, (copy) v_u_13, (ref) v_u_5, (copy) v_u_192, (copy) v_u_121, (copy) v_u_16, (copy) v_u_69, (copy) v_u_219, (copy) v_u_10, (ref) v_u_19, (ref) v_u_18, (copy) v_u_134
        v_u_7.wake = false
        local v242 = p_u_6.duel
        if v242 == nil then
            return
        end
        local v243 = p_u_6.now()
        local v244 = p_u_6.server()
        local v245
        if v242.closing == nil then
            v245 = false
        else
            v245 = v242.closing()
        end
        local v246 = {}
        for _, v247 in p_u_6.players() do
            v246[v247.UserId] = v247
        end
        for v248, v249 in v_u_12 do
            if v249.untilAt >= v243 then
                continue
            end
            v_u_12[v248] = nil
        end
        for v250, v251 in v_u_14 do
            v_u_14[v250] = nil
            if v251 == "IsTeleporting" then
                continue
            end
            for _, v252 in table.clone(v_u_9) do
                if not table.find(v252.kids, v250) or v252.retryAt then
                    continue
                end
                local v253
                if v252.sent then
                    v253 = v_u_2.retry(v251, v252.tries, v243, v252.at + v_u_1.Queue.Team.LandGrace)
                else
                    v253 = nil
                end
                if v253 then
                    v252.retryAt = v253
                    local v254 = v243 - v252.at
                    if not p_u_6.log or v250 == nil then
                        continue
                    end
                    p_u_6.log(v250, "Retry", v251, v254)
                else
                    v_u_82(v252, v251, "Failed")
                end
            end
        end
        for v255, v256 in v_u_11 do
            local v_u_257 = v255.UserId
            if v246[v_u_257] == nil then
                v_u_11[v255] = nil
            else
                local v258 = nil
                local v259 = nil
                for _, v260 in v_u_8 do
                    if not v_u_3.isGathering(v260.last) then
                        continue
                    end
                    for _, v261 in v260.last.taken do
                        if type(v261) ~= "table" or (v261.cancel or v261.u ~= v_u_257) then
                            continue
                        end
                        v259 = v260
                        v258 = v261
                    end
                end
                local v262 = v_u_12[v_u_257]
                if v258 == nil and (not v256.late and (not v262 or v243 > v262.untilAt)) then
                    v_u_11[v255] = nil
                else
                    if v258 and (v259 and (not v256.late and v_u_13[v258.id])) then
                        v256.late = true
                    end
                    if v258 and (v259 and (not v256.late and (not v242.ready(v255, v259.gid, v258.side) and v243 - v256.at > v_u_1.Queue.Team.LandGrace))) then
                        local v_u_263 = v258.id
                        p_u_6.map.update(v_u_5(v259.u), function(p264)
                            -- upvalues: (ref) v_u_3, (copy) v_u_263
                            return v_u_3.unseat(p264, v_u_263)
                        end, v_u_1.Queue.Global.ClaimLife)
                        v256.late = true
                    end
                    local v265
                    if v258 == nil or v259 == nil then
                        v265 = false
                    else
                        v265 = not v256.late
                    end
                    local v266 = v242.ready
                    local v267
                    if v265 then
                        v267 = v259.gid
                    else
                        v267 = nil
                    end
                    local v268
                    if v265 then
                        v268 = v258.side
                    else
                        v268 = nil
                    end
                    if not v266(v255, v267, v268) then
                        break
                    end
                    v_u_11[v255] = nil
                    local v269
                    if v258 and (v259 and not v256.late) then
                        local v_u_270 = v258.id
                        local v_u_271 = v259.gid
                        local v_u_272 = "late"
                        local v_u_273 = nil
                        local v_u_274 = nil
                        local v279 = p_u_6.map.update(v_u_5(v259.u), function(p275)
                            -- upvalues: (ref) v_u_272, (ref) v_u_273, (ref) v_u_274, (ref) v_u_3, (ref) p_u_6, (copy) v_u_271, (copy) v_u_270, (copy) v_u_257
                            v_u_272 = "late"
                            v_u_273 = nil
                            v_u_274 = nil
                            if not v_u_3.isGathering(p275) or (p275.job ~= p_u_6.job or p275.gid ~= v_u_271) then
                                return nil
                            end
                            local v276, v277, v278 = v_u_3.land(p275, v_u_270, v_u_257)
                            v_u_272 = v277
                            v_u_273 = v278
                            v_u_274 = v276
                            return v276
                        end, v_u_1.Queue.Global.TicketLife)
                        if v279 == false or (v_u_272 ~= "seat" or not v_u_273) then
                            if v279 == false then
                                v_u_11[v255] = v256
                            else
                                v_u_12[v_u_257] = nil
                                v242.late(v255)
                                v269 = v243 - v256.at
                                if not p_u_6.log or v255 == nil then
                                    break
                                end
                                p_u_6.log(v255, "Landed", "late", v269)
                            end
                        else
                            v_u_12[v_u_257] = nil
                            v259.last = v_u_274
                            if v242.seat(v255, v_u_271, v_u_273, true) then
                                local v280 = v243 - v256.at
                                if not p_u_6.log or v255 == nil then
                                    break
                                end
                                p_u_6.log(v255, "Landed", nil, v280)
                            else
                                v_u_12[v_u_257] = nil
                                v242.late(v255)
                                v269 = v243 - v256.at
                                if not p_u_6.log or v255 == nil then
                                    break
                                end
                                p_u_6.log(v255, "Landed", "late", v269)
                            end
                        end
                    else
                        v_u_12[v_u_257] = nil
                        v242.late(v255)
                        v269 = v243 - v256.at
                        if not p_u_6.log or v255 == nil then
                            break
                        end
                        p_u_6.log(v255, "Landed", "late", v269)
                    end
                end
            end
        end
        for _, v281 in table.clone(v_u_8) do
            v_u_192(v281, v244, v245, v246)
        end
        for _, v282 in table.clone(v_u_9) do
            if not v_u_9[v282.id] then
                continue
            end
            v_u_121(v282, v245)
        end
        local v283 = {}
        for _, v284 in not v244.posts and {} or v242.searching() do
            if v242.holding(v284.player) ~= nil then
                continue
            end
            table.insert(v283, v284)
        end
        for v285, v286 in v_u_16 do
            if v243 - v286.since > v_u_1.Queue.Team.Fill then
                v_u_16[v285] = nil
                v_u_69(v285)
            else
                local v287 = false
                for _, v288 in v_u_9 do
                    if v288.u ~= v286.u then
                        continue
                    end
                    v287 = true
                end
                if v287 then
                    break
                end
                local v289 = {
                    ["player"] = nil,
                    ["since"] = nil,
                    ["fake"] = nil,
                    ["since"] = v286.since,
                    ["fake"] = v286
                }
                table.insert(v283, v289)
            end
        end
        local v290 = {}
        local v291 = {}
        if not v245 then
            for _, v292 in v283 do
                local v293 = v_u_219(v292, v244)
                if not v293 then
                    continue
                end
                v290[v293.u] = true
                table.insert(v291, {
                    ["w"] = v292,
                    ["tk"] = v293
                })
            end
        end
        for v294 in v_u_10 do
            local v295 = false
            for _, v296 in v_u_9 do
                if v296.u ~= v294 then
                    continue
                end
                v295 = true
            end
            if v290[v294] or v295 then
                break
            end
            v_u_69(v294)
        end
        local v297 = {}
        for _, v298 in v291 do
            local v299 = {}
            if v298.w.player then
                local v300 = v298.w.player
                table.insert(v299, v300)
                for _, v301 in v298.w.mates or {} do
                    table.insert(v299, v301)
                end
            end
            local v302 = {
                ["me"] = nil,
                ["kids"] = nil,
                ["fake"] = nil,
                ["founder"] = false,
                ["me"] = v298.tk,
                ["kids"] = v299,
                ["fake"] = v298.w.fake
            }
            table.insert(v297, v302)
        end
        if not v245 then
            for v303, v304 in v_u_8 do
                local v305 = false
                for _, v306 in v_u_9 do
                    if v306.u ~= v303 then
                        continue
                    end
                    v305 = true
                end
                local v307 = v246[v303]
                if v305 or (not v307 or (not v_u_3.lone(v304.last) or (not v_u_3.mayTravel(v304.last) or v242.holding(v307) ~= nil))) then
                    break
                end
                local v308 = {
                    ["me"] = nil,
                    ["kids"] = nil,
                    ["fake"] = nil,
                    ["founder"] = true,
                    ["me"] = v304.last,
                    ["kids"] = { v307 }
                }
                table.insert(v297, v308)
            end
        end
        if #v297 == 0 then
            v_u_19 = 0
            return
        elseif v243 - v_u_18 < v_u_19 then
            return
        else
            v_u_18 = v243
            local v309 = p_u_6.map.range(v_u_1.Queue.Global.ReadMax)
            if v309 ~= nil then
                local v310 = {
                    [p_u_6.job] = true
                }
                local v311 = 1
                for _, v312 in v309 do
                    if type(v312) ~= "table" then
                        continue
                    end
                    local v313 = v312.job
                    if type(v313) ~= "string" or v310[v312.job] then
                        continue
                    end
                    v310[v312.job] = true
                    v311 = v311 + 1
                end
                v_u_19 = v_u_3.readGap(#v309, v311)
                for _, v314 in v297 do
                    local v315 = v_u_3.pick(v314.me, v309, v243)
                    if not v315 then
                        continue
                    end
                    v_u_134(v314.me, v315, v314.kids, v314.fake, v314.founder)
                end
            end
        end
    end
    return v_u_7
end
return v4
