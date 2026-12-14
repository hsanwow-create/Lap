local v1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Shop)
local v_u_3 = v1.Social
local v_u_80 = {
    ["newSave"] = function() -- name: newSave
        return {
            ["FavWins"] = 0,
            ["FavDay"] = -1,
            ["FavAsks"] = 0,
            ["FavYes"] = false,
            ["GiftDay"] = -1,
            ["AlertsDay"] = -1,
            ["ClubSeen"] = false,
            ["Events"] = nil,
            ["FunAsked"] = false,
            ["FunAnswer"] = "",
            ["FunWhy"] = "",
            ["ShopDay"] = -1,
            ["ShopHand"] = false,
            ["Joins"] = 0,
            ["LikeAt"] = 0,
            ["FanClaimed"] = false,
            ["FanFirst"] = 0,
            ["Events"] = {}
        }
    end,
    ["reconcile"] = function(p4) -- name: reconcile
        -- upvalues: (copy) v_u_80
        local v5 = p4.Social
        if type(v5) == "table" then
            local v6 = v5.FavWins
            v5.FavWins = (type(v6) ~= "number" or v6 ~= v6) and 0 or v6
            local v7 = v5.FavDay
            v5.FavDay = (type(v7) ~= "number" or v7 ~= v7) and -1 or v7
            local v8 = v5.FavAsks
            v5.FavAsks = (type(v8) ~= "number" or v8 ~= v8) and 0 or v8
            v5.FavYes = v5.FavYes == true
            local v9 = v5.GiftDay
            v5.GiftDay = (type(v9) ~= "number" or v9 ~= v9) and -1 or v9
            local v10 = v5.AlertsDay
            v5.AlertsDay = (type(v10) ~= "number" or v10 ~= v10) and -1 or v10
            v5.ClubSeen = v5.ClubSeen == true
            v5.ClubAsks = nil
            v5.ClubDay = nil
            local v11 = v5.ShopDay
            v5.ShopDay = (type(v11) ~= "number" or v11 ~= v11) and -1 or v11
            v5.ShopHand = v5.ShopHand == true
            local v12 = v5.Events
            if type(v12) ~= "table" then
                v5.Events = {}
            end
            for v13, v14 in v5.Events do
                if v14 == true then
                    v5.Events[v13] = {
                        ["Shows"] = 1,
                        ["Day"] = -1
                    }
                elseif type(v14) == "table" then
                    local v15 = v14.Shows
                    v14.Shows = (type(v15) ~= "number" or v15 ~= v15) and 1 or v15
                    local v16 = v14.Day
                    v14.Day = (type(v16) ~= "number" or v16 ~= v16) and -1 or v16
                else
                    v5.Events[v13] = nil
                end
            end
            v5.FunAsked = v5.FunAsked == true
            local v17 = v5.FunAnswer
            v5.FunAnswer = type(v17) ~= "string" and "" or v5.FunAnswer
            local v18 = v5.FunWhy
            v5.FunWhy = type(v18) ~= "string" and "" or v5.FunWhy
            local v19 = v5.Joins
            local v20 = (type(v19) ~= "number" or v19 ~= v19) and 0 or v19
            v5.Joins = math.max(0, v20)
            local v21 = v5.LikeAt
            local v22 = (type(v21) ~= "number" or v21 ~= v21) and 0 or v21
            local v23 = v5.Joins
            v5.LikeAt = math.clamp(v22, 0, v23)
            v5.FanClaimed = v5.FanClaimed == true
            local v24 = v5.FanFirst
            local v25 = (type(v24) ~= "number" or v24 ~= v24) and 0 or v24
            local v26 = v5.Joins
            v5.FanFirst = math.clamp(v25, 0, v26)
        else
            p4.Social = v_u_80.newSave()
        end
    end,
    ["nextFavorite"] = function(p27) -- name: nextFavorite
        -- upvalues: (copy) v_u_3
        for _, v28 in v_u_3.FavoriteWins do
            if p27.FavWins >= v28 then
                continue
            end
            return v28
        end
        return nil
    end,
    ["favoriteDue"] = function(p29, p30, p31, p32) -- name: favoriteDue
        -- upvalues: (copy) v_u_3, (copy) v_u_80
        if not v_u_3.Favorite or (p29.FavYes or (not p32 or p29.FavDay == p31)) then
            return false
        end
        local v33 = v_u_80.nextFavorite(p29)
        local v34
        if v33 == nil then
            v34 = false
        else
            v34 = v33 <= p30
        end
        return v34
    end,
    ["favoriteShown"] = function(p35, p36, p37) -- name: favoriteShown
        p35.FavWins = p36
        p35.FavDay = p37
        p35.FavAsks = p35.FavAsks + 1
    end,
    ["funDue"] = function(p38, p39, p40) -- name: funDue
        -- upvalues: (copy) v_u_3
        local v41 = v_u_3.FunCheck and (p40 and not p38.FunAsked)
        if v41 then
            v41 = v_u_3.FunWins <= p39
        end
        return v41
    end,
    ["funShown"] = function(p42, p43, p44) -- name: funShown
        -- upvalues: (copy) v_u_80
        p42.FunAsked = true
        v_u_80.favoriteShown(p42, p43, p44)
    end,
    ["funAnswer"] = function(p45, p46) -- name: funAnswer
        -- upvalues: (copy) v_u_3
        if p45.FunAsked and p45.FunAnswer == "" then
            local v47 = v_u_3.FunAnswers
            local v48
            if type(p46) == "string" then
                v48 = table.find(v47, p46) ~= nil
            else
                v48 = false
            end
            if v48 then
                p45.FunAnswer = p46
                return true
            end
        end
        return false
    end,
    ["funWhy"] = function(p49, p50) -- name: funWhy
        -- upvalues: (copy) v_u_3
        if p49.FunAnswer == "no" and p49.FunWhy == "" then
            local v51 = v_u_3.FunWhy
            local v52
            if type(p50) == "string" then
                v52 = table.find(v51, p50) ~= nil
            else
                v52 = false
            end
            if v52 then
                p49.FunWhy = p50
                return true
            end
        end
        return false
    end,
    ["weekday"] = function(p53) -- name: weekday
        return (p53 + 4) % 7
    end,
    ["giftFor"] = function(p54, p55) -- name: giftFor
        -- upvalues: (copy) v_u_3, (copy) v_u_80, (copy) v_u_2
        local v56 = v_u_3.Gift
        if v_u_80.weekday(p54) ~= v56.ItemWeekday then
            return {
                ["coins"] = v56.Coins
            }
        end
        for _, v57 in v_u_2.Extras do
            if v57.only ~= "gift" or p55[v57.id] then
                continue
            end
            return {
                ["coins"] = 0,
                ["item"] = nil,
                ["item"] = v57.id
            }
        end
        return {
            ["coins"] = v56.SaturdayCoins
        }
    end,
    ["giftReady"] = function(p58, p59) -- name: giftReady
        return p58.GiftDay ~= p59
    end,
    ["claimGift"] = function(p60, p61) -- name: claimGift
        -- upvalues: (copy) v_u_80
        local v62 = p60.Social
        if not v_u_80.giftReady(v62, p61) then
            return nil, "claimed"
        end
        local v63 = v_u_80.giftFor(p61, p60.Owned)
        if v63.item then
            p60.Owned[v63.item] = true
        end
        p60.Coins = p60.Coins + v63.coins
        v62.GiftDay = p61
        return v63, nil
    end,
    ["alertsDue"] = function(p64, p65) -- name: alertsDue
        -- upvalues: (copy) v_u_3
        local v66 = v_u_3.AskAlerts
        if v66 then
            v66 = p64.AlertsDay < 0 and true or p65 - p64.AlertsDay >= v_u_3.AlertsEvery
        end
        return v66
    end,
    ["grantClub"] = function(p67) -- name: grantClub
        -- upvalues: (copy) v_u_3, (copy) v_u_2
        local v68 = v_u_3.ClubItem
        if not v_u_2.item(v68) or p67.Owned[v68] then
            return false
        end
        p67.Owned[v68] = true
        return true
    end,
    ["eventDue"] = function(p69, p70, p71, p72) -- name: eventDue
        local v73 = p69.Events[p70]
        if not v73 then
            return true
        end
        if v73.Shows >= 3 or p71 <= v73.Day then
            return false
        end
        if v73.Shows == 1 then
            return true
        end
        local v74
        if p72 == nil then
            v74 = false
        else
            v74 = p72 - 1 <= p71
        end
        return v74
    end,
    ["eventShown"] = function(p75, p76, p77) -- name: eventShown
        local v78 = p75.Events[p76]
        if not v78 then
            local v79 = 0
            for _ in p75.Events do
                v79 = v79 + 1
            end
            if v79 >= 50 then
                p75.Events = {}
            end
            v78 = {
                ["Shows"] = 0,
                ["Day"] = -1
            }
            p75.Events[p76] = v78
        end
        v78.Shows = v78.Shows + 1
        v78.Day = p77
    end
}
local v_u_81 = v_u_3.FanGift
function v_u_80.fanOn() -- name: fanOn
    -- upvalues: (copy) v_u_81
    local v82
    if v_u_81 == nil then
        v82 = false
    else
        v82 = v_u_81.On == true
    end
    return v82
