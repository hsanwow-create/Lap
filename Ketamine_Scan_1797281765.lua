local v1 = require(script.Parent.Places)
local v2 = {}
local v3 = {
    ["WatchRadius"] = 380,
    ["DrawRadius"] = 320,
    ["WatchEvery"] = 0.5,
    ["QuietOthers"] = true,
    ["Arenas"] = nil,
    ["StreamWait"] = 2,
    ["CutMax"] = 3,
    ["Terrace"] = nil,
    ["Lobby"] = nil
}
local v4 = {}
for v5 = 0, 11 do
    local v6 = v5 // 5
    local v7 = {
        ["X"] = nil,
        ["Z"] = nil,
        ["Mode"] = "1v1",
        ["X"] = v5 % 5 * 750 + 100,
        ["Z"] = v6 * 750 + 1800
    }
    table.insert(v2, v7)
end
table.insert(v2, {
    ["X"] = 2350,
    ["Z"] = 3300,
    ["Mode"] = "2v2",
    ["HalfWidth"] = 25,
    ["GoalHalfWidth"] = 22
})
table.insert(v2, {
    ["X"] = 3100,
    ["Z"] = 3300,
    ["Mode"] = "3v3",
    ["HalfWidth"] = 33,
    ["GoalHalfWidth"] = 30
})
for v8 = 0, 4 do
    local v9 = v8 >= 3
    local v10 = {
        ["X"] = nil,
        ["Z"] = 4050,
        ["Mode"] = nil,
        ["HalfWidth"] = nil,
        ["GoalHalfWidth"] = nil,
        ["X"] = v8 * 750 + 100,
        ["Mode"] = v9 and "3v3" or "2v2",
        ["HalfWidth"] = v9 and 33 or 25,
        ["GoalHalfWidth"] = v9 and 30 or 22
    }
    table.insert(v2, v10)
