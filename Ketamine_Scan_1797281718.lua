local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Regions)
local v_u_344 = {
    ["key"] = function(p3) -- name: key
        return tostring(p3)
    end,
    ["roomNeeded"] = function() -- name: roomNeeded
        -- upvalues: (copy) v_u_1
        return v_u_1.Queue.Global.Room
    end,
    ["hostOf"] = function(p4, p5) -- name: hostOf
        -- upvalues: (copy) v_u_344
        local v6 = p4.host
        if v6 then
            v6 = p4.room >= v_u_344.roomNeeded()
        end
        local v7 = p5.host
        if v7 then
            v7 = p5.room >= v_u_344.roomNeeded()
        end
        if p4.friend and p5.friend then
            return nil
        elseif p4.friend then
            return v6 and "a" or nil
        elseif p5.friend then
            return v7 and "b" or nil
        else
            return v6 and v7 and (p4.n == p5.n and (p4.u < p5.u and "a" or "b") or (p4.n < p5.n and "a" or "b")) or (v6 and "a" or (v7 and "b" or nil))
        end
    end,
    ["sameVersion"] = function(p8, p9) -- name: sameVersion
        local v10
        if p8.ver == nil then
            v10 = false
        else
            v10 = p8.ver == p9.ver
        end
        return v10
    end,
    ["band"] = function(p11, p12) -- name: band
        -- upvalues: (copy) v_u_1
        local v13 = v_u_1.Queue.Global.Band
        local v14 = v_u_1.Road.Tiers
        local v15 = v14[#v14].at
        if v15 <= p11.tr and v15 <= p12.tr then
            return (1 / 0)
        end
        local v16 = v13.Min
        local v17 = v13.Share * p11.tr
        local v18 = v13.Share * p12.tr
        return math.max(v16, v17, v18)
    end,
    ["sameRegion"] = function(p19, p20) -- name: sameRegion
        -- upvalues: (copy) v_u_2, (copy) v_u_1
        if not (v_u_2.known(p19) and v_u_2.known(p20)) then
            return false
        end
        if p19 == p20 then
            return true
        end
        local v21 = v_u_2.km(p19, p20)
        local v22
        if v21 == nil then
            v22 = false
        else
            v22 = v21 <= v_u_1.Queue.Global.SameKm
        end
        return v22
    end,
    ["km"] = function(p23, p24) -- name: km
        -- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_344
        local v25
        if p23.home == nil or p23.home == "" then
            v25 = p23.rg
        else
            v25 = p23.home
        end
        local v26 = p24.rg
        return v_u_2.known(v25) and v_u_2.known(v26) and (v_u_344.sameRegion(v25, v26) and 0 or (v_u_2.km(v25, v26) or (1 / 0))) or ((p23.cc == "" or (p24.cc == "" or p23.cc == p24.cc)) and 0 or v_u_1.Queue.Global.UnknownKm)
    end,
    ["row"] = function(p27) -- name: row
        -- upvalues: (copy) v_u_1
        local v28 = v_u_1.Queue.Global.Tiers
        local v29 = v28[1]
        for _, v30 in v28 do
            if v30.At > p27 then
                continue
            end
            v29 = v30
        end
        return v29
    end,
    ["apart"] = function(p31, p32) -- name: apart
        -- upvalues: (copy) v_u_344
        local v33 = v_u_344.hostOf(p31, p32)
        if v33 == nil then
            local v34 = p31.tr - p32.tr
            return math.abs(v34), v_u_344.band(p31, p32), nil
        end
        local v35
        if v33 == "a" then
            v35 = p31
        else
            v35 = p32
        end
        local v36 = v_u_344.km(p31, v35)
        local v37 = v_u_344.km
        local v38 = math.max(v36, v37(p32, v35))
        local v39 = p31.tr - p32.tr
        return math.abs(v39), v_u_344.band(p31, p32), v38
    end,
    ["allowed"] = function(p40, p41, p42) -- name: allowed
        -- upvalues: (copy) v_u_344
        return v_u_344.pairRow(p40, p41, p42) ~= nil
    end,
    ["pairRow"] = function(p43, p44, p45) -- name: pairRow
        -- upvalues: (copy) v_u_344, (copy) v_u_1
        if not v_u_344.sameVersion(p43, p44) then
            return nil
        end
        if (p43.mm or "Default") ~= (p44.mm or "Default") or (p43.mode or "1v1") ~= (p44.mode or "1v1") then
            return nil
        end
        if p43.new == true ~= (p44.new == true) then
            return nil
        end
        local v46, v47, v48 = v_u_344.apart(p43, p44)
        if v48 == nil then
            return nil
        end
        local v49 = p45 - p43.since
        local v50 = p45 - p44.since
        local v51 = math.min(v49, v50)
        local v52 = math.max(v49, v50)
        local v53 = v_u_344.row(v51)
        local v54
        if v53.Band == nil or v46 <= v53.Band * v47 then
            v54 = v48 <= v53.Km
        else
            v54 = false
        end
        if v54 then
            return v53.At
        end
        local v55 = v_u_344.row(v52)
        if v_u_1.Queue.Global.OtherAfter <= v51 then
            local v56
            if v55.Band == nil or v46 <= v55.Band * v47 then
                v56 = v48 <= v55.Km
            else
                v56 = false
            end
            if v56 then
                return v55.At
            end
        end
        return nil
    end,
    ["pick"] = function(p57, p58, p59) -- name: pick
        -- upvalues: (copy) v_u_2, (copy) v_u_344, (copy) v_u_1
        local v60
        if p57.home == nil or p57.home == "" then
            v60 = p57.rg
        else
            v60 = p57.home
        end
        local v61 = v_u_2.known(v60) and v_u_2.known(p57.rg)
        if v61 then
            v61 = not v_u_344.sameRegion(v60, p57.rg)
        end
        local v62 = false
        local v63 = (1 / 0)
        local v64 = nil
        for _, v65 in p58 do
            if type(v65) ~= "table" then
                continue
            end
            local v66
            if v65.skip == nil or table.find(v65.skip, p57.u) == nil then
                if p57.skip == nil then
                    v66 = false
                else
                    v66 = table.find(p57.skip, v65.u) ~= nil
                end
            else
                v66 = true
            end
            if v65.u == p57.u or (v65.job == p57.job or (v65.claim ~= nil or (v66 or (p59 - v65.at > v_u_1.Queue.Global.Fresh or not v_u_344.allowed(p57, v65, p59))))) then
                continue
            end
            local v67
            if v61 then
                local v68
                if v_u_344.hostOf(p57, v65) == "a" then
                    v68 = p57
                else
                    v68 = v65
                end
                v67 = v_u_344.sameRegion(v68.rg, v60)
            else
                v67 = false
            end
            local v69 = v65.tr - p57.tr
            local v70 = math.abs(v69)
            local v71 = v64 == nil or v67 and not v62
            if not v71 then
                if v67 == v62 then
                    if v70 < v63 then
                        v71 = true
                    elseif v70 == v63 then
                        v71 = v65.since < v64.since
                    else
                        v71 = false
                    end
                else
                    v71 = false
                end
            end
            if not v71 then
                continue
            end
            v64 = v65
            v63 = v70
            v62 = v67
        end
        return v64
    end,
    ["standIn"] = function(p72) -- name: standIn
        -- upvalues: (copy) v_u_1
        local v73 = v_u_1.Queue.StandIn
        if p72.mog then
            return false, nil, "Mog"
        elseif p72.lossRun >= v73.Losses then
            return false, p72.roll, "LossRun"
        elseif p72.matches < v_u_1.Fair.Protect.Matches then
            return true, v73.NewKidAt, "NewKid"
        else
            return true, v73.Backstop, "Backstop"
        end
    end,
    ["cushion"] = function(p74) -- name: cushion
        -- upvalues: (copy) v_u_1
        local v75 = v_u_1.Queue.StandIn
        if p74 < v75.Losses then
            return nil
        end
        local v76 = v75.Targets
        local v77 = #v75.Targets
        local v78 = p74 - v75.Losses + 1
        return v76[math.min(v77, v78)]
    end,
    ["retry"] = function(p79, p80, p81, p82) -- name: retry
        -- upvalues: (copy) v_u_1
        local v83 = v_u_1.Queue.Global.Retry
        if p79 == "Failure" or p79 == "Flooded" then
            if v83.Tries < p80 then
                return nil
            else
                local v84 = p81 + v83.After * p80
                if p82 < v84 + v83.Load then
                    return nil
                else
                    return v84
                end
            end
        else
            return nil
        end
    end,
    ["new"] = function(p_u_85) -- name: new
        -- upvalues: (copy) v_u_1, (copy) v_u_344
        local v_u_86 = {}
        local v_u_87 = {}
        local v_u_88 = {}
        local v_u_89 = {}
        local v_u_90 = {}
        local v_u_91 = (-1 / 0)
        local v_u_92 = (-1 / 0)
        local v_u_93 = false
        local v_u_94 = 0
        local v_u_95 = {}
        local v_u_96 = {}
        local v_u_97 = (-1 / 0)
        local v_u_98 = {}
        local function v_u_107(p99, p100) -- name: noAgain
            -- upvalues: (copy) v_u_96, (copy) v_u_95, (copy) p_u_85, (ref) v_u_1
            local v101 = ("%*:%*"):format(p99.kidU, p99.other.u)
            local v102 = (p100 == "GameFull" or (p100 == "full" or (p100 == "Failure" or (p100 == "Flooded" or p100 == "Unauthorized")))) and true or p100 == "refused"
            if v102 then
                v102 = not v_u_96[v101]
            end
            if v102 then
                v_u_96[v101] = true
            end
            v_u_95[p99.kidU] = v_u_95[p99.kidU] or {}
            local v103 = v_u_95[p99.kidU]
            local v104 = p99.other.u
            local v105 = p_u_85.now()
            local v106
            if v102 then
                v106 = v_u_1.Queue.Global.SkipFull
            else
                v106 = v_u_1.Queue.Global.SkipFor
            end
            v103[v104] = v105 + v106
        end
        local function v_u_112(p108) -- name: skipList
            -- upvalues: (copy) v_u_95, (copy) p_u_85
            local v109 = nil
            for v110, v111 in v_u_95[p108] or {} do
                if p_u_85.now() < v111 then
                    v109 = v109 or {}
                    table.insert(v109, v110)
                else
                    v_u_95[p108][v110] = nil
                end
            end
            return v109
        end
        v_u_86.away = nil
        function v_u_86.live() -- name: live
            -- upvalues: (ref) v_u_93, (copy) p_u_85, (ref) v_u_92, (ref) v_u_1
            local v113 = v_u_93
            if v113 then
                v113 = p_u_85.now() - v_u_92 <= v_u_1.Queue.Global.LiveFor
            end
            return v113
        end
        v_u_86.pairs = v_u_87
        local function v_u_117(p114) -- name: landed
            -- upvalues: (copy) v_u_88, (copy) p_u_85
            for v115, v116 in v_u_88 do
                if v116.id ~= p114.id or not p_u_85.isHere(v115) then
                    continue
                end
                return true
            end
            return false
        end
        local function v_u_120() -- name: hosting
            -- upvalues: (copy) v_u_87, (copy) v_u_117
            local v118 = 0
            for _, v119 in v_u_87 do
                if v119.role ~= "host" or v_u_117(v119) then
                    continue
                end
                v118 = v118 + 1
            end
            return v118
        end
        local function v_u_130(p121, p122, p_u_123) -- name: callOff
            -- upvalues: (copy) v_u_87, (copy) v_u_107, (copy) p_u_85, (ref) v_u_1
            v_u_87[p121.id] = nil
            v_u_107(p121, p_u_123)
            local v124 = p121.other.u
            local v_u_125 = p121.id
            p_u_85.map.update(tostring(v124), function(p126)
                -- upvalues: (copy) v_u_125, (copy) p_u_123
                if type(p126) == "table" then
                    local v127 = p126.claim
                    if type(v127) == "table" and p126.claim.id == v_u_125 then
                        p126.claim.cancel = true
                        p126.claim.why = p_u_123
                        return p126
                    end
                end
                return nil
            end, v_u_1.Queue.Global.ClaimLife)
            local v128 = p_u_85.map.remove
            local v129 = p121.kidU
            v128((tostring(v129)))
            if p_u_85.duel.holding(p121.kid) == p121.id then
                p_u_85.duel.drop(p121.kid, p122, p_u_123)
            end
            p_u_85.log(p121.kid, p122, p_u_123, p_u_85.now() - p121.at)
        end
        local function v_u_143(p131, p132, p133, p134, p135) -- name: start
            -- upvalues: (copy) p_u_85, (ref) v_u_1, (copy) v_u_87
            local v136 = p_u_85.now()
            local v137 = p133.hostU == p132 and "host" or "guest"
            if p_u_85.duel.hold(p131, {
                ["id"] = p133.id,
                ["role"] = v137,
                ["name"] = p134.nm,
                ["userId"] = p134.u,
                ["trophies"] = p134.tr,
                ["untilAt"] = v136 + v_u_1.Queue.Global.ArriveWithin,
                ["quiet"] = p135 and true or nil
            }) then
                v_u_87[p133.id] = {
                    ["id"] = nil,
                    ["role"] = nil,
                    ["kid"] = nil,
                    ["kidU"] = nil,
                    ["other"] = nil,
                    ["at"] = nil,
                    ["untilAt"] = nil,
                    ["goAt"] = nil,
                    ["sent"] = false,
                    ["sentAt"] = 0,
                    ["tries"] = 0,
                    ["retryAt"] = nil,
                    ["acked"] = nil,
                    ["row"] = nil,
                    ["id"] = p133.id,
                    ["role"] = v137,
                    ["kid"] = p131,
                    ["kidU"] = p132,
                    ["other"] = p134,
                    ["at"] = v136,
                    ["untilAt"] = v136 + v_u_1.Queue.Global.ArriveWithin,
                    ["goAt"] = v136 + v_u_1.Queue.FoundLead,
                    ["acked"] = not p135,
                    ["row"] = p133.row
                }
                p_u_85.log(p131, v137 == "host" and "Hosting" or "Found", nil, nil, p133.row)
                return true
            end
            local v138 = p134.u
            local v_u_139 = p133.id
            local v_u_140 = nil
            p_u_85.map.update(tostring(v138), function(p141)
                -- upvalues: (copy) v_u_139, (copy) v_u_140
                if type(p141) == "table" then
                    local v142 = p141.claim
                    if type(v142) == "table" and p141.claim.id == v_u_139 then
                        p141.claim.cancel = true
                        p141.claim.why = v_u_140
                        return p141
                    end
                end
                return nil
            end, v_u_1.Queue.Global.ClaimLife)
            p_u_85.map.remove((tostring(p132)))
            return false
        end
        local function v_u_179(p144, p145, p146) -- name: claimed
            -- upvalues: (copy) v_u_87, (copy) p_u_85, (ref) v_u_1, (ref) v_u_97, (copy) v_u_120, (ref) v_u_344, (copy) v_u_143
            local v_u_147 = p145.claim
            if v_u_87[v_u_147.id] then
                return
            elseif v_u_147.cancel then
                local v148 = p_u_85.map.remove
                local v149 = p145.u
                v148((tostring(v149)))
                return
            else
                local v150
                if v_u_147.hostU == p145.u then
                    v150 = v_u_147.guestU
                else
                    v150 = v_u_147.hostU
                end
                local v151, v152 = p_u_85.map.get((tostring(v150)))
                if v152 == false then
                    return
                else
                    local v153
                    if type(v151) == "table" then
                        local v154 = v151.claim
                        if type(v154) == "table" then
                            v153 = v151.claim.id == v_u_147.id
                        else
                            v153 = false
                        end
                    else
                        v153 = false
                    end
                    if not v153 then
                        local v155 = v_u_147.at
                        if type(v155) == "number" and p_u_85.now() - v_u_147.at < v_u_1.Queue.Global.ClaimGrace then
                            return
                        end
                    end
                    if v153 and not v151.claim.cancel then
                        if v151.ver == p_u_85.ver then
                            if v_u_147.hostU == p145.u and (p146 or (p_u_85.now() < v_u_97 or p_u_85.server().room - v_u_120() < v_u_344.roomNeeded())) then
                                local v_u_156 = p_u_85.now() < v_u_97 and not p146 and "refused" or "full"
                                local v_u_157 = v_u_147.id
                                p_u_85.map.update(tostring(v150), function(p158)
                                    -- upvalues: (copy) v_u_157, (copy) v_u_156
                                    if type(p158) == "table" then
                                        local v159 = p158.claim
                                        if type(v159) == "table" and p158.claim.id == v_u_157 then
                                            p158.claim.cancel = true
                                            p158.claim.why = v_u_156
                                            return p158
                                        end
                                    end
                                    return nil
                                end, v_u_1.Queue.Global.ClaimLife)
                                local v160 = p_u_85.map.remove
                                local v161 = p145.u
                                v160((tostring(v161)))
                                p_u_85.log(p144, "Cancelled", v_u_156, nil)
                            elseif v_u_143(p144, p145.u, v_u_147, v151, false) then
                                local v_u_162 = v_u_87[v_u_147.id]
                                if v_u_162 and v_u_162.role == "guest" then
                                    local v163 = p_u_85.map.update
                                    local v164 = v_u_162.other.u
                                    v163(tostring(v164), function(p165)
                                        -- upvalues: (copy) v_u_162, (ref) p_u_85
                                        if type(p165) == "table" then
                                            local v166 = p165.claim
                                            if type(v166) == "table" and (p165.claim.id == v_u_162.id and not p165.claim.cancel) then
                                                p165.claim.beat = p_u_85.now()
                                                if v_u_162.sent then
                                                    p165.claim.sent = v_u_162.sentAt
                                                end
                                                return p165
                                            end
                                        end
                                        return nil
                                    end, v_u_1.Queue.Global.ClaimLife)
                                end
                                local v167 = p_u_85.map.update
                                local v168 = p145.u
                                v167(tostring(v168), function(p169)
                                    -- upvalues: (copy) v_u_147
                                    if type(p169) == "table" then
                                        local v170 = p169.claim
                                        if type(v170) == "table" and p169.claim.id == v_u_147.id then
                                            p169.claim.ack = true
                                            return p169
                                        end
                                    end
                                    return nil
                                end, v_u_1.Queue.Global.ClaimLife)
                            end
                        else
                            local v_u_171 = v_u_147.id
                            local v_u_172 = nil
                            p_u_85.map.update(tostring(v150), function(p173)
                                -- upvalues: (copy) v_u_171, (copy) v_u_172
                                if type(p173) == "table" then
                                    local v174 = p173.claim
                                    if type(v174) == "table" and p173.claim.id == v_u_171 then
                                        p173.claim.cancel = true
                                        p173.claim.why = v_u_172
                                        return p173
                                    end
                                end
                                return nil
                            end, v_u_1.Queue.Global.ClaimLife)
                            local v175 = p_u_85.map.remove
                            local v176 = p145.u
                            v175((tostring(v176)))
                            p_u_85.log(p144, "Cancelled", "version", nil)
                            return
                        end
                    else
                        local v177 = p_u_85.map.remove
                        local v178 = p145.u
                        v177((tostring(v178)))
                        return
                    end
                end
            end
        end
        local function v_u_207(p180, p181, p182) -- name: claimPair
            -- upvalues: (copy) p_u_85, (ref) v_u_344, (ref) v_u_1, (copy) v_u_143
            local v183 = p_u_85.now()
            local v184 = v_u_344.hostOf(p181, p182) == "a"
            local v_u_185 = {
                ["id"] = p_u_85.guid()
            }
            local v186
            if v184 then
                v186 = p181.u
            else
                v186 = p182.u
            end
            v_u_185.hostU = v186
            local v187
            if v184 then
                v187 = p182.u
            else
                v187 = p181.u
            end
            v_u_185.guestU = v187
            local v188
            if v184 then
                v188 = p181.job
            else
                v188 = p182.job
            end
            v_u_185.hostJob = v188
            v_u_185.at = v183
            v_u_185.row = v_u_344.pairRow(p181, p182, v183)
            local v_u_189, v_u_190
            if p182.u < p181.u then
                v_u_189 = p181
                v_u_190 = p182
            else
                v_u_189 = p182
                v_u_190 = p181
            end
            local v_u_191 = false
            local v192 = p_u_85.map.update
            local v193 = v_u_190.u
            local v195 = v192(tostring(v193), function(p194)
                -- upvalues: (ref) v_u_191, (copy) v_u_190, (copy) v_u_185
                v_u_191 = false
                if type(p194) ~= "table" or (p194.claim ~= nil or p194.job ~= v_u_190.job) then
                    return nil
                end
                p194.claim = v_u_185
                v_u_191 = true
                return p194
            end, v_u_1.Queue.Global.ClaimLife)
            local v196 = v_u_191
            if v196 then
                v196 = v195 ~= false
            end
            if not v196 then
                return nil
            end
            local v_u_197 = false
            local v198 = p_u_85.map.update
            local v199 = v_u_189.u
            local v201 = v198(tostring(v199), function(p200)
                -- upvalues: (ref) v_u_197, (copy) v_u_189, (copy) v_u_185
                v_u_197 = false
                if type(p200) ~= "table" or (p200.claim ~= nil or p200.job ~= v_u_189.job) then
                    return nil
                end
                p200.claim = v_u_185
                v_u_197 = true
                return p200
            end, v_u_1.Queue.Global.ClaimLife)
            local v202 = v_u_197
            if v202 then
                v202 = v201 ~= false
            end
            if v202 then
                p182.claim = v_u_185
                if v_u_143(p180, p181.u, v_u_185, p182, true) then
                    p_u_85.publish(p182.job, {
                        ["id"] = v_u_185.id,
                        ["u"] = p182.u
                    })
                end
                return v_u_185
            end
            local v203 = p_u_85.map.update
            local v204 = v_u_190.u
            v203(tostring(v204), function(p205)
                -- upvalues: (copy) v_u_185
                if type(p205) == "table" then
                    local v206 = p205.claim
                    if type(v206) == "table" and p205.claim.id == v_u_185.id then
                        p205.claim = nil
                        return p205
                    end
                end
                return nil
            end, v_u_1.Queue.Global.TicketLife)
            return nil
        end
        function v_u_86.arrived(p208, p209) -- name: arrived
            -- upvalues: (copy) v_u_88, (copy) p_u_85, (copy) v_u_86
            v_u_88[p208] = {
                ["id"] = p209,
                ["at"] = p_u_85.now()
            }
            v_u_86.wake = true
        end
        function v_u_86.teleportFailed(p210, p211) -- name: teleportFailed
            -- upvalues: (copy) v_u_89, (copy) v_u_86
            v_u_89[p210] = p211
            v_u_86.wake = true
        end
        function v_u_86.message(_) -- name: message
            -- upvalues: (copy) v_u_86
            v_u_86.wake = true
        end
        function v_u_86.nudge(p212) -- name: nudge
            -- upvalues: (copy) v_u_88, (copy) v_u_86
            if v_u_88[p212] then
                v_u_86.wake = true
            end
        end
        v_u_86.wake = false
        function v_u_86.close() -- name: close
            -- upvalues: (copy) v_u_87, (copy) v_u_130, (copy) v_u_90, (copy) p_u_85
            for v213, v214 in v_u_87 do
                if v214.role == "guest" and v214.sent then
                    v_u_87[v213] = nil
                else
                    v_u_130(v214, "Cancelled", "closing")
                end
            end
            for v215 in v_u_90 do
                v_u_90[v215] = nil
                local v216, v217 = p_u_85.map.get((tostring(v215)))
                if v217 ~= false and (type(v216) ~= "table" or v216.job ~= p_u_85.job) then
                    continue
                end
                p_u_85.map.remove((tostring(v215)))
            end
        end
        function v_u_86.step() -- name: step
            -- upvalues: (copy) v_u_86, (copy) p_u_85, (ref) v_u_93, (copy) v_u_89, (copy) v_u_87, (ref) v_u_344, (copy) v_u_98, (ref) v_u_1, (copy) v_u_130, (copy) v_u_88, (copy) v_u_120, (copy) v_u_117, (copy) v_u_107, (ref) v_u_97, (copy) v_u_90, (copy) v_u_112, (ref) v_u_92, (copy) v_u_179, (ref) v_u_91, (ref) v_u_94, (copy) v_u_207
            v_u_86.wake = false
            local v218 = p_u_85.now()
            local v219 = p_u_85.server()
            v_u_93 = v219.posts
            for v220, v221 in v_u_89 do
                v_u_89[v220] = nil
                if v221 == "IsTeleporting" then
                    continue
                end
                for _, v222 in v_u_87 do
                    if v222.kid ~= v220 or (v222.role ~= "guest" or v222.retryAt) then
                        continue
                    end
                    local v223
                    if v222.sent and p_u_85.isHere(v220) then
                        v223 = v_u_344.retry(v221, v222.tries, v218, v222.untilAt)
                    else
                        v223 = nil
                    end
                    if v223 then
                        v222.retryAt = v223
                        p_u_85.log(v222.kid, "Retry", v221, v218 - v222.at)
                    else
                        if v221 == "Unauthorized" then
                            v_u_98[v222.other.job] = v218 + v_u_1.Queue.Global.RefusedFor
                        end
                        v_u_130(v222, "Failed", v221)
                    end
                end
            end
            for v224, v225 in v_u_88 do
                if p_u_85.isHere(v224) then
                    if not p_u_85.duel.ready(v224) then
                        continue
                    end
                    v_u_88[v224] = nil
                    local v226 = v_u_87[v225.id]
                    local v227
                    if v226 == nil or (v226.role ~= "host" or v226.other.u ~= v224.UserId) then
                        v227 = false
                    else
                        v227 = p_u_85.duel.holding(v226.kid) == v225.id
                    end
                    if v227 and v226 then
                        v_u_87[v225.id] = nil
                        local v228 = p_u_85.map.remove
                        local v229 = v226.kidU
                        v228((tostring(v229)))
                        local v230 = p_u_85.map.remove
                        local v231 = v226.other.u
                        v230((tostring(v231)))
                    end
                    local v232 = p_u_85.duel.arrive
                    local v233
                    if v227 then
                        v233 = v225.id
                    else
                        v233 = nil
                    end
                    local v234 = v232(v224, v233)
                    if v227 and v226 then
                        p_u_85.log(v226.kid, v234 and "Arrived" or "Cancelled", not v234 and "join" or nil, v218 - v226.at)
                    end
                    p_u_85.log(v224, "Landed", not v227 and "no pair" or (not v234 and "join" or nil), v218 - v225.at)
                else
                    v_u_88[v224] = nil
                end
            end
            local v235 = v_u_120() - v219.room
            while v235 > 0 do
                local v236 = nil
                for _, v237 in v_u_87 do
                    if v237.role ~= "host" or (v_u_117(v237) or v236 ~= nil and v237.at <= v236.at) then
                        continue
                    end
                    v236 = v237
                end
                if not v236 then
                    break
                end
                v_u_130(v236, "Cancelled", "full")
                v235 = v235 - 1
            end
            local v238
            if p_u_85.duel.closing == nil then
                v238 = false
            else
                v238 = p_u_85.duel.closing()
            end
            for v239, v_u_240 in v_u_87 do
                local v241 = p_u_85.map.get
                local v242 = v_u_240.kidU
                local v243 = v241((tostring(v242)))
                local v244
                if type(v243) == "table" then
                    local v245 = v243.claim
                    if type(v245) == "table" then
                        v244 = v243.claim.id == v239
                    else
                        v244 = false
                    end
                else
                    v244 = false
                end
                local v246
                if v244 then
                    v246 = v243.claim.cancel == true
                else
                    v246 = v244
                end
                if not v_u_240.acked then
                    local v247 = p_u_85.map.get
                    local v248 = v_u_240.other.u
                    local v249 = v247((tostring(v248)))
                    local v250
                    if type(v249) == "table" then
                        local v251 = v249.claim
                        if type(v251) == "table" and v249.claim.id == v239 then
                            v250 = v249.claim.ack == true
                        else
                            v250 = false
                        end
                    else
                        v250 = false
                    end
                    if v_u_240.role == "host" then
                        if v244 then
                            v244 = v243.claim.beat ~= nil and true or v243.claim.sent ~= nil
                        end
                    else
                        v244 = false
                    end
                    if v250 or v244 then
                        v_u_240.acked = true
                        v_u_240.goAt = v218 + v_u_1.Queue.FoundLead
                        if p_u_85.duel.reveal and (p_u_85.duel.holding(v_u_240.kid) == v239 and (not v238 or v_u_240.sent)) then
                            p_u_85.duel.reveal(v_u_240.kid, v239, v_u_240.untilAt)
                        end
                    end
                end
                if v_u_240.role == "guest" and (v_u_240.sent and not p_u_85.isHere(v_u_240.kid)) then
                    local v252 = p_u_85.map.update
                    local v253 = v_u_240.other.u
                    v252(tostring(v253), function(p254)
                        -- upvalues: (copy) v_u_240, (ref) p_u_85
                        if type(p254) == "table" then
                            local v255 = p254.claim
                            if type(v255) == "table" and (p254.claim.id == v_u_240.id and not p254.claim.cancel) then
                                p254.claim.beat = p_u_85.now()
                                if v_u_240.sent then
                                    p254.claim.sent = v_u_240.sentAt
                                end
                                return p254
                            end
                        end
                        return nil
                    end, v_u_1.Queue.Global.ClaimLife)
                    v_u_87[v239] = nil
                    local v256 = p_u_85.map.remove
                    local v257 = v_u_240.kidU
                    v256((tostring(v257)))
                elseif v_u_240.role == "guest" and v_u_240.retryAt then
                    if p_u_85.duel.holding(v_u_240.kid) == v239 then
                        if v246 then
                            v_u_130(v_u_240, "Failed", v243.claim.why or "by them")
                        elseif v_u_240.retryAt <= v218 then
                            v_u_240.retryAt = nil
                            v_u_240.tries = v_u_240.tries + 1
                            v_u_240.sentAt = v218
                            local v258 = p_u_85.map.update
                            local v259 = v_u_240.other.u
                            v258(tostring(v259), function(p260)
                                -- upvalues: (copy) v_u_240, (ref) p_u_85
                                if type(p260) == "table" then
                                    local v261 = p260.claim
                                    if type(v261) == "table" and (p260.claim.id == v_u_240.id and not p260.claim.cancel) then
                                        p260.claim.beat = p_u_85.now()
                                        if v_u_240.sent then
                                            p260.claim.sent = v_u_240.sentAt
                                        end
                                        return p260
                                    end
                                end
                                return nil
                            end, v_u_1.Queue.Global.ClaimLife)
                            local v262, v263 = p_u_85.teleport(v_u_240.kid, v_u_240.other.job, {
                                ["cross"] = v239
                            })
                            if v262 then
                                continue
                            end
                            v_u_89[v_u_240.kid] = v263 or "Failure"
                        else
                            local v264 = p_u_85.map.update
                            local v265 = v_u_240.other.u
                            v264(tostring(v265), function(p266)
                                -- upvalues: (copy) v_u_240, (ref) p_u_85
                                if type(p266) == "table" then
                                    local v267 = p266.claim
                                    if type(v267) == "table" and (p266.claim.id == v_u_240.id and not p266.claim.cancel) then
                                        p266.claim.beat = p_u_85.now()
                                        if v_u_240.sent then
                                            p266.claim.sent = v_u_240.sentAt
                                        end
                                        return p266
                                    end
                                end
                                return nil
                            end, v_u_1.Queue.Global.ClaimLife)
                        end
                    else
                        v_u_130(v_u_240, "Cancelled", "left")
                    end
                elseif p_u_85.isHere(v_u_240.kid) and (p_u_85.duel.holding(v_u_240.kid) == v239 or v_u_240.role == "guest" and v_u_240.sent) then
                    if v238 and not v_u_240.sent then
                        v_u_130(v_u_240, "Cancelled", "update")
                    elseif v_u_240.acked or v218 - v_u_240.at <= v_u_1.Queue.Global.AckWithin then
                        if v246 and not v_u_240.sent then
                            local v268 = v243.claim.why
                            v_u_87[v239] = nil
                            v_u_107(v_u_240, v268)
                            local v269 = p_u_85.map.remove
                            local v270 = v_u_240.kidU
                            v269((tostring(v270)))
                            p_u_85.duel.drop(v_u_240.kid, "Cancelled", v268)
                            if v_u_240.role == "host" and v268 == "Unauthorized" then
                                v_u_97 = v218 + v_u_1.Queue.Global.RefusedFor
                                p_u_85.log(v_u_240.kid, "Cancelled", "refused here", v218 - v_u_240.at)
                            else
                                p_u_85.log(v_u_240.kid, "Cancelled", "by them", v218 - v_u_240.at)
                            end
                        elseif v_u_240.role == "host" and (v_u_240.acked and type(v243) == "table") then
                            local v271 = v243.claim
                            if type(v271) ~= "table" or (v243.claim.id ~= v239 or v243.claim.sent ~= nil) or v218 - (v243.claim.beat or v_u_240.at) <= v_u_1.Queue.Global.DeadAfter then
                                goto l127
                            end
                            v_u_130(v_u_240, "Cancelled", "their server")
                        else
                            ::l127::
                            if v_u_240.role == "host" and (v_u_240.untilAt < v218 and (not v_u_117(v_u_240) or v_u_240.untilAt + v_u_1.Queue.Global.ArriveWithin < v218)) then
                                v_u_130(v_u_240, "NoShow", nil)
                            elseif v_u_240.role == "guest" and (v_u_240.sent and v218 - v_u_240.sentAt > v_u_1.Queue.Global.TeleportGiveUp) then
                                v_u_130(v_u_240, "Failed", "Stuck")
                            elseif v_u_240.role == "guest" and (v_u_240.acked and (not v_u_240.sent and v_u_240.goAt <= v218)) then
                                v_u_240.sent = true
                                v_u_240.sentAt = v218
                                v_u_240.tries = 1
                                local v272 = p_u_85.map.update
                                local v273 = v_u_240.other.u
                                v272(tostring(v273), function(p274)
                                    -- upvalues: (copy) v_u_240, (ref) p_u_85
                                    if type(p274) == "table" then
                                        local v275 = p274.claim
                                        if type(v275) == "table" and (p274.claim.id == v_u_240.id and not p274.claim.cancel) then
                                            p274.claim.beat = p_u_85.now()
                                            if v_u_240.sent then
                                                p274.claim.sent = v_u_240.sentAt
                                            end
                                            return p274
                                        end
                                    end
                                    return nil
                                end, v_u_1.Queue.Global.ClaimLife)
                                p_u_85.duel.waitEnd(v_u_240.kid, "Moved")
                                p_u_85.log(v_u_240.kid, "Moved", nil, v218 - v_u_240.at)
                                local v276, v277 = p_u_85.teleport(v_u_240.kid, v_u_240.other.job, {
                                    ["cross"] = v239
                                })
                                if v276 then
                                    continue
                                end
                                v_u_89[v_u_240.kid] = v277 or "Failure"
                            else
                                if v_u_240.role ~= "guest" or not (v_u_240.acked and p_u_85.isHere(v_u_240.kid)) then
                                    continue
                                end
                                local v278 = p_u_85.map.update
                                local v279 = v_u_240.other.u
                                v278(tostring(v279), function(p280)
                                    -- upvalues: (copy) v_u_240, (ref) p_u_85
                                    if type(p280) == "table" then
                                        local v281 = p280.claim
                                        if type(v281) == "table" and (p280.claim.id == v_u_240.id and not p280.claim.cancel) then
                                            p280.claim.beat = p_u_85.now()
                                            if v_u_240.sent then
                                                p280.claim.sent = v_u_240.sentAt
                                            end
                                            return p280
                                        end
                                    end
                                    return nil
                                end, v_u_1.Queue.Global.ClaimLife)
                            end
                        end
                    else
                        v_u_130(v_u_240, "Cancelled", "no answer")
                    end
                else
                    v_u_130(v_u_240, "Cancelled", "left")
                end
            end
            local v282 = not v219.posts and {} or p_u_85.duel.waiters()
            local v283 = {}
            local v284 = {}
            local v285 = {}
            for _, v286 in v282 do
                v283[v286.player.UserId] = v286.player
                v284[v286.player.UserId] = v286.guestOnly == true
            end
            for v287 in v_u_90 do
                local v288 = false
                for _, v289 in v_u_87 do
                    if v289.kidU ~= v287 then
                        continue
                    end
                    v288 = true
                end
                if v283[v287] or v288 then
                    break
                end
                local v290, v291 = p_u_85.map.get((tostring(v287)))
                if v291 == false then
                    break
                end
                v_u_90[v287] = nil
                local v292
                if type(v290) == "table" then
                    v292 = v290.job == p_u_85.job
                else
                    v292 = false
                end
                if v292 then
                    local v293 = v290.claim
                    if type(v293) == "table" then
                        local v294 = v290.claim
                        if not v294.cancel then
                            local v295
                            if v294.hostU == v290.u then
                                v295 = v294.guestU
                            else
                                v295 = v294.hostU
                            end
                            local v_u_296 = v294.id
                            local v_u_297 = nil
                            p_u_85.map.update(tostring(v295), function(p298)
                                -- upvalues: (copy) v_u_296, (copy) v_u_297
                                if type(p298) == "table" then
                                    local v299 = p298.claim
                                    if type(v299) == "table" and p298.claim.id == v_u_296 then
                                        p298.claim.cancel = true
                                        p298.claim.why = v_u_297
                                        return p298
                                    end
                                end
                                return nil
                            end, v_u_1.Queue.Global.ClaimLife)
                        end
                        local v300 = p_u_85.map.remove
                        local v301 = v290.u
                        v300((tostring(v301)))
                    else
                        if not v292 then
                            break
                        end
                        p_u_85.map.remove((tostring(v287)))
                    end
                else
                    if not v292 then
                        break
                    end
                    p_u_85.map.remove((tostring(v287)))
                end
            end
            if v219.posts then
                local v302 = v219.room - v_u_120()
                for _, v303 in v282 do
                    if (v219.n <= 1 and 0 or v_u_1.Queue.Global.After) > v218 - v303.since then
                        continue
                    end
                    local v304 = p_u_85.info(v303.player)
                    local v_u_305 = {
                        ["u"] = v304.u,
                        ["nm"] = v304.nm,
                        ["job"] = p_u_85.job,
                        ["ver"] = p_u_85.ver,
                        ["since"] = v303.since,
                        ["at"] = v218,
                        ["tr"] = v304.tr,
                        ["n"] = v219.n,
                        ["room"] = v302
                    }
                    local v306 = v219.host and not v303.guestOnly
                    if v306 then
                        local v307 = p_u_85.now() < v_u_97
                        v306 = not v307
                    end
                    v_u_305.host = v306
                    v_u_305.friend = v304.friend
                    v_u_305.cc = v304.cc
                    v_u_305.rg = v219.rg
                    v_u_305.home = v304.home or v219.rg
                    v_u_305.mm = v219.mm
                    v_u_305.new = v304.new
                    v_u_305.ping = v304.ping
                    v_u_305.lvl = v304.lvl
                    v_u_305.skip = v_u_112(v304.u)
                    local v_u_308 = nil
                    local v309 = p_u_85.map.update
                    local v310 = v304.u
                    if v309(tostring(v310), function(p311)
                        -- upvalues: (ref) v_u_308, (copy) v_u_305
                        v_u_308 = nil
                        if type(p311) ~= "table" or p311.claim == nil then
                            return v_u_305
                        end
                        v_u_308 = p311
                        return nil
                    end, v_u_1.Queue.Global.TicketLife) ~= false then
                        v_u_92 = v218
                    end
                    v_u_90[v304.u] = true
                    if v_u_308 then
                        v_u_179(v303.player, v_u_308, v303.guestOnly)
                    else
                        local v312 = {
                            ["kid"] = v303.player,
                            ["tk"] = v_u_305
                        }
                        table.insert(v285, v312)
                    end
                end
            end
            local v313 = #v285 > 0
            if v313 then
                if v218 - v_u_91 < v_u_94 then
                    return
                end
            else
                v_u_94 = 0
                if v218 - v_u_91 < v_u_1.Queue.Global.IdleRead then
                    return
                end
            end
            v_u_91 = v218
            local v314 = p_u_85.map.range
            local v315
            if v313 then
                v315 = v_u_1.Queue.Global.ReadMax
            else
                local v316 = v_u_1.Queue.Global.ReadMax
                local v317 = v_u_1.Queue.Global.IdleReadMax
                v315 = math.min(v316, v317)
            end
            local v318 = v314(v315)
            if v318 ~= nil then
                v_u_92 = v218
                for v319, v320 in v_u_98 do
                    if v320 > v218 then
                        continue
                    end
                    v_u_98[v319] = nil
                end
                for _, v321 in v318 do
                    if type(v321) ~= "table" or not v_u_98[v321.job] then
                        continue
                    end
                    v321.host = false
                end
                local v322 = {
                    [p_u_85.job] = true
                }
                local v323 = 0
                local v324 = 1
                for _, v325 in v318 do
                    if type(v325) == "table" and (v325.job ~= p_u_85.job and (v325.ver == p_u_85.ver and (v325.claim == nil and v218 - (v325.at or 0) <= v_u_1.Queue.Global.TicketLife))) then
                        v323 = v323 + 1
                        local v326 = v325.job
                        if type(v326) == "string" and not v322[v325.job] then
                            v322[v325.job] = true
                            v324 = v324 + 1
                        end
                    end
                    if type(v325) ~= "table" or v325.job ~= p_u_85.job then
                        continue
                    end
                    local v327 = v325.claim
                    if type(v327) ~= "table" or (v_u_87[v325.claim.id] or v325.claim.cancel) then
                        continue
                    end
                    local v328 = v283[v325.u]
                    if v328 and p_u_85.duel.holding(v328) == nil then
                        v_u_179(v328, v325, v284[v325.u])
                    else
                        if v328 then
                            continue
                        end
                        local v329 = v325.claim
                        if not v329.cancel then
                            local v330
                            if v329.hostU == v325.u then
                                v330 = v329.guestU
                            else
                                v330 = v329.hostU
                            end
                            local v_u_331 = v329.id
                            local v_u_332 = nil
                            p_u_85.map.update(tostring(v330), function(p333)
                                -- upvalues: (copy) v_u_331, (copy) v_u_332
                                if type(p333) == "table" then
                                    local v334 = p333.claim
                                    if type(v334) == "table" and p333.claim.id == v_u_331 then
                                        p333.claim.cancel = true
                                        p333.claim.why = v_u_332
                                        return p333
                                    end
                                end
                                return nil
                            end, v_u_1.Queue.Global.ClaimLife)
                        end
                        local v335 = p_u_85.map.remove
                        local v336 = v325.u
                        v335((tostring(v336)))
                    end
                end
                v_u_86.away = v323
                if v313 then
                    local v337 = #v318 * 60 * v324 / v_u_1.Queue.Global.ReadBudget
                    v_u_94 = v_u_1.Queue.Global.Every >= v337 and 0 or v337
                end
                for _, v338 in v285 do
                    local v339
                    if p_u_85.duel.holding(v338.kid) == nil then
                        v339 = v_u_344.pick(v338.tk, v318, v218)
                    else
                        v339 = nil
                    end
                    if v339 then
                        v339 = v_u_207(v338.kid, v338.tk, v339)
                    end
                    if not v339 then
                        continue
                    end
                    for _, v340 in v318 do
                        if type(v340) ~= "table" or v340.job ~= v339.hostJob then
                            continue
                        end
                        local v341 = v340.room
                        if type(v341) ~= "number" then
                            continue
                        end
                        v340.room = v340.room - 1
                    end
                    if v339.hostJob ~= p_u_85.job then
                        break
                    end
                    for _, v342 in v285 do
                        local v343 = v342.tk
                        v343.room = v343.room - 1
                    end
                end
            end
        end
        return v_u_86
    end
}
return v_u_344