end
function v_u_80.joined(p83) -- name: joined
    p83.Joins = p83.Joins + 1
end
function v_u_80.fanGone(p84) -- name: fanGone
    -- upvalues: (copy) v_u_81
    local v85
    if p84.FanFirst > 0 and p84.Joins - p84.FanFirst >= v_u_81.Sessions then
        v85 = p84.LikeAt == 0
    else
        v85 = false
    end
    return v85
end
function v_u_80.fanDue(p86, p87) -- name: fanDue
    -- upvalues: (copy) v_u_80, (copy) v_u_81
    local v88 = v_u_80.fanOn() and not p86.FanClaimed
    if v88 then
        if v_u_81.FromMatches <= p87 then
            v88 = not v_u_80.fanGone(p86)
        else
            v88 = false
        end
    end
    return v88
end
function v_u_80.fanMark(p89, p90) -- name: fanMark
    -- upvalues: (copy) v_u_80
    if p89.FanFirst ~= 0 or (p89.Joins <= 0 or not v_u_80.fanDue(p89, p90)) then
        return false
    end
    p89.FanFirst = p89.Joins
    return true
end
function v_u_80.fanPop(p91, p92) -- name: fanPop
    -- upvalues: (copy) v_u_80
    if not v_u_80.fanDue(p91, p92) then
        return false
    end
    local v93 = v_u_80.fanSteps(p91)
    local v94 = p91.FanFirst ~= p91.Joins and v93.fav
    if v94 then
        v94 = v93.like == "done"
    end
    return v94