end
v3.Arenas = v2
v3.Terrace = {
    ["On"] = true,
    ["Count"] = nil,
    ["Stay"] = nil,
    ["Gap"] = nil,
    ["TooMany"] = nil,
    ["PreplaceFor"] = 4,
    ["FirstIn"] = nil,
    ["Arrive"] = nil,
    ["Walk"] = nil,
    ["Varies"] = 0.5,
    ["Turn"] = nil,
    ["Acts"] = nil,
    ["Again"] = 0.3,
    ["Rail"] = nil,
    ["Pause"] = nil,
    ["Read"] = nil,
    ["Pace"] = nil,
    ["Dance"] = nil,
    ["Afk"] = nil,
    ["Approach"] = nil,
    ["Fidget"] = nil,
    ["FidgetMix"] = nil,
    ["FidgetTurn"] = nil,
    ["FidgetStep"] = nil,
    ["RailYaw"] = 20,
    ["Gaps"] = 2.5,
    ["Count"] = {
        {
            ["Kids"] = 2,
            ["Bots"] = 3
        },
        {
            ["Kids"] = 5,
            ["Bots"] = 2
        },
        {
            ["Kids"] = 7,
            ["Bots"] = 1
        }
    },
    ["Stay"] = {
        ["Mean"] = 300,
        ["Spread"] = 0.5,
        ["Min"] = 120,
        ["Max"] = 480
    },
    ["Gap"] = {
        ["Mean"] = 35,
        ["Spread"] = 0.7,
        ["Min"] = 8,
        ["Max"] = 120
    },
    ["TooMany"] = {
        ["Mean"] = 20,
        ["Spread"] = 0.6,
        ["Min"] = 4,
        ["Max"] = 60
    },
    ["FirstIn"] = { 6, 25 },
    ["Arrive"] = {
        ["Mean"] = 2.5,
        ["Spread"] = 0.6,
        ["Min"] = 0.8,
        ["Max"] = 9
    },
    ["Walk"] = { 9.5, 12 },
    ["Turn"] = { 8, 22 },
    ["Acts"] = {
        ["rail"] = 3,
        ["wander"] = 2.5,
        ["look"] = 1.5,
        ["pace"] = 1.2,
        ["dance"] = 0.7,
        ["emote"] = 0.8,
        ["afk"] = 1,
        ["approach"] = 0.6
    },
    ["Rail"] = {
        ["Mean"] = 18,
        ["Spread"] = 0.7,
        ["Min"] = 5,
        ["Max"] = 75
    },
    ["Pause"] = {
        ["Mean"] = 3,
        ["Spread"] = 0.8,
        ["Min"] = 0.5,
        ["Max"] = 15
    },
    ["Read"] = {
        ["Mean"] = 7,
        ["Spread"] = 0.6,
        ["Min"] = 2.5,
        ["Max"] = 25
    },
    ["Pace"] = {
        ["Legs"] = { 2, 5 },
        ["Reach"] = { 2.5, 8 },
        ["Beat"] = {
            ["Mean"] = 0.6,
            ["Spread"] = 0.8,
            ["Min"] = 0.1,
            ["Max"] = 3
        }
    },
    ["Dance"] = {
        ["Mean"] = 9,
        ["Spread"] = 0.6,
        ["Min"] = 3,
        ["Max"] = 30
    },
    ["Afk"] = {
        ["Mean"] = 35,
        ["Spread"] = 0.6,
        ["Min"] = 12,
        ["Max"] = 120
    },
    ["Approach"] = {
        ["Near"] = nil,
        ["Stand"] = nil,
        ["Wave"] = 0.4,
        ["Again"] = 120,
        ["Lost"] = 12,
        ["Near"] = { 3.5, 5.5 },
        ["Stand"] = {
            ["Mean"] = 6,
            ["Spread"] = 0.6,
            ["Min"] = 2,
            ["Max"] = 18
        }
    },
    ["Fidget"] = {
        ["Mean"] = 5,
        ["Spread"] = 0.8,
        ["Min"] = 1,
        ["Max"] = 20
    },
    ["FidgetMix"] = {
        ["turn"] = 0.55,
        ["step"] = 0.3,
        ["look"] = 0.15
    },
    ["FidgetTurn"] = { 10, 50 },
    ["FidgetStep"] = { 0.6, 1.8 }
}
v3.Lobby = {
    ["X"] = -1500,
    ["Z"] = 2501,
    ["Take"] = "Plaza",
    ["Takes"] = nil,
    ["Front"] = -34,
    ["Depth"] = 68,
    ["HalfX"] = 34,
    ["Radius"] = 31.5,
    ["Roof"] = 30,
    ["MaxZoom"] = 18,
    ["SpawnBack"] = 56,
    ["Slots"] = nil,
    ["Statues"] = nil,
    ["Reach"] = 10,
    ["Bays"] = nil,
    ["BayShow"] = nil,
    ["Takes"] = {
        ["Plaza"] = {
            ["Floor"] = 0,
            ["Rows"] = 0,
            ["RowD"] = 0,
            ["RowH"] = 0,
            ["Glass"] = false,
            ["Rail"] = 15,
            ["RailHalf"] = 6
        }
    },
    ["Slots"] = {
        {
            ["Name"] = "Tree",
            ["Kind"] = "Look",
            ["X"] = 0,
            ["Y"] = 0,
            ["Z"] = 34,
            ["Size"] = Vector3.new(10, 18, 10),
            ["Face"] = Vector3.new(0, 0, 1)
        },
        {
            ["Name"] = "Podium",
            ["Kind"] = "Look",
            ["X"] = -10.75,
            ["Y"] = 0,
            ["Z"] = 15.4,
            ["Size"] = Vector3.new(20, 7, 14),
            ["Face"] = Vector3.new(0.331, 0, 0.944)
        },
        {
            ["Name"] = "EventsBoard",
            ["Kind"] = "Board",
            ["X"] = 13.5,
            ["Y"] = 0,
            ["Z"] = 10.6,
            ["Size"] = Vector3.new(21.7, 17.8, 10.8),
            ["Face"] = Vector3.new(-0.356, 0, 0.934)
        },
        {
            ["Name"] = "Shop",
            ["Kind"] = "Shop",
            ["X"] = -23,
            ["Y"] = 0,
            ["Z"] = 34,
            ["Size"] = Vector3.new(10, 19, 27.5),
            ["Face"] = Vector3.new(0.985, 0, 0.171)
        },
        {
            ["Name"] = "Wheel",
            ["Kind"] = "Look",
            ["X"] = 27,
            ["Y"] = 0,
            ["Z"] = 34,
            ["Size"] = Vector3.new(7, 12, 10),
            ["Face"] = Vector3.new(-0.914, 0, 0.406)
        },
        {
            ["Name"] = "Showcase",
            ["Kind"] = "Showcase",
            ["X"] = -12.5,
            ["Y"] = 4,
            ["Z"] = 55.6,
            ["Size"] = Vector3.new(7, 4, 7),
            ["Face"] = Vector3.new(0.792, 0, -0.611)
        },
        {
            ["Name"] = "IdeasBox",
            ["Kind"] = "Post",
            ["X"] = 12.5,
            ["Y"] = 0,
            ["Z"] = 55.6,
            ["Size"] = Vector3.new(5, 4.4, 5.2),
            ["Face"] = Vector3.new(-0.792, 0, -0.611)
        }
    },
    ["Statues"] = {
        ["Scale"] = 1.3,
        ["Settle"] = 3,
        ["GloveFor"] = 600,
        ["Arms"] = 150
    },
    ["Bays"] = {
        ["Hand"] = 1.2,
        ["Apart"] = 0.6,
        ["Lift"] = 3.3,
        ["Goal"] = 0.3,
        ["Pack"] = 0.6,
        ["Sway"] = 10
    },
    ["BayShow"] = { "blackpearlglove", "blackpearl" }
}
v4.BigServer = v3
v4.Team = {
    ["Margin"] = 2,
    ["MateReach"] = 13,
    ["GapMiddle"] = 0.6,
    ["FoeLevel"] = -0.15,
    ["Modes"] = nil,
    ["OpenAfter"] = nil,
    ["Beta"] = nil,
    ["Modes"] = { "1v1", "2v2", "bot" },
    ["OpenAfter"] = {
        ["bot"] = 1,
        ["2v2"] = 1
    },
    ["Beta"] = { "2v2" }
}
v4.Arena = {
    ["GoalHalfWidth"] = 13,
    ["GoalHeight"] = 8.5,
    ["GoalDepth"] = 3,
    ["PostThickness"] = 0.6,
    ["BoxHalfWidth"] = 14,
    ["HomeDepth"] = 2.5
}
v4.Pitches = {
    ["Centres"] = nil,
    ["Length"] = 44,
    ["HalfWidth"] = 16,
    ["BoxDepth"] = 5,
    ["AutoPlay"] = "new",
    ["AutoPlayGiveUp"] = 15,
    ["AvoidFor"] = 180,
    ["AvoidGrace"] = 5,
    ["Challenge"] = nil,
    ["Centres"] = v4.BigServer.Arenas,
    ["Challenge"] = {
        ["Anyone"] = true,
        ["Answer"] = 10,
        ["Again"] = 30,
        ["WaitMax"] = 120
    }
}
v4.Queue = {
    ["FoundLead"] = 1.6,
    ["MoveOffSay"] = 4,
    ["CoachWait"] = nil,
    ["Near"] = 4.5,
    ["Far"] = 10,
    ["Shots"] = nil,
    ["Global"] = nil,
    ["StandIn"] = nil,
    ["Team"] = nil,
    ["CoachWait"] = { 0.9, 1.6 },
    ["Shots"] = {
        ["Near"] = 0.45,
        ["Far"] = 0.35,
        ["Straight"] = 0.2
    },
    ["Global"] = {
        ["After"] = 0,
        ["Every"] = 2,
        ["TicketLife"] = 12,
        ["Fresh"] = 5,
        ["AckWithin"] = 8,
        ["ClaimGrace"] = 3,
        ["IdleRead"] = 30,
        ["IdleReadMax"] = 10,
        ["LiveFor"] = 65,
        ["ReadBudget"] = 12000,
        ["ClaimLife"] = 90,
        ["ArriveWithin"] = 45,
        ["TeleportGiveUp"] = 25,
        ["Retry"] = nil,
        ["DeadAfter"] = 10,
        ["ScreenWait"] = 15,
        ["StreamWait"] = 8,
        ["StreamFresh"] = 3,
        ["Tiers"] = nil,
        ["Band"] = nil,
        ["OtherAfter"] = 5,
        ["UnknownKm"] = 1500,
        ["SameKm"] = 400,
        ["Room"] = 3,
        ["SkipFor"] = 120,
        ["SkipFull"] = 15,
        ["RefusedFor"] = 600,
        ["ReadMax"] = 100,
        ["Map"] = "CrossQueue1",
        ["Kids"] = nil,
        ["Retry"] = {
            ["Tries"] = 2,
            ["After"] = 1.5,
            ["Load"] = 6
        },
        ["Tiers"] = {
            {
                ["At"] = 0,
                ["Band"] = 1,
                ["Km"] = 0
            },
            {
                ["At"] = 4,
                ["Band"] = 2,
                ["Km"] = 0
            },
            {
                ["At"] = 8,
                ["Km"] = 0
            },
            {
                ["At"] = 12,
                ["Km"] = 1500
            },
            {
                ["At"] = 20,
                ["Km"] = 4500
            },
            {
                ["At"] = 30,
                ["Km"] = (1 / 0)
            }
        },
        ["Band"] = {
            ["Min"] = 100,
            ["Share"] = 0.2
        },
        ["Kids"] = {
            ["Map"] = "CrossKids1",
            ["Life"] = 300,
            ["PingAfter"] = 20
        }
    },
    ["StandIn"] = {
        ["Losses"] = 2,
        ["NewKidAt"] = 10,
        ["Backstop"] = 20,
        ["Targets"] = nil,
        ["Targets"] = { 0.85, 0.9, 0.96 }
    },
    ["Team"] = {
        ["Mode"] = "2v2",
        ["Per"] = 2,
        ["Fill"] = 30,
        ["LandGrace"] = 15,
        ["Slack"] = 10,
        ["Rows"] = nil,
        ["Anywhere"] = 20,
        ["OtherAfter"] = 2,
        ["Map"] = "CrossTeam1",
        ["ReadBudget"] = 6000,
        ["Rows"] = {
            {
                ["At"] = 0,
                ["Band"] = 2,
                ["Km"] = 0
            },
            {
                ["At"] = 3,
                ["Km"] = 0
            },
            {
                ["At"] = 6,
                ["Km"] = 1500
            },
            {
                ["At"] = 12,
                ["Km"] = 4500
            }
        }
    }
}
v4.Hub = {
    ["Top"] = 0,
    ["Locker"] = nil,
    ["Locker"] = {
        ["Scale"] = 0.7
    }
}
v4.Locker = {
    ["Room"] = {
        ["Spot"] = nil,
        ["Radius"] = 18,
        ["Ahead"] = 2,
        ["GoalBack"] = 2.7,
        ["StandR"] = 1.3,
        ["Spot"] = CFrame.new(0, 0, 800) * CFrame.Angles(0, 1.5707963267948966, 0)
    },
    ["Reveal"] = {
        ["Ahead"] = 6,
        ["Chest"] = 2.6,
        ["Backdrop"] = 4.5
    },
    ["Goals"] = {
        ["Back"] = 11,
        ["Eye"] = 3.3,
        ["Look"] = 2.6,
        ["Fov"] = 55
    },
    ["Side"] = {
        ["Back"] = 16,
        ["Shift"] = 0.8
    },
    ["Gloves"] = {
        ["EyeUp"] = 0.25,
        ["Pitch"] = 0,
        ["Fov"] = 30,
        ["X"] = 1.25,
        ["Shift"] = -0.67,
        ["Y"] = -0.69,
        ["Z"] = -10.5,
        ["Splay"] = 6,
        ["Sway"] = 2.5,
        ["Period"] = 4.2,
        ["Peg"] = 2.6,
        ["Step"] = 1.9,
        ["DragTurn"] = 0.35,
        ["Beside"] = nil,
        ["Beside"] = {
            ["Shift"] = 0,
            ["Drop"] = 0.35
        }
    },
    ["Blast"] = {
        ["Lead"] = 0.3,
        ["Every"] = 1.6,
        ["Fit"] = 32
    }
}
v4.Cut = {
    ["Hold"] = 0.15,
    ["Fade"] = 0.25,
    ["Max"] = 1.5,
    ["Jump"] = 20
}
v4.ArenaLight = {
    ["Box"] = Vector3.new(48, 40, 56),
    ["Brightness"] = 0.5,
    ["Ambient"] = nil,
    ["OutdoorAmbient"] = nil,
    ["EnvironmentDiffuseScale"] = 0,
    ["EnvironmentSpecularScale"] = 0.3,
    ["GlobalShadows"] = false,
    ["Atmosphere"] = 0,
    ["ExposureCompensation"] = 0.5,
    ["Ambient"] = Color3.fromRGB(192, 195, 210),
    ["OutdoorAmbient"] = Color3.fromRGB(192, 195, 210)
}
v4.Lineup = {
    ["On"] = true,
    ["Cut"] = "hard",
    ["Camera"] = Vector3.new(-1, 3.4, 14),
    ["LookAt"] = Vector3.new(1.69, 4.2, -0.2),
    ["Fov"] = 50,
    ["Winner"] = Vector3.new(-4, 0, 0),
    ["Loser"] = Vector3.new(0.5, 0, 0),
    ["Podium"] = Vector3.new(3.5, 1.2, 3.5),
    ["Sink"] = 0.05,
    ["PodiumColour"] = nil,
    ["CardAfter"] = 1.6,
    ["ScreenMax"] = 0.62,
    ["Confetti"] = 70,
    ["Rain"] = 90,
    ["Tag"] = 22,
    ["Team"] = nil,
    ["PodiumColour"] = Color3.fromRGB(246, 240, 222),
    ["Team"] = {
        ["Gap"] = 3.4,
        ["Back"] = 0.75,
        ["Lift"] = 1.5
    }
}
v4.PurchaseJoy = {
    ["Confetti"] = nil,
    ["Posts"] = nil,
    ["Wait"] = 6,
    ["Slam"] = 1.8,
    ["Coins"] = 12,
    ["Dim"] = 0.25,
    ["DimRoom"] = 0.55,
    ["Confetti"] = {
        ["Common"] = 56,
        ["Rare"] = 64,
        ["Epic"] = 74,
        ["Legendary"] = 90,
        ["Mythic"] = 90
    },
    ["Posts"] = {
        ["Common"] = 32,
        ["Rare"] = 36,
        ["Epic"] = 42,
        ["Legendary"] = 50,
        ["Mythic"] = 50
    }
}
v4.Ball = {
    ["Y"] = 2.6,
    ["KickY"] = 2.25,
    ["KickRight"] = 0.57,
    ["KickForward"] = 2.14,
    ["AimMargin"] = 0.8,
    ["Gravity"] = 60,
    ["AimX"] = 8.9,
    ["KickArc"] = 0.4,
    ["LaunchArc"] = 7,
    ["LaunchFlight"] = 1.1,
    ["NetDepth"] = 2.2,
    ["Size"] = 1.4,
    ["HoldForward"] = 1.6,
    ["SpinJump"] = 6,
    ["SpinPerStud"] = 0.4,
    ["SpinMaxStep"] = 0.6,
    ["SeamCore"] = 0.985
}
v4.Heat = {
    ["CatchSteps"] = 1,
    ["Flight"] = nil,
    ["Rally"] = nil,
    ["Names"] = nil,
    ["Colours"] = nil,
    ["Flight"] = { 0.57, 0.38, 0.25 },
    ["Rally"] = {
        ["Kicks"] = 9,
        ["FakeSteps"] = 2
    },
    ["Names"] = { "Blue", "Orange", "Red" },
    ["Colours"] = { Color3.fromRGB(70, 150, 255), Color3.fromRGB(255, 150, 40), Color3.fromRGB(255, 50, 50) }
}
v4.Keeper = {
    ["WalkSpeed"] = 10,
    ["CatchRadius"] = 2.2,
    ["DiveCatchRadius"] = 3,
    ["DiveDistance"] = 10,
    ["DiveTime"] = 0.38,
    ["DiveHands"] = 2.4,
    ["HighDiveHands"] = 1.1,
    ["DiveMin"] = 1,
    ["DownTime"] = 0.5,
    ["StandReach"] = 5.6,
    ["DiveReach"] = 5.2,
    ["JumpReach"] = 8,
    ["DownReach"] = 3,
    ["DownCatchRadius"] = 3.5,
    ["DownLie"] = 0.2,
    ["LowCatch"] = 2.2,
    ["HangBy"] = 0.25,
    ["CatchHangTime"] = 1.0833333333333333,
    ["CatchLowTime"] = 0.7833333333333333,
    ["HighDiveReach"] = 8,
    ["HighDiveLift"] = 1.6,
    ["JumpTime"] = 0.5,
    ["JumpHeight"] = 1.4,
    ["JumpCatchSettle"] = 0.18,
    ["BraceWindow"] = 0.25,
    ["WhiffFreeze"] = 0.4,
    ["MoveDeadZone"] = 0.15,
    ["PersonReach"] = "+30%",
    ["PersonReaches"] = nil,
    ["PersonReachOrder"] = nil,
    ["PersonReaches"] = {
        ["NOW"] = {
            ["Side"] = 0,
            ["Up"] = 0
        },
        ["+15%"] = {
            ["Side"] = 0.35,
            ["Up"] = 0.35
        },
        ["+30%"] = {
            ["Side"] = 0.7,
            ["Up"] = 0.7
        }
    },
    ["PersonReachOrder"] = { "NOW", "+15%", "+30%" }
}
v4.Shot = {
    ["WindUp"] = 0.4,
    ["Freeze"] = 0.1,
    ["CatchGuard"] = 0.25,
    ["MaxHold"] = 0.5,
    ["SoftSlow"] = 0.5,
    ["FullPower"] = true,
    ["CurveReach"] = 2,
    ["CurveUp"] = 0.75,
    ["CurveSoft"] = 1.5,
    ["CurveFull"] = 0.75,
    ["NudgeEvery"] = 0.1,
    ["HeldLag"] = 0.25,
    ["HoldClock"] = 3,
    ["HoldClockMine"] = Vector3.new(1.8, 0.3, 0),
    ["HoldClockHead"] = Vector3.new(0, 0.8, 0),
    ["HoldClockLift"] = 0.6,
    ["HoldClockOther"] = Vector3.new(0, 1.8, 0),
    ["HoldClockSize"] = 28,
    ["HoldClockDisc"] = 44,
    ["FakeLockout"] = 0.4,
    ["FakeBiteWindow"] = 0.45,
    ["MissRange"] = 12,
    ["MissPause"] = 1.1,
    ["ShowLineAt"] = "windup"
}
v4.Net = {
    ["CatchSlack"] = 0.15,
    ["ReportGrace"] = 0.3,
    ["PositionTolerance"] = 6,
    ["DiveTolerance"] = 2.5
}
v4.LagCredit = {
    ["Floor"] = 0.025,
    ["Cap"] = 0.15,
    ["Step"] = 0.025,
    ["Every"] = 1,
    ["Window"] = 10,
    ["Attribute"] = "LagCredit"
}
v4.Update = {
    ["NoNewMatch"] = 100,
    ["CutGrace"] = 20,
    ["CardAgain"] = 10,
    ["TestIn"] = 180,
    ["Thanks"] = nil,
    ["Thanks"] = {
        ["On"] = true,
        ["Coins"] = 100,
        ["CountUp"] = 1.2,
        ["LandDelay"] = 1.5
    }
}
v4.Duel = {
    ["MatchTime"] = 90,
    ["IntroTime"] = 1.8,
    ["GoalPause"] = 1.3,
    ["GoldenPause"] = 1.2,
    ["OverPause"] = 6,
    ["RematchWindow"] = 12,
    ["CardMax"] = 90,
    ["LastSeconds"] = 10,
    ["LeaveWarnBots"] = true,
    ["QuitPayAfter"] = 30,
    ["LeftAgainSay"] = 4
}
v4.Bot = {
    ["ReactionMin"] = 0.35,
    ["ReactionMax"] = 0.6,
    ["ReadTime"] = nil,
    ["ReadAfter"] = nil,
    ["LateBy"] = nil,
    ["LateEdge"] = 0.05,
    ["SegLead"] = 0.15,
    ["AimWide"] = nil,
    ["FairAim"] = nil,
    ["Miss"] = nil,
    ["MissWide"] = nil,
    ["MissHigh"] = nil,
    ["Difficulty"] = nil,
    ["DifficultyOrder"] = nil,
    ["Close"] = nil,
    ["DiveLeadMin"] = 0.2,
    ["Personalities"] = nil,
    ["PersonalityOrder"] = nil,
    ["ReAimDelay"] = nil,
    ["Hold"] = nil,
    ["CurlHeld"] = nil,
    ["CurlAt"] = nil,
    ["CurlUp"] = nil,
    ["CurlAimScale"] = 0.55,
    ["ReadTime"] = { 0.25, 0.35 },
    ["ReadAfter"] = { 0.02, 0.07 },
    ["LateBy"] = { 0.12, 0.2 },
    ["AimWide"] = { 4.1, 10.7 },
    ["FairAim"] = {
        ["Middle"] = 0.6,
        ["Far"] = nil,
        ["Reach"] = nil,
        ["WideFrom"] = 0.5,
        ["Read"] = 0.3,
        ["Dare"] = nil,
        ["Far"] = { 0.55, 0.8 },
        ["Reach"] = { 0.6, 1 },
        ["Dare"] = {
            ["Easy"] = 0.25,
            ["Medium"] = 0.45,
            ["Hard"] = 0.65,
            ["Pro"] = 0.85
        }
    },
    ["Miss"] = { 0.08, 0.12, 0.2 },
    ["MissWide"] = { 12.7, 15 },
    ["MissHigh"] = { 8.3, 10.9 },
    ["Difficulty"] = {
        ["Easy"] = {
            ["Commit"] = 0.35,
            ["Read"] = 0.5,
            ["Bite"] = 0.6,
            ["Perfect"] = 0.15
        },
        ["Medium"] = {
            ["Commit"] = 0.45,
            ["Read"] = 0.58,
            ["Bite"] = 0.48,
            ["Perfect"] = 0.22
        },
        ["Hard"] = {
            ["Commit"] = 0.55,
            ["Read"] = 0.65,
            ["Bite"] = 0.35,
            ["Perfect"] = 0.3
        },
        ["Pro"] = {
            ["Commit"] = 0.65,
            ["Read"] = 0.72,
            ["Bite"] = 0.25,
            ["Perfect"] = 0.38
        }
    },
    ["DifficultyOrder"] = {
        "Easy",
        "Medium",
        "Hard",
        "Pro"
    },
    ["Close"] = {
        ["Soft"] = 3,
        ["Lead"] = 0
    },
    ["Personalities"] = {
        ["Rusher"] = {
            ["FakeChance"] = 0.1,
            ["MaxFakes"] = 1,
            ["AimDelay"] = nil,
            ["ThinkDelay"] = nil,
            ["AimHeight"] = nil,
            ["AimDelay"] = { 0.3, 0.6 },
            ["ThinkDelay"] = { 0.1, 0.35 },
            ["AimHeight"] = { 1, 3.7 }
        },
        ["Sneaky"] = {
            ["FakeChance"] = 0.75,
            ["MaxFakes"] = 2,
            ["AimDelay"] = nil,
            ["ThinkDelay"] = nil,
            ["AimHeight"] = nil,
            ["AimDelay"] = { 0.4, 0.8 },
            ["ThinkDelay"] = { 0.25, 0.6 },
            ["AimHeight"] = { 1, 6.6 }
        },
        ["Copycat"] = {
            ["FakeChance"] = 1,
            ["MaxFakes"] = 0,
            ["AimDelay"] = nil,
            ["ThinkDelay"] = nil,
            ["AimHeight"] = nil,
            ["AimDelay"] = { 0.3, 0.7 },
            ["ThinkDelay"] = { 0.2, 0.5 },
            ["AimHeight"] = { 1, 5.3 }
        }
    },
    ["PersonalityOrder"] = { "Rusher", "Sneaky", "Copycat" },
    ["ReAimDelay"] = { 0.05, 0.25 },
    ["Hold"] = {
        ["Rusher"] = {
            ["Curl"] = 0,
            ["Early"] = 0.25
        },
        ["Sneaky"] = {
            ["Curl"] = 0.4,
            ["Early"] = 0.1
        },
        ["Copycat"] = {
            ["Curl"] = 0.1,
            ["Early"] = 0.3
        }
    },
    ["CurlHeld"] = { 0.05, 0.2 },
    ["CurlAt"] = { 0.12, 0.28 },
    ["CurlUp"] = { -0.2, 0.3 }
}
v4.StandIn = {
    ["Level"] = 0.5,
    ["Skill"] = nil,
    ["TopLevel"] = 2,
    ["Top"] = nil,
    ["Persona"] = nil,
    ["Habits"] = nil,
    ["Moments"] = nil,
    ["Motion"] = nil,
    ["Mirror"] = nil,
    ["Found"] = nil,
    ["Card"] = nil,
    ["Guise"] = nil,
    ["Skill"] = {
        ["Miss"] = nil,
        ["MissHeat"] = nil,
        ["AtKeeper"] = nil,
        ["AtKeeperNear"] = 1.6,
        ["Dare"] = nil,
        ["Commit"] = nil,
        ["Read"] = nil,
        ["Bite"] = nil,
        ["Guess"] = nil,
        ["React"] = nil,
        ["Perfect"] = nil,
        ["Volley"] = nil,
        ["Punish"] = nil,
        ["PunishDelay"] = nil,
        ["Fumble"] = nil,
        ["FumbleFrom"] = 0.6,
        ["Place"] = nil,
        ["Miss"] = { 0.24, 0.05 },
        ["MissHeat"] = { 0.7, 1, 1.5 },
        ["AtKeeper"] = { 0.16, 0.02 },
        ["Dare"] = { 0.05, 0.9 },
        ["Commit"] = { 0, 0.42 },
        ["Read"] = { 0.45, 0.7 },
        ["Bite"] = { 0.95, 0.3 },
        ["Guess"] = { 0.3, 0.04 },
        ["React"] = {
            { 0.55, 0.8 },
            { 0.32, 0.52 }
        },
        ["Perfect"] = { 0, 0.3 },
        ["Volley"] = { 0.06, 0.45 },
        ["Punish"] = { 0.3, 0.95 },
        ["PunishDelay"] = {
            { 0.45, 0.8 },
            { 0.2, 0.4 }
        },
        ["Fumble"] = { 0.15, 0.02 },
        ["Place"] = {
            { 2.2, 4.2 },
            { 0, 0.5 }
        }
    },
    ["Top"] = {
        ["Miss"] = 0.03,
        ["AtKeeper"] = 0.01,
        ["Dare"] = 1,
        ["Commit"] = 0.85,
        ["Read"] = 0.85,
        ["Bite"] = 0.2,
        ["Guess"] = 0.02,
        ["React"] = nil,
        ["Perfect"] = 0.4,
        ["Punish"] = 1,
        ["PunishDelay"] = nil,
        ["Fumble"] = 0.01,
        ["Place"] = nil,
        ["React"] = { 0.24, 0.4 },
        ["PunishDelay"] = { 0.15, 0.3 },
        ["Place"] = { 0, 0.3 }
    },
    ["Persona"] = {
        ["LookFrom"] = { 0.5, 1.1 },
        ["LookSpan"] = { 0.7, 1.6 },
        ["ClockRun"] = { 0, 0.06 },
        ["FakeBuckets"] = {
            { 0.22, 0, 0 },
            { 0.205, 0.05, 0.24 },
            { 0.238, 0.25, 0.49 },
            { 0.287, 0.5, 0.99 },
            { 0.05, 1, 1.5 }
        },
        ["DoubleBluff"] = { 0.1, 0.5 },
        ["Nudge"] = { 0, 0.6 },
        ["NudgeBy"] = { 0.08, 0.22 },
        ["NudgeAt"] = { 0.12, 0.28 },
        ["FavSide"] = { 0, 0.18 },
        ["AimTop"] = { 3.5, 6.6 },
        ["Volley"] = { 0.5, 1.5 },
        ["ThinkTop"] = { 0.3, 0.6 }
    },
    ["Habits"] = {
        ["Lean"] = nil,
        ["LeanBy"] = nil,
        ["WalkBall"] = 0.3,
        ["WalkBallChance"] = 0.5,
        ["WalkBallBy"] = nil,
        ["Mash"] = 0.35,
        ["MashChance"] = 0.5,
        ["SecondThoughts"] = 0.3,
        ["SecondChance"] = 0.25,
        ["SecondAt"] = nil,
        ["HotHand"] = 0.4,
        ["HotChance"] = 0.6,
        ["Warmup"] = nil,
        ["WarmFor"] = nil,
        ["WarmLook"] = 1.3,
        ["WarmMiss"] = 1.6,
        ["WarmReact"] = 0.1,
        ["WarmPay"] = 0.045,
        ["TimeWaste"] = 0.4,
        ["WasteLast"] = 25,
        ["WasteLook"] = nil,
        ["Lean"] = { 0, 0.5 },
        ["LeanBy"] = { 0.6, 1.4 },
        ["WalkBallBy"] = { 1.5, 4 },
        ["SecondAt"] = { 0.1, 0.25 },
        ["Warmup"] = { 0.7, 0.1 },
        ["WarmFor"] = { 10, 15 },
        ["WasteLook"] = { 2, 2.6 }
    },
    ["Moments"] = {
        ["Tilt"] = {
            ["Share"] = 0.5,
            ["Goals"] = 2,
            ["Within"] = 25,
            ["For"] = 20,
            ["Look"] = 0.6,
            ["Miss"] = 1.6,
            ["Careful"] = 3,
            ["CarefulLook"] = 1.3,
            ["CarefulMiss"] = 0.7
        },
        ["Desperation"] = {
            ["Share"] = 0.5,
            ["Last"] = 20,
            ["Fakes"] = 1,
            ["Dare"] = 0.3
        },
        ["RageQuit"] = {
            ["Share"] = 0.35,
            ["Chance"] = 0.55,
            ["By"] = 4,
            ["NotBefore"] = 4,
            ["After"] = nil,
            ["After"] = { 1, 3 }
        },
        ["Afk"] = {
            ["Share"] = 0.25,
            ["Chance"] = 0.03,
            ["Kicks"] = nil,
            ["NotBefore"] = 1,
            ["Kicks"] = { 1, 2 }
        }
    },
    ["Motion"] = {
        ["LookSpread"] = nil,
        ["LookMin"] = 0.3,
        ["LookMax"] = 2.55,
        ["ReAim"] = nil,
        ["BallSteps"] = nil,
        ["BallStepBy"] = nil,
        ["BallStepSpeed"] = nil,
        ["Styles"] = nil,
        ["Plan"] = 3,
        ["Beat"] = nil,
        ["LookSpread"] = { 0.25, 0.55 },
        ["ReAim"] = {
            ["Mean"] = 0.17,
            ["Spread"] = 0.7,
            ["Min"] = 0.03,
            ["Max"] = 0.9
        },
        ["BallSteps"] = { 0.35, 0.85 },
        ["BallStepBy"] = { 0.4, 1.6 },
        ["BallStepSpeed"] = { 0.55, 0.95 },
        ["Styles"] = {
            ["Share"] = {
                ["Swayer"] = 0.35,
                ["Stepper"] = 0.4,
                ["Drifter"] = 0.25
            },
            ["Swayer"] = {
                ["R"] = { 1.2, 2.5 },
                ["Speed"] = { 8, 10 },
                ["Reach"] = { 0.55, 1 },
                ["Turn"] = { 0, 0.12 },
                ["BeatEvery"] = { 3, 7 },
                ["Beat"] = { 0.3, 0.7 }
            },
            ["Stepper"] = {
                ["R"] = { 2, 3 },
                ["Speed"] = { 6, 9 },
                ["Step"] = { 1, 2.5 },
                ["Steps"] = { 2, 4 },
                ["Gap"] = { 0.05, 0.2 },
                ["Rest"] = { 0.5, 1.4 }
            },
            ["Drifter"] = {
                ["R"] = nil,
                ["Speed"] = nil,
                ["Min"] = 0.8,
                ["Pause"] = nil,
                ["R"] = { 1.5, 3.5 },
                ["Speed"] = { 3, 5.5 },
                ["Pause"] = { 0.2, 0.7 }
            },
            ["Pay"] = {
                ["Swayer"] = 0,
                ["Stepper"] = 0,
                ["Drifter"] = 0
            }
        },
        ["Beat"] = {
            ["Mean"] = 0.35,
            ["Spread"] = 0.6,
            ["Min"] = 0.08,
            ["Max"] = 1.2
        }
    },
    ["Mirror"] = {
        ["Prior"] = nil,
        ["Cap"] = 20,
        ["StandInWeight"] = 0.5,
        ["KeeperFrom"] = 1,
        ["ReadTop"] = 1.5,
        ["Expect"] = nil,
        ["Range"] = nil,
        ["Even"] = nil,
        ["Live"] = nil,
        ["Ramp"] = nil,
        ["Cushion"] = nil,
        ["Handicap"] = nil,
        ["Last"] = nil,
        ["Nudge"] = nil,
        ["Prior"] = {
            ["A"] = 0.3,
            ["K"] = 0.4,
            ["place"] = 1,
            ["bite"] = 0.4,
            ["n"] = 0.5
        },
        ["Expect"] = {
            ["Upto"] = nil,
            ["Save"] = nil,
            ["FastUnder"] = 0.45,
            ["Fast"] = 0.8,
            ["Upto"] = { 2.9, 5.7, 9.7 },
            ["Save"] = {
                0.9,
                0.7,
                0.45,
                0.2
            }
        },
        ["Range"] = {
            ["A"] = { 0, 1 },
            ["K"] = { 0, 1 },
            ["place"] = { 0, 6 },
            ["bite"] = { 0, 1 }
        },
        ["Even"] = {
            ["From"] = 0.51,
            ["A"] = 1,
            ["A0"] = 0.38,
            ["K"] = 1.06,
            ["K0"] = 0.46,
            ["Top"] = 1.4
        },
        ["Live"] = {
            ["On"] = true,
            ["Points"] = nil,
            ["Scale"] = nil,
            ["Points"] = {
                { 0, 0.3 },
                { 0.6, 0.9 },
                { 1.1, 1.57 }
            },
            ["Scale"] = {
                { 0.9, 1 },
                { 1.57, 2.3 }
            }
        },
        ["Ramp"] = {
            0.96,
            0.88,
            0.8,
            0.78,
            0.75
        },
        ["Cushion"] = {
            ["Losses"] = 2,
            ["Target"] = 0.85
        },
        ["Handicap"] = {
            { 0.5, 0 },
            { 0.55, -0.035 },
            { 0.65, -0.09 },
            { 0.75, -0.14 },
            { 0.8, -0.235 },
            { 0.88, -0.42 },
            { 0.96, -0.5 }
        },
        ["Last"] = {
            ["Keep"] = 10,
            ["Over"] = 3,
            ["Step"] = 0.1,
            ["Max"] = 0.5
        },
        ["Nudge"] = {
            ["From"] = 4,
            ["Lag"] = 2,
            ["Rate"] = 1,
            ["Max"] = 0.12,
            ["Noise"] = 0.02
        }
    },
    ["Found"] = {
        ["Earliest"] = 5,
        ["After"] = 10,
        ["Preload"] = 3
    },
    ["Card"] = {
        ["Rematch"] = {
            ["Won"] = 0.6,
            ["Lost"] = 0.4
        },
        ["Decide"] = { 2, 6 }
    },
    ["Guise"] = {
        ["LevelSpread"] = nil,
        ["Run"] = nil,
        ["Streak"] = nil,
        ["Title"] = 0.5,
        ["LevelSpread"] = { -1, 2 },
        ["Run"] = {
            { 0, 55 },
            { 1, 25 },
            { 2, 12 },
            { 3, 6 },
            {
                { 4, 5 },
                2
            }
        },
        ["Streak"] = {
            { 0, 40 },
            {
                { 1, 3 },
                40
            },
            {
                { 4, 7 },
                15
            },
            {
                { 8, 14 },
                5
            }
        }
    }
}
v4.Camera = {
    ["Back"] = 5.5,
    ["Height"] = 7.5,
    ["ShoulderX"] = 0,
    ["MaxX"] = 11.7,
    ["PitchDeg"] = 12,
    ["FieldOfView"] = 60,
    ["FollowSpeed"] = 17,
    ["OwnFrameSee"] = 0.75,
    ["OwnFrameInside"] = nil,
    ["CrossUp"] = 8,
    ["Holding"] = nil,
    ["OwnFrameInside"] = {
        ["Near"] = 1,
        ["Far"] = 3
    },
    ["Holding"] = {
        ["Back"] = 8,
        ["Height"] = 6.5,
        ["ShoulderX"] = 3.5,
        ["PitchDeg"] = 7,
        ["CrossUp"] = 5.8,
        ["FieldOfView"] = 40,
        ["EaseIn"] = 0.5,
        ["EaseOut"] = 0.4
    }
}
v4.Aim = {
    ["TurnMouseDegPerPx"] = 0.25,
    ["TurnTouchDegPerPx"] = 0.4,
    ["HoldTurn"] = 1.5,
    ["MaxTurnRate"] = 180,
    ["MaxYaw"] = 85,
    ["TurnCrossUp"] = 8,
    ["PitchUp"] = 12,
    ["PitchDown"] = 12,
    ["Sticky"] = 0.5,
    ["StickRate"] = 120,
    ["StickDead"] = 0.18,
    ["StickCurve"] = 2
}
v4.Legend = {
    ["Mouse"] = {
        ["Left"] = 77112281762000,
        ["Right"] = 99041820724063
    }
}
v4.Line = {
    ["Gap"] = 2.2,
    ["Width"] = nil,
    ["FadeTo"] = 0.55,
    ["Transparency"] = 0.4,
    ["Emission"] = 0.1,
    ["White"] = 0.1,
    ["TickLength"] = 0.5,
    ["TickGap"] = 3,
    ["TickWidth"] = 0.22,
    ["TickWhite"] = 0.45,
    ["TickSpeed"] = 4,
    ["TickFrom"] = 0.5,
    ["MaxTicks"] = 12,
    ["Ring"] = nil,
    ["RingThickness"] = 0.16,
    ["BoxGlow"] = 0.75,
    ["EntryRing"] = 0.25,
    ["Width"] = { 0.08, 0.22 },
    ["Ring"] = { 1.95, 1.17 }
}
v4.StrikeFx = {
    ["Trail"] = nil,
    ["SwirlTime"] = 0.3,
    ["SwirlRadius"] = 0.9,
    ["GoalRipple"] = 0.4,
    ["GoalFlash"] = 0.3,
    ["GoalHudHide"] = 0.6,
    ["Trail"] = { 0.12, 0.27 }
}
v4.HitFx = {
    ["TierScale"] = { 1, 1.25, 1.5 }
}
v4.RealHits = {
    ["Catch"] = {
        ["Width"] = 8,
        ["Cap"] = 0.45,
        ["Pieces"] = nil,
        ["Pieces"] = {
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "white",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Z"] = 1,
                ["Life"] = { 0.06 },
                ["Size"] = {
                    { 0, 1 },
                    { 0.4, 2 },
                    { 1, 2.2 }
                },
                ["Tr"] = {
                    { 0, 0.3 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "heat",
                ["Glow"] = 1,
                ["Bright"] = 1.4,
                ["Z"] = 0.9,
                ["Life"] = { 0.22 },
                ["Size"] = {
                    { 0, 1.6 },
                    { 1, 3.4 }
                },
                ["Tr"] = {
                    { 0, 0.3 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "ring",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Speed"] = nil,
                ["Face"] = "across",
                ["Glow"] = 0.6,
                ["Bright"] = 2,
                ["Dir"] = nil,
                ["Life"] = { 0.2 },
                ["Size"] = {
                    { 0, 1.4 },
                    { 1, 4 }
                },
                ["Tr"] = {
                    { 0, 0.05 },
                    { 0.6, 0.45 },
                    { 1, 1 }
                },
                ["Speed"] = { 5 },
                ["Dir"] = { -1, 0 }
            },
            {
                ["Image"] = "ring",
                ["At"] = 0.06,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Speed"] = nil,
                ["Face"] = "across",
                ["Glow"] = 0.6,
                ["Bright"] = 1.8,
                ["Dir"] = nil,
                ["Life"] = { 0.18 },
                ["Size"] = {
                    { 0, 1.2 },
                    { 1, 3.2 }
                },
                ["Tr"] = {
                    { 0, 0.1 },
                    { 0.6, 0.5 },
                    { 1, 1 }
                },
                ["Speed"] = { 7 },
                ["Dir"] = { -1, 0 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 8,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 25,
                ["Drag"] = 3,
                ["Gravity"] = 30,
                ["Face"] = "along",
                ["Glow"] = 0.8,
                ["Bright"] = 1.8,
                ["Z"] = 0.3,
                ["Dir"] = nil,
                ["Life"] = { 0.18, 0.32 },
                ["Size"] = {
                    { 0, 1.3 },
                    { 1, 0.4 }
                },
                ["Tr"] = {
                    { 0, 0.35 },
                    { 0.12, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 18, 32 },
                ["Dir"] = { -0.3, 0.6, 1 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 8,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 25,
                ["Drag"] = 3,
                ["Gravity"] = 30,
                ["Face"] = "along",
                ["Glow"] = 0.8,
                ["Bright"] = 1.8,
                ["Z"] = 0.3,
                ["Dir"] = nil,
                ["Life"] = { 0.18, 0.32 },
                ["Size"] = {
                    { 0, 1.3 },
                    { 1, 0.4 }
                },
                ["Tr"] = {
                    { 0, 0.35 },
                    { 0.12, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 18, 32 },
                ["Dir"] = { -0.3, 0.6, -1 }
            }
        }
    },
    ["Fake"] = {
        ["Width"] = 7.6,
        ["Cap"] = 0.45,
        ["Pieces"] = nil,
        ["Pieces"] = {
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "heat",
                ["Glow"] = 1,
                ["Bright"] = 1.6,
                ["Z"] = 0.8,
                ["Life"] = { 0.25 },
                ["Size"] = {
                    { 0, 1.2 },
                    { 0.3, 2.4 },
                    { 1, 2.8 }
                },
                ["Tr"] = {
                    { 0, 0.15 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "ring",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Glow"] = 0.6,
                ["Bright"] = 2,
                ["Z"] = 0.9,
                ["Life"] = { 0.22 },
                ["Size"] = {
                    { 0, 1.3 },
                    { 1, 3.8 }
                },
                ["Tr"] = {
                    { 0, 0.05 },
                    { 0.5, 0.45 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 14,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 90,
                ["Drag"] = 3,
                ["Gravity"] = 15,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.6,
                ["Z"] = 0.3,
                ["Life"] = { 0.2, 0.38 },
                ["Size"] = {
                    { 0, 1 },
                    { 1, 0.32 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 14, 26 }
            },
            {
                ["Image"] = "puff",
                ["At"] = 0.04,
                ["Count"] = 5,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 70,
                ["Drag"] = 2,
                ["Rise"] = 2.5,
                ["Rot"] = nil,
                ["Spin"] = 40,
                ["Lit"] = 1,
                ["Life"] = { 0.6, 1 },
                ["Size"] = {
                    { 0, 0.8 },
                    { 1, 2.6 }
                },
                ["Tr"] = {
                    { 0, 0.35 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(225, 232, 240),
                ["Speed"] = { 2, 4 },
                ["Rot"] = { -180, 180 }
            }
        }
    },
    ["Wood"] = {
        ["Width"] = 6.8,
        ["Cap"] = 0.2,
        ["Light"] = 0.3,
        ["Pieces"] = nil,
        ["Pieces"] = {
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "white",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Z"] = 1,
                ["Life"] = { 0.06 },
                ["Size"] = {
                    { 0, 1 },
                    { 0.4, 2.6 },
                    { 1, 2.8 }
                },
                ["Tr"] = {
                    { 0, 0.3 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Glow"] = 1,
                ["Bright"] = 1.4,
                ["Z"] = 0.9,
                ["Life"] = { 0.22 },
                ["Size"] = {
                    { 0, 1.4 },
                    { 1, 3.4 }
                },
                ["Tr"] = {
                    { 0, 0.3 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(255, 194, 58)
            },
            {
                ["Image"] = "spark",
                ["Count"] = 14,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 70,
                ["Drag"] = 3,
                ["Gravity"] = 45,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = 0.3,
                ["Dir"] = nil,
                ["Life"] = { 0.25, 0.5 },
                ["Size"] = {
                    { 0, 1.4 },
                    { 1, 0.4 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(255, 190, 70),
                ["Speed"] = { 22, 42 },
                ["Dir"] = { 1, 0.3 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 6,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 50,
                ["Drag"] = 3,
                ["Gravity"] = 45,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Z"] = 0.35,
                ["Dir"] = nil,
                ["Life"] = { 0.12, 0.25 },
                ["Size"] = {
                    { 0, 0.8 },
                    { 1, 0.25 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(255, 245, 215),
                ["Speed"] = { 25, 45 },
                ["Dir"] = { 1, 0.3 }
            },
            {
                ["Image"] = "puff",
                ["Count"] = 3,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 60,
                ["Drag"] = 3,
                ["Rot"] = nil,
                ["Spin"] = 40,
                ["Lit"] = 1,
                ["Dir"] = nil,
                ["Life"] = { 0.4, 0.6 },
                ["Size"] = {
                    { 0, 0.3 },
                    { 1, 1.1 }
                },
                ["Tr"] = {
                    { 0, 0.5 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(235, 235, 230),
                ["Speed"] = { 2, 5 },
                ["Rot"] = { -180, 180 },
                ["Dir"] = { 1, 0 }
            }
        }
    },
    ["Volley"] = {
        ["Width"] = 7.6,
        ["Cap"] = 0.45,
        ["Base"] = nil,
        ["High"] = nil,
        ["Low"] = nil,
        ["Knee"] = nil,
        ["Base"] = {
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "white",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Z"] = -0.6,
                ["Life"] = { 0.06 },
                ["Size"] = {
                    { 0, 0.8 },
                    { 0.4, 1.9 },
                    { 1, 2.1 }
                },
                ["Tr"] = {
                    { 0, 0.3 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "heat",
                ["Glow"] = 1,
                ["Bright"] = 1.6,
                ["Z"] = 0.9,
                ["Life"] = { 0.26 },
                ["Size"] = {
                    { 0, 1.8 },
                    { 1, 3.7 }
                },
                ["Tr"] = {
                    { 0, 0.2 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "ring",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Speed"] = nil,
                ["Face"] = "across",
                ["Glow"] = 0.6,
                ["Bright"] = 2,
                ["Dir"] = nil,
                ["Life"] = { 0.22 },
                ["Size"] = {
                    { 0, 1.4 },
                    { 1, 3.8 }
                },
                ["Tr"] = {
                    { 0, 0.05 },
                    { 0.6, 0.45 },
                    { 1, 1 }
                },
                ["Speed"] = { 7 },
                ["Dir"] = { 1, 0 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 12,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 25,
                ["Drag"] = 3,
                ["Gravity"] = 40,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = -0.4,
                ["Dir"] = nil,
                ["Life"] = { 0.2, 0.35 },
                ["Size"] = {
                    { 0, 1.3 },
                    { 1, 0.45 }
                },
                ["Tr"] = {
                    { 0, 0.35 },
                    { 0.12, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 30, 50 },
                ["Dir"] = { 1, 0.3 }
            },
            {
                ["Light"] = {
                    ["Range"] = 10,
                    ["Peak"] = 2,
                    ["Fade"] = 0.14
                }
            }
        },
        ["High"] = {
            {
                ["Image"] = "spark",
                ["Count"] = 14,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 22,
                ["Drag"] = 3,
                ["Gravity"] = 35,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = -0.4,
                ["Dir"] = nil,
                ["Life"] = { 0.2, 0.4 },
                ["Size"] = {
                    { 0, 1.3 },
                    { 1, 0.4 }
                },
                ["Tr"] = {
                    { 0, 0.35 },
                    { 0.12, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 22, 40 },
                ["Dir"] = { 0.35, 0.55, 1 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 1,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Speed"] = nil,
                ["Drag"] = 8,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Z"] = 0.5,
                ["Dir"] = nil,
                ["Life"] = { 0.14 },
                ["Size"] = {
                    { 0, 2.6 },
                    { 1, 1.2 }
                },
                ["Tr"] = {
                    { 0, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 45 },
                ["Dir"] = { 0.3, 0.5, 1 }
            }
        },
        ["Low"] = {
            {
                ["Image"] = "spark",
                ["Count"] = 7,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 20,
                ["Drag"] = 3,
                ["Gravity"] = 35,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = -0.4,
                ["Dir"] = nil,
                ["Life"] = { 0.2, 0.4 },
                ["Size"] = {
                    { 0, 1.3 },
                    { 1, 0.4 }
                },
                ["Tr"] = {
                    { 0, 0.35 },
                    { 0.12, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 28, 48 },
                ["Dir"] = { 0.3, 0.35, 1 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 7,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 20,
                ["Drag"] = 3,
                ["Gravity"] = 35,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = -0.4,
                ["Dir"] = nil,
                ["Life"] = { 0.2, 0.4 },
                ["Size"] = {
                    { 0, 1.3 },
                    { 1, 0.4 }
                },
                ["Tr"] = {
                    { 0, 0.35 },
                    { 0.12, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 28, 48 },
                ["Dir"] = { 0.3, 0.35, -1 }
            },
            {
                ["Image"] = "ring",
                ["At"] = 0.02,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Speed"] = nil,
                ["Face"] = "across",
                ["Glow"] = 0.6,
                ["Bright"] = 2,
                ["Dir"] = nil,
                ["Life"] = { 0.2 },
                ["Size"] = {
                    { 0, 1 },
                    { 1, 3.6 }
                },
                ["Tr"] = {
                    { 0, 0.1 },
                    { 0.6, 0.5 },
                    { 1, 1 }
                },
                ["Speed"] = { 0.5 },
                ["Dir"] = { 0, 1 }
            }
        },
        ["Knee"] = {
            {
                ["Image"] = "spark",
                ["Count"] = 14,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 18,
                ["Drag"] = 3,
                ["Gravity"] = 40,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = -0.4,
                ["Dir"] = nil,
                ["Life"] = { 0.2, 0.38 },
                ["Size"] = {
                    { 0, 1.3 },
                    { 1, 0.4 }
                },
                ["Tr"] = {
                    { 0, 0.35 },
                    { 0.12, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 28, 46 },
                ["Dir"] = { 0.3, 1 }
            },
            {
                ["Image"] = "ring",
                ["At"] = 0.03,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Speed"] = nil,
                ["Face"] = "across",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Dir"] = nil,
                ["Life"] = { 0.2 },
                ["Size"] = {
                    { 0, 0.5 },
                    { 1, 2.6 }
                },
                ["Tr"] = {
                    { 0, 0.1 },
                    { 0.6, 0.5 },
                    { 1, 1 }
                },
                ["Speed"] = { 9 },
                ["Dir"] = { 0.3, 1 }
            }
        }
    },
    ["Dust"] = {
        ["Width"] = 6.8,
        ["Cap"] = 0.45,
        ["Again"] = 0.6,
        ["Pieces"] = nil,
        ["Pieces"] = {
            {
                ["Image"] = "puff",
                ["Count"] = 8,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 85,
                ["Drag"] = 4,
                ["Rise"] = 2,
                ["Rot"] = nil,
                ["Spin"] = 50,
                ["Lit"] = 1,
                ["Floor"] = 0.3,
                ["Life"] = { 0.6, 1 },
                ["Size"] = {
                    { 0, 1 },
                    { 1, 3.4 }
                },
                ["Tr"] = {
                    { 0, 0.12 },
                    { 0.4, 0.4 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(205, 190, 160),
                ["Speed"] = { 6, 12 },
                ["Rot"] = { -180, 180 }
            },
            {
                ["Image"] = "puff",
                ["Count"] = 3,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 30,
                ["Drag"] = 3,
                ["Rise"] = 1.5,
                ["Rot"] = nil,
                ["Spin"] = 30,
                ["Lit"] = 1,
                ["Floor"] = 0.4,
                ["Life"] = { 0.7, 1.1 },
                ["Size"] = {
                    { 0, 1.2 },
                    { 1, 3 }
                },
                ["Tr"] = {
                    { 0, 0.2 },
                    { 0.4, 0.45 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(195, 180, 150),
                ["Speed"] = { 2, 4 },
                ["Rot"] = { -180, 180 }
            },
            {
                ["Image"] = "glow",
                ["Count"] = 12,
                ["Life"] = nil,
                ["Size"] = 0.22,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 40,
                ["Gravity"] = 60,
                ["Lit"] = 1,
                ["Floor"] = 0.2,
                ["Life"] = { 0.4, 0.6 },
                ["Tint"] = Color3.fromRGB(85, 62, 38),
                ["Speed"] = { 10, 17 }
            }
        }
    },
    ["Frame"] = {
        ["Hits"] = 10,
        ["Upto"] = 0.6,
        ["Pieces"] = nil,
        ["Pieces"] = {
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Z"] = 1,
                ["Life"] = { 0.14 },
                ["Size"] = {
                    { 0, 0.7 },
                    { 1, 2 }
                },
                ["Tr"] = {
                    { 0, 0.2 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 2,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 35,
                ["Drag"] = 1.5,
                ["Gravity"] = 70,
                ["Face"] = "along",
                ["Glow"] = 0.7,
                ["Bright"] = 1.8,
                ["Z"] = 1,
                ["Dir"] = nil,
                ["Life"] = { 0.3, 0.45 },
                ["Size"] = {
                    { 0, 2 },
                    { 1, 0.6 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 22, 40 },
                ["Dir"] = { 1, 0 }
            }
        }
    }
}
v4.RealFx = {
    ["Images"] = nil,
    ["Pale"] = 0.55,
    ["Deep"] = nil,
    ["Look"] = "backing",
    ["Looks"] = nil,
    ["Lights"] = nil,
    ["Pool"] = 3,
    ["Kick"] = nil,
    ["Goal"] = nil,
    ["Images"] = {
        ["glow"] = 134733132174204,
        ["spark"] = 94590435687572,
        ["puff"] = 112550407246508,
        ["ring"] = 130947611362152,
        ["fire"] = 72313787711699,
        ["fireGlow"] = 140674253108329,
        ["ice"] = 110843794175154,
        ["iceGlow"] = 89832423932955,
        ["smoke"] = 74923670734193,
        ["flame"] = 114443557685313,
        ["glint"] = 137086946640747,
        ["streak"] = 106789404843573,
        ["firetail"] = 76947328489318,
        ["firering"] = 90339219122349
    },
    ["Deep"] = { 0.95, 0.6, 0.75 },
    ["Looks"] = {
        ["now"] = {},
        ["cover"] = {
            ["Glow"] = 0.25,
            ["White"] = 0.5
        },
        ["backing"] = {
            ["Glow"] = 1,
            ["GlowBy"] = nil,
            ["White"] = 0.35,
            ["Pale"] = 0.35,
            ["SparkWhite"] = 0.05,
            ["Shade"] = nil,
            ["GlowBy"] = {
                ["spark"] = 0.45
            },
            ["Shade"] = {
                ["Size"] = 1.25,
                ["Alpha"] = 0.65,
                ["Z"] = 0.05,
                ["Dark"] = 0.65
            }
        }
    },
    ["Lights"] = { Color3.fromRGB(120, 180, 255), Color3.fromRGB(255, 165, 70), Color3.fromRGB(255, 150, 70) },
    ["Kick"] = {
        ["Width"] = 9.2,
        ["Cap"] = 0.45,
        ["PowerFrom"] = 0.75,
        ["Pieces"] = nil,
        ["Pieces"] = {
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "white",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Z"] = 1,
                ["Life"] = { 0.07 },
                ["Size"] = {
                    { 0, 1.2 },
                    { 0.4, 2.8 },
                    { 1, 3 }
                },
                ["Tr"] = {
                    { 0, 0.15 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "heat",
                ["Glow"] = 1,
                ["Bright"] = 1.6,
                ["Z"] = 0.9,
                ["Life"] = { 0.28 },
                ["Size"] = {
                    { 0, 2.2 },
                    { 1, 4.6 }
                },
                ["Tr"] = {
                    { 0, 0.2 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "ring",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Speed"] = nil,
                ["Face"] = "across",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Dir"] = nil,
                ["Life"] = { 0.24 },
                ["Size"] = {
                    { 0, 0.8 },
                    { 1, 4.5 }
                },
                ["Tr"] = {
                    { 0, 0.05 },
                    { 0.6, 0.5 },
                    { 1, 1 }
                },
                ["Speed"] = { 7 },
                ["Dir"] = { 1, 0 }
            },
            {
                ["Image"] = "puff",
                ["Count"] = 5,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 70,
                ["Drag"] = 3,
                ["Rise"] = 1.5,
                ["Rot"] = nil,
                ["Spin"] = 60,
                ["Lit"] = 1,
                ["Floor"] = 0.3,
                ["Life"] = { 0.5, 0.8 },
                ["Size"] = {
                    { 0, 0.5 },
                    { 1, 1.7 }
                },
                ["Tr"] = {
                    { 0, 0.45 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(225, 215, 190),
                ["Speed"] = { 3, 7 },
                ["Rot"] = { -180, 180 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 20,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 30,
                ["Drag"] = 3,
                ["Gravity"] = 40,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = 0.3,
                ["Dir"] = nil,
                ["Life"] = { 0.2, 0.4 },
                ["Size"] = {
                    { 0, 1.6 },
                    { 1, 0.56 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 30, 55 },
                ["Dir"] = { 1, 0 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 10,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 75,
                ["Drag"] = 3,
                ["Gravity"] = 50,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = 0.3,
                ["Dir"] = nil,
                ["Life"] = { 0.25, 0.45 },
                ["Size"] = {
                    { 0, 0.8 },
                    { 1, 0.28 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 12, 24 },
                ["Dir"] = { 1, 0.8 }
            },
            {
                ["Light"] = {
                    ["Range"] = 12,
                    ["Peak"] = 5,
                    ["Fade"] = 0.16
                }
            }
        }
    },
    ["Goal"] = {
        ["Hit"] = {
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "white",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Z"] = 1,
                ["Life"] = { 0.1 },
                ["Size"] = {
                    { 0, 2.5 },
                    { 0.4, 6.5 },
                    { 1, 7 }
                },
                ["Tr"] = {
                    { 0, 0.1 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "ring",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Speed"] = nil,
                ["Face"] = "across",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Dir"] = nil,
                ["Life"] = { 0.32 },
                ["Size"] = {
                    { 0, 1 },
                    { 1, 9 }
                },
                ["Tr"] = {
                    { 0, 0.1 },
                    { 0.5, 0.5 },
                    { 1, 1 }
                },
                ["Speed"] = { 4 },
                ["Dir"] = { 1, 0 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 40,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "spark",
                ["Speed"] = nil,
                ["Spread"] = 75,
                ["Drag"] = 3,
                ["Gravity"] = 55,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = 0.3,
                ["Dir"] = nil,
                ["Life"] = { 0.4, 0.8 },
                ["Size"] = {
                    { 0, 1.3 },
                    { 1, 0.455 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Speed"] = { 30, 62 },
                ["Dir"] = { 1, 0.9 }
            },
            {
                ["Image"] = "glow",
                ["At"] = 0.1,
                ["Count"] = 18,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "hot",
                ["Speed"] = nil,
                ["Spread"] = 90,
                ["Drag"] = 1.2,
                ["Rise"] = 4,
                ["Glow"] = 1,
                ["Bright"] = 3,
                ["Z"] = 0.5,
                ["Dir"] = nil,
                ["Life"] = { 1, 1.6 },
                ["Size"] = {
                    { 0, 0.22 },
                    { 1, 0.06 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.8, 0.2 },
                    { 1, 1 }
                },
                ["Speed"] = { 4, 11 },
                ["Dir"] = { 1, 1 }
            }
        },
        ["Fire"] = {
            {
                ["Light"] = {
                    ["Range"] = 18,
                    ["Peak"] = 2.5,
                    ["Fade"] = 0.5,
                    ["Out"] = 2
                }
            },
            {
                ["Image"] = "fire",
                ["Life"] = nil,
                ["Size"] = 10.5,
                ["Tint"] = "white",
                ["Z"] = 0.8,
                ["Sheet"] = true,
                ["Life"] = { 0.6 }
            },
            {
                ["Image"] = "fireGlow",
                ["Life"] = nil,
                ["Size"] = 10.5,
                ["Tr"] = 0.55,
                ["Tint"] = "white",
                ["Glow"] = 1,
                ["Bright"] = 1.2,
                ["Z"] = 0.82,
                ["Sheet"] = true,
                ["Life"] = { 0.6 }
            },
            {
                ["Image"] = "smoke",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tint"] = "white",
                ["Speed"] = nil,
                ["Z"] = 0.6,
                ["Sheet"] = true,
                ["Life"] = { 1.2 },
                ["Size"] = {
                    { 0, 10.5 },
                    { 1, 12 }
                },
                ["Speed"] = { 2 }
            }
        }
    }
}
v4.BallTrail = {
    ["Gap"] = 1,
    ["GapRamp"] = 0.8,
    ["WidthScale"] = nil,
    ["Blade"] = nil,
    ["Core"] = nil,
    ["Power"] = nil,
    ["WidthScale"] = {
        { 0, 1 },
        { 0.35, 0.8 },
        { 1, 0.25 }
    },
    ["Blade"] = {
        ["Image"] = 106789404843573,
        ["Width"] = 1.9,
        ["LifeScale"] = 1.35,
        ["Emission"] = 0.25,
        ["Pale"] = 0.12,
        ["Transparency"] = nil,
        ["Transparency"] = {
            { 0.5, 0.05 },
            { 1, 0.55 }
        }
    },
    ["Core"] = {
        ["Image"] = 106789404843573,
        ["Width"] = 0.55,
        ["LifeScale"] = 0.81,
        ["Emission"] = 1,
        ["Transparency"] = nil,
        ["Transparency"] = {
            { 1, 0.4 }
        }
    },
    ["Power"] = {
        ["Life"] = 0.3,
        ["Fire"] = nil,
        ["Blade"] = nil,
        ["Core"] = nil,
        ["Gap"] = 1.1,
        ["Fire"] = {
            ["Image"] = 76947328489318,
            ["Width"] = 2.6,
            ["Emission"] = 0.55,
            ["Transparency"] = nil,
            ["Ramp"] = nil,
            ["Transparency"] = {
                { 0.4, 0.15 },
                { 1, 0.75 }
            },
            ["Ramp"] = {
                { 0, Color3.fromRGB(255, 230, 160) },
                { 0.25, Color3.fromRGB(255, 150, 60) },
                { 0.6, Color3.fromRGB(255, 110, 40) },
                { 1, Color3.fromRGB(235, 80, 30) }
            }
        },
        ["Blade"] = {
            ["Width"] = 1.4,
            ["LifeScale"] = 0.7,
            ["Emission"] = 0.8,
            ["Colour"] = nil,
            ["Colour"] = Color3.fromRGB(255, 225, 150)
        },
        ["Core"] = {
            ["Width"] = 0.6,
            ["LifeScale"] = 0.55
        }
    }
}
v4.GoalCam = {
    ["On"] = true,
    ["CutIn"] = 0.05,
    ["Hold"] = 1.2,
    ["EndHold"] = 3.5,
    ["Out"] = 32,
    ["Up"] = 6,
    ["Tilt"] = 4,
    ["Fov"] = 60,
    ["FitMargin"] = 4,
    ["FitAspect"] = 1.6,
    ["Behind"] = 1,
    ["BlastUp"] = 9,
    ["BlastZ"] = 0,
    ["Blast"] = nil,
    ["Blast"] = {
        {
            ["Image"] = "glow",
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = "white",
            ["Glow"] = 1,
            ["Bright"] = 2.5,
            ["Z"] = 0.6,
            ["Life"] = { 0.13 },
            ["Size"] = {
                { 0, 3 },
                { 0.3, 8 },
                { 1, 9 }
            },
            ["Tr"] = {
                { 0, 0.1 },
                { 1, 1 }
            }
        },
        {
            ["Image"] = "glow",
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = "heat",
            ["Glow"] = 0.6,
            ["Bright"] = 1.6,
            ["Z"] = 0.5,
            ["Life"] = { 0.5 },
            ["Size"] = {
                { 0, 5 },
                { 1, 10 }
            },
            ["Tr"] = {
                { 0, 0.35 },
                { 1, 1 }
            }
        },
        {
            ["Image"] = "spark",
            ["Count"] = 16,
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = "spark",
            ["Speed"] = nil,
            ["Spread"] = 180,
            ["Drag"] = 5,
            ["Face"] = "along",
            ["Glow"] = 1,
            ["Bright"] = 2,
            ["Z"] = 0.55,
            ["Life"] = { 0.22, 0.32 },
            ["Size"] = {
                { 0, 8 },
                { 1, 3 }
            },
            ["Tr"] = {
                { 0, 0 },
                { 0.6, 0.3 },
                { 1, 1 }
            },
            ["Speed"] = { 55, 85 }
        },
        {
            ["Image"] = "ring",
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = "hot",
            ["Speed"] = nil,
            ["Face"] = "across",
            ["Glow"] = 0.6,
            ["Bright"] = 2,
            ["Z"] = 0.4,
            ["Dir"] = nil,
            ["Life"] = { 0.34 },
            ["Size"] = {
                { 0, 2 },
                { 1, 18 }
            },
            ["Tr"] = {
                { 0, 0.1 },
                { 0.5, 0.55 },
                { 1, 1 }
            },
            ["Speed"] = { 3 },
            ["Dir"] = { 1, 0 }
        },
        {
            ["Image"] = "ring",
            ["At"] = 0.09,
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = nil,
            ["Speed"] = nil,
            ["Face"] = "across",
            ["Glow"] = 0.6,
            ["Bright"] = 2,
            ["Z"] = 0.45,
            ["Dir"] = nil,
            ["Life"] = { 0.3 },
            ["Size"] = {
                { 0, 1.5 },
                { 1, 14 }
            },
            ["Tr"] = {
                { 0, 0.3 },
                { 0.4, 0.6 },
                { 1, 1 }
            },
            ["Tint"] = Color3.fromRGB(214, 255, 47),
            ["Speed"] = { 3 },
            ["Dir"] = { 1, 0 }
        },
        {
            ["Image"] = "spark",
            ["At"] = 0.02,
            ["Count"] = 28,
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = "spark",
            ["Speed"] = nil,
            ["Spread"] = 80,
            ["Drag"] = 3,
            ["Gravity"] = 35,
            ["Face"] = "along",
            ["Glow"] = 1,
            ["Bright"] = 1.8,
            ["Z"] = 0.3,
            ["Dir"] = nil,
            ["Life"] = { 0.5, 0.8 },
            ["Size"] = {
                { 0, 2.4 },
                { 1, 0.8 }
            },
            ["Tr"] = {
                { 0, 0 },
                { 0.7, 0.1 },
                { 1, 1 }
            },
            ["Speed"] = { 40, 70 },
            ["Dir"] = { 0.35, 1 }
        },
        {
            ["Image"] = "glint",
            ["Count"] = 30,
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = nil,
            ["Speed"] = nil,
            ["Spread"] = 75,
            ["Drag"] = 2,
            ["Gravity"] = 28,
            ["Rot"] = nil,
            ["Spin"] = 90,
            ["Glow"] = 0.55,
            ["Bright"] = 2.4,
            ["Z"] = 0.35,
            ["Dir"] = nil,
            ["Life"] = { 0.8, 1.2 },
            ["Size"] = {
                { 0, 0.4 },
                { 0.12, 1.7 },
                { 0.6, 1.2 },
                { 1, 0 }
            },
            ["Tr"] = {
                { 0, 0 },
                { 0.5, 0.05 },
                { 0.75, 0.35 },
                { 1, 1 }
            },
            ["Tint"] = {
                { 0, Color3.fromRGB(240, 255, 190) },
                { 0.25, Color3.fromRGB(214, 255, 47) },
                { 1, Color3.fromRGB(214, 255, 47) }
            },
            ["Speed"] = { 24, 36 },
            ["Rot"] = { -45, 45 },
            ["Dir"] = { 0.35, 1 }
        },
        {
            ["Image"] = "glint",
            ["At"] = 0.05,
            ["Count"] = 30,
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = "white",
            ["Speed"] = nil,
            ["Spread"] = 120,
            ["Drag"] = 2,
            ["Gravity"] = 6,
            ["Rot"] = nil,
            ["Glow"] = 1,
            ["Bright"] = 2,
            ["Z"] = 0.2,
            ["Dir"] = nil,
            ["Life"] = { 0.6, 1 },
            ["Size"] = {
                { 0, 0.5 },
                { 0.5, 0.35 },
                { 1, 0 }
            },
            ["Tr"] = {
                { 0, 0 },
                { 0.3, 0.4 },
                { 0.45, 0 },
                { 0.7, 0.5 },
                { 1, 1 }
            },
            ["Speed"] = { 8, 18 },
            ["Rot"] = { -45, 45 },
            ["Dir"] = { 0.3, 1 }
        },
        {
            ["Light"] = {
                ["Range"] = 22,
                ["Peak"] = 2.2,
                ["Fade"] = 0.5
            }
        }
    }
}
v4.GoalKnock = {
    ["On"] = true,
    ["At"] = 0.15,
    ["Out"] = 34,
    ["Up"] = 50,
    ["Side"] = 40,
    ["Spin"] = 10,
    ["Gravity"] = 0.55,
    ["Limp"] = 50,
    ["Life"] = 3,
    ["TeamUpStep"] = 0.12,
    ["Boom"] = nil,
    ["Boom"] = {
        ["Front"] = 0.5,
        ["FireCount"] = nil,
        ["Trail"] = 0.35,
        ["TrailWidth"] = 1.5,
        ["Flash"] = 0.45,
        ["FlashTime"] = 0.18,
        ["FireCount"] = {
            ["Fireball"] = 14,
            ["Fire"] = 22,
            ["Smoke"] = 12,
            ["Shock"] = 1,
            ["Sparks"] = 40,
            ["Flash"] = 2,
            ["Rays"] = 2,
            ["Streaks"] = 34
        }
    }
}
v4.GoalFx = {
    ["Px"] = 20,
    ["Life"] = 0.8,
    ["Wash"] = nil,
    ["Waves"] = nil,
    ["Sweep"] = nil,
    ["Wash"] = {
        ["Flash"] = 0.45,
        ["FlashTime"] = 0.08,
        ["Hold"] = 0.22
    },
    ["Waves"] = {
        {
            ["At"] = 0,
            ["Speed"] = 40,
            ["Width"] = 2.6,
            ["Strength"] = 1
        },
        {
            ["At"] = 0.16,
            ["Speed"] = 34,
            ["Width"] = 2.2,
            ["Strength"] = 0.7
        }
    },
    ["Sweep"] = {
        ["Cell"] = 1.3,
        ["Fill"] = 0.35,
        ["Pop"] = nil,
        ["Edge"] = 0.9,
        ["Pop"] = { 0.35, 0.75 }
    }
}
v4.Sound = {
    ["HeatPitch"] = nil,
    ["HotLayer"] = nil,
    ["PowerFrom"] = 0.33,
    ["TapThump"] = 0.6,
    ["Master"] = 1,
    ["Groups"] = nil,
    ["GroupOf"] = nil,
    ["Volume"] = nil,
    ["Music"] = nil,
    ["HeatPitch"] = { 1, 1.12, 1.26 },
    ["HotLayer"] = { 0, 0.4, 1 },
    ["Groups"] = {
        ["Sfx"] = 1,
        ["Ui"] = 1,
        ["Voice"] = 3,
        ["Ambience"] = 1
    },
    ["GroupOf"] = {
        ["fake"] = "Voice",
        ["tap"] = "Ui",
        ["found"] = "Ui",
        ["ballBack"] = "Ui",
        ["packCharge"] = "Ui",
        ["packTear"] = "Ui",
        ["packTick"] = "Ui",
        ["packBurst"] = "Ui",
        ["packBurst2"] = "Ui",
        ["packRing1"] = "Ui",
        ["packRing2"] = "Ui",
        ["packRing3"] = "Ui",
        ["packRing4"] = "Ui",
        ["packRing5"] = "Ui",
        ["runUp1"] = "Ui",
        ["runUp2"] = "Ui",
        ["runUp3"] = "Ui",
        ["runUp4"] = "Ui",
        ["runUp5"] = "Ui",
        ["runUp6"] = "Ui",
        ["packStingCommon"] = "Ui",
        ["packStingEpic"] = "Ui",
        ["packStingLegendary"] = "Ui",
        ["packStingMythic"] = "Ui",
        ["packVoiceEpic"] = "Voice",
        ["packVoiceLegendary"] = "Voice",
        ["packVoiceMythic"] = "Voice",
        ["joyDing"] = "Ui",
        ["joySlam"] = "Ui",
        ["joyStamp"] = "Ui",
        ["joyPop"] = "Ui",
        ["joyFanfare"] = "Ui",
        ["joyFanfareBig"] = "Ui",
        ["joyCoins"] = "Ui",
        ["bed"] = "Ambience",
        ["hotMusic"] = "Ambience",
        ["music"] = "Ambience"
    },
    ["Volume"] = {
        ["windup"] = { 0.43 },
        ["kick"] = {
            0.68,
            0.24,
            0.41,
            0.75
        },
        ["catch"] = { 1.35, 0.47 },
        ["fake"] = { 9.9, 6, 6.4 },
        ["cancel"] = { 0.73 },
        ["whiff"] = { 0.35 },
        ["perfect"] = { 0.36 },
        ["bite"] = { 1 },
        ["ankles"] = { 0.45 },
        ["volley"] = { 1.1 },
        ["post"] = { 4.8 },
        ["goal"] = { 0.95, 0.42 },
        ["blastkitedragon"] = { 0.69 },
        ["blastbigbreach"] = { 0.56 },
        ["blastbigglove"] = { 0.63 },
        ["blaststormstrike"] = { 1.28 },
        ["blastdeepfreeze"] = { 0.76 },
        ["blastcuplift"] = { 0.44 },
        ["knockout"] = { 0.69, 0.238 },
        ["conceded"] = { 0.95, 4.6 },
        ["miss"] = { 0.35 },
        ["found"] = { 0.69 },
        ["ballBack"] = { 0.43 },
        ["start"] = { 0.4 },
        ["over"] = { 1.4 },
        ["win"] = { 0.33 },
        ["overtime"] = { 0.4 },
        ["hotFinish"] = { 0.54 },
        ["tap"] = { 0.66 },
        ["packCharge"] = { 0.44 },
        ["packTear"] = { 0.65 },
        ["packTick"] = { 0.3 },
        ["packBurst"] = { 0.84, 2.6 },
        ["packBurst2"] = { 0.66, 2.1 },
        ["packRing1"] = { 0.62 },
        ["packRing2"] = { 0.65 },
        ["packRing3"] = { 0.66 },
        ["packRing4"] = { 0.68 },
        ["packRing5"] = { 0.7 },
        ["runUp1"] = { 0.85 },
        ["runUp2"] = { 0.94 },
        ["runUp3"] = { 0.96 },
        ["runUp4"] = { 0.99 },
        ["runUp5"] = { 1.02 },
        ["runUp6"] = { 1.05 },
        ["packStingCommon"] = { 0.5 },
        ["packStingEpic"] = { 0.56 },
        ["packStingLegendary"] = { 0.44 },
        ["packStingMythic"] = { 0.52 },
        ["packVoiceEpic"] = { 0.25 },
        ["packVoiceLegendary"] = { 0.21 },
        ["packVoiceMythic"] = { 0.34 },
        ["joyDing"] = { 0.49 },
        ["joySlam"] = { 0.26 },
        ["joyStamp"] = { 3.5 },
        ["joyPop"] = { 0.98 },
        ["joyFanfare"] = { 1.78 },
        ["joyFanfareBig"] = { 1.92 },
        ["joyCoins"] = { 0.56 },
        ["bed"] = { 0.19 },
        ["hotMusic"] = { 0.13 }
    },
    ["Music"] = {
        ["On"] = true,
        ["Theme"] = 1,
        ["Song"] = 1,
        ["FadeIn"] = 1.5,
        ["FadeOut"] = 1,
        ["UnderHot"] = 0.5
    }
}
v4.Haptics = {
    ["On"] = false,
    ["StopAfter"] = 0.4,
    ["Goal"] = "GameplayCollision"
}
v4.Colours = {
    ["Seat"] = {
        Color3.fromRGB(60, 200, 120),
        Color3.fromRGB(200, 90, 220),
        Color3.fromRGB(240, 190, 60),
        Color3.fromRGB(80, 160, 240),
        Color3.fromRGB(240, 110, 90),
        Color3.fromRGB(150, 220, 230)
    },
    ["Grey"] = Color3.fromRGB(120, 120, 125),
    ["PadOn"] = Color3.fromRGB(90, 255, 120),
    ["Crosshair"] = Color3.fromRGB(255, 255, 255),
    ["Woodwork"] = Color3.fromRGB(255, 194, 58),
    ["WindUpFlash"] = Color3.fromRGB(255, 255, 255)
}
v4.Progress = {
    ["Xp"] = nil,
    ["Coins"] = nil,
    ["PaidGoals"] = 10,
    ["LevelFirst"] = 40,
    ["FirstFill"] = nil,
    ["LevelBase"] = 80,
    ["LevelStep"] = 60,
    ["LevelFlat"] = 13,
    ["Tiers"] = nil,
    ["Badges"] = nil,
    ["BadgeNames"] = nil,
    ["ToastTime"] = 3,
    ["Xp"] = {
        ["Save"] = 3,
        ["Goal"] = 10,
        ["RedGoal"] = 5,
        ["Played"] = 20,
        ["Win"] = 60
    },
    ["Coins"] = {
        ["Save"] = 1,
        ["Goal"] = 2,
        ["RedGoal"] = 1,
        ["Played"] = 5,
        ["Win"] = 25,
        ["FirstWinOfDay"] = 75
    },
    ["FirstFill"] = {
        ["Win"] = 0.8,
        ["Loss"] = 0.3
    },
    ["Tiers"] = {
        "Bronze",
        "Silver",
        "Gold",
        "Diamond"
    },
    ["Badges"] = {
        ["Saves"] = {
            50,
            500,
            2500,
            10000
        },
        ["Goals"] = {
            25,
            250,
            1250,
            5000
        },
        ["Wins"] = {
            3,
            25,
            150,
            500
        }
    },
    ["BadgeNames"] = {
        ["Saves"] = "Saves",
        ["Goals"] = "Goals",
        ["Wins"] = "Wins"
    }
}
v4.Titles = {
    ["Start"] = "New Keeper",
    ["Order"] = nil,
    ["Names"] = nil,
    ["BotTier"] = nil,
    ["StudioStart"] = nil,
    ["Order"] = { "Saves", "Goals", "Wins" },
    ["Names"] = {
        ["Saves"] = {
            "Safe Hands",
            "The Wall",
            "Iron Gloves",
            "Diamond Gloves"
        },
        ["Goals"] = {
            "Goal Getter",
            "Sniper",
            "Golden Boot",
            "Diamond Boot"
        },
        ["Wins"] = {
            "Winner",
            "Champ",
            "The Boss",
            "The GOAT"
        }
    },
    ["BotTier"] = {
        ["Easy"] = 0,
        ["Medium"] = 1,
        ["Hard"] = 2,
        ["Pro"] = 3
    },
    ["StudioStart"] = {
        ["Saves"] = 49,
        ["Goals"] = 24,
        ["Wins"] = 2
    }
}
v4.RobloxBadges = {
    ["Welcome"] = 314624035067483,
    ["FirstWin"] = 1012170812875972,
    ["Club"] = 4313851831769558,
    ["Star"] = 2310602441819733,
    ["Legend"] = 3847346930453506,
    ["Veteran"] = 2836676937384726,
    ["SquadUp"] = 59912566588699,
    ["OnFire"] = 3195305081318244,
    ["AnkleBreaker"] = 1168828129004579,
    ["VolleyKing"] = 2636095724926899,
    ["HatTrick"] = 494151056849903,
    ["Pro"] = 1522055186279008,
    ["HotWeek"] = 3744631531725329,
    ["CleanSheet"] = 1660033084766721,
    ["WinterUpdate"] = 751093720081529
}
v4.BadgeGoals = {
    ["Veteran"] = 100,
    ["SquadUp"] = 10,
    ["OnFire"] = 10,
    ["AnkleBreaker"] = 3,
    ["VolleyKing"] = 10,
    ["HatTrick"] = 3,
    ["HotWeek"] = 7,
    ["WinterUpdate"] = nil,
    ["WinterUpdate"] = {
        ["From"] = 1796490000,
        ["To"] = 1796666400
    }
}
v4.Road = {
    ["Tiers"] = nil,
    ["LegendEvery"] = 200,
    ["Win"] = 25,
    ["WinRange"] = nil,
    ["WinGapPer"] = 40,
    ["Loss"] = nil,
    ["LossSpread"] = 2,
    ["LossGapPer"] = 50,
    ["ShieldTiers"] = 2,
    ["RankCoins"] = 30,
    ["TierCoins"] = 200,
    ["TierItems"] = nil,
    ["LegendCoins"] = 100,
    ["BotByTier"] = nil,
    ["StepDownAfter"] = 2,
    ["BotTrophyTiers"] = 2,
    ["BotSpread"] = nil,
    ["BotSpreadShare"] = 0.12,
    ["BotFloor"] = 8,
    ["RunBonus"] = nil,
    ["StudioStart"] = 0,
    ["Tiers"] = {
        {
            ["name"] = "Rookie",
            ["at"] = 0,
            ["ranks"] = nil,
            ["ranks"] = { 0, 20, 50 }
        },
        {
            ["name"] = "Club",
            ["at"] = 100,
            ["ranks"] = nil,
            ["ranks"] = { 100, 160, 240 }
        },
        {
            ["name"] = "Pro",
            ["at"] = 340,
            ["ranks"] = nil,
            ["ranks"] = { 340, 460, 600 }
        },
        {
            ["name"] = "Star",
            ["at"] = 760,
            ["ranks"] = nil,
            ["ranks"] = { 760, 940, 1140 }
        },
        {
            ["name"] = "Legend",
            ["at"] = 1340
        }
    },
    ["WinRange"] = { 20, 30 },
    ["Loss"] = {
        0,
        5,
        10,
        25,
        30
    },
    ["TierItems"] = {
        ["Club"] = "lagoongoal"
    },
    ["BotByTier"] = {
        "Easy",
        "Easy",
        "Easy",
        "Easy",
        "Easy"
    },
    ["BotSpread"] = { -30, 40 },
    ["RunBonus"] = {
        ["Per"] = 2,
        ["Max"] = 10
    }
}
v4.Run = {
    ["Names"] = nil,
    ["Rungs"] = nil,
    ["Every"] = 5,
    ["NewBestFrom"] = 3,
    ["BreakFrom"] = 3,
    ["At"] = 0.75,
    ["Extra"] = 0.9,
    ["LossAt"] = 0.55,
    ["LossExtra"] = 1,
    ["Pages"] = 10,
    ["PageSize"] = 100,
    ["PageEvery"] = 20,
    ["Cycle"] = 180,
    ["Around"] = 60,
    ["Tally"] = nil,
    ["BoardRows"] = 18,
    ["MaxPass"] = 12,
    ["Drawer"] = nil,
    ["Icons"] = nil,
    ["Names"] = {
        [2] = "DOUBLE!",
        [3] = "HAT TRICK!",
        [5] = "UNSTOPPABLE!",
        [10] = "UNBEATABLE!"
    },
    ["Rungs"] = {
        2,
        3,
        5,
        10
    },
    ["Tally"] = {
        ["Store"] = "TrophyTallyV1",
        ["Every"] = 1800,
        ["Check"] = 300,
        ["MaxAge"] = 21600,
        ["LeaseFor"] = 300,
        ["PageEvery"] = 3,
        ["Keep"] = 4,
        ["MaxPages"] = 2000
    },
    ["Drawer"] = {
        ["rank"] = 0.6,
        ["PerRow"] = 0.12,
        ["Min"] = 0.7,
        ["Max"] = 1.4,
        ["Hold"] = 3,
        ["Shrink"] = 0.35
    },
    ["Icons"] = {
        ["Atlas"] = 89414424858696,
        ["Cell"] = 200,
        ["Bolt"] = nil,
        ["Globe"] = nil,
        ["Flame"] = 138674443370990,
        ["Bolt"] = { 0, 0 },
        ["Globe"] = { 1, 0 }
    }
}
v4.Postmatch = {
    ["IconAtlas"] = 78883231774161,
    ["AtlasCell"] = 200,
    ["Icons"] = nil,
    ["Beats"] = nil,
    ["Merge"] = nil,
    ["RoadLevels"] = 30,
    ["LevelReveal"] = nil,
    ["Icons"] = {
        ["coin"] = { 0, 0 },
        ["cup"] = { 1, 0 },
        ["badge"] = { 2, 0 },
        ["gift"] = { 3, 0 },
        ["hand"] = { 4, 0 },
        ["rookie"] = { 0, 1 },
        ["club"] = { 1, 1 },
        ["pro"] = { 2, 1 },
        ["star"] = { 3, 1 },
        ["legend"] = { 4, 1 }
    },
    ["Beats"] = {
        ["Trophies"] = 0.45,
        ["Earned"] = 0.75,
        ["Extra"] = 1.5
    },
    ["Merge"] = {
        ["Delta"] = 0.1,
        ["Hold"] = 0.55,
        ["Fly"] = 0.22,
        ["Step"] = 0.03,
        ["MaxCount"] = 0.9
    },
    ["LevelReveal"] = {
        ["After"] = 1.6,
        ["KitAfter"] = 0.1,
        ["Hold"] = 0.5,
        ["Between"] = 0.15,
        ["ClimbAfter"] = 0.6,
        ["GloveHeight"] = 2.1,
        ["GoalWidth"] = 3.8,
        ["Line"] = 2.5,
        ["LineY"] = 96
    }
}
v4.Twists = {
    ["Chance"] = 0.3333333333333333,
    ["NotBefore"] = 2,
    ["ExtraIntro"] = 2,
    ["StudioAlways"] = true,
    ["RushTime"] = 15,
    ["Order"] = nil,
    ["List"] = nil,
    ["Order"] = { "HotStart", "HeatPoints", "RedHot" },
    ["List"] = {
        ["HotStart"] = {
            ["name"] = "Hot Start",
            ["line"] = "Every ball starts orange"
        },
        ["HeatPoints"] = {
            ["name"] = "Heat Points",
            ["line"] = "Orange goals count 2, red 3"
        },
        ["RedHot"] = {
            ["name"] = "Red Hot",
            ["line"] = "Every ball starts red"
        },
        ["RedDoubles"] = {
            ["name"] = "Red Doubles",
            ["line"] = "A red-ball goal counts 2"
        },
        ["FinalRush"] = {
            ["name"] = "Final Rush",
            ["line"] = "Last 15 s: goals count 2"
        },
        ["QuickHeat"] = {
            ["name"] = "Quick Heat",
            ["line"] = "Catches heat the ball twice as fast"
        }
    }
}
v4.HotFinish = {
    ["On"] = true,
    ["Time"] = 30,
    ["SoftTime"] = 10,
    ["Mix"] = nil,
    ["StudioAlways"] = true,
    ["Mix"] = {
        ["Off"] = 0,
        ["Ball"] = 1,
        ["Double"] = 0
    }
}
local v11 = {
    ["On"] = nil,
    ["FillTime"] = 40,
    ["Conceded"] = 0.1,
    ["Name"] = "Power Shot",
    ["Word"] = "POWER SHOT!",
    ["Colour"] = nil,
    ["Release"] = 0.083,
    ["Touch1"] = 0.35,
    ["Touch2"] = 0.75,
    ["Contact"] = 1.25,
    ["Spots"] = nil,
    ["Gravity"] = 196.2,
    ["RootUp"] = 3.19,
    ["LineBefore"] = 0.45,
    ["Corner"] = nil,
    ["BotsUse"] = true,
    ["BotSave"] = 0.1,
    ["Looks"] = nil
}
local v12 = v1.isTest()
if not v12 then
    local v13, v14 = pcall(function()
        return game:GetService("RunService"):IsStudio()
    end)
    if v13 then
        v13 = v14 == true
    end
    v12 = v13 or v1.isLive()
end
v11.On = v12
v11.Colour = Color3.fromRGB(255, 92, 36)
v11.Spots = {
    ["Hands"] = Vector3.new(0, 0.04, -1.99),
    ["Touch1"] = Vector3.new(1.4, -1.04, -1.48),
    ["Touch2"] = Vector3.new(-1.4, -0.84, -1.57),
    ["Contact"] = Vector3.new(0.5, -1.08, -2.98)
}
v11.Corner = {
    ["In"] = 1.6,
    ["Down"] = 1
}
v11.Looks = {
    ["Ready"] = nil,
    ["Button"] = 64,
    ["Face"] = 60,
    ["Right"] = 26,
    ["Bottom"] = 230,
    ["Ring"] = 5,
    ["SlamSize"] = 58,
    ["SlamY"] = 0.3,
    ["SlamHold"] = 1.1,
    ["Breathe"] = 0.06,
    ["Ready"] = {
        ["Word"] = "POWER READY!",
        ["Y"] = 0.3,
        ["Size"] = 58,
        ["Hold"] = 1.8,
        ["Hint"] = 34,
        ["Rings"] = 3,
        ["RingGap"] = 0.25,
        ["RingTime"] = 0.75,
        ["RingGrow"] = 2.8,
        ["Sound"] = "runUp4"
    }
}
v4.Powers = v11
local v15 = {
    { 0, Color3.fromRGB(255, 240, 190) },
    { 0.2, Color3.fromRGB(255, 170, 70) },
    { 0.55, Color3.fromRGB(255, 92, 36) },
    { 1, Color3.fromRGB(150, 35, 20) }
}
local v16 = {
    { 0, Color3.fromRGB(255, 240, 200) },
    { 0.12, Color3.fromRGB(255, 215, 130) },
    { 0.4, Color3.fromRGB(255, 120, 45) },
    { 1, Color3.fromRGB(200, 50, 25) }
}
v4.PowerFxArt = {
    ["Smash"] = {
        ["Own"] = 0.55,
        ["Width"] = 15,
        ["Cap"] = 0.6,
        ["Pieces"] = nil,
        ["Pieces"] = {
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = "white",
                ["Glow"] = 1,
                ["Bright"] = 2.5,
                ["Z"] = 1.3,
                ["Life"] = { 0.08 },
                ["Size"] = {
                    { 0, 1.5 },
                    { 0.4, 4.2 },
                    { 1, 4.6 }
                },
                ["Tr"] = {
                    { 0, 0.15 },
                    { 1, 1 }
                }
            },
            {
                ["Image"] = "glow",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Glow"] = 1,
                ["Bright"] = 1.6,
                ["Z"] = 1.2,
                ["Life"] = { 0.42 },
                ["Size"] = {
                    { 0, 3.5 },
                    { 1, 7.5 }
                },
                ["Tr"] = {
                    { 0, 0.2 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(255, 120, 45)
            },
            {
                ["Image"] = "fire",
                ["Life"] = nil,
                ["Size"] = 3.2,
                ["Tint"] = "white",
                ["Z"] = 1.1,
                ["Sheet"] = true,
                ["Life"] = { 0.4 }
            },
            {
                ["Image"] = "fireGlow",
                ["Life"] = nil,
                ["Size"] = 3.2,
                ["Tr"] = 0.5,
                ["Tint"] = "white",
                ["Glow"] = 1,
                ["Bright"] = 1.2,
                ["Z"] = 1.12,
                ["Sheet"] = true,
                ["Life"] = { 0.4 }
            },
            {
                ["Image"] = "ring",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Face"] = "across",
                ["Glow"] = 1,
                ["Bright"] = 2,
                ["Dir"] = nil,
                ["Life"] = { 0.3 },
                ["Size"] = {
                    { 0, 1 },
                    { 1, 7 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.6, 0.45 },
                    { 1, 1 }
                },
                ["Tint"] = {
                    { 0, Color3.fromRGB(255, 230, 170) },
                    { 1, Color3.fromRGB(255, 110, 40) }
                },
                ["Speed"] = { 10 },
                ["Dir"] = { 1, 0 }
            },
            {
                ["Image"] = "ring",
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Face"] = "across",
                ["Glow"] = 1,
                ["Bright"] = 1.5,
                ["Floor"] = 0.15,
                ["Life"] = { 0.4 },
                ["Size"] = {
                    { 0, 1.5 },
                    { 1, 7.5 }
                },
                ["Tr"] = {
                    { 0, 0.15 },
                    { 0.5, 0.55 },
                    { 1, 1 }
                },
                ["Tint"] = {
                    { 0, Color3.fromRGB(255, 220, 160) },
                    { 1, Color3.fromRGB(255, 110, 40) }
                },
                ["Speed"] = { 0.3 }
            },
            {
                ["Image"] = "flame",
                ["Count"] = 10,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 45,
                ["Drag"] = 4,
                ["Rise"] = 6,
                ["Rot"] = nil,
                ["Glow"] = 0.8,
                ["Bright"] = 1.4,
                ["Z"] = 0.8,
                ["Sheet"] = true,
                ["Dir"] = nil,
                ["Life"] = { 0.3, 0.5 },
                ["Size"] = {
                    { 0, 1.1 },
                    { 1, 2.2 }
                },
                ["Tr"] = {
                    { 0, 0.1 },
                    { 0.7, 0.3 },
                    { 1, 1 }
                },
                ["Tint"] = v15,
                ["Speed"] = { 9, 18 },
                ["Rot"] = { -25, 25 },
                ["Dir"] = { 1, 0.4 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 30,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 40,
                ["Drag"] = 3,
                ["Gravity"] = 45,
                ["Face"] = "along",
                ["Glow"] = 0.8,
                ["Bright"] = 1.8,
                ["Z"] = 0.4,
                ["Dir"] = nil,
                ["Life"] = { 0.25, 0.5 },
                ["Size"] = {
                    { 0, 1.4 },
                    { 1, 0.5 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Tint"] = v16,
                ["Speed"] = { 40, 75 },
                ["Dir"] = { 1, 0.2 }
            },
            {
                ["Image"] = "spark",
                ["Count"] = 18,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 90,
                ["Drag"] = 3,
                ["Gravity"] = 50,
                ["Face"] = "along",
                ["Glow"] = 1,
                ["Bright"] = 1.8,
                ["Z"] = 0.4,
                ["Dir"] = nil,
                ["Life"] = { 0.3, 0.55 },
                ["Size"] = {
                    { 0, 1 },
                    { 1, 0.35 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.7, 0.1 },
                    { 1, 1 }
                },
                ["Tint"] = v16,
                ["Speed"] = { 15, 32 },
                ["Dir"] = { 0, 1 }
            },
            {
                ["Image"] = "glow",
                ["At"] = 0.08,
                ["Count"] = 14,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 80,
                ["Drag"] = 1.2,
                ["Rise"] = 4,
                ["Glow"] = 1,
                ["Bright"] = 3,
                ["Z"] = 0.5,
                ["Dir"] = nil,
                ["Life"] = { 0.8, 1.3 },
                ["Size"] = {
                    { 0, 0.2 },
                    { 1, 0.05 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.8, 0.2 },
                    { 1, 1 }
                },
                ["Tint"] = {
                    { 0, Color3.fromRGB(255, 220, 150) },
                    { 1, Color3.fromRGB(255, 92, 36) }
                },
                ["Speed"] = { 4, 10 },
                ["Dir"] = { 1, 1 }
            },
            {
                ["Image"] = "puff",
                ["Count"] = 7,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 80,
                ["Drag"] = 3,
                ["Rise"] = 1.5,
                ["Rot"] = nil,
                ["Spin"] = 60,
                ["Lit"] = 1,
                ["Floor"] = 0.3,
                ["Life"] = { 0.6, 0.9 },
                ["Size"] = {
                    { 0, 0.6 },
                    { 1, 2.2 }
                },
                ["Tr"] = {
                    { 0, 0.45 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(225, 215, 190),
                ["Speed"] = { 4, 9 },
                ["Rot"] = { -180, 180 }
            },
            {
                ["Light"] = {
                    ["Range"] = 16,
                    ["Peak"] = 2.2,
                    ["Fade"] = 0.3
                }
            }
        }
    },
    ["Aura"] = {
        ["Zone"] = nil,
        ["Kinds"] = nil,
        ["Flare"] = 22,
        ["Near"] = 9,
        ["Faded"] = 0.8,
        ["OwnFade"] = 0.45,
        ["Range"] = 120,
        ["Zone"] = {
            ["Width"] = 2.6,
            ["Height"] = 4.6,
            ["Depth"] = 1,
            ["Down"] = 0.7
        },
        ["Kinds"] = {
            {
                ["Image"] = "flame",
                ["Rate"] = 30,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 12,
                ["Drag"] = 1,
                ["Rise"] = 6,
                ["Rot"] = nil,
                ["Glow"] = 0.45,
                ["Bright"] = 1.5,
                ["Z"] = 0.6,
                ["Sheet"] = true,
                ["Life"] = { 0.45, 0.75 },
                ["Size"] = {
                    { 0, 0.6 },
                    { 0.4, 1.05 },
                    { 1, 0.8 }
                },
                ["Tr"] = {
                    { 0, 0.5 },
                    { 0.2, 0.1 },
                    { 0.75, 0.3 },
                    { 1, 1 }
                },
                ["Tint"] = {
                    { 0, Color3.fromRGB(255, 235, 170) },
                    { 0.3, Color3.fromRGB(255, 180, 70) },
                    { 0.7, Color3.fromRGB(255, 120, 40) },
                    { 1, Color3.fromRGB(200, 60, 25) }
                },
                ["Speed"] = { 1.5, 3.5 },
                ["Rot"] = { -12, 12 }
            },
            {
                ["Image"] = "glow",
                ["Rate"] = 9,
                ["Life"] = nil,
                ["Size"] = nil,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Speed"] = nil,
                ["Spread"] = 35,
                ["Drag"] = 1,
                ["Rise"] = 3,
                ["Glow"] = 1,
                ["Bright"] = 3,
                ["Z"] = 0.4,
                ["Life"] = { 0.8, 1.3 },
                ["Size"] = {
                    { 0, 0.13 },
                    { 1, 0.04 }
                },
                ["Tr"] = {
                    { 0, 0 },
                    { 0.8, 0.25 },
                    { 1, 1 }
                },
                ["Tint"] = {
                    { 0, Color3.fromRGB(255, 225, 160) },
                    { 1, Color3.fromRGB(255, 92, 36) }
                },
                ["Speed"] = { 2, 5 }
            },
            {
                ["Image"] = "glow",
                ["Rate"] = 2.5,
                ["Life"] = nil,
                ["Size"] = 3.4,
                ["Tr"] = nil,
                ["Tint"] = nil,
                ["Glow"] = 1,
                ["Bright"] = 1,
                ["Z"] = -1.5,
                ["Locked"] = true,
                ["Life"] = { 1.1 },
                ["Tr"] = {
                    { 0, 1 },
                    { 0.3, 0.84 },
                    { 0.7, 0.84 },
                    { 1, 1 }
                },
                ["Tint"] = Color3.fromRGB(255, 120, 45)
            }
        }
    },
    ["Button"] = {
        ["Image"] = 90339219122349,
        ["Size"] = 2.1,
        ["Fps"] = 20
    },
    ["Flight"] = {
        {
            ["Image"] = "flame",
            ["Rate"] = 70,
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = nil,
            ["Speed"] = nil,
            ["Spread"] = 180,
            ["Rise"] = 5,
            ["Rot"] = nil,
            ["Glow"] = 0.8,
            ["Bright"] = 1.3,
            ["Z"] = -0.2,
            ["Sheet"] = true,
            ["Life"] = { 0.2, 0.34 },
            ["Size"] = {
                { 0, 0.9 },
                { 1, 1.7 }
            },
            ["Tr"] = {
                { 0, 0.2 },
                { 0.6, 0.35 },
                { 1, 1 }
            },
            ["Tint"] = v15,
            ["Speed"] = { 0, 2 },
            ["Rot"] = { -180, 180 }
        },
        {
            ["Image"] = "spark",
            ["Rate"] = 60,
            ["Life"] = nil,
            ["Size"] = nil,
            ["Tr"] = nil,
            ["Tint"] = nil,
            ["Speed"] = nil,
            ["Spread"] = 180,
            ["Drag"] = 2,
            ["Gravity"] = 30,
            ["Face"] = "along",
            ["Glow"] = 1,
            ["Bright"] = 1.8,
            ["Life"] = { 0.18, 0.32 },
            ["Size"] = {
                { 0, 0.9 },
                { 1, 0.3 }
            },
            ["Tr"] = {
                { 0, 0 },
                { 0.7, 0.15 },
                { 1, 1 }
            },
            ["Tint"] = v16,
            ["Speed"] = { 6, 13 }
        }
    }
}
local v17 = {
    ["On"] = nil,
    ["Protect"] = nil,
    ["MirrorSkipsPower"] = true,
    ["Map"] = nil,
    ["BotPower"] = nil
}
local v18 = v1.isTest()
if not v18 then
    local v19, v20 = pcall(function()
        return game:GetService("RunService"):IsStudio()
    end)
    if v19 then
        v19 = v20 == true
    end
    v18 = v19 or v1.isLive()
end
v17.On = v18
v17.Protect = {
    ["Matches"] = 4,
    ["HubWait"] = 20
}
v17.Map = {
    ["Points"] = {
        { 0, 0.12 },
        { 0.6, 0.53 },
        { 0.9, 1.04 },
        { 1.1, 1.6 }
    },
    ["NoPool"] = {
        { 0, 0.15 },
        { 0.6, 0.6 },
        { 0.9, 1.15 },
        { 1.1, 1.75 }
    }
}
v17.BotPower = {
    ["PerMatch"] = 1,
    ["AheadBy"] = 2,
    ["Soft"] = nil,
    ["Soft"] = {
        ["Share"] = 0,
        ["In"] = 3,
        ["Down"] = 2
    }
}
v4.Fair = v17
v4.Party = {
    ["Size"] = 2,
    ["FromMatches"] = 1,
    ["ReadyFor"] = 30,
    ["Modes"] = nil,
    ["FriendCall"] = nil,
    ["Modes"] = { "1v1", "2v2" },
    ["FriendCall"] = {
        ["Sessions"] = 3
    }
}
v4.Powers.Pool = {
    ["On"] = false,
    ["Starter"] = "powershot",
    ["GuardWait"] = 12,
    ["StandInShop"] = nil,
    ["List"] = nil,
    ["Looks"] = nil,
    ["StandInShop"] = {
        ["Every"] = 4,
        ["Level"] = 4
    },
    ["List"] = {
        {
            ["id"] = "powershot",
            ["kind"] = "shot",
            ["shape"] = "juggle",
            ["name"] = "Power Shot",
            ["word"] = "POWER SHOT!",
            ["colour"] = nil,
            ["verbs"] = nil,
            ["earn"] = nil,
            ["icon"] = 129056721654188,
            ["line"] = "A red-hot top corner",
            ["colour"] = Color3.fromRGB(255, 92, 36),
            ["verbs"] = {
                ["heat"] = "cap"
            },
            ["earn"] = {}
        },
        {
            ["id"] = "freeze",
            ["kind"] = "shot",
            ["shape"] = "aimed",
            ["name"] = "Freeze",
            ["word"] = "FREEZE!",
            ["colour"] = nil,
            ["verbs"] = nil,
            ["earn"] = nil,
            ["sold"] = true,
            ["icon"] = 99261406113458,
            ["line"] = "Red hot, and their keeper is iced for a moment",
            ["colour"] = Color3.fromRGB(127, 216, 255),
            ["verbs"] = {
                ["heat"] = "cap",
                ["hold"] = 0.2
            },
            ["earn"] = {}
        },
        {
            ["id"] = "ghost",
            ["kind"] = "shot",
            ["shape"] = "aimed",
            ["name"] = "Ghost",
            ["word"] = "GHOST BALL!",
            ["colour"] = nil,
            ["verbs"] = nil,
            ["earn"] = nil,
            ["sold"] = true,
            ["held"] = true,
            ["icon"] = 106556189954366,
            ["line"] = "Vanishes in flight: trust the line",
            ["colour"] = Color3.fromRGB(196, 168, 255),
            ["verbs"] = {
                ["heat"] = 3,
                ["hide"] = nil,
                ["hide"] = {
                    ["From"] = 0.2,
                    ["To"] = 0.75,
                    ["Ramp"] = 0.08
                }
            },
            ["earn"] = {}
        },
        {
            ["id"] = "biggloves",
            ["kind"] = "save",
            ["name"] = "Big Gloves",
            ["word"] = "BIG GLOVES!",
            ["colour"] = nil,
            ["verbs"] = nil,
            ["botRead"] = 0.35,
            ["earn"] = nil,
            ["icon"] = 123614624851034,
            ["line"] = "Bigger hands for one ball",
            ["colour"] = Color3.fromRGB(255, 214, 64),
            ["verbs"] = {
                ["reach"] = {
                    ["Side"] = 1.5,
                    ["Up"] = 1
                }
            },
            ["earn"] = {
                ["level"] = 3
            }
        },
        {
            ["id"] = "coolhands",
            ["kind"] = "save",
            ["name"] = "Cool Hands",
            ["word"] = "COOL HANDS!",
            ["colour"] = nil,
            ["verbs"] = nil,
            ["botRead"] = 0.45,
            ["earn"] = nil,
            ["sold"] = true,
            ["icon"] = 86619108443971,
            ["line"] = "Slows one ball by a colour",
            ["colour"] = Color3.fromRGB(90, 200, 255),
            ["verbs"] = {
                ["cool"] = 3
            },
            ["earn"] = {}
        }
    },
    ["Looks"] = {
        ["ReadyWord"] = "%s READY!",
        ["OnWord"] = "%s ON!",
        ["Chip"] = nil,
        ["IceTint"] = nil,
        ["Chip"] = {
            ["Y"] = 72,
            ["Height"] = 28,
            ["Offset"] = 70
        },
        ["IceTint"] = Color3.fromRGB(150, 225, 255)
    }
}
v4.Showcase = {
    ["Items"] = nil,
    ["Days"] = 3,
    ["Start"] = 1795392000,
    ["Hand"] = 1.6,
    ["Apart"] = 1.05,
    ["Lift"] = 1.7,
    ["Spin"] = 20,
    ["Rows"] = 10,
    ["Every"] = 120,
    ["Store"] = "TrophiesV1",
    ["Items"] = {
        "gildedglove",
        "rosegoldglove",
        "emeraldglove",
        "blackpearlglove"
    }
}
v4.Shop = {
    ["PreloadInBox"] = false,
    ["GloveSize"] = 0.7,
    ["GloveSizes"] = nil,
    ["Rarities"] = nil,
    ["RarityOrder"] = nil,
    ["Dance"] = nil,
    ["Blast"] = nil,
    ["Power"] = nil,
    ["BotTopGoal"] = nil,
    ["Starter"] = nil,
    ["Short"] = nil,
    ["Clock"] = nil,
    ["CoinRush"] = nil,
    ["Shout"] = nil,
    ["Products"] = nil,
    ["TestProducts"] = nil,
    ["DailySpin"] = nil,
    ["Ladder"] = nil,
    ["FirstOffer"] = nil,
    ["Call"] = nil,
    ["Limited"] = nil,
    ["Packs"] = nil,
    ["LevelCoins"] = 25,
    ["LevelItems"] = nil,
    ["LevelFiveCoins"] = 150,
    ["PurchaseLog"] = 50,
    ["Send"] = nil,
    ["GloveSizes"] = {
        1,
        0.9,
        0.8,
        0.7
    },
    ["Rarities"] = {
        ["Common"] = {
            ["Coins"] = 400,
            ["Robux"] = 25
        },
        ["Rare"] = {
            ["Coins"] = 1200,
            ["Robux"] = 49
        },
        ["Epic"] = {
            ["Coins"] = 3000,
            ["Robux"] = 99
        },
        ["Legendary"] = {
            ["Robux"] = 299
        },
        ["Mythic"] = {
            ["Robux"] = 599
        }
    },
    ["RarityOrder"] = {
        "Common",
        "Rare",
        "Epic",
        "Legendary",
        "Mythic"
    },
    ["Dance"] = {
        ["CoinTop"] = "Rare",
        ["BotRarities"] = nil,
        ["BotRarities"] = {
            ["Rare"] = true,
            ["Epic"] = true,
            ["Legendary"] = true
        }
    },
    ["Blast"] = {
        ["Word"] = "BLASTS",
        ["One"] = "BLAST",
        ["BotEvery"] = 4
    },
    ["Power"] = {
        ["Coins"] = 1200,
        ["Robux"] = 29,
        ["Rarity"] = "Rare"
    },
    ["BotTopGoal"] = {
        ["Every"] = 4,
        ["Rarities"] = nil,
        ["Rarities"] = {
            ["Legendary"] = true,
            ["Mythic"] = true
        }
    },
    ["Starter"] = {
        ["Robux"] = 29,
        ["Was"] = 99,
        ["Coins"] = 1200,
        ["Items"] = nil,
        ["Value"] = "EXCLUSIVE",
        ["Moment"] = nil,
        ["Items"] = { "viper", "viperglove" },
        ["Moment"] = {
            ["On"] = true,
            ["Delay"] = 3
        }
    },
    ["Short"] = {
        ["Max"] = 3,
        ["TopUp"] = nil,
        ["TopUp"] = {
            {
                ["Key"] = "topup1",
                ["Robux"] = 9,
                ["Coins"] = 150
            },
            {
                ["Key"] = "topup2",
                ["Robux"] = 19,
                ["Coins"] = 350
            },
            {
                ["Key"] = "topup3",
                ["Robux"] = 39,
                ["Coins"] = 800
            }
        }
    },
    ["Clock"] = {
        ["Race"] = 259200,
        ["Red"] = 86400
    },
    ["CoinRush"] = {
        ["On"] = false,
        ["Key"] = "coinrush",
        ["Robux"] = 49,
        ["Minutes"] = 30,
        ["Add"] = 1,
        ["MaxMinutes"] = 60
    },
    ["Shout"] = {
        ["On"] = true,
        ["Hold"] = 4
    },
    ["Products"] = {
        ["daily1"] = 3744506302,
        ["daily5"] = 3744506282,
        ["fixed1"] = 3744506296,
        ["fixed5"] = 3744506287,
        ["starter"] = 3734407597,
        ["charcoal"] = 3734407600,
        ["plum"] = 3734407602,
        ["jade"] = 3734407606,
        ["limeline"] = 3734407638,
        ["grape"] = 3734407641,
        ["midnight"] = 3734407646,
        ["celadon"] = 3734407609,
        ["emerald"] = 3734407613,
        ["heirloom"] = 3734407615,
        ["blackpearl"] = 3734407619,
        ["rosegold"] = 3734407621,
        ["platinum"] = 3734407625,
        ["gilded"] = 3734407632,
        ["gemfade"] = 3734407634,
        ["celadonglove"] = 3734407648,
        ["emeraldglove"] = 3734407649,
        ["heirloomglove"] = 3734407652,
        ["blackpearlglove"] = 3734407655,
        ["rosegoldglove"] = 3734407658,
        ["platinumglove"] = 3734407661,
        ["gildedglove"] = 3734407662,
        ["gemfadeglove"] = 3734407666,
        ["poolparty"] = 3735475403,
        ["mintfizz"] = 3735475405,
        ["sherbet"] = 3735475411,
        ["cottoncandy"] = 3735475415,
        ["twilight"] = 3735475421,
        ["seafoam"] = 3735475425,
        ["bigwave"] = 3735475429,
        ["clawmark"] = 3735475434,
        ["nightsnow"] = 3735475438,
        ["paintparty"] = 3735475442,
        ["pinktiger"] = 3735475445,
        ["ghostflame"] = 3735475449,
        ["nebula"] = 3735475452,
        ["zap"] = 3735475455,
        ["frostbite"] = 3735475457,
        ["mirror"] = 3735475464,
        ["opal"] = 3735475468,
        ["chromedrip"] = 3735475472,
        ["glacierheart"] = 3735475478,
        ["grapegoal"] = 3735585235,
        ["midnightgoal"] = 3735585240,
        ["poolpartygoal"] = 3735585242,
        ["mintfizzgoal"] = 3735585247,
        ["sherbetgoal"] = 3735585253,
        ["cottoncandygoal"] = 3735585255,
        ["twilightgoal"] = 3735585260,
        ["seafoamgoal"] = 3735585263,
        ["bigwavegoal"] = 3735585266,
        ["clawmarkgoal"] = 3735585269,
        ["nightsnowgoal"] = 3735585273,
        ["paintpartygoal"] = 3735585279,
        ["pinktigergoal"] = 3735585284,
        ["ghostflamegoal"] = 3735585287,
        ["nebulagoal"] = 3735585293,
        ["zapgoal"] = 3735585297,
        ["frostbitegoal"] = 3735585301,
        ["mirrorgoal"] = 3735585306,
        ["opalgoal"] = 3735585310,
        ["chromedripgoal"] = 3735585315,
        ["glacierheartgoal"] = 3735585317,
        ["watermelon"] = 3736011876,
        ["lemondrop"] = 3736011878,
        ["matcha"] = 3736011880,
        ["mintchoc"] = 3736011884,
        ["snowcap"] = 3736011889,
        ["lavender"] = 3736011894,
        ["tropic"] = 3736011898,
        ["blackberry"] = 3736011901,
        ["steelband"] = 3736011907,
        ["checkmate"] = 3736011908,
        ["lagoon"] = 3736011910,
        ["confetti"] = 3736011912,
        ["pinstripe"] = 3736011914,
        ["dragonscale"] = 3736011917,
        ["watermelongoal"] = 3736011834,
        ["lemondropgoal"] = 3736011838,
        ["matchagoal"] = 3736011841,
        ["mintchocgoal"] = 3736011843,
        ["snowcapgoal"] = 3736011847,
        ["lavendergoal"] = 3736011848,
        ["tropicgoal"] = 3736011850,
        ["blackberrygoal"] = 3736011853,
        ["steelbandgoal"] = 3736011858,
        ["checkmategoal"] = 3736011860,
        ["lagoongoal"] = 3736011864,
        ["confettigoal"] = 3736011866,
        ["pinstripegoal"] = 3736011869,
        ["dragonscalegoal"] = 3736011871,
        ["goalpack1"] = 3734811165,
        ["goalpack5"] = 3734811167,
        ["glovepack1"] = 3734811172,
        ["glovepack5"] = 3734811174,
        ["ladder1"] = 3735495801,
        ["ladder2"] = 3735495806,
        ["ladder3"] = 3735495810,
        ["ladder4"] = 3737441231,
        ["topup1"] = 3737427215,
        ["topup2"] = 3737427219,
        ["topup3"] = 3737427225,
        ["coinrush"] = 3737427226,
        ["coinboost"] = 3737718749,
        ["coinboosthud"] = 3744312597,
        ["ltd_icebreaker"] = 3735495815,
        ["streakfix"] = 3736013158,
        ["streakspin"] = 3738958082,
        ["firstoffer"] = 3736455343,
        ["shuffle"] = 3737119771,
        ["twist"] = 3737119774,
        ["robot"] = 3737119778,
        ["samba"] = 3737119782,
        ["letters"] = 3737119779,
        ["runningman"] = 3737119780,
        ["horseride"] = 3737119784,
        ["flow"] = 3737119772,
        ["wiggle"] = 3737119777,
        ["groove"] = 3737119781,
        ["deepfreeze"] = 3737141870,
        ["bigglove"] = 3737141874,
        ["stormstrike"] = 3737141876,
        ["bigbreach"] = 3737141879,
        ["kitedragon"] = 3737141881,
        ["freeze"] = 3740336610,
        ["coolhands"] = 3740336612
    },
    ["TestProducts"] = {
        ["daily1"] = 3744279393,
        ["daily5"] = 3744279374,
        ["fixed1"] = 3744279392,
        ["fixed5"] = 3744279382,
        ["starter"] = 3735474157,
        ["charcoal"] = 3735474161,
        ["plum"] = 3735474166,
        ["jade"] = 3735474171,
        ["limeline"] = 3735474206,
        ["grape"] = 3735474210,
        ["midnight"] = 3735474212,
        ["celadon"] = 3735474176,
        ["emerald"] = 3735474180,
        ["heirloom"] = 3735474184,
        ["blackpearl"] = 3735474189,
        ["rosegold"] = 3735474193,
        ["platinum"] = 3735474196,
        ["gilded"] = 3735474200,
        ["gemfade"] = 3735474204,
        ["celadonglove"] = 3735474218,
        ["emeraldglove"] = 3735474224,
        ["heirloomglove"] = 3735474227,
        ["blackpearlglove"] = 3735474231,
        ["rosegoldglove"] = 3735474242,
        ["platinumglove"] = 3735474246,
        ["gildedglove"] = 3735474255,
        ["gemfadeglove"] = 3735474263,
        ["poolparty"] = 3735491535,
        ["mintfizz"] = 3735491541,
        ["sherbet"] = 3735491542,
        ["cottoncandy"] = 3735491548,
        ["twilight"] = 3735491550,
        ["seafoam"] = 3735491557,
        ["bigwave"] = 3735491558,
        ["clawmark"] = 3735491562,
        ["nightsnow"] = 3735491565,
        ["paintparty"] = 3735491568,
        ["pinktiger"] = 3735491574,
        ["ghostflame"] = 3735491577,
        ["nebula"] = 3735491581,
        ["zap"] = 3735491584,
        ["frostbite"] = 3735491587,
        ["mirror"] = 3735491590,
        ["opal"] = 3735491594,
        ["chromedrip"] = 3735491597,
        ["glacierheart"] = 3735491601,
        ["grapegoal"] = 3735585512,
        ["midnightgoal"] = 3735585515,
        ["poolpartygoal"] = 3735585521,
        ["mintfizzgoal"] = 3735585529,
        ["sherbetgoal"] = 3735585533,
        ["cottoncandygoal"] = 3735585538,
        ["twilightgoal"] = 3735585546,
        ["seafoamgoal"] = 3735585552,
        ["bigwavegoal"] = 3735585556,
        ["clawmarkgoal"] = 3735585560,
        ["nightsnowgoal"] = 3735585565,
        ["paintpartygoal"] = 3735585570,
        ["pinktigergoal"] = 3735585574,
        ["ghostflamegoal"] = 3735585578,
        ["nebulagoal"] = 3735585582,
        ["zapgoal"] = 3735585587,
        ["frostbitegoal"] = 3735585589,
        ["mirrorgoal"] = 3735585595,
        ["opalgoal"] = 3735585600,
        ["chromedripgoal"] = 3735585603,
        ["glacierheartgoal"] = 3735585607,
        ["watermelon"] = 3736012046,
        ["lemondrop"] = 3736012049,
        ["matcha"] = 3736012054,
        ["mintchoc"] = 3736012058,
        ["snowcap"] = 3736012062,
        ["lavender"] = 3736012065,
        ["tropic"] = 3736012067,
        ["blackberry"] = 3736012070,
        ["steelband"] = 3736012074,
        ["checkmate"] = 3736012077,
        ["lagoon"] = 3736012079,
        ["confetti"] = 3736012082,
        ["pinstripe"] = 3736012084,
        ["dragonscale"] = 3736012086,
        ["watermelongoal"] = 3736011999,
        ["lemondropgoal"] = 3736012002,
        ["matchagoal"] = 3736012006,
        ["mintchocgoal"] = 3736012008,
        ["snowcapgoal"] = 3736012012,
        ["lavendergoal"] = 3736012019,
        ["tropicgoal"] = 3736012022,
        ["blackberrygoal"] = 3736012026,
        ["steelbandgoal"] = 3736012027,
        ["checkmategoal"] = 3736012032,
        ["lagoongoal"] = 3736012034,
        ["confettigoal"] = 3736012037,
        ["pinstripegoal"] = 3736012039,
        ["dragonscalegoal"] = 3736012044,
        ["goalpack1"] = 3735474271,
        ["goalpack5"] = 3735474276,
        ["glovepack1"] = 3735474280,
        ["glovepack5"] = 3735474288,
        ["ladder1"] = 3735491605,
        ["ladder2"] = 3735491610,
        ["ladder3"] = 3735491612,
        ["ladder4"] = 3737441223,
        ["topup1"] = 3737427024,
        ["topup2"] = 3737427026,
        ["topup3"] = 3737427030,
        ["coinrush"] = 3737427032,
        ["coinboost"] = 3737718720,
        ["coinboosthud"] = 3744312621,
        ["ltd_icebreaker"] = 3735491616,
        ["streakfix"] = 3736013205,
        ["streakspin"] = 3738958092,
        ["firstoffer"] = 3736455353,
        ["shuffle"] = 3737119649,
        ["twist"] = 3737119656,
        ["robot"] = 3737119662,
        ["samba"] = 3737119673,
        ["letters"] = 3737119664,
        ["runningman"] = 3737119669,
        ["horseride"] = 3737119686,
        ["flow"] = 3737119655,
        ["wiggle"] = 3737119660,
        ["groove"] = 3737119670,
        ["deepfreeze"] = 3737141902,
        ["bigglove"] = 3737141903,
        ["stormstrike"] = 3737141907,
        ["bigbreach"] = 3737141917,
        ["kitedragon"] = 3737141927,
        ["freeze"] = 3740336655,
        ["coolhands"] = 3740336658
    },
    ["DailySpin"] = {
        ["Offers"] = nil,
        ["Fixed"] = 200,
        ["Outcomes"] = nil,
        ["Offers"] = {
            ["daily1"] = {
                ["Count"] = 1,
                ["Robux"] = 9,
                ["Random"] = true
            },
            ["daily5"] = {
                ["Count"] = 5,
                ["Robux"] = 39,
                ["Random"] = true
            },
            ["fixed1"] = {
                ["Count"] = 1,
                ["Robux"] = 9,
                ["Random"] = false
            },
            ["fixed5"] = {
                ["Count"] = 5,
                ["Robux"] = 39,
                ["Random"] = false
            }
        },
        ["Outcomes"] = {
            {
                ["Weight"] = 40,
                ["Coins"] = 120
            },
            {
                ["Weight"] = 25,
                ["Coins"] = 200
            },
            {
                ["Weight"] = 15,
                ["Coins"] = 360
            },
            {
                ["Weight"] = 12,
                ["Coins"] = 240,
                ["Item"] = "nightsnow"
            },
            {
                ["Weight"] = 8,
                ["Coins"] = 240,
                ["Item"] = "deepfreeze"
            }
        }
    },
    ["Ladder"] = {
        ["On"] = false,
        ["Steps"] = nil,
        ["Shown"] = 2,
        ["CoinsPerRobux"] = 10,
        ["Steps"] = {
            {
                ["Robux"] = 5,
                ["Items"] = nil,
                ["Word"] = "GLOVES",
                ["Tag"] = "NEW KEEPER DEAL",
                ["What"] = "the Emerald Gloves, an Epic pair",
                ["Items"] = { "emeraldglove" }
            },
            {
                ["Robux"] = 9,
                ["Items"] = nil,
                ["Word"] = "GOAL",
                ["Tag"] = "COMPLETE THE SET!",
                ["What"] = "the Emerald Goal, to match the Emerald Gloves",
                ["Items"] = { "emerald" }
            },
            {
                ["Robux"] = 19,
                ["Items"] = nil,
                ["Word"] = "GOAL ANIMATION",
                ["Tag"] = "FIRST BUYS",
                ["What"] = "an Epic goal animation you don\'t own yet",
                ["Items"] = { "bigglove", "stormstrike" }
            },
            {
                ["Robux"] = 29,
                ["Items"] = nil,
                ["Word"] = "DANCE",
                ["Tag"] = "FIRST BUYS",
                ["What"] = "an Epic victory dance you don\'t own yet",
                ["Items"] = {
                    "robot",
                    "letters",
                    "runningman",
                    "groove"
                }
            }
        }
    },
    ["FirstOffer"] = {
        ["On"] = false,
        ["Items"] = nil,
        ["Robux"] = 5,
        ["Hours"] = 24,
        ["Name"] = "EMERALD SET",
        ["Coins"] = 50,
        ["Items"] = { "emeraldglove", "emerald" }
    },
    ["Call"] = {
        ["On"] = true,
        ["HandAfter"] = 3,
        ["HandDelay"] = 4,
        ["Bob"] = 4,
        ["BobTime"] = 1.8
    },
    ["Limited"] = {
        ["On"] = true,
        ["Item"] = "icebreaker",
        ["Made"] = 50,
        ["Robux"] = 399,
        ["Ends"] = 1799085600,
        ["Hold"] = 300,
        ["Refresh"] = 30
    },
    ["Packs"] = {
        ["Pictures"] = nil,
        ["List"] = nil,
        ["Odds"] = nil,
        ["CoinOdds"] = nil,
        ["Payout"] = nil,
        ["RobuxPayout"] = nil,
        ["Robux"] = nil,
        ["GoldSold"] = true,
        ["Free"] = nil,
        ["Coins"] = nil,
        ["Log"] = 20,
        ["StudioCoins"] = 12000,
        ["Reel"] = nil,
        ["Pictures"] = {
            ["goal"] = 137853226601271,
            ["glove"] = 131881692411679,
            ["goalGold"] = 130914086085649,
            ["gloveGold"] = 74138562422702
        },
        ["List"] = {
            {
                ["id"] = "goalpack",
                ["kind"] = "goal",
                ["name"] = "Goal Pack",
                ["sub"] = "Up to Legendary.",
                ["goldSub"] = "Up to Mythic."
            },
            {
                ["id"] = "glovepack",
                ["kind"] = "glove",
                ["name"] = "Glove Pack",
                ["sub"] = "Up to Legendary.",
                ["goldSub"] = "Up to Mythic."
            }
        },
        ["Odds"] = {
            ["goal"] = {
                { "Common", 20 },
                { "Rare", 35 },
                { "Epic", 28 },
                { "Legendary", 13 },
                { "Mythic", 4 }
            },
            ["glove"] = {
                { "Common", 20 },
                { "Rare", 35 },
                { "Epic", 28 },
                { "Legendary", 13 },
                { "Mythic", 4 }
            }
        },
        ["CoinOdds"] = {
            ["goal"] = {
                { "Common", 57 },
                { "Rare", 27 },
                { "Epic", 15 },
                { "Legendary", 1 }
            },
            ["glove"] = {
                { "Common", 57 },
                { "Rare", 27 },
                { "Epic", 15 },
                { "Legendary", 1 }
            }
        },
        ["Payout"] = {
            ["Common"] = 130,
            ["Rare"] = 400,
            ["Epic"] = 1000,
            ["Legendary"] = 2500,
            ["Mythic"] = 5000
        },
        ["RobuxPayout"] = {
            ["Common"] = 400,
            ["Rare"] = 1200,
            ["Epic"] = 3000,
            ["Legendary"] = 7500,
            ["Mythic"] = 15000
        },
        ["Robux"] = {
            [1] = 29,
            [5] = 129
        },
        ["Free"] = {
            ["On"] = true,
            ["Pack"] = "goalpack",
            ["Gold"] = false
        },
        ["Coins"] = {
            [1] = 1200,
            [5] = 5400
        },
        ["Reel"] = {
            ["First"] = nil,
            ["Again"] = nil,
            ["Lead"] = 3,
            ["Tail"] = 8,
            ["Stop"] = 0.2,
            ["Tile"] = nil,
            ["Band"] = nil,
            ["Lens"] = 0.12,
            ["Hold"] = nil,
            ["Dim"] = 0.55,
            ["First"] = {
                ["Speed"] = 12,
                ["Ramp"] = 0.15,
                ["Brake"] = 5,
                ["Power"] = 2.5
            },
            ["Again"] = {
                ["Speed"] = 10,
                ["Ramp"] = 0.12,
                ["Brake"] = 2.6,
                ["Power"] = 2.4
            },
            ["Tile"] = {
                ["W"] = 132,
                ["H"] = 150,
                ["Gap"] = 8,
                ["Bar"] = 32
            },
            ["Band"] = {
                ["H"] = 174,
                ["Inset"] = 12
            },
            ["Hold"] = { 0.55, 0.18 }
        }
    },
    ["LevelItems"] = {
        [2] = { "seafoam", "seafoamgoal" },
        [3] = "poolparty",
        [4] = "fistpump",
        [5] = "jade",
        [10] = "midnight",
        [15] = "plum",
        [20] = "grape"
    },
    ["Send"] = {
        ["Products"] = nil,
        ["TestProducts"] = nil,
        ["Log"] = 20,
        ["NameMax"] = 12,
        ["Products"] = {
            ["starter"] = 3735495816,
            ["charcoal"] = 3735495823,
            ["plum"] = 3735495825,
            ["jade"] = 3735495832,
            ["limeline"] = 3735495864,
            ["grape"] = 3735495868,
            ["midnight"] = 3735495870,
            ["celadon"] = 3735495833,
            ["emerald"] = 3735495839,
            ["heirloom"] = 3735495842,
            ["blackpearl"] = 3735495845,
            ["rosegold"] = 3735495848,
            ["platinum"] = 3735495851,
            ["gilded"] = 3735495856,
            ["gemfade"] = 3735495858,
            ["celadonglove"] = 3735495876,
            ["emeraldglove"] = 3735495879,
            ["heirloomglove"] = 3735495886,
            ["blackpearlglove"] = 3735495889,
            ["rosegoldglove"] = 3735495895,
            ["platinumglove"] = 3735495896,
            ["gildedglove"] = 3735495902,
            ["gemfadeglove"] = 3735495903,
            ["poolparty"] = 3735495912,
            ["mintfizz"] = 3735495913,
            ["sherbet"] = 3735495918,
            ["cottoncandy"] = 3735495920,
            ["twilight"] = 3735495924,
            ["seafoam"] = 3735495928,
            ["bigwave"] = 3735495935,
            ["clawmark"] = 3735495941,
            ["nightsnow"] = 3735495944,
            ["paintparty"] = 3735495950,
            ["pinktiger"] = 3735495956,
            ["ghostflame"] = 3735495959,
            ["nebula"] = 3735495966,
            ["zap"] = 3735495974,
            ["frostbite"] = 3735495978,
            ["mirror"] = 3735495984,
            ["opal"] = 3735495989,
            ["chromedrip"] = 3735495991,
            ["glacierheart"] = 3735495999,
            ["grapegoal"] = 3735585325,
            ["midnightgoal"] = 3735585330,
            ["poolpartygoal"] = 3735585336,
            ["mintfizzgoal"] = 3735585343,
            ["sherbetgoal"] = 3735585346,
            ["cottoncandygoal"] = 3735585350,
            ["twilightgoal"] = 3735585358,
            ["seafoamgoal"] = 3735585364,
            ["bigwavegoal"] = 3735585369,
            ["clawmarkgoal"] = 3735585372,
            ["nightsnowgoal"] = 3735585379,
            ["paintpartygoal"] = 3735585386,
            ["pinktigergoal"] = 3735585389,
            ["ghostflamegoal"] = 3735585394,
            ["nebulagoal"] = 3735585399,
            ["zapgoal"] = 3735585402,
            ["frostbitegoal"] = 3735585406,
            ["mirrorgoal"] = 3735585411,
            ["opalgoal"] = 3735585417,
            ["chromedripgoal"] = 3735585421,
            ["glacierheartgoal"] = 3735585426,
            ["watermelon"] = 3736011947,
            ["lemondrop"] = 3736011951,
            ["matcha"] = 3736011952,
            ["mintchoc"] = 3736011955,
            ["snowcap"] = 3736011957,
            ["lavender"] = 3736011959,
            ["tropic"] = 3736011965,
            ["blackberry"] = 3736011968,
            ["steelband"] = 3736011970,
            ["checkmate"] = 3736011976,
            ["lagoon"] = 3736011980,
            ["confetti"] = 3736011984,
            ["pinstripe"] = 3736011989,
            ["dragonscale"] = 3736011991,
            ["watermelongoal"] = 3736011918,
            ["lemondropgoal"] = 3736011920,
            ["matchagoal"] = 3736011922,
            ["mintchocgoal"] = 3736011924,
            ["snowcapgoal"] = 3736011927,
            ["lavendergoal"] = 3736011928,
            ["tropicgoal"] = 3736011930,
            ["blackberrygoal"] = 3736011932,
            ["steelbandgoal"] = 3736011933,
            ["checkmategoal"] = 3736011936,
            ["lagoongoal"] = 3736011939,
            ["confettigoal"] = 3736011940,
            ["pinstripegoal"] = 3736011943,
            ["dragonscalegoal"] = 3736011944,
            ["shuffle"] = 3737119785,
            ["twist"] = 3737119790,
            ["robot"] = 3737119793,
            ["samba"] = 3737119800,
            ["letters"] = 3737119794,
            ["runningman"] = 3737119795,
            ["horseride"] = 3737119802,
            ["flow"] = 3737119787,
            ["wiggle"] = 3737119791,
            ["groove"] = 3737119798,
            ["deepfreeze"] = 3737141885,
            ["bigglove"] = 3737141886,
            ["stormstrike"] = 3737141888,
            ["bigbreach"] = 3737141891,
            ["kitedragon"] = 3737141894,
            ["freeze"] = 3740336635,
            ["coolhands"] = 3740336639
        },
        ["TestProducts"] = {
            ["starter"] = 3735491621,
            ["charcoal"] = 3735491625,
            ["plum"] = 3735491627,
            ["jade"] = 3735491632,
            ["limeline"] = 3735491667,
            ["grape"] = 3735491669,
            ["midnight"] = 3735491675,
            ["celadon"] = 3735491636,
            ["emerald"] = 3735491641,
            ["heirloom"] = 3735491645,
            ["blackpearl"] = 3735491651,
            ["rosegold"] = 3735491654,
            ["platinum"] = 3735491658,
            ["gilded"] = 3735491660,
            ["gemfade"] = 3735491663,
            ["celadonglove"] = 3735491678,
            ["emeraldglove"] = 3735491682,
            ["heirloomglove"] = 3735491688,
            ["blackpearlglove"] = 3735491691,
            ["rosegoldglove"] = 3735491696,
            ["platinumglove"] = 3735491701,
            ["gildedglove"] = 3735491706,
            ["gemfadeglove"] = 3735491711,
            ["poolparty"] = 3735491714,
            ["mintfizz"] = 3735491717,
            ["sherbet"] = 3735491723,
            ["cottoncandy"] = 3735491727,
            ["twilight"] = 3735491732,
            ["seafoam"] = 3735491738,
            ["bigwave"] = 3735491745,
            ["clawmark"] = 3735491749,
            ["nightsnow"] = 3735491752,
            ["paintparty"] = 3735491759,
            ["pinktiger"] = 3735491764,
            ["ghostflame"] = 3735491768,
            ["nebula"] = 3735491771,
            ["zap"] = 3735491776,
            ["frostbite"] = 3735491778,
            ["mirror"] = 3735491779,
            ["opal"] = 3735491784,
            ["chromedrip"] = 3735491790,
            ["glacierheart"] = 3735491792,
            ["grapegoal"] = 3735585614,
            ["midnightgoal"] = 3735585619,
            ["poolpartygoal"] = 3735585622,
            ["mintfizzgoal"] = 3735585627,
            ["sherbetgoal"] = 3735585630,
            ["cottoncandygoal"] = 3735585634,
            ["twilightgoal"] = 3735585636,
            ["seafoamgoal"] = 3735585638,
            ["bigwavegoal"] = 3735585642,
            ["clawmarkgoal"] = 3735585645,
            ["nightsnowgoal"] = 3735585650,
            ["paintpartygoal"] = 3735585653,
            ["pinktigergoal"] = 3735585658,
            ["ghostflamegoal"] = 3735585660,
            ["nebulagoal"] = 3735585664,
            ["zapgoal"] = 3735585666,
            ["frostbitegoal"] = 3735585672,
            ["mirrorgoal"] = 3735585674,
            ["opalgoal"] = 3735585678,
            ["chromedripgoal"] = 3735585679,
            ["glacierheartgoal"] = 3735585682,
            ["watermelon"] = 3736012127,
            ["lemondrop"] = 3736012132,
            ["matcha"] = 3736012133,
            ["mintchoc"] = 3736012135,
            ["snowcap"] = 3736012140,
            ["lavender"] = 3736012142,
            ["tropic"] = 3736012145,
            ["blackberry"] = 3736012147,
            ["steelband"] = 3736012152,
            ["checkmate"] = 3736012155,
            ["lagoon"] = 3736012159,
            ["confetti"] = 3736012161,
            ["pinstripe"] = 3736012166,
            ["dragonscale"] = 3736012168,
            ["watermelongoal"] = 3736012087,
            ["lemondropgoal"] = 3736012091,
            ["matchagoal"] = 3736012092,
            ["mintchocgoal"] = 3736012096,
            ["snowcapgoal"] = 3736012098,
            ["lavendergoal"] = 3736012099,
            ["tropicgoal"] = 3736012103,
            ["blackberrygoal"] = 3736012109,
            ["steelbandgoal"] = 3736012110,
            ["checkmategoal"] = 3736012113,
            ["lagoongoal"] = 3736012116,
            ["confettigoal"] = 3736012119,
            ["pinstripegoal"] = 3736012122,
            ["dragonscalegoal"] = 3736012126,
            ["shuffle"] = 3737119692,
            ["twist"] = 3737119703,
            ["robot"] = 3737119708,
            ["samba"] = 3737119718,
            ["letters"] = 3737119710,
            ["runningman"] = 3737119712,
            ["horseride"] = 3737119720,
            ["flow"] = 3737119698,
            ["wiggle"] = 3737119706,
            ["groove"] = 3737119716,
            ["deepfreeze"] = 3737141931,
            ["bigglove"] = 3737141934,
            ["stormstrike"] = 3737141935,
            ["bigbreach"] = 3737141936,
            ["kitedragon"] = 3737141938,
            ["freeze"] = 3740336674,
            ["coolhands"] = 3740336682
        }
    }
}
v4.Passes = {
    ["VIP"] = nil,
    ["Coins2x"] = nil,
    ["Keeper"] = nil,
    ["Checked"] = nil,
    ["TagOver"] = 2.6,
    ["VIP"] = {
        ["Id"] = 2100473055,
        ["TestId"] = 2098433123,
        ["Robux"] = 399,
        ["Items"] = nil,
        ["Items"] = { "vipgoal", "vipglove", "cuplift" }
    },
    ["Coins2x"] = {
        ["Id"] = 2099501097,
        ["TestId"] = 2098631098,
        ["Robux"] = 99,
        ["Mult"] = 2
    },
    ["Keeper"] = {
        ["Id"] = 2108870527,
        ["TestId"] = 2107568713,
        ["Robux"] = 49
    },
    ["Checked"] = { "VIP", "Coins2x", "Keeper" }
}
v4.Social = {
    ["GroupId"] = 558939239,
    ["ClubItem"] = "limelinegoal",
    ["ClubChip"] = nil,
    ["Favorite"] = true,
    ["FavoriteWins"] = nil,
    ["FanGift"] = nil,
    ["FunCheck"] = true,
    ["FunWins"] = 10,
    ["FunAnswers"] = nil,
    ["FunWhy"] = nil,
    ["IdeasBox"] = nil,
    ["Gift"] = nil,
    ["AskAlerts"] = true,
    ["AlertsEvery"] = 30,
    ["EventDelay"] = 4,
    ["EventTitles"] = nil,
    ["EventBoard"] = nil,
    ["CardTime"] = 14,
    ["ClubChip"] = {
        ["On"] = true,
        ["Bounce"] = 0.9
    },
    ["FavoriteWins"] = {
        3,
        10,
        25,
        50,
        100,
        200
    },
    ["FanGift"] = {
        ["On"] = true,
        ["Pack"] = "glovepack",
        ["FromMatches"] = 3,
        ["PackCoins"] = 150,
        ["PopDelay"] = 1.5,
        ["Sessions"] = 3,
        ["Disc"] = nil,
        ["Disc"] = {
            ["Top"] = 60,
            ["Left"] = 6,
            ["Gap"] = 10,
            ["Icon"] = 44,
            ["Tilt"] = -8,
            ["Pitch"] = 112
        }
    },
    ["FunAnswers"] = { "yes", "kinda", "no" },
    ["FunWhy"] = {
        "hard",
        "easy",
        "confusing",
        "buggy",
        "more"
    },
    ["IdeasBox"] = {
        ["X"] = -10.6,
        ["Z"] = 29.4,
        ["Reach"] = 8
    },
    ["Gift"] = {
        ["On"] = true,
        ["Coins"] = 100,
        ["SaturdayCoins"] = 100,
        ["ItemWeekday"] = -1
    },
    ["EventTitles"] = {
        ["2302987484270822033"] = "Free Packs!",
        ["4734865616557703952"] = "Free Packs!"
    },
    ["EventBoard"] = {
        ["Refresh"] = 300,
        ["LiveFor"] = 7200,
        ["Reach"] = 14,
        ["PixelsPerStud"] = 50
    }
}
v4.Volley = {
    ["KneeTop"] = 1.8,
    ["LowTop"] = 3.4,
    ["Top"] = 5.6,
    ["ScissorDown"] = 0.5,
    ["Spots"] = nil,
    ["Coil"] = nil,
    ["BotChance"] = 0.5,
    ["Spots"] = {
        ["knee"] = {
            ["Right"] = 0.6,
            ["Up"] = 1.18,
            ["Forward"] = 2.45
        },
        ["low"] = {
            ["Right"] = 0.57,
            ["Up"] = 2.41,
            ["Forward"] = 3.01
        },
        ["high"] = {
            ["Right"] = -0.42,
            ["Up"] = 4.6,
            ["Forward"] = 2.44
        }
    },
    ["Coil"] = {
        ["knee"] = 0.15,
        ["low"] = 0.16666666666666666,
        ["high"] = 0.1
    }
}
v4.Miss = {
    ["EyeFade"] = nil,
    ["EyeDepth"] = nil,
    ["OnFor"] = 0.1,
    ["BounceFor"] = 0.35,
    ["OutTime"] = 0.25,
    ["PopTime"] = 0.4,
    ["PopOver"] = 1.7,
    ["SayHold"] = 1,
    ["EyeFade"] = { 7, 4 },
    ["EyeDepth"] = { 5, 4 }
}
v4.VolleyFx = {
    ["Size"] = 2.6,
    ["MinPx"] = 46,
    ["Diamond"] = 0.7,
    ["Thick"] = 6,
    ["Edge"] = 11,
    ["Pop"] = 0.5,
    ["PopTime"] = 0.18
}
v4.TierFx = {
    ["PitchMargin"] = 6,
    ["Range"] = 130,
    ["Glint"] = nil,
    ["Blade"] = nil,
    ["MaxSaturation"] = 0.25,
    ["Tint"] = nil,
    ["Tints"] = nil,
    ["Gloves"] = nil,
    ["Glint"] = {
        ["BarLength"] = 26.8,
        ["Speed"] = 22,
        ["Length"] = 1.5,
        ["Width"] = 0.56,
        ["Peak"] = 0.6,
        ["Lift"] = 0.03,
        ["Period"] = nil,
        ["Wink"] = nil,
        ["Texture"] = "rbxasset://textures/particles/sparkles_main.dds",
        ["Period"] = {
            ["Legendary"] = 4,
            ["Mythic"] = 2.5
        },
        ["Wink"] = {
            ["Rarity"] = "Mythic",
            ["Life"] = 0.4,
            ["Size"] = 1.1,
            ["Lead"] = 0.1
        }
    },
    ["Blade"] = {
        ["On"] = true,
        ["Range"] = 45,
        ["Rarities"] = nil,
        ["Zone"] = nil,
        ["Kinds"] = nil,
        ["CoreSat"] = 0.15,
        ["Goals"] = nil,
        ["Rarities"] = {
            ["Legendary"] = {
                ["Rate"] = 0.5,
                ["Brightness"] = 0.7
            },
            ["Mythic"] = {
                ["Rate"] = 1,
                ["Brightness"] = 1
            }
        },
        ["Zone"] = {
            ["Post"] = nil,
            ["Bar"] = nil,
            ["Depth"] = 1,
            ["Post"] = {
                ["From"] = 0.25,
                ["Width"] = 0.5,
                ["Foot"] = 0.15,
                ["Over"] = 0.3
            },
            ["Bar"] = {
                ["Above"] = 0.25,
                ["Height"] = 0.45,
                ["Past"] = 0.4
            }
        },
        ["Kinds"] = {
            {
                ["Name"] = "Fire",
                ["Texture"] = "rbxassetid://114443557685313",
                ["Flipbook"] = true,
                ["Rate"] = nil,
                ["Life"] = nil,
                ["Speed"] = nil,
                ["Drag"] = 3,
                ["Rise"] = 2.5,
                ["Spread"] = nil,
                ["Size"] = nil,
                ["Transparency"] = nil,
                ["Rotation"] = 6,
                ["Brightness"] = 1.1,
                ["Paints"] = true,
                ["ZOffset"] = 0.1,
                ["Colour"] = "main",
                ["Rate"] = {
                    ["Post"] = 20,
                    ["Bar"] = 36
                },
                ["Life"] = { 0.7, 1 },
                ["Speed"] = { 1, 3 },
                ["Spread"] = {
                    ["Post"] = { 10, 10 },
                    ["Bar"] = { 10, 10 }
                },
                ["Size"] = {
                    { 0, 0.5 },
                    { 0.4, 0.9 },
                    { 1, 0.7 }
                },
                ["Transparency"] = {
                    { 0, 0.55 },
                    { 0.2, 0.1 },
                    { 0.8, 0.35 },
                    { 1, 1 }
                }
            },
            {
                ["Name"] = "Glow",
                ["Texture"] = "rbxassetid://134733132174204",
                ["Flipbook"] = false,
                ["Rate"] = nil,
                ["Life"] = nil,
                ["Speed"] = nil,
                ["Drag"] = 2,
                ["Rise"] = 0.4,
                ["Spread"] = nil,
                ["Size"] = nil,
                ["Transparency"] = nil,
                ["Rotation"] = 0,
                ["Brightness"] = 1,
                ["ZOffset"] = 0,
                ["Colour"] = "main",
                ["Rate"] = {
                    ["Post"] = 5,
                    ["Bar"] = 9
                },
                ["Life"] = { 0.9, 1.3 },
                ["Speed"] = { 0.2, 0.6 },
                ["Spread"] = {
                    ["Post"] = { 10, 10 },
                    ["Bar"] = { 10, 10 }
                },
                ["Size"] = {
                    { 0, 0.55 },
                    { 0.5, 0.9 },
                    { 1, 1.05 }
                },
                ["Transparency"] = {
                    { 0, 1 },
                    { 0.35, 0.78 },
                    { 0.7, 0.82 },
                    { 1, 1 }
                }
            },
            {
                ["Name"] = "Dots",
                ["Texture"] = "rbxassetid://134733132174204",
                ["Flipbook"] = false,
                ["Rate"] = nil,
                ["Life"] = nil,
                ["Speed"] = nil,
                ["Drag"] = 2,
                ["Rise"] = 1.5,
                ["Spread"] = nil,
                ["Size"] = nil,
                ["Transparency"] = nil,
                ["Brightness"] = 3,
                ["ZOffset"] = 0.2,
                ["Colour"] = "core",
                ["Rate"] = {
                    ["Post"] = 9,
                    ["Bar"] = 16
                },
                ["Life"] = { 0.7, 1.2 },
                ["Speed"] = { 1.5, 4.5 },
                ["Spread"] = {
                    ["Post"] = { 25, 25 },
                    ["Bar"] = { 25, 25 }
                },
                ["Size"] = {
                    { 0, 0.12 },
                    { 1, 0.03 }
                },
                ["Transparency"] = {
                    { 0, 0 },
                    { 0.8, 0.25 },
                    { 1, 1 }
                }
            }
        },
        ["Goals"] = {
            ["zapgoal"] = {
                ["Hue"] = 316,
                ["Sat"] = 0.62,
                ["Paint"] = 0.5
            },
            ["nebulagoal"] = {
                ["Hue"] = 285,
                ["Sat"] = 0.65,
                ["Paint"] = 0.5
            },
            ["gemfade"] = {
                ["Hue"] = 270,
                ["Sat"] = 0.6,
                ["Paint"] = 0.5
            },
            ["glacierheartgoal"] = {
                ["Hue"] = 262,
                ["Sat"] = 0.55,
                ["Paint"] = 0.5
            },
            ["frostbitegoal"] = {
                ["Hue"] = 258,
                ["Sat"] = 0.4,
                ["Paint"] = 0.6
            },
            ["mirrorgoal"] = {
                ["Hue"] = 290,
                ["Sat"] = 0.42,
                ["Paint"] = 0.6
            },
            ["opalgoal"] = {
                ["Hue"] = 165,
                ["Sat"] = 0.45,
                ["Paint"] = 0.6
            },
            ["chromedripgoal"] = {
                ["Hue"] = 275,
                ["Sat"] = 0.38,
                ["Paint"] = 0.6
            },
            ["blackpearl"] = {
                ["Hue"] = 265,
                ["Sat"] = 0.35,
                ["Paint"] = 0.6
            },
            ["viper"] = {
                ["Hue"] = 140,
                ["Sat"] = 0.55,
                ["Paint"] = 0.5
            },
            ["heirloom"] = {
                ["Hue"] = 45,
                ["Sat"] = 0.28
            },
            ["gilded"] = {
                ["Hue"] = 48,
                ["Sat"] = 0.29,
                ["Paint"] = 0.5
            },
            ["vipgoal"] = {
                ["Hue"] = 45,
                ["Sat"] = 0.29
            },
            ["rosegold"] = {
                ["Hue"] = 345,
                ["Sat"] = 0.28
            },
            ["platinum"] = {
                ["Hue"] = 230,
                ["Sat"] = 0.12
            }
        }
    },
    ["Tint"] = Color3.fromRGB(255, 255, 255),
    ["Tints"] = {
        ["platinum"] = Color3.fromRGB(244, 246, 255),
        ["gilded"] = Color3.fromRGB(255, 243, 196),
        ["gemfade"] = Color3.fromRGB(236, 228, 255),
        ["rosegold"] = Color3.fromRGB(255, 230, 234),
        ["heirloom"] = Color3.fromRGB(255, 248, 232),
        ["blackpearl"] = Color3.fromRGB(244, 240, 255),
        ["viper"] = Color3.fromRGB(246, 244, 250),
        ["nebulagoal"] = Color3.fromRGB(242, 230, 255),
        ["zapgoal"] = Color3.fromRGB(255, 232, 248),
        ["frostbitegoal"] = Color3.fromRGB(234, 236, 255),
        ["mirrorgoal"] = Color3.fromRGB(248, 238, 255),
        ["opalgoal"] = Color3.fromRGB(246, 240, 255),
        ["chromedripgoal"] = Color3.fromRGB(244, 246, 250),
        ["glacierheartgoal"] = Color3.fromRGB(236, 230, 255)
    },
    ["Gloves"] = {
        ["Aura"] = nil,
        ["OwnInMatch"] = "dim",
        ["OwnDim"] = nil,
        ["Burst"] = nil,
        ["Rarities"] = nil,
        ["Items"] = nil,
        ["HueClear"] = 35,
        ["Pale"] = 0.3,
        ["Aura"] = {
            ["Texture"] = "rbxassetid://123545763530253",
            ["Flipbook"] = 24,
            ["LightEmission"] = 1,
            ["Rate"] = 45,
            ["Life"] = nil,
            ["Speed"] = nil,
            ["Rise"] = 5,
            ["Drag"] = 2,
            ["Rotation"] = 10,
            ["Size"] = nil,
            ["Transparency"] = nil,
            ["Life"] = { 0.35, 0.55 },
            ["Speed"] = { 0, 0.3 },
            ["Size"] = {
                { 0, 0.2 },
                { 0.35, 0.5 },
                { 1, 0.15 }
            },
            ["Transparency"] = {
                { 0, 1 },
                { 0.25, 0.2 },
                { 0.65, 0.45 },
                { 1, 1 }
            }
        },
        ["OwnDim"] = {
            ["Rate"] = 0.5,
            ["Brightness"] = 0.5
        },
        ["Burst"] = {
            ["Count"] = 9,
            ["OwnCount"] = 4,
            ["Life"] = nil,
            ["Speed"] = nil,
            ["Spread"] = 45,
            ["Rise"] = 9,
            ["Drag"] = 3,
            ["Size"] = nil,
            ["Transparency"] = nil,
            ["Reach"] = 6,
            ["Life"] = { 0.35, 0.55 },
            ["Speed"] = { 1.5, 3 },
            ["Size"] = {
                { 0, 0.3 },
                { 0.3, 0.85 },
                { 1, 0.2 }
            },
            ["Transparency"] = {
                { 0, 0.8 },
                { 0.12, 0 },
                { 0.6, 0.3 },
                { 1, 1 }
            }
        },
        ["Rarities"] = {
            ["Legendary"] = {
                ["aura"] = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 243, 196) }
            },
            ["Mythic"] = {
                ["aura"] = { Color3.fromRGB(255, 106, 213), Color3.fromRGB(162, 75, 255) }
            }
        },
        ["Items"] = {
            ["rosegoldglove"] = {
                ["aura"] = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 222, 232) }
            },
            ["gildedglove"] = {
                ["aura"] = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 240, 190) }
            }
        }
    }
}
v4.Tutorial = {
    ["On"] = true,
    ["Steps"] = nil,
    ["VolleyY"] = 2.5,
    ["PromptLead"] = 1.6,
    ["Nice"] = 1.4,
    ["Again"] = 1.2,
    ["Post"] = 9,
    ["DiveX"] = 10,
    ["EasyAfter"] = 3,
    ["EasyX"] = 6,
    ["Held"] = 0,
    ["DownFor"] = 30,
    ["SkipFrom"] = 2,
    ["EndAfter"] = 1.4,
    ["EndMax"] = 4,
    ["HangAt"] = 0.55,
    ["Rest"] = 0.55,
    ["DiveLate"] = 0.06,
    ["GoLead"] = 0.12,
    ["Steps"] = {
        "score",
        "fake",
        "dive",
        "volley"
    }
}
v4.FirstFive = {
    ["New"] = 3,
    ["GoLead"] = 0.6,
    ["MatchTime"] = 30,
    ["PadGuide"] = nil,
    ["Soft"] = true,
    ["SoftMatches"] = 1,
    ["Bot"] = nil,
    ["Lead"] = nil,
    ["PadGuide"] = {
        ["Look"] = 1.5,
        ["Stall"] = 15,
        ["Debounce"] = 0.4
    },
    ["Bot"] = {
        {
            ["Commit"] = 0.2,
            ["Bite"] = 0.95,
            ["React"] = nil,
            ["Off"] = nil,
            ["Shuffle"] = nil,
            ["Near"] = 3,
            ["Height"] = nil,
            ["Held"] = 0.05,
            ["Fake"] = 0.05,
            ["Miss"] = 0.12,
            ["AimDelay"] = nil,
            ["React"] = { 0.45, 0.7 },
            ["Off"] = { 1.8, 3.6 },
            ["Shuffle"] = { 0.9, 1.5 },
            ["Height"] = { 1, 2.5 },
            ["AimDelay"] = { 0.9, 1.6 }
        },
        {
            ["Commit"] = 0.25,
            ["Bite"] = 0.85,
            ["React"] = nil,
            ["Off"] = nil,
            ["Shuffle"] = nil,
            ["Near"] = 5,
            ["Height"] = nil,
            ["Held"] = 0.1,
            ["Fake"] = 0.12,
            ["Miss"] = 0.1,
            ["AimDelay"] = nil,
            ["React"] = { 0.42, 0.65 },
            ["Off"] = { 1.5, 3 },
            ["Shuffle"] = { 1, 1.7 },
            ["Height"] = { 1, 3.5 },
            ["AimDelay"] = { 0.7, 1.3 }
        },
        {
            ["Commit"] = 0.28,
            ["Bite"] = 0.75,
            ["React"] = nil,
            ["Off"] = nil,
            ["Shuffle"] = nil,
            ["Near"] = 5.5,
            ["Height"] = nil,
            ["Held"] = 0.2,
            ["Fake"] = 0.2,
            ["Miss"] = 0.12,
            ["AimDelay"] = nil,
            ["React"] = { 0.4, 0.6 },
            ["Off"] = { 1.4, 2.8 },
            ["Shuffle"] = { 1.1, 1.9 },
            ["Height"] = { 1, 4.5 },
            ["AimDelay"] = { 0.6, 1.1 }
        }
    },
    ["Lead"] = {
        ["Level"] = 0,
        ["LevelOff"] = 1,
        ["LevelReact"] = 0.1,
        ["Cool"] = 2,
        ["CoolMiss"] = 0.45,
        ["Tight"] = 4,
        ["TightOff"] = 0.4,
        ["TightCommit"] = 0.35,
        ["TightReact"] = nil,
        ["TightNear"] = 6,
        ["TightReact"] = { 0.35, 0.55 }
    }
}
local v21 = {
    ["On"] = nil,
    ["HintFor"] = 4,
    ["HintAfter"] = 0.6
}
local v22 = v1.isTest()
if not v22 then
    local v23, v24 = pcall(function()
        return game:GetService("RunService"):IsStudio()
    end)
    if v23 then
        v23 = v24 == true
    end
    v22 = v23 or v1.isLive()
end
v21.On = v22
v4.FirstFlow = v21
v4.Analytics = {
    ["LoadBuckets"] = nil,
    ["SlowReady"] = 15,
    ["SlowPitch"] = 25,
    ["SlowAssets"] = 30,
    ["AssetWait"] = 90,
    ["PingEvery"] = 5,
    ["PingMin"] = 3,
    ["PingBuckets"] = nil,
    ["FillEvery"] = 900,
    ["HereBuckets"] = nil,
    ["AwayBuckets"] = nil,
    ["WaitBuckets"] = nil,
    ["LoadBuckets"] = {
        5,
        10,
        15,
        20,
        30,
        45,
        60,
        90
    },
    ["PingBuckets"] = {
        50,
        100,
        150,
        200,
        300,
        500
    },
    ["HereBuckets"] = {
        2,
        3,
        5,
        8,
        12
    },
    ["AwayBuckets"] = {
        1,
        2,
        4,
        10
    },
    ["WaitBuckets"] = {
        5,
        10,
        20,
        30,
        60,
        120
    }
}
v4.Admin = {
    ["Coins"] = 1000,
    ["ClockTo"] = 10
}
v4.Film = {
    ["Wide"] = {
        ["From"] = Vector3.new(105, 60, 130),
        ["To"] = Vector3.new(125, 90, 160),
        ["Look"] = Vector3.new(0, 0, 0),
        ["Fov"] = 55,
        ["Time"] = 5,
        ["Hold"] = 1.5
    }
}
v4.Streak = {
    ["On"] = true,
    ["Prizes"] = nil,
    ["Spin"] = nil,
    ["WeekCoins"] = 0.25,
    ["MaxWeeks"] = 2,
    ["Day7Items"] = nil,
    ["Day7Coins"] = 1000,
    ["PackCoins"] = 400,
    ["SaveEvery"] = 7,
    ["FixDays"] = 3,
    ["FixMin"] = 2,
    ["FixRobux"] = 25,
    ["Flame"] = nil,
    ["FlameOut"] = nil,
    ["FlameImage"] = 111260683762122,
    ["FlameTongue"] = 77251791686765,
    ["FlameCore"] = 140009294760217,
    ["FlameLines"] = 113231521944226,
    ["GloveHot"] = 103046290233039,
    ["GloveSaved"] = 103004707699070,
    ["Card"] = nil,
    ["Alert"] = nil,
    ["PopDelay"] = 2.5,
    ["Prizes"] = {
        {
            ["spin"] = 50
        },
        {
            ["pack"] = "glovepack"
        },
        {
            ["spin"] = 75
        },
        {
            ["spin"] = 100
        },
        {
            ["spin"] = 125
        },
        {
            ["spin"] = 150
        },
        {
            ["item"] = true
        }
    },
    ["Spin"] = {
        ["On"] = true,
        ["Coins"] = nil,
        ["Items"] = nil,
        ["Bought"] = 150,
        ["Robux"] = 9,
        ["Coins"] = {
            { 0.6, 35 },
            { 1, 25 },
            { 1.5, 13 },
            { 2, 8 },
            { 4, 4 }
        },
        ["Items"] = {
            { "Common", 12 },
            { "Rare", 3 }
        }
    },
    ["Day7Items"] = { "hotstreak" },
    ["Flame"] = {
        {
            ["upTo"] = 2,
            ["colour"] = "#4696ff",
            ["tongue"] = "#9cc8ff",
            ["core"] = "#eef6ff"
        },
        {
            ["upTo"] = 4,
            ["colour"] = "#ff9628",
            ["tongue"] = "#ffc96b",
            ["core"] = "#fff3cf"
        },
        {
            ["upTo"] = 6,
            ["colour"] = "#ff3232",
            ["tongue"] = "#ff8f5a",
            ["core"] = "#ffe3a8"
        },
        {
            ["upTo"] = (1 / 0),
            ["colour"] = "#ffe7a3",
            ["tongue"] = "#fff6dc",
            ["core"] = "#ffffff"
        }
    },
    ["FlameOut"] = {
        ["colour"] = "#8a877a",
        ["tongue"] = "#a9a69a"
    },
    ["Card"] = {
        ["W"] = 720,
        ["H"] = 288,
        ["Y"] = 0.57,
        ["Flame"] = 92,
        ["Overhang"] = 30,
        ["RailY"] = 206,
        ["Bob"] = 4,
        ["BobTime"] = 1.6,
        ["Fill"] = 0.45
    },
    ["Alert"] = {
        ["MessageId"] = "7570a637-6a24-7846-b0dd-48caa8bba791",
        ["TestMessageId"] = "aa858a07-83c4-b245-a657-905f384c7a48",
        ["Secret"] = "notis",
        ["Map"] = "StreakAlerts",
        ["Every"] = 60,
        ["Batch"] = 50,
        ["Hold"] = 259200
    }
}
v4.Winter = {
    ["Id"] = "winter26",
    ["Starts"] = 1796490000,
    ["Ends"] = 1799085600,
    ["Until"] = "Until Jan 4",
    ["Packs"] = nil,
    ["Items"] = nil,
    ["PackCoins"] = 400,
    ["PopDelay"] = 1.5,
    ["Snow"] = nil,
    ["Packs"] = { "glovepack", "goalpack" },
    ["Items"] = { "lilacfrost", "lilacfrostgoal" },
    ["Snow"] = {
        ["On"] = true,
        ["Cap"] = 0.4,
        ["Bank"] = 1,
        ["White"] = nil,
        ["Stripe"] = nil,
        ["Plaza"] = nil,
        ["Fall"] = nil,
        ["Tint"] = nil,
        ["White"] = Color3.fromRGB(246, 249, 253),
        ["Stripe"] = Color3.fromRGB(234, 240, 248),
        ["Plaza"] = Color3.fromRGB(232, 238, 246),
        ["Fall"] = {
            ["Rate"] = 200,
            ["Opacity"] = 0.8,
            ["Box"] = Vector3.new(80, 34, 80),
            ["Ahead"] = 20,
            ["Up"] = 6,
            ["Life"] = nil,
            ["Speed"] = nil,
            ["Size"] = 0.16,
            ["Jump"] = 60,
            ["Fill"] = 3,
            ["Covered"] = 60,
            ["Roofed"] = nil,
            ["Life"] = { 7, 10 },
            ["Speed"] = { 2.5, 4.5 },
            ["Roofed"] = {
                ["Box"] = Vector3.new(92, 34, 60),
                ["Away"] = 14,
                ["Up"] = 16,
                ["Reach"] = 150
            }
        },
        ["Tint"] = {
            ["Colour"] = nil,
            ["Brightness"] = 0.03,
            ["Saturation"] = -0.05,
            ["Colour"] = Color3.fromRGB(242, 247, 255)
        }
    }
}
v4.Advent = {
    ["Id"] = "advent26",
    ["First"] = 1796083200,
    ["Ends"] = nil,
    ["Until"] = "Until Jan 4",
    ["Doors"] = nil,
    ["Items"] = nil,
    ["SetCoins"] = 1200,
    ["PackCoins"] = 400,
    ["Images"] = nil,
    ["Plate"] = nil,
    ["Ends"] = v4.Winter.Ends,
    ["Doors"] = {
        {
            ["coins"] = 25
        },
        {
            ["coins"] = 25
        },
        {
            ["spin"] = 50
        },
        {
            ["coins"] = 40
        },
        {
            ["coins"] = 40
        },
        {
            ["spin"] = 50
        },
        {
            ["coins"] = 50
        },
        {
            ["coins"] = 50
        },
        {
            ["spin"] = 50
        },
        {
            ["coins"] = 50
        },
        {
            ["coins"] = 50
        },
        {
            ["pack"] = "glovepack"
        },
        {
            ["coins"] = 60
        },
        {
            ["coins"] = 60
        },
        {
            ["spin"] = 50
        },
        {
            ["coins"] = 60
        },
        {
            ["coins"] = 75
        },
        {
            ["spin"] = 50
        },
        {
            ["coins"] = 75
        },
        {
            ["coins"] = 75
        },
        {
            ["spin"] = 50
        },
        {
            ["coins"] = 100
        },
        {
            ["coins"] = 100
        },
        {
            ["coins"] = 250
        },
        {
            ["set"] = true
        }
    },
    ["Items"] = { "candycane", "candycanegoal" },
    ["Images"] = {
        ["Present"] = "rbxassetid://75627771076785",
        ["Tree"] = "rbxassetid://104861636498119",
        ["Set"] = "rbxassetid://88400478046531"
    },
    ["Plate"] = {
        ["Up"] = 15,
        ["MaxDistance"] = 140
    }
}
v4.Friends = {
    ["Show"] = false,
    ["Boost"] = nil,
    ["Rewards"] = nil,
    ["Pack"] = "glovepack",
    ["PackCoins"] = 400,
    ["Set"] = nil,
    ["Welcome"] = 200,
    ["Icon"] = 139882667385242,
    ["PopDelay"] = 2,
    ["StudioIds"] = nil,
    ["Boost"] = {
        ["Step"] = 0.2,
        ["Max"] = 3
    },
    ["Rewards"] = {
        "pack",
        "pack",
        "set",
        "pack",
        "pack"
    },
    ["Set"] = { "buddyglove", "buddygoal" },
    ["StudioIds"] = { 1, 156, 261 }
}
v4.Ads = {
    ["On"] = true,
    ["Boost"] = nil,
    ["TopUp"] = nil,
    ["Relight"] = nil,
    ["Spin"] = nil,
    ["Hud"] = nil,
    ["Pending"] = 90,
    ["FakeSeconds"] = 2,
    ["AdReceiptLog"] = 40,
    ["Icon"] = "rbxassetid://84907917702971",
    ["Boost"] = {
        ["Key"] = "coinboost",
        ["Robux"] = 19,
        ["Minutes"] = 15,
        ["MaxMinutes"] = 60,
        ["Add"] = 1,
        ["Daily"] = 2,
        ["RetroWindow"] = 180,
        ["Placement"] = 0
    },
    ["TopUp"] = {
        ["Key"] = "topup1",
        ["Max"] = 150,
        ["Daily"] = 1,
        ["Placement"] = 0
    },
    ["Relight"] = {
        ["Key"] = "streakfix",
        ["Daily"] = 1,
        ["Placement"] = 0
    },
    ["Spin"] = {
        ["Key"] = "streakspin",
        ["Daily"] = 1,
        ["Placement"] = 0
    },
    ["Hud"] = {
        ["Key"] = "coinboosthud",
        ["Daily"] = 3,
        ["Cooldown"] = 2,
        ["Placement"] = 582943982605322
    }
}
local v25 = {
    ["On"] = nil,
    ["Daily"] = 3,
    ["Flat"] = 2,
    ["SpinEvery"] = 3,
    ["SpinScale"] = 20,
    ["MaxSpins"] = 3,
    ["Swap"] = 4,
    ["Starter"] = nil,
    ["Slots"] = nil,
    ["List"] = nil,
    ["LevelItems"] = nil
}
local v26 = v1.isTest()
if not v26 then
    local v27, v28 = pcall(function()
        return game:GetService("RunService"):IsStudio()
    end)
    if v27 then
        v27 = v28 == true
    end
    v26 = v27 or v1.isLive()
end
v25.On = v26
v25.Starter = { "play2", "saves10", "fakes5" }
v25.Slots = { "play", "keep", "trick" }
v25.List = {
    {
        ["id"] = "play2",
        ["slot"] = "play",
        ["stat"] = "played",
        ["need"] = 2,
        ["coins"] = 10,
        ["per"] = 1,
        ["words"] = "Play 2 matches",
        ["noun"] = nil,
        ["noun"] = { "match", "matches" }
    },
    {
        ["id"] = "win1",
        ["slot"] = "play",
        ["stat"] = "won",
        ["need"] = 1,
        ["coins"] = 15,
        ["per"] = 0.6,
        ["words"] = "Win a match",
        ["noun"] = nil,
        ["noun"] = { "win", "wins" }
    },
    {
        ["id"] = "saves10",
        ["slot"] = "keep",
        ["stat"] = "saves",
        ["need"] = 10,
        ["coins"] = 10,
        ["per"] = 8,
        ["words"] = "Make 10 saves",
        ["noun"] = nil,
        ["noun"] = { "save", "saves" }
    },
    {
        ["id"] = "saves20",
        ["slot"] = "keep",
        ["stat"] = "saves",
        ["need"] = 20,
        ["coins"] = 20,
        ["per"] = 8,
        ["words"] = "Make 20 saves",
        ["noun"] = nil,
        ["noun"] = { "save", "saves" }
    },
    {
        ["id"] = "goals6",
        ["slot"] = "keep",
        ["stat"] = "goals",
        ["need"] = 6,
        ["coins"] = 10,
        ["per"] = 4,
        ["words"] = "Score 6 goals",
        ["noun"] = nil,
        ["noun"] = { "goal", "goals" }
    },
    {
        ["id"] = "goals12",
        ["slot"] = "keep",
        ["stat"] = "goals",
        ["need"] = 12,
        ["coins"] = 20,
        ["per"] = 4,
        ["words"] = "Score 12 goals",
        ["noun"] = nil,
        ["noun"] = { "goal", "goals" }
    },
    {
        ["id"] = "fakes5",
        ["slot"] = "trick",
        ["stat"] = "fakes",
        ["need"] = 5,
        ["coins"] = 10,
        ["per"] = 2,
        ["words"] = "Fake 5 times",
        ["noun"] = nil,
        ["noun"] = { "fake", "fakes" }
    },
    {
        ["id"] = "ankles1",
        ["slot"] = "trick",
        ["stat"] = "ankles",
        ["need"] = 1,
        ["coins"] = 20,
        ["per"] = 0.3,
        ["words"] = "Score an Ankles! goal",
        ["noun"] = nil,
        ["noun"] = { "Ankles!", "Ankles!" }
    },
    {
        ["id"] = "volley1",
        ["slot"] = "trick",
        ["stat"] = "volleyed",
        ["need"] = 1,
        ["coins"] = 20,
        ["per"] = 0.2,
        ["words"] = "Volley a ball back",
        ["noun"] = nil,
        ["noun"] = { "volley", "volleys" }
    },
    {
        ["id"] = "power1",
        ["slot"] = "trick",
        ["stat"] = "powerGoals",
        ["need"] = 1,
        ["coins"] = 15,
        ["per"] = 1,
        ["words"] = "Score a Power Shot",
        ["noun"] = nil,
        ["powers"] = true,
        ["noun"] = { "Power Shot", "Power Shots" }
    }
}
v25.LevelItems = {
    [6] = "mintfizz",
    [7] = "shuffle",
    [8] = "mintfizzgoal",
    [9] = "bigwave"
}
v4.Jobs = v25
v4.KeeperPass = {
    ["On"] = false,
    ["Season"] = nil,
    ["Tiers"] = 10,
    ["Free"] = nil,
    ["Premium"] = nil,
    ["Season"] = {
        ["Id"] = "s1",
        ["Name"] = "Season 1",
        ["Starts"] = 1796490000,
        ["Ends"] = 1798909200,
        ["Rest"] = 604800,
        ["Pass"] = "Keeper"
    },
    ["Free"] = {
        {
            ["coins"] = 50
        },
        {
            ["coins"] = 50
        },
        {
            ["coins"] = 50
        },
        {
            ["coins"] = 100
        },
        {
            ["spin"] = 1
        },
        {
            ["coins"] = 100
        },
        {
            ["item"] = "sherbetgoal"
        },
        {
            ["coins"] = 150
        },
        {
            ["spin"] = 1
        },
        {
            ["item"] = "checkmate"
        }
    },
    ["Premium"] = {
        {
            ["item"] = "dragonscale"
        },
        {
            ["coins"] = 300
        },
        {
            ["coins"] = 300
        },
        {
            ["coins"] = 300
        },
        {
            ["item"] = "dragonscalegoal"
        },
        {
            ["coins"] = 300
        },
        {
            ["coins"] = 300
        },
        {
            ["coins"] = 300
        },
        {
            ["coins"] = 200
        },
        {
            ["item"] = "stormstrike"
        }
    }
}
return v4