end
function v_u_80.fanSteps(p95) -- name: fanSteps
    local v96 = p95.LikeAt > 0 and (p95.Joins > p95.LikeAt and "done" or "rejoin") or "none"
    return {
        ["fav"] = p95.FavYes,
        ["like"] = v96
    }
end
function v_u_80.fanLike(p97) -- name: fanLike
    -- upvalues: (copy) v_u_80
    if not v_u_80.fanOn() or (p97.FanClaimed or (p97.LikeAt > 0 or p97.Joins < 1)) then
        return false
    end
    p97.LikeAt = p97.Joins
    return true
end
function v_u_80.fanClaim(p98, p99, p100) -- name: fanClaim
    -- upvalues: (copy) v_u_80, (copy) v_u_2, (copy) v_u_81
    local v101 = p98.Social
    if not v_u_80.fanOn() then
        return nil, "off"
    end
    if v101.FanClaimed then
        return nil, "claimed"
    end
    local v102 = v_u_80.fanSteps(v101)
    if not v102.fav or v102.like ~= "done" then
        return nil, "steps"
    end
    v101.FanClaimed = true
    local v103 = v_u_2.pack(v_u_81.Pack)
    if not v103 or (v_u_2.packComplete(v103, p98.Owned) or p100 and not v_u_2.packReady(v103, p100)) then
        p98.Coins = p98.Coins + v_u_81.PackCoins
        return {
            ["pack"] = v_u_81.Pack,
            ["items"] = {},
            ["coins"] = v_u_81.PackCoins
        }, nil
    end
    local v104 = p98.Coins
    local v105 = v_u_2.packOpen(p98, v103, 1, p99, false)
    local v106 = {}
    for _, v107 in v105 do
        if not v107.item then
            continue
        end
        local v108 = v107.item
        table.insert(v106, v108)
    end
    return {
        ["pack"] = v_u_81.Pack,
        ["rolls"] = v105,
        ["items"] = v106,
        ["coins"] = p98.Coins - v104
    }, nil
end
return v_u_80
