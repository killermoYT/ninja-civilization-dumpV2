-- game.ReplicatedStorage.SHC.Config
-- Decompiled game.ReplicatedStorage.SHC.Config

local v_u_26 = {
    ["Move"] = {
        ["FlightDrain"] = {
            [0] = 0.5,
            [1] = 1,
            [2] = 2
        }
    },
    ["dashCooldown"] = function(p1)
        -- upvalues: (copy) v_u_26
        if p1 and ((p1:GetAttribute("Susanoo") or 0) > 0 or p1:GetAttribute("WoodGolem")) then
            return v_u_26.Move.SusanooDashCooldown
        end
        local v2 = p1 and v_u_26.EightGates
        if v2 then
            v2 = v_u_26.EightGates.gates[tonumber(p1:GetAttribute("GateOpen")) or 0]
        end
        if v2 and v2.dash then
            return v2.dash
        end
        if p1 then
            p1 = (p1:GetAttribute("CombatUntil") or 0) > workspace:GetServerTimeNow()
        end
        return p1 and v_u_26.Move.CombatDashCooldown or v_u_26.Move.DashCooldown
    end,
    ["ChakraWalk"] = {
        ["surfaces"] = { "Landscape" }
    },
    ["Combat"] = {
        ["PunchDamage"] = {
            5,
            5,
            5,
            5,
            9
        },
        ["WeaponReach"] = {}
    },
    ["Stats"] = {},
    ["AgeGrowth"] = {
        ["SickHair"] = Color3.fromRGB(196, 196, 192)
    },
    ["livedAge"] = function(p3, p4)
        -- upvalues: (copy) v_u_26
        local v5 = v_u_26.AgeGrowth.MaxAge
        local v6 = tonumber(p3) or 21
        local v7 = math.floor(v6)
        local v8 = math.max(1, v7)
        if v8 < v5 then
            return v8, 0
        end
        local v9 = v8 - v5
        local v10 = tonumber(p4) or 0
        local v11 = math.floor(v10)
        local v12 = math.max(v9, v11)
        return v5 + v12, v12
    end,
    ["healthScale"] = function(p13)
        -- upvalues: (copy) v_u_26
        return p13 and p13:GetAttribute("TrueHealth") and 1 or v_u_26.Stats.HealthScale
    end,
    ["noForms"] = function(p14)
        local v15
        if p14 == nil then
            v15 = false
        else
            v15 = p14:GetAttribute("InSage") ~= nil
        end
        return v15
    end,
    ["shownHealth"] = function(p16, p17)
        -- upvalues: (copy) v_u_26
        local v18 = (p16 or 0) / v_u_26.healthScale(p17) + 0.5
        return math.floor(v18)
    end,
    ["Badges"] = {},
    ["ageFactor"] = function(p19, p20)
        -- upvalues: (copy) v_u_26
        local v21 = v_u_26.AgeGrowth
        local v22 = v21.MaxAge
        local v23 = math.clamp(p19 or 1, 1, v22)
        if v21.MaxAge <= v23 and (tonumber(p20) or 0) > 0 then
            local v24 = v_u_26.ageFactor(v21.SickFloorAge)
            local v25 = v_u_26.ageFactor(v21.MaxAge) - v21.SickPerYear * p20
            return math.max(v24, v25)
        elseif v23 <= v21.FullAt then
            return v21.Start + (1 - v21.Start) * (v23 - 1) / (v21.FullAt - 1)
        elseif v23 <= v21.SlowAt then
            return 1 + v21.AfterPerYear * (v23 - v21.FullAt)
        else
            return 1 + v21.AfterPerYear * (v21.SlowAt - v21.FullAt) + v21.SlowPerYear * (v23 - v21.SlowAt)
        end
    end,
    ["Beats"] = {},
    ["CounterBonus"] = 1.25,
    ["Elements"] = {
        "Fire",
        "Water",
        "Lightning",
        "Wind",
        "Earth"
    },
    ["Jutsu"] = {
        ["Fire"] = {
            {
                ["color"] = Color3.fromRGB(255, 120, 30)
            },
            {
                ["color"] = Color3.fromRGB(255, 160, 50)
            },
            {
                ["color"] = Color3.fromRGB(255, 90, 20)
            },
            {
                ["color"] = Color3.fromRGB(110, 100, 92)
            },
            {
                ["color"] = Color3.fromRGB(255, 110, 25)
            },
            {
                ["color"] = Color3.fromRGB(255, 104, 22)
            },
            {
                ["color"] = Color3.fromRGB(255, 140, 40)
            },
            {
                ["color"] = Color3.fromRGB(255, 96, 18)
            },
            {
                ["color"] = Color3.fromRGB(255, 84, 24)
            },
            {
                ["color"] = Color3.fromRGB(255, 130, 40)
            }
        },
        ["Water"] = {
            {
                ["color"] = Color3.fromRGB(70, 170, 255)
            },
            {
                ["color"] = Color3.fromRGB(60, 150, 255)
            },
            {
                ["color"] = Color3.fromRGB(40, 130, 255)
            },
            {
                ["color"] = Color3.fromRGB(45, 120, 210)
            },
            {
                ["color"] = Color3.fromRGB(60, 150, 230)
            },
            {
                ["color"] = Color3.fromRGB(80, 175, 245)
            },
            {
                ["color"] = Color3.fromRGB(90, 190, 255)
            },
            {
                ["color"] = Color3.fromRGB(70, 165, 250)
            },
            {
                ["color"] = Color3.fromRGB(205, 225, 240)
            },
            {
                ["color"] = Color3.fromRGB(55, 150, 235)
            }
        },
        ["Wind"] = {
            {
                ["color"] = Color3.fromRGB(159, 241, 207)
            },
            {
                ["color"] = Color3.fromRGB(196, 250, 228)
            },
            {
                ["color"] = Color3.fromRGB(120, 200, 255)
            },
            {
                ["color"] = Color3.fromRGB(225, 252, 245)
            },
            {
                ["color"] = Color3.fromRGB(159, 241, 207)
            },
            {
                ["color"] = Color3.fromRGB(186, 245, 220)
            },
            {
                ["color"] = Color3.fromRGB(170, 236, 214)
            },
            {
                ["color"] = Color3.fromRGB(214, 255, 240)
            },
            {
                ["color"] = Color3.fromRGB(200, 248, 230)
            },
            {
                ["color"] = Color3.fromRGB(120, 210, 180)
            }
        },
        ["Earth"] = {
            {
                ["color"] = Color3.fromRGB(112, 86, 64)
            },
            {
                ["color"] = Color3.fromRGB(143, 109, 83)
            },
            {
                ["color"] = Color3.fromRGB(148, 105, 72)
            },
            {
                ["color"] = Color3.fromRGB(148, 105, 72)
            },
            {
                ["color"] = Color3.fromRGB(130, 100, 74)
            },
            {
                ["color"] = Color3.fromRGB(120, 112, 104)
            },
            {
                ["color"] = Color3.fromRGB(112, 86, 64)
            },
            {
                ["color"] = Color3.fromRGB(148, 105, 72)
            },
            {
                ["color"] = Color3.fromRGB(143, 109, 83)
            },
            {
                ["color"] = Color3.fromRGB(130, 100, 74)
            }
        },
        ["Lightning"] = {
            {
                ["color"] = Color3.fromRGB(180, 220, 255)
            },
            {
                ["color"] = Color3.fromRGB(200, 230, 255)
            },
            {
                ["color"] = Color3.fromRGB(150, 200, 255)
            },
            {
                ["color"] = Color3.fromRGB(170, 215, 255)
            },
            {
                ["color"] = Color3.fromRGB(200, 235, 255)
            },
            {
                ["color"] = Color3.fromRGB(190, 225, 255)
            },
            {
                ["color"] = Color3.fromRGB(160, 215, 255)
            },
            {
                ["color"] = Color3.fromRGB(150, 205, 255)
            },
            {
                ["color"] = Color3.fromRGB(200, 240, 255)
            },
            {
                ["color"] = Color3.fromRGB(205, 235, 255)
            }
        }
    }
}
local v27 = script.Parent
local v28
if v27 then
    v28 = v27:FindFirstChild("ElementMoves")
else
    v28 = v27
end
if not v28 and (v27 and game:GetService("RunService"):IsClient()) then
    v28 = v27:WaitForChild("ElementMoves", 3)
end
local v29, v30
if v28 then
    local v31 = require
    v29, v30 = pcall(v31, v28)
else
    v29 = false
    v30 = nil
end
if v29 and type(v30) == "table" then
    v30.addTo(v_u_26.Jutsu, v30.specs)
end
v_u_26.LoadoutSize = 4
v_u_26.CopySlot = 6
function v_u_26.jutsuReach(p32)
    if p32.range then
        return p32.range
    elseif p32.speed and p32.life then
        return p32.speed * p32.life
    else
        return not (p32.speed and p32.time) and (p32.radius or 10) or p32.speed * p32.time
    end
end
v_u_26.FireBurn = {}
v_u_26.MistSeeRange = 8
v_u_26.Clans = {
    ["Uchiha"] = {},
    ["Hyuga"] = {},
    ["Uzumaki"] = {},
    ["Senju"] = {},
    ["Nara"] = {},
    ["Akimichi"] = {},
    ["Inuzuka"] = {},
    ["Aburame"] = {},
    ["Otsutsuki"] = {}
}
v_u_26.OtsutsukiChance = 0.00125
v_u_26.RareMinPlayers = 20
function v_u_26.rareOpen()
    -- upvalues: (copy) v_u_26
    return #game:GetService("Players"):GetPlayers() >= v_u_26.RareMinPlayers
end
v_u_26.ClanFromParent = 0.75
v_u_26.ClanList = {
    "Uchiha",
    "Hyuga",
    "Uzumaki",
    "Otsutsuki",
    "Senju",
    "Nara",
    "Akimichi",
    "Inuzuka",
    "Aburame"
}
v_u_26.ClanElement = {
    ["Senju"] = { "Earth", "Water" }
}
v_u_26.OtherElementChance = 0.1
function v_u_26.clanElements(p33)
    -- upvalues: (copy) v_u_26
    local v34 = v_u_26.ClanElement[p33]
    return type(v34) ~= "table" and (v34 and { v34 } or {}) or v34
end
function v_u_26.birthElement(p35, p36)
    -- upvalues: (copy) v_u_26
    local v37 = v_u_26.clanElements(p35)
    if #v37 > 0 and p36:NextNumber() >= v_u_26.OtherElementChance then
        return v37[p36:NextInteger(1, #v37)]
    end
    local v38 = {}
    for _, v39 in v_u_26.Elements do
        if not table.find(v37, v39) then
            table.insert(v38, v39)
        end
    end
    return v38[p36:NextInteger(1, #v38)]
end
function v_u_26.eyeForClan(p40)
    -- upvalues: (copy) v_u_26
    local v41 = v_u_26.Clans[p40]
    return v41 and v41.eye or "None"
end
function v_u_26.rinneganChance(p42)
    -- upvalues: (copy) v_u_26
    local v43 = v_u_26.Clans[p42]
    return v43 and v43.rinneganChance or v_u_26.Eyes.Rinnegan.birthChance
end
v_u_26.ClanMoveClans = {
    "Uzumaki",
    "Otsutsuki",
    "Senju",
    "Nara",
    "Akimichi",
    "Inuzuka",
    "Aburame",
    "Uchiha",
    "Hyuga"
}
v_u_26.UniversalMoves = { "Taijutsu" }
v_u_26.SageMoves = {}
v_u_26.TaijutsuAdminOnly = false
function v_u_26.taijutsuOpen(p44, p45)
    -- upvalues: (copy) v_u_26
    if not v_u_26.TaijutsuAdminOnly then
        return true
    end
    if v_u_26.allPowers(p44, p45) then
        return true
    end
    local v46
    if p44 == nil then
        v46 = false
    else
        v46 = p44:GetAttribute("EightGates") == true
    end
    return v46
end
v_u_26.ClanJutsu = {}
v_u_26.ClanExtra = {}
v_u_26.ClanColor = {
    ["Uzumaki"] = Color3.fromRGB(255, 140, 50),
    ["Otsutsuki"] = Color3.fromRGB(205, 195, 255),
    ["Senju"] = Color3.fromRGB(110, 190, 70),
    ["Nara"] = Color3.fromRGB(125, 115, 170),
    ["Akimichi"] = Color3.fromRGB(230, 80, 90),
    ["Inuzuka"] = Color3.fromRGB(175, 125, 80),
    ["Aburame"] = Color3.fromRGB(80, 140, 120),
    ["Uchiha"] = Color3.fromRGB(225, 60, 45),
    ["Hyuga"] = Color3.fromRGB(175, 205, 240),
    ["Taijutsu"] = Color3.fromRGB(70, 150, 80),
    ["ToadSage"] = Color3.fromRGB(240, 105, 50),
    ["SnakeSage"] = Color3.fromRGB(176, 140, 222)
}
local v47 = script.Parent
local v48 = game:GetService("RunService"):IsClient()
local v49 = os.clock() + 3
local v50 = table.clone(v_u_26.ClanMoveClans)
for _, v51 in v_u_26.UniversalMoves do
    table.insert(v50, v51)
end
for _, v52 in { "ToadSage", "SnakeSage" } do
    table.insert(v50, v52)
end
for _, v53 in v50 do
    local v54 = "ClanMoves_" .. v53
    local v55
    if v47 then
        v55 = v47:FindFirstChild(v54)
    else
        v55 = v47
    end
    local v56 = v49 - os.clock()
    if not v55 and (v47 and (v48 and v56 > 0)) then
        v55 = v47:WaitForChild(v54, v56)
    end
    local v57, v58
    if v55 and v55:IsA("ModuleScript") then
        local v59 = require
        v57, v58 = pcall(v59, v55)
    else
        v57 = false
        v58 = nil
    end
    if v57 and type(v58) == "table" then
        local v60 = 1
        local v61 = {}
        while true do
            local v62 = v58[v60]
            if type(v62) ~= "table" then
                break
            end
            local v63 = v58[v60].kind
            if type(v63) ~= "string" then
                break
            end
            local v64 = v58[v60]
            v64.clan = v53
            v64.name = v64.name or v53 .. " " .. v60
            local v65 = v64.cooldown
            if type(v65) ~= "number" then
                warn("[SHC] Config: " .. v54 .. "[" .. v60 .. "] has no cooldown number, using 10")
                v64.cooldown = 10
            end
            local v66 = v64.chakra
            if type(v66) ~= "number" then
                warn("[SHC] Config: " .. v54 .. "[" .. v60 .. "] has no chakra number, using 20")
                v64.chakra = 20
            end
            v61[v60] = v64
            v60 = v60 + 1
        end
        for v67 in v58 do
            if type(v67) == "number" and v60 <= v67 then
                warn("[SHC] Config: " .. v54 .. "[" .. v67 .. "] left out: entry " .. v60 .. " is not a spec with a kind")
            end
        end
        if v61[1] then
            v_u_26.ClanJutsu[v53] = v61
        elseif next(v58) ~= nil then
            warn("[SHC] Config: " .. v54 .. " needs at least one spec with a kind")
        end
        local v68 = v58.extra
        if type(v68) == "table" then
            v_u_26.ClanExtra[v53] = v58.extra
        end
    else
        warn("[SHC] Config: clan moves " .. v54 .. " not loaded: " .. tostring(v58))
    end
end
function v_u_26.jutsuSpec(p69, p70)
    -- upvalues: (copy) v_u_26
    local v71 = v_u_26.Jutsu[p69] or v_u_26.ClanJutsu[p69]
    if v71 then
        v71 = v71[p70]
    end
    return v71
end
function v_u_26.isClanMove(p72)
    -- upvalues: (copy) v_u_26
    local v73
    if p72 == nil then
        v73 = false
    else
        v73 = v_u_26.ClanJutsu[p72] ~= nil
    end
    return v73
end
function v_u_26.isUniversalMove(p74)
    -- upvalues: (copy) v_u_26
    local v75
    if p74 == nil then
        v75 = false
    else
        v75 = table.find(v_u_26.UniversalMoves, p74) ~= nil
    end
    return v75
end
function v_u_26.isSageMove(p76)
    -- upvalues: (copy) v_u_26
    local v77
    if p76 == nil then
        v77 = false
    else
        v77 = v_u_26.SageMoves[p76] ~= nil
    end
    return v77
end
function v_u_26.sageSet(p78)
    -- upvalues: (copy) v_u_26
    if p78 then
        return p78:GetAttribute("SageMode") and v_u_26.ClanJutsu.ToadSage and "ToadSage" or (p78:GetAttribute("SnakeSage") and v_u_26.ClanJutsu.SnakeSage and "SnakeSage" or nil)
    else
        return nil
    end
end
function v_u_26.gateMove(p79, p80)
    -- upvalues: (copy) v_u_26
    if not v_u_26.isUniversalMove(p79) then
        return nil
    end
    local v81 = v_u_26.jutsuSpec(p79, tonumber(p80) or 0)
    local v82
    if v81 then
        local v83 = v81.gate
        v82 = tonumber(v83) or nil
    else
        v82 = nil
    end
    return v82
end
function v_u_26.isTrueMove(p84, p85)
    -- upvalues: (copy) v_u_26
    if p84 then
        p84 = v_u_26.ClanJutsu[p84]
    end
    if p84 then
        p84 = p84[tonumber(p85) or 0]
    end
    local v86
    if p84 == nil then
        v86 = false
    else
        v86 = p84.trueOnly == true
    end
    return v86
end
function v_u_26.isRemovedMove(p87, p88)
    -- upvalues: (copy) v_u_26
    if p87 then
        p87 = v_u_26.ClanJutsu[p87]
    end
    if p87 then
        p87 = p87[tonumber(p88) or 0]
    end
    local v89
    if p87 == nil then
        v89 = false
    else
        v89 = p87.removed == true
    end
    return v89
end
function v_u_26.eyeForLife(p90)
    -- upvalues: (copy) v_u_26
    if p90.eye == nil then
        if p90.stolenEye and v_u_26.Eyes[p90.stolenEye] then
            return p90.stolenEye
        else
            return v_u_26.eyeForClan(p90.clan)
        end
    else
        return p90.eye
    end
end
v_u_26.Eyes = {
    ["Sharingan"] = {
        ["duration"] = {
            60,
            60,
            60,
            60
        },
        ["advance"] = { 0.3333333333333333, 0.2, 0.125 },
        ["buff"] = {
            {},
            {},
            {},
            {}
        }
    },
    ["Byakugan"] = {},
    ["Rinnegan"] = {}
}
v_u_26.RinneganTypes = { "Pain", "Madara", "Sasuke" }
v_u_26.EyePowers = {
    ["Amaterasu"] = {},
    ["Tsukuyomi"] = {},
    ["Kagutsuchi"] = {},
    ["Kotoamatsukami"] = {},
    ["Stakes"] = {},
    ["Crows"] = {},
    ["ManyShisuis"] = {},
    ["BodyFlicker"] = {},
    ["Kamui"] = {
        ["phase"] = {}
    },
    ["VoidArsenal"] = {},
    ["ChainBind"] = {},
    ["PhaseStrike"] = {},
    ["Devastation"] = {},
    ["Push"] = {},
    ["Pull"] = {},
    ["SixPaths"] = {},
    ["Limbo"] = {},
    ["Meteor"] = {},
    ["Swap"] = {},
    ["Susanoo"] = {},
    ["Rotation"] = {},
    ["Palms64"] = {}
}
v_u_26.Susanoo = {
    ["chakra"] = { 3, 5, 8 },
    ["guard"] = {
        {},
        {},
        {}
    },
    ["girth"] = { 3, 5, 5 },
    ["height"] = { 8, 18, 34 },
    ["sword"] = {
        [2] = {},
        [3] = {}
    },
    ["disc"] = {
        ["share"] = {
            [2] = { 0.8 },
            [3] = { 0.55, 0.9 }
        },
        ["blade"] = {
            [2] = {},
            [3] = {}
        }
    }
}
v_u_26.SusanooStages = {
    ["Order"] = { "SusanooRibs", "SusanooHalf", "SusanooFull" },
    ["SusanooRibs"] = {},
    ["SusanooHalf"] = {},
    ["SusanooFull"] = {}
}
function v_u_26.susanooStageOwned(p91, p92)
    -- upvalues: (copy) v_u_26
    local v93 = v_u_26.SusanooStages[p92]
    if type(v93) ~= "table" or p92 == "Order" then
        return false
    end
    if (v93.cost or 0) <= 0 then
        return true
    end
    if typeof(p91) ~= "Instance" or not p91:IsA("Player") then
        return false
    end
    local v94 = v_u_26.Progression
    if type(v94) == "table" and v94.Enabled == false then
        return true
    end
    if p91:GetAttribute("AdminAllPowers") == true then
        return true
    end
    local v95 = p91:GetAttribute("Skills")
    local v96
    if type(v95) == "string" then
        v96 = table.find(string.split(v95, ","), p92) ~= nil
    else
        v96 = false
    end
    return v96
end
function v_u_26.susanooStageFor(p97)
    -- upvalues: (copy) v_u_26
    local v98 = typeof(p97) == "Instance" and p97:IsA("Player")
    if v98 then
        v98 = p97:GetAttribute("AdminSusanooStage")
    end
    if type(v98) == "number" and (v98 >= 1 and v98 <= 3) then
        return v98
    end
    local v99 = 1
    for _, v100 in v_u_26.SusanooStages.Order do
        local v101 = v_u_26.SusanooStages[v100]
        if v99 < v101.stage and v_u_26.susanooStageOwned(p97, v100) then
            v99 = v101.stage
        end
    end
    return v99
end
v_u_26.TailedBeast = {
    ["gap"] = { 2.2, 3.6 },
    ["attacks"] = {
        ["swipe"] = {},
        ["spikes"] = {},
        ["boulder"] = {},
        ["bullet"] = {},
        ["wave"] = {}
    },
    ["mode"] = {},
    ["giant"] = {
        ["claw"] = {}
    },
    ["half"] = {},
    ["moves"] = {
        ["SandCoffin"] = {},
        ["SandShield"] = {},
        ["SandHand"] = {},
        ["SandTsunami"] = {},
        ["SandSpikes"] = {},
        ["SandBurial"] = {},
        ["AirBullet"] = {},
        ["SandBoulder"] = {},
        ["TailedBeastBomb"] = {}
    },
    ["halfKit"] = {
        "SandCoffin",
        "SandShield",
        "SandHand",
        "SandTsunami",
        "SandSpikes",
        "SandBurial"
    },
    ["giantKit"] = { "AirBullet", "SandBoulder", "TailedBeastBomb" },
    ["bombTears"] = {}
}
function v_u_26.beastKit(p102)
    -- upvalues: (copy) v_u_26
    return p102:GetAttribute("Jinchuriki") ~= "OneTail" and {} or (p102:GetAttribute("BeastForm") and v_u_26.TailedBeast.giantKit or v_u_26.TailedBeast.halfKit)
end
function v_u_26.modeOf(p103)
    return p103 and p103:GetAttribute("Jinchuriki") == "OneTail" and "OneTail" or (p103 and p103:GetAttribute("EightGates") and "EightGates" or (p103 and p103:GetAttribute("SageKnown") and "Sage" or nil))
end
function v_u_26.modesOf(p104)
    -- upvalues: (copy) v_u_26
    local v105 = v_u_26.modeOf(p104)
    return v105 and { v105 } or {}
end
function v_u_26.oneModeWhy(p106, p107, p108)
    -- upvalues: (copy) v_u_26
    local v109 = v_u_26.modeOf(p106)
    if v109 and v109 ~= p107 then
        return (p108 and "They have " or "You have ") .. (v109 == "OneTail" and "the One-Tail" or (v109 == "EightGates" and "the Eight Gates" or "a Sage Mode")) .. ", and a ninja has only one mode"
    else
        return nil
    end
end
v_u_26.Sage = {
    ["name"] = {},
    ["giant"] = {
        ["rest"] = { 0.6, 1.2 }
    }
}
v_u_26.EightGates = {
    ["gates"] = {
        {},
        {},
        {},
        {},
        {},
        {},
        {},
        {}
    }
}
v_u_26.EightGates.finalSlot = 4
function v_u_26.gateFinalEntry()
    -- upvalues: (copy) v_u_26
    local v110 = #v_u_26.EightGates.gates
    for _, v111 in v_u_26.UniversalMoves do
        for v112, v113 in ipairs(v_u_26.ClanJutsu[v111] or {}) do
            local v114 = v113.gate
            if tonumber(v114) == v110 then
                return {
                    ["name"] = v111 .. v112,
                    ["element"] = v111,
                    ["idx"] = v112
                }
            end
        end
    end
    return nil
end
function v_u_26.gateFinalOpen(p115)
    -- upvalues: (copy) v_u_26
    local v116
    if p115 == nil then
        v116 = false
    else
        v116 = (tonumber(p115:GetAttribute("GateOpen")) or 0) >= #v_u_26.EightGates.gates
    end
    return v116
end
function v_u_26.gateLockedText()
    return "Locked \194\183 Need the Eight Gates trait"
end
v_u_26.EyeKits = {
    ["Pain"] = {
        "Devastation",
        "Push",
        "Pull",
        "SixPaths"
    },
    ["Madara"] = { "Limbo", "Meteor" },
    ["Sasuke"] = { "Swap", "Devastation" },
    ["Byakugan"] = { "Rotation", "Palms64" }
}
v_u_26.MangekyoTypes = {
    "Itachi",
    "Sasuke",
    "Shisui",
    "Obito"
}
v_u_26.Mangekyo = {
    ["Itachi"] = {
        ["powers"] = { "Amaterasu", "Tsukuyomi", "Susanoo" }
    },
    ["Sasuke"] = {
        ["powers"] = {
            "Amaterasu",
            "Kagutsuchi",
            "Swap",
            "Susanoo"
        }
    },
    ["Shisui"] = {
        ["powers"] = { "Kotoamatsukami", "BodyFlicker", "Susanoo" }
    },
    ["Obito"] = {
        ["powers"] = { "Kamui", "Susanoo" },
        ["realm"] = { "VoidArsenal", "ChainBind", "PhaseStrike" }
    }
}
function v_u_26.kamuiRealm(p117)
    -- upvalues: (copy) v_u_26
    if p117 and p117:GetAttribute("KamuiHost") == true then
        if (p117:GetAttribute("KamuiUntil") or 0) <= workspace:GetServerTimeNow() then
            return nil
        else
            return v_u_26.Mangekyo.Obito.realm
        end
    else
        return nil
    end
end
function v_u_26.eyeKit(p118, p119, p120)
    -- upvalues: (copy) v_u_26
    if p118 == "Sharingan" and (p119 or 0) >= 4 then
        return (v_u_26.Mangekyo[p120] or v_u_26.Mangekyo.Itachi).powers
    elseif p118 == "Rinnegan" then
        return v_u_26.EyeKits[p120 or "Pain"] or v_u_26.EyeKits.Pain
    else
        return p118 ~= "Byakugan" and {} or v_u_26.EyeKits.Byakugan
    end
end
function v_u_26.powerEye(p121, p122)
    -- upvalues: (copy) v_u_26
    if table.find(v_u_26.EyeKits.Byakugan, p121) then
        return "Byakugan"
    end
    for _, v123 in v_u_26.EyeKits do
        if v123 ~= v_u_26.EyeKits.Byakugan and table.find(v123, p121) then
            if p122 and not (v_u_26.inHead(p122, "Rinnegan") and table.find(v_u_26.eyeKit("Rinnegan", nil, p122:GetAttribute("RinneganType")), p121)) then
                for _, v124 in v_u_26.mangekyoOf(p122) do
                    if table.find(v_u_26.Mangekyo[v124].powers, p121) then
                        return "Sharingan"
                    end
                end
            end
            return "Rinnegan"
        end
    end
    return "Sharingan"
end
function v_u_26.hasStakes(p125)
    -- upvalues: (copy) v_u_26
    local v126 = v_u_26.inHead(p125, "Sharingan")
    if v126 then
        v126 = (p125:GetAttribute("Stage") or 0) >= 3
    end
    return v126
end
function v_u_26.tomoePower(p127)
    -- upvalues: (copy) v_u_26
    if not v_u_26.hasStakes(p127) then
        return nil
    end
    local v128 = p127:GetAttribute("Stage") >= 4 and (p127:GetAttribute("MangekyoType") or "Itachi") or false
    return v128 == "Itachi" and "Crows" or (v128 == "Shisui" and "ManyShisuis" or "Stakes")
end
v_u_26.SealedArm = {}
function v_u_26.armStage(_)
    return 0
end
function v_u_26.armIzanagi(p129)
    -- upvalues: (copy) v_u_26
    local v130
    if p129:GetAttribute("Arm") == "EyeArm" then
        v130 = (p129:GetAttribute("ArmStage") or 0) >= v_u_26.SealedArm.izanagiStage
    else
        v130 = false
    end
    return v130
end
function v_u_26.headEyes(p131)
    -- upvalues: (copy) v_u_26
    local v132 = {}
    for v133 in (p131:GetAttribute("EyesOwned") or ""):gmatch("[^,]+") do
        if v_u_26.Eyes[v133] and not table.find(v132, v133) then
            table.insert(v132, v133)
        end
    end
    local v134 = p131:GetAttribute("Eye")
    if #v132 == 0 and (v134 and v_u_26.Eyes[v134]) then
        v132[1] = v134
    end
    return v132
end
function v_u_26.inHead(p135, p136)
    -- upvalues: (copy) v_u_26
    return table.find(v_u_26.headEyes(p135), p136) ~= nil
end
function v_u_26.sharinganStage(p137)
    -- upvalues: (copy) v_u_26
    local v138 = v_u_26.inHead(p137, "Sharingan") and (p137:GetAttribute("Stage") or 0) or 0
    local v139 = v_u_26.armStage
    return math.max(v138, v139(p137))
end
function v_u_26.hasEye(p140, p141)
    -- upvalues: (copy) v_u_26
    local v142 = v_u_26.inHead(p140, p141)
    if not v142 then
        if p141 == "Sharingan" then
            v142 = v_u_26.armStage(p140) > 0
        else
            v142 = false
        end
    end
    return v142
end
function v_u_26.mangekyoOf(p143)
    -- upvalues: (copy) v_u_26
    local v144 = {}
    if v_u_26.inHead(p143, "Sharingan") and (p143:GetAttribute("Stage") or 0) >= 4 then
        local v145 = p143:GetAttribute("MangekyoType") or "Itachi"
        table.insert(v144, v145)
    end
    if v_u_26.armStage(p143) >= 4 then
        for v146 in (p143:GetAttribute("ArmEyeTypes") or "Itachi"):gmatch("[^,]+") do
            if v_u_26.Mangekyo[v146] and not table.find(v144, v146) then
                table.insert(v144, v146)
            end
        end
    end
    return v144
end
function v_u_26.kitOf(p147)
    -- upvalues: (copy) v_u_26
    local v148 = not v_u_26.inHead(p147, "Rinnegan") and {} or table.clone(v_u_26.eyeKit("Rinnegan", nil, p147:GetAttribute("RinneganType")))
    if v_u_26.inHead(p147, "Byakugan") then
        for _, v149 in v_u_26.EyeKits.Byakugan do
            table.insert(v148, v149)
        end
    end
    local v150 = v_u_26.tomoePower(p147)
    if v150 then
        table.insert(v148, v150)
    end
    for _, v151 in v_u_26.mangekyoOf(p147) do
        for _, v152 in v_u_26.Mangekyo[v151].powers do
            if not table.find(v148, v152) then
                table.insert(v148, v152)
            end
        end
    end
    return v148
end
function v_u_26.canFlash(p153)
    -- upvalues: (copy) v_u_26
    if v_u_26.hasEye(p153, "Rinnegan") and (not v_u_26.specialLocked(p153) and p153:GetAttribute("Clan") ~= "Otsutsuki") then
        return true
    end
    if (p153:GetAttribute("Susanoo") or 0) > 0 then
        return true
    end
    if v_u_26.movementOn and v_u_26.movementOn(p153, nil, "Flashstep") then
        return true
    end
    local v154
    if v_u_26.sharinganStage(p153) >= 3 then
        v154 = (p153:GetAttribute("EyeUntil") or 0) > workspace:GetServerTimeNow()
    else
        v154 = false
    end
    return v154
end
function v_u_26.ownedEyePowers(p155)
    -- upvalues: (copy) v_u_26
    local v156 = {}
    if v_u_26.inHead(p155, "Rinnegan") then
        for _, v157 in v_u_26.eyeKit("Rinnegan", nil, p155:GetAttribute("RinneganType")) do
            if not table.find(v156, v157) then
                table.insert(v156, v157)
            end
        end
    end
    if v_u_26.inHead(p155, "Byakugan") then
        for _, v158 in v_u_26.EyeKits.Byakugan do
            if not table.find(v156, v158) then
                table.insert(v156, v158)
            end
        end
    end
    local v159 = v_u_26.tomoePower(p155)
    if v159 and not table.find(v156, v159) then
        table.insert(v156, v159)
    end
    if v_u_26.inHead(p155, "Sharingan") and (p155:GetAttribute("Stage") or 0) >= 4 then
        for _, v160 in (v_u_26.Mangekyo[p155:GetAttribute("MangekyoType")] or v_u_26.Mangekyo.Itachi).powers do
            if not table.find(v156, v160) then
                table.insert(v156, v160)
            end
        end
    end
    if 4 <= 0 then
        for v161 in (p155:GetAttribute("ArmEyeTypes") or "Itachi"):gmatch("[^,]+") do
            local v162 = v_u_26.Mangekyo[v161]
            if v162 then
                for _, v163 in v162.powers do
                    if not table.find(v156, v163) then
                        table.insert(v156, v163)
                    end
                end
            end
        end
    end
    if (p155:GetAttribute("ArmStage") or 0) >= v_u_26.SealedArm.izanagiStage and not table.find(v156, "Izanagi") then
        table.insert(v156, "Izanagi")
    end
    return v156
end
function v_u_26.inGiantForm(p164)
    local v165
    if p164 == nil or p164:GetAttribute("BeastForm") ~= true then
        v165 = false
    else
        v165 = p164:GetAttribute("Jinchuriki") == "OneTail"
    end
    return v165
end
function v_u_26.parseLoadoutName(p166, p167)
    -- upvalues: (copy) v_u_26
    if type(p166) ~= "string" or #p166 > 32 then
        return nil
    end
    local v168 = p166:match("^%s*(.-)%s*$")
    local v169 = p167 and (v168 == "Copy" or (v168 == "Stakes" or (v168 == "Crows" or v168 == "ManyShisuis"))) and (v_u_26.tomoePower(p167) or "Stakes") or v168
    local v170 = v169 == "Copy" and "Stakes" or v169
    if v170 == "Izanagi" or v_u_26.EyePowers[v170] then
        return {
            ["name"] = v170
        }
    end
    if table.find(v_u_26.TailedBeast.halfKit, v170) then
        return {
            ["name"] = v170
        }
    end
    local v171, v172 = v170:match("^(%a+)(%d+)$")
    local v173 = tonumber(v172)
    if not (v171 and (v173 and v_u_26.jutsuSpec(v171, v173))) then
        return nil
    end
    if v_u_26.isRemovedMove(v171, v173) then
        return nil
    end
    if not table.find(v_u_26.Elements, v171) then
        if not v_u_26.isClanMove(v171) then
            return nil
        end
        if v_u_26.isSageMove(v171) then
            return p167 and v_u_26.sageSet(p167) == v171 and {
                ["name"] = v171 .. v173,
                ["element"] = v171,
                ["idx"] = v173
            } or nil
        end
        if p167 and (p167:GetAttribute("Clan") ~= v171 and not (v_u_26.allPowers(p167) or v_u_26.isUniversalMove(v171))) then
            return nil
        end
    end
    return {
        ["name"] = v171 .. v173,
        ["element"] = v171,
        ["idx"] = v173
    }
end
local v_u_174 = nil
local function v_u_179()
    -- upvalues: (ref) v_u_174
    if v_u_174 then
        return v_u_174
    end
    local v175 = script.Parent
    if v175 then
        v175 = v175:FindFirstChild("Names")
    end
    if v175 and v175:IsA("ModuleScript") then
        local v176 = require
        local v177, v178 = pcall(v176, v175)
        if v177 and type(v178) == "table" then
            v_u_174 = v178
        end
    end
    return v_u_174
end
function v_u_26.allPowers(p180, p181)
    local v182 = p181 ~= nil or p180 and game:GetService("Players"):GetPlayerFromCharacter(p180) or nil
    local v183 = typeof(v182) == "Instance" and v182:IsA("Player")
    if v183 then
        v183 = v182:GetAttribute("AdminAllPowers") == true
    end
    return v183
end
v_u_26.AntiCheat = {}
v_u_26.TrueMovesAdminOnly = false
function v_u_26.trueMoveOwned(p184, p185, p186)
    -- upvalues: (copy) v_u_26
    if v_u_26.allPowers(p184, p186) then
        return true
    end
    if v_u_26.TrueMovesAdminOnly then
        if p186 == nil then
            if p184 then
                p186 = game:GetService("Players"):GetPlayerFromCharacter(p184) or nil
            else
                p186 = nil
            end
        end
        local v187
        if typeof(p186) == "Instance" and (p186:GetAttribute("AdminTrueMoves") == true and p184 ~= nil) then
            v187 = p184:GetAttribute("Clan") == p185
        else
            v187 = false
        end
        return v187
    end
    if p186 == nil then
        if p184 then
            p186 = game:GetService("Players"):GetPlayerFromCharacter(p184) or nil
        else
            p186 = nil
        end
    end
    if typeof(p186) == "Instance" and (p186:GetAttribute("AdminTrueMoves") == true and (p184 ~= nil and p184:GetAttribute("Clan") == p185)) then
        return true
    end
    local v188
    if p184 == nil or p184:GetAttribute("Clan") ~= p185 then
        v188 = false
    else
        v188 = p184:GetAttribute("TrueClan") == true
    end
    return v188
end
function v_u_26.trueLockedText(p189)
    -- upvalues: (copy) v_u_179
    local v190 = v_u_179()
    local v191 = "Locked \194\183 Need True "
    if v190 and v190.Clan then
        p189 = v190.Clan[p189] or p189
    end
    return v191 .. tostring(p189)
end
v_u_26.ClanRevealAge = 15
v_u_26.HiddenClan = "???"
function v_u_26.clanHidden(p192)
    -- upvalues: (copy) v_u_26
    if p192 then
        p192 = tonumber(p192:GetAttribute("Age"))
    end
    local v193
    if p192 == nil then
        v193 = false
    else
        v193 = p192 < v_u_26.ClanRevealAge
    end
    return v193
end
function v_u_26.specialLocked(p194, p195)
    -- upvalues: (copy) v_u_26
    local v196 = v_u_26.clanHidden(p194)
    if v196 then
        v196 = not v_u_26.allPowers(p194, p195)
    end
    return v196
end
v_u_26.SpecialAtText = "Your clan and its Special powers show at 15"
function v_u_26.canFly(p197, p198)
    -- upvalues: (copy) v_u_26
    local v199
    if p197 == nil or p197:GetAttribute("Clan") ~= "Otsutsuki" then
        v199 = false
    else
        v199 = not v_u_26.specialLocked(p197, p198)
    end
    return v199
end
v_u_26.Movement = {
    ["Order"] = { "Dash", "Flashstep", "FlashChain" },
    ["Dash"] = {},
    ["Flashstep"] = {},
    ["FlashChain"] = {}
}
function v_u_26.movementOwned(p200, p201)
    -- upvalues: (copy) v_u_26
    local v202 = v_u_26.Movement[p201]
    if not v202 then
        return false
    end
    if (v202.cost or 0) <= 0 then
        return true
    end
    if typeof(p200) ~= "Instance" or not p200:IsA("Player") then
        return false
    end
    local v203 = v_u_26.Progression
    if type(v203) == "table" and v203.Enabled == false then
        return true
    end
    if p200:GetAttribute("AdminAllPowers") == true then
        return true
    end
    local v204 = p200:GetAttribute("Skills")
    local v205
    if type(v204) == "string" then
        v205 = table.find(string.split(v204, ","), p201) ~= nil
    else
        v205 = false
    end
    return v205
end
function v_u_26.movementOn(p206, p207, p208)
    -- upvalues: (copy) v_u_26
    if not p206 then
        return false
    end
    if p207 == nil then
        p207 = p206 and game:GetService("Players"):GetPlayerFromCharacter(p206) or nil
    end
    return v_u_26.movementOwned(p207, p208)
end
function v_u_26.canChain(p209, p210)
    -- upvalues: (copy) v_u_26
    if v_u_26.movementOn(p209, p210, "FlashChain") then
        if (p209:GetAttribute("Susanoo") or 0) > 0 or p209:GetAttribute("WoodGolem") then
            return false
        else
            return (p209:GetAttribute("CombatUntil") or 0) <= workspace:GetServerTimeNow()
        end
    else
        return false
    end
end
function v_u_26.chainCharges(p211, p212, p213)
    -- upvalues: (copy) v_u_26
    local v214 = v_u_26.Movement.FlashChain
    if type(p211) == "number" and type(p212) == "number" then
        if p211 < v214.charges and p212 <= p213 then
            local v215 = (p213 - p212) / v214.recharge
            local v216 = math.floor(v215) + 1
            p211 = p211 + v216
            p212 = p212 + v216 * v214.recharge
        end
        if v214.charges <= p211 then
            return v214.charges, p213
        else
            return p211, p212
        end
    else
        return v214.charges, p213
    end
end
v_u_26.Announce = {}
function v_u_26.announceWait(p217)
    -- upvalues: (copy) v_u_26
    if p217 then
        p217 = p217:GetAttribute("AnnouncedAt")
    end
    local v218
    if p217 then
        local v219 = v_u_26.Announce.wait - (workspace:GetServerTimeNow() - p217)
        v218 = math.max(0, v219) or 0
    else
        v218 = 0
    end
    return v218
end
v_u_26.AnbuOrder = {}
v_u_26.KageCall = {}
function v_u_26.anbuOrderWait(p220)
    -- upvalues: (copy) v_u_26
    if p220 then
        p220 = p220:GetAttribute("AnbuToldAt")
    end
    local v221
    if p220 then
        local v222 = v_u_26.AnbuOrder.wait - (workspace:GetServerTimeNow() - p220)
        v221 = math.max(0, v222) or 0
    else
        v221 = 0
    end
    return v221
end
function v_u_26.kageCallWait(p223)
    -- upvalues: (copy) v_u_26
    if p223 then
        p223 = p223:GetAttribute("KageCalledAt")
    end
    local v224
    if p223 then
        local v225 = v_u_26.KageCall.wait - (workspace:GetServerTimeNow() - p223)
        v224 = math.max(0, v225) or 0
    else
        v224 = 0
    end
    return v224
end
v_u_26.ElementAges = {
    5,
    15,
    15,
    15,
    15
}
v_u_26.JutsuSlotAges = {
    5,
    15,
    15,
    15
}
function v_u_26.slotLock(p226, p227, p228)
    -- upvalues: (copy) v_u_26
    local v229 = tonumber(p227)
    if p226 and (v229 and not v_u_26.allPowers(p226, p228)) then
        local v230 = v_u_26.JutsuSlotAges[v229]
        local v231 = tonumber(p226:GetAttribute("Age"))
        if v230 and v231 then
            return v231 < v230 and ("Locked until %d"):format(v230) or nil
        else
            return nil
        end
    else
        return nil
    end
end
v_u_26.ElementCount = 3
function v_u_26.rollElements(p232)
    -- upvalues: (copy) v_u_26
    local v233 = table.clone(v_u_26.Elements)
    for v234 = #v233, 2, -1 do
        local v235 = p232:NextInteger(1, v234)
        local v236 = v233[v235]
        local v237 = v233[v234]
        v233[v234] = v236
        v233[v235] = v237
    end
    return v233
end
function v_u_26.elementOrder(p238, p239, p240)
    -- upvalues: (copy) v_u_26
    local v241 = {}
    if table.find(v_u_26.Elements, p238) then
        table.insert(v241, p238)
    end
    for _, v242 in type(p239) == "table" and p239 and p239 or {} do
        if table.find(v_u_26.Elements, v242) and not table.find(v241, v242) then
            table.insert(v241, v242)
        end
    end
    while #v241 > (p240 and 5 or v_u_26.ElementCount) do
        table.remove(v241)
    end
    return v241
end
function v_u_26.elementLock(p243, p244, p245)
    -- upvalues: (copy) v_u_26
    if not p243 or (not table.find(v_u_26.Elements, p244) or v_u_26.allPowers(p243, p245)) then
        return nil
    end
    if p243:GetAttribute("EightGates") then
        return "No ninjutsu"
    end
    local v246 = tonumber(p243:GetAttribute("Age"))
    local v247 = p243:GetAttribute("Elements")
    if not v246 or (type(v247) ~= "string" or v247 == "") then
        return nil
    end
    local v248 = table.find(string.split(v247, ","), p244)
    if not v248 then
        return "Not your element"
    end
    local v249 = v_u_26.ElementAges[v248] or 0
    return v246 < v249 and ("Locked until %d"):format(v249) or nil
end
local v_u_250 = nil
local v_u_251 = {}
function v_u_26.jutsuOwned(p252, p253, p254, p255)
    -- upvalues: (copy) v_u_26, (ref) v_u_250, (ref) v_u_251
    local v256 = v_u_26.Progression
    if type(v256) ~= "table" or (v256.Enabled == false or p252 == nil) then
        return true
    end
    if not table.find(v_u_26.Elements, p253) then
        return true
    end
    if typeof(p252) ~= "Instance" or not p252:IsA("Player") then
        return true
    end
    if p252:GetAttribute("AdminAllPowers") == true then
        return true
    end
    if p252.Character and p252.Character:GetAttribute("EightGates") then
        return false
    end
    local v257 = tonumber(p254)
    if not v257 then
        return false
    end
    if p253 == p255 and table.find(v256.FreeStarters or {}, v257) then
        return true
    end
    if p253 ~= p255 and p252.Character then
        if v_u_26.elementLock(p252.Character, p253, p252) then
            return false
        end
        if v257 == 1 then
            return true
        end
    end
    local v258 = p252:GetAttribute("Skills")
    if type(v258) ~= "string" or v258 == "" then
        return false
    end
    if v258 ~= v_u_250 then
        v_u_250 = v258
        v_u_251 = {}
        for v259 in v258:gmatch("[^,]+") do
            v_u_251[v259] = true
        end
    end
    return v_u_251[p253 .. v257] == true
end
function v_u_26.loadoutChoices(p_u_260, p_u_261)
    -- upvalues: (copy) v_u_179, (copy) v_u_26
    local v_u_262 = {}
    if not p_u_260 then
        return v_u_262
    end
    if p_u_261 == nil then
        if p_u_260 then
            p_u_261 = game:GetService("Players"):GetPlayerFromCharacter(p_u_260) or nil
        else
            p_u_261 = nil
        end
    end
    local v263 = p_u_260:GetAttribute("Element")
    local v_u_264 = v_u_179()
    for _, v265 in v_u_26.Elements do
        local v266
        if v_u_264 and v_u_264.Element then
            v266 = v_u_264.Element[v265] or v265
        else
            v266 = v265
        end
        for v267 in ipairs(v_u_26.Jutsu[v265] or {}) do
            if v_u_26.jutsuOwned(p_u_261, v265, v267, v263) then
                local v268 = v_u_264 and v_u_264.jutsuName(v265, v267) or v265 .. v267
                local v269 = {
                    ["name"] = v265 .. v267,
                    ["label"] = v268,
                    ["group"] = v266
                }
                table.insert(v_u_262, v269)
            end
        end
    end
    local v_u_270 = p_u_260:GetAttribute("EightGates") == true
    local function v281()
        -- upvalues: (ref) v_u_26, (copy) p_u_260, (ref) p_u_261, (copy) v_u_264, (copy) v_u_270, (copy) v_u_262
        if v_u_26.taijutsuOpen(p_u_260, p_u_261) then
            local v271 = v_u_26.allPowers(p_u_260, p_u_261)
            local v272 = #v_u_26.EightGates.gates
            for _, v273 in v_u_26.UniversalMoves do
                local v274
                if v_u_264 and v_u_264.Clan then
                    v274 = v_u_264.Clan[v273] or v273
                else
                    v274 = v273
                end
                for v275, v276 in ipairs(v_u_26.ClanJutsu[v273] or {}) do
                    local v277 = v276.gate
                    local v278 = tonumber(v277)
                    if not v278 or v271 and not v_u_270 or v_u_270 and (v278 < v272 or v_u_26.gateFinalOpen(p_u_260)) then
                        local v279 = v_u_262
                        local v280 = {
                            ["name"] = v273 .. v275,
                            ["label"] = v276.name or v273 .. v275,
                            ["group"] = v274
                        }
                        table.insert(v279, v280)
                    end
                end
            end
        end
    end
    if v_u_270 then
        v281()
    end
    if v_u_26.specialLocked(p_u_260, p_u_261) then
        return v_u_262
    end
    if not v_u_270 then
        v281()
    end
    local v282 = p_u_260:GetAttribute("Clan")
    local v283 = { v282 }
    if v_u_26.allPowers(p_u_260, p_u_261) then
        for _, v284 in v_u_26.ClanMoveClans do
            if v284 ~= v282 then
                table.insert(v283, v284)
            end
        end
    end
    for _, v285 in v283 do
        local v286 = v_u_26.ClanJutsu[v285]
        if v286 then
            local v287
            if v_u_264 and v_u_264.Clan then
                v287 = v_u_264.Clan[v285] or v285
            else
                v287 = v285
            end
            local v288 = v287 .. " clan"
            local v289 = v_u_26.trueMoveOwned(p_u_260, v285, p_u_261)
            for v290, v291 in ipairs(v286) do
                if (v289 or not v291.trueOnly) and not v291.removed then
                    local v292 = {
                        ["name"] = v285 .. v290,
                        ["label"] = v291.name or v285 .. v290,
                        ["group"] = v288
                    }
                    table.insert(v_u_262, v292)
                end
            end
        end
    end
    for _, v295 in v_u_26.ownedEyePowers(p_u_260) do
        local v294 = {
            ["name"] = v295
        }
        if v_u_264 and v_u_264.EyePower then
            local v295 = v_u_264.EyePower[v295] or v295
        end
        v294.label = v295
        table.insert(v_u_262, v294)
    end
    local v296
    if p_u_260:GetAttribute("Jinchuriki") == "OneTail" then
        v296 = true
    else
        local v297 = game:GetService("Players"):GetPlayerFromCharacter(p_u_260)
        if v297 == nil then
            v296 = false
        else
            v296 = v297:GetAttribute("Jinchuriki") == "OneTail"
        end
    end
    if v296 then
        for _, v300 in v_u_26.TailedBeast.halfKit do
            local v299 = {
                ["name"] = v300
            }
            if v_u_264 and v_u_264.EyePower then
                local v300 = v_u_264.EyePower[v300] or v300
            end
            v299.label = v300
            table.insert(v_u_262, v299)
        end
    end
    return v_u_262
end
function v_u_26.isEyeOverlay(p301)
    local v302
    if type(p301) == "table" and p301.kind == "eye" then
        v302 = p301.name ~= "Izanagi"
    else
        v302 = false
    end
    return v302
end
function v_u_26.eyeOverlayActive(p303, p304)
    -- upvalues: (copy) v_u_26
    if p303 and v_u_26.isEyeOverlay(p304) then
        local v305 = workspace:GetServerTimeNow()
        local v306 = v_u_26.powerEye(p304.name, p303)
        local v307 = p303:GetAttribute("EyeUntil") or 0
        local v308 = p303:GetAttribute(v306 .. "ActiveUntil")
        if v307 <= v305 or v308 ~= nil and v308 <= v305 then
            return false, "Activate eye"
        else
            local v309 = p304.name
            if v309 == "Izanagi" then
                if v_u_26.armIzanagi(p303) then
                    return true
                end
            else
                if table.find(v_u_26.kitOf(p303), v309) then
                    return true
                end
                if table.find(v_u_26.kamuiRealm(p303) or {}, v309) then
                    return true
                end
            end
            if table.find(v_u_26.ownedEyePowers(p303), v309) then
                return false, "Wear the arm"
            else
                return false, "Eye lost"
            end
        end
    else
        return false
    end
end
function v_u_26.moveEyeOn(p310, p311, p312, p313)
    -- upvalues: (copy) v_u_26
    if p311 then
        p311 = v_u_26.ClanJutsu[p311]
    end
    if p311 then
        p311 = p311[tonumber(p312) or 0]
    end
    if p311 then
        p311 = p311.eye
    end
    if p311 and not v_u_26.allPowers(p310, p313) then
        if p310 and v_u_26.inHead(p310, p311) then
            local v314 = workspace:GetServerTimeNow()
            local v315 = p310:GetAttribute(p311 .. "ActiveUntil")
            if (p310:GetAttribute("EyeUntil") or 0) <= v314 or v315 ~= nil and v315 <= v314 then
                return false, "Activate eye"
            else
                return true
            end
        else
            return false, "Needs " .. tostring(p311)
        end
    else
        return true
    end
end
function v_u_26.entryUsable(p316, p317, p318, p319)
    -- upvalues: (copy) v_u_26
    if p316 and type(p317) == "table" then
        if p317.kind == "jutsu" and v_u_26.isSageMove(p317.element) then
            if v_u_26.sageSet(p316) == p317.element then
                return true
            else
                return false, "Sage Mode only"
            end
        else
            if p319 then
                local v320 = v_u_26.slotLock(p316, p319, p318)
                if v320 and (p317.kind ~= "jutsu" or (not v_u_26.gateFinalOpen(p316) or v_u_26.gateMove(p317.element, p317.idx) ~= #v_u_26.EightGates.gates)) then
                    return false, v320
                end
            end
            if p317.kind == "jutsu" and not v_u_26.isClanMove(p317.element) or (not v_u_26.specialLocked(p316, p318) or v_u_26.isUniversalMove(p317.element) and p316:GetAttribute("EightGates")) then
                if p317.kind == "jutsu" then
                    if v_u_26.isUniversalMove(p317.element) and not v_u_26.taijutsuOpen(p316, p318) then
                        return false, "Admin only"
                    elseif v_u_26.isClanMove(p317.element) and (p316:GetAttribute("Clan") ~= p317.element and not (v_u_26.allPowers(p316, p318) or v_u_26.isUniversalMove(p317.element))) then
                        return false, "Other clan"
                    else
                        local v321 = v_u_26.gateMove(p317.element, p317.idx)
                        local v322 = p316:GetAttribute("EightGates") == true
                        if v321 and (v322 or not v_u_26.allPowers(p316, p318)) then
                            if not v322 then
                                return false, v_u_26.gateLockedText()
                            end
                            if #v_u_26.EightGates.gates <= v321 and not v_u_26.gateFinalOpen(p316) then
                                return false, ("Gate %d"):format(v321)
                            end
                        end
                        if v_u_26.isRemovedMove(p317.element, p317.idx) then
                            return false, "Removed"
                        elseif v_u_26.isTrueMove(p317.element, p317.idx) and not v_u_26.trueMoveOwned(p316, p317.element, p318) then
                            return false, v_u_26.trueLockedText(p317.element)
                        else
                            local v323, v324 = v_u_26.moveEyeOn(p316, p317.element, p317.idx, p318)
                            if v323 then
                                local v325 = v_u_26.elementLock(p316, p317.element, p318)
                                if v325 then
                                    return false, v325
                                else
                                    local v326 = v_u_26.jutsuOwned
                                    if not p318 then
                                        if p316 then
                                            p318 = game:GetService("Players"):GetPlayerFromCharacter(p316) or nil
                                        else
                                            p318 = nil
                                        end
                                    end
                                    if v326(p318, p317.element, p317.idx, p316:GetAttribute("Element")) then
                                        return true
                                    else
                                        return false, "Locked"
                                    end
                                end
                            else
                                return false, v324
                            end
                        end
                    end
                elseif p317.kind == "beast" then
                    local v327
                    if p316:GetAttribute("Jinchuriki") == "OneTail" then
                        v327 = true
                    else
                        local v328 = game:GetService("Players"):GetPlayerFromCharacter(p316)
                        if v328 == nil then
                            v327 = false
                        else
                            v327 = v328:GetAttribute("Jinchuriki") == "OneTail"
                        end
                    end
                    if v327 then
                        return true
                    else
                        return false, "Not the host"
                    end
                elseif p317.name == "Izanagi" then
                    if v_u_26.armIzanagi(p316) then
                        return true
                    else
                        local v329 = false
                        if p316:GetAttribute("Arm") == "EyeArm" then
                            return v329, "Needs a 3 tomoe eye in the arm"
                        else
                            return v329, "Wear the sealed arm"
                        end
                    end
                else
                    local v330, v331 = v_u_26.eyeOverlayActive(p316, p317)
                    if v330 then
                        return true
                    else
                        return false, v331
                    end
                end
            else
                return false, "At 15"
            end
        end
    else
        return false, nil
    end
end
v_u_26.SixPaths = {
    ["Order"] = {
        "Deva",
        "Asura",
        "Animal",
        "Preta",
        "Human",
        "Naraka"
    },
    ["Slots"] = {},
    ["Hair"] = {},
    ["Height"] = {},
    ["Robe"] = Color3.fromRGB(24, 24, 30),
    ["Skin"] = Color3.fromRGB(240, 210, 185),
    ["Deva"] = {},
    ["Asura"] = {},
    ["Animal"] = {},
    ["Preta"] = {},
    ["Human"] = {},
    ["Naraka"] = {},
    ["Assist"] = {}
}
v_u_26.SixPaths.Orders = { "Deva", "Asura", "Preta" }
v_u_26.SixPaths.Manual = false
v_u_26.SixPaths.Element = {}
v_u_26.SixPaths.Fight = {
    ["beside"] = { 7, 10 },
    ["Order"] = {
        "Asura",
        "Deva",
        "Preta",
        "Human",
        "Animal",
        "Naraka"
    },
    ["cast"] = { 3.5, 5.5 },
    ["back"] = { 14, 26 },
    ["Moves"] = {
        ["Fire"] = { 1, 7, 6 },
        ["Water"] = { 1, 4, 7 },
        ["Wind"] = { 1, 8, 6 },
        ["Earth"] = { 1, 9, 8 },
        ["Lightning"] = {
            5,
            2,
            9,
            4
        }
    }
}
v_u_26.Dummies = {}
v_u_26.AICharge = {}
v_u_26.HairBoy = {
    18555727827,
    74833836590761,
    98880836051954,
    81242894063126,
    87507910816076,
    17885240289,
    119763464163364,
    125334264981793,
    76941251058734
}
v_u_26.HairGirl = {
    112151677996606,
    140098630431791,
    92294409038081,
    113847329475287,
    74456774114586,
    112339962369931,
    106313193476210,
    94178208808326,
    81944438036701,
    107614140310536
}
v_u_26.Hair = table.clone(v_u_26.HairBoy)
table.move(v_u_26.HairGirl, 1, #v_u_26.HairGirl, #v_u_26.Hair + 1, v_u_26.Hair)
local v_u_332 = { 98880836051954, 125334264981793 }
local v_u_333 = { 112151677996606 }
local v_u_334 = { 98880836051954, 125334264981793, 112151677996606 }
local v335 = {
    12771379988,
    15491427839,
    105457404234077,
    17750350394,
    128280794941234,
    99303586986035,
    117879284859863,
    107646760956838,
    5164439083
}
for _, v336 in { v_u_332, v_u_333, v_u_334 } do
    table.move(v335, 1, #v335, #v336 + 1, v336)
end
v_u_26.BlackHairstyles = v335
local v_u_337 = {}
for _, v338 in v335 do
    v_u_337[v338] = true
end
function v_u_26.isBlackHair(p339)
    -- upvalues: (copy) v_u_337
    return v_u_337[tonumber(p339) or 0] == true
end
function v_u_26.hairFor(p340, p341)
    -- upvalues: (copy) v_u_333, (copy) v_u_332, (copy) v_u_334, (copy) v_u_26
    if p341 then
        return p340 == "Girl" and v_u_333 or (p340 == "Boy" and v_u_332 or v_u_334)
    else
        return p340 == "Girl" and v_u_26.HairGirl or (p340 == "Boy" and v_u_26.HairBoy or v_u_26.Hair)
    end
end
v_u_26.MenuHair = 112151677996606
v_u_26.SkinRamp = {
    "f5cdaa",
    "eab892",
    "cc8e69",
    "a0694b",
    "7c5037"
}
v_u_26.SkinKeep = 0.5
v_u_26.SkinShift = 0.08
function v_u_26.childSkin(p342, p343)
    -- upvalues: (copy) v_u_26
    local v344 = Color3.fromHex
    local v345 = tostring(p342)
    local v346, v347 = pcall(v344, v345)
    if not v346 then
        return nil
    end
    local v348 = p343 or Random.new()
    if v348:NextNumber() < v_u_26.SkinKeep then
        return v347:ToHex()
    end
    local v349 = {}
    for v350, v351 in v_u_26.SkinRamp do
        local v352 = Color3.fromHex(v351)
        local v353 = v352.R
        local v354 = v352.G
        local v355 = v352.B
        v349[v350] = Vector3.new(v353, v354, v355)
    end
    local v356 = v347.R
    local v357 = v347.G
    local v358 = v347.B
    local v359 = Vector3.new(v356, v357, v358)
    local v360 = (1 / 0)
    local v361 = 0
    for v362 = 1, #v349 - 1 do
        local v363 = v349[v362]
        local v364 = v349[v362 + 1] - v363
        local v365 = (v359 - v363):Dot(v364) / v364:Dot(v364)
        local v366 = math.clamp(v365, 0, 1)
        local v367 = (v363 + v364 * v366 - v359).Magnitude
        if v367 < v360 then
            v361 = (v362 - 1 + v366) / (#v349 - 1)
            v360 = v367
        end
    end
    local v368 = v361 + v348:NextNumber(-1, 1) * v_u_26.SkinShift
    local v369 = math.clamp(v368, 0, 1) * (#v349 - 1)
    local v370 = math.floor(v369) + 1
    local v371 = #v349 - 1
    local v372 = math.min(v370, v371)
    local v373 = v349[v372]:Lerp(v349[v372 + 1], v369 - (v372 - 1))
    return Color3.new(v373.X, v373.Y, v373.Z):ToHex()
end
v_u_26.Save = {}
v_u_26.Reanimation = {}
v_u_26.ArenaSize = 300
v_u_26.SpawnHeight = 6
v_u_26.PassiveXP = {}
v_u_26.Progression = {
    ["FreeStarters"] = {
        1,
        2,
        3,
        4
    },
    ["Cost"] = {
        0,
        15,
        30,
        50,
        80,
        150,
        250
    },
    ["XP"] = {}
}
v_u_26.TeamKillAge = 25
v_u_26.TeamKillMinAge = 16
v_u_26.TeamKillLines = {}
v_u_26.VillageElderAge = 25
v_u_26.RogueMinAge = 25
v_u_26.RogueWait = 600
function v_u_26.rogueWait(p374)
    if p374 then
        p374 = p374:GetAttribute("RogueFrom")
    end
    local v375 = tonumber(p374)
    local v376
    if v375 then
        local v377 = v375 - workspace:GetServerTimeNow()
        local v378 = math.ceil(v377)
        v376 = math.max(0, v378) or 0
    else
        v376 = 0
    end
    return v376
end
function v_u_26.rogueWaitText(p379)
    local v380 = p379 / 60
    return ("You can go rogue in %d:%02d."):format(math.floor(v380), p379 % 60)
end
v_u_26.RogueNeverUnder = 15
function v_u_26.teamKillOn(p381)
    -- upvalues: (copy) v_u_26
    if p381 then
        local v382 = game:GetService("Players"):GetPlayerFromCharacter(p381)
        local v383
        if v382 then
            v383 = v382:GetAttribute("TeamKill") == true
        elseif p381:GetAttribute("VillageDummy") == true then
            v383 = p381:GetAttribute("TeamKill") == true
        else
            v383 = false
        end
        if v383 then
            return (tonumber(p381:GetAttribute("Age")) or 0) >= v_u_26.TeamKillMinAge
        else
            return false
        end
    else
        return false
    end
end
function v_u_26.teamFairGame(p384)
    -- upvalues: (copy) v_u_26
    if not p384 then
        return false
    end
    if v_u_26.traitor(p384) then
        return true
    end
    local v385 = p384:GetAttribute("TeamAttackUntil")
    if type(v385) == "number" and workspace:GetServerTimeNow() < v385 then
        return true
    end
    local v386
    if p384:GetAttribute("Knocked") == true then
        v386 = p384:GetAttribute("TeamLawful") == true
    else
        v386 = false
    end
    return v386
end
function v_u_26.dueling(p387, p388)
    if p387 then
        p387 = p387:GetAttribute("Duel")
    end
    local v389
    if p387 == nil or p388 == nil then
        v389 = false
    else
        v389 = p387 == p388:GetAttribute("Duel")
    end
    return v389
end
function v_u_26.villageAgeProtected(p390, p391)
    -- upvalues: (copy) v_u_26
    if v_u_26.dueling(p390, p391) then
        return false
    end
    local v392 = v_u_26.teamKillOn(p390)
    if v392 then
        v392 = v_u_26.teamKillOn(p391)
    end
    return not v392
end
v_u_26.TeamKill = {}
function v_u_26.traitor(p393)
    if p393 then
        p393 = p393:GetAttribute("TraitorUntil")
    end
    local v394
    if type(p393) == "number" then
        v394 = workspace:GetServerTimeNow() < p393
    else
        v394 = false
    end
    return v394
end
local v_u_395 = {}
function v_u_26.peaceKey(p396, p397)
    -- upvalues: (copy) v_u_395
    if p397 < p396 then
        local v398 = p397
        p397 = p396
        p396 = v398
    end
    local v399 = p396 * 16 + p397
    local v400 = v_u_395[v399]
    if not v400 then
        v400 = ("Peace_%d_%d"):format(p396, p397)
        v_u_395[v399] = v400
    end
    return v400
end
function v_u_26.peaceOfferKey(p401, p402)
    return ("PeaceOffer_%d_%d"):format(p401, p402)
end
function v_u_26.villagesAtPeace(p403, p404)
    -- upvalues: (copy) v_u_26
    if type(p403) == "number" and (type(p404) == "number" and (p403 >= 1 and (p404 >= 1 and p403 ~= p404))) then
        return workspace:GetAttribute(v_u_26.peaceKey(p403, p404)) ~= nil
    else
        return false
    end
end
function v_u_26.atPeace(p405, p406)
    -- upvalues: (copy) v_u_26
    if p405 and (p406 and not (workspace:GetAttribute("OwnerArenaActive") or v_u_26.dueling(p405, p406))) then
        return v_u_26.villagesAtPeace(p405:GetAttribute("Village"), p406:GetAttribute("Village"))
    else
        return false
    end
end
function v_u_26.teamName(p407)
    for _, v408 in game:GetService("Teams"):GetTeams() do
        if v408:GetAttribute("Slot") == p407 then
            return v408.Name
        end
    end
    return "Village " .. tostring(p407)
end
v_u_26.OutOfRangeLine = "Out of range"
v_u_26.PlayerAttackAge = 15
v_u_26.TooYoungLines = {}
function v_u_26.tooYoungToFight(p409, p410, p411, p412)
    -- upvalues: (copy) v_u_26
    if v_u_26.dueling(p409, p410) then
        return nil
    end
    local v413
    if p409 then
        v413 = p409:GetAttribute("Village")
    else
        v413 = p409
    end
    if type(v413) == "number" and v413 > 0 then
        local v414
        if p410 then
            v414 = p410:GetAttribute("Village")
        else
            v414 = p410
        end
        if v413 == v414 then
            local v415
            if p409 then
                v415 = p409:GetAttribute("Age")
            else
                v415 = p409
            end
            local v416
            if type(v415) == "number" then
                v416 = v415 < v_u_26.PlayerAttackAge
            else
                v416 = false
            end
            local v417
            if p410 then
                v417 = p410:GetAttribute("Age")
            else
                v417 = p410
            end
            local v418
            if type(v417) == "number" then
                v418 = v417 < v_u_26.PlayerAttackAge
            else
                v418 = false
            end
            if v416 == v418 then
                return nil
            end
            if p411 then
                p409 = p411
            elseif p409 then
                p409 = p409:GetAttribute("Clan")
            end
            if p409 ~= nil then
                if p412 then
                    p410 = p412
                elseif p410 then
                    p410 = p410:GetAttribute("Clan")
                end
                if p409 == p410 then
                    return v416 and "self" or "target"
                end
            end
            return nil
        end
    end
    return nil
end
v_u_26.Harvest = {
    ["Hits"] = {},
    ["Giant"] = {},
    ["Regrow"] = {
        ["Planted"] = {}
    },
    ["Tools"] = {
        ["Axe"] = {},
        ["Pickaxe"] = {},
        ["IronAxe"] = {},
        ["IronPickaxe"] = {}
    },
    ["Ore"] = {
        ["BoulderOre"] = {},
        ["Boulder"] = {},
        ["Mountain"] = {},
        ["Crag"] = {},
        ["RichBoulder"] = {}
    }
}
v_u_26.Map = "Naruto"
v_u_26.Ground = {}
v_u_26.Armour = {}
v_u_26.Meteor = {}
v_u_26.Smelt = {}
v_u_26.Animals = {
    ["Cow"] = {}
}
v_u_26.Food = {
    ["RawMeat"] = {},
    ["CookedMeat"] = {},
    ["Ramen"] = {}
}
v_u_26.RamenCost = {}
function v_u_26.feet(p419)
    local v420 = (tonumber(p419) or 0) / 2.54 + 0.5
    local v421 = math.floor(v420)
    return ("%d\'%d\""):format(v421 // 12, v421 % 12)
end
v_u_26.YearSeconds = 60
v_u_26.MangekyoBlur = {}
function v_u_26.mangekyoVision(p422)
    -- upvalues: (copy) v_u_26
    local v423 = v_u_26.MangekyoBlur
    local v424 = tonumber(p422) or 0
    local v425 = math.max(0, v424)
    local v426
    if v423.hazeFrom < v425 then
        local v427 = v423.hazeMax
        local v428 = (v425 - v423.hazeFrom) * v423.hazePer
        v426 = math.min(v427, v428) or 0
    else
        v426 = 0
    end
    local v429 = v423.openMax
    local v430 = v423.openBase + v425 * v423.openPer
    local v431 = math.min(v429, v430)
    local v432 = v423.lingerMax
    local v433 = v423.lingerBase + v425 * v423.lingerPer
    return v431, math.min(v432, v433), v426
end
function v_u_26.mangekyoBlur(_)
    return 0, 0
end
function v_u_26.year(p434)
    -- upvalues: (copy) v_u_26
    local v435 = workspace:GetAttribute("CivilEpoch") or workspace:GetServerTimeNow()
    local v436 = ((p434 or workspace:GetServerTimeNow()) - v435) / v_u_26.YearSeconds
    return math.floor(v436) + 1
end
v_u_26.RenameYears = 10
function v_u_26.renameWait(p437)
    -- upvalues: (copy) v_u_26
    if p437 then
        p437 = p437:GetAttribute("RenamedAt")
    end
    if not p437 then
        return 0
    end
    local v438 = p437 + v_u_26.RenameYears * v_u_26.YearSeconds - workspace:GetServerTimeNow()
    local v439
    if v438 > 0 then
        local v440 = v438 / v_u_26.YearSeconds
        v439 = math.ceil(v440) or 0
    else
        v439 = 0
    end
    return v439
end
v_u_26.VillageGap = 3
function v_u_26.villageFull(p441, p442)
    -- upvalues: (copy) v_u_26
    local v443 = (1 / 0)
    local v444 = nil
    for _, v445 in game:GetService("Teams"):GetTeams() do
        local v446 = v445:GetAttribute("Slot")
        if v446 then
            local v447 = #v445:GetPlayers()
            if p442 and p442.Team == v445 then
                v447 = v447 - 1
            end
            if v446 == p441 then
                v444 = v447
            else
                v443 = math.min(v443, v447)
            end
        end
    end
    local v448
    if v444 == nil or v443 == (1 / 0) then
        v448 = false
    else
        v448 = v444 - v443 >= v_u_26.VillageGap
    end
    return v448
end
v_u_26.MapCircle = 300
v_u_26.HallMoveYears = 10
v_u_26.HallMoveVoteSeconds = 30
v_u_26.HallMoveShare = 0.6
v_u_26.JoinVoteShare = 0.5
v_u_26.JoinAskSeconds = 60
function v_u_26.hallVoteWon(p449, p450)
    -- upvalues: (copy) v_u_26
    local v451
    if p450 > 0 then
        v451 = p450 * v_u_26.HallMoveShare - 1e-6 <= p449
    else
        v451 = false
    end
    return v451
end
function v_u_26.hallMoveWait(p452)
    -- upvalues: (copy) v_u_26
    if p452 then
        p452 = p452:GetAttribute("HallMovedAt")
    end
    if not p452 then
        return 0
    end
    local v453 = p452 + v_u_26.HallMoveYears * v_u_26.YearSeconds - workspace:GetServerTimeNow()
    local v454
    if v453 > 0 then
        local v455 = v453 / v_u_26.YearSeconds
        v454 = math.ceil(v455) or 0
    else
        v454 = 0
    end
    return v454
end
v_u_26.Knock = {}
v_u_26.Combo = {}
v_u_26.Faces = {
    "Stoic",
    "Glare",
    "Cold",
    "Battle"
}
v_u_26.PlannedLimit = 12
v_u_26.PlannedTime = 900
v_u_26.DonationProducts = {
    {},
    {},
    {},
    {}
}
v_u_26.GamePassOldIds = {
    ["Hunger"] = { 2114272668 }
}
v_u_26.GamePassIds = {}
v_u_26.PassPrices = {}
v_u_26.GiftProducts = {}
function v_u_26.passOn(p456, p457)
    local v458
    if p456 == nil or p456:GetAttribute("Pass" .. p457) ~= true then
        v458 = false
    else
        v458 = p456:GetAttribute("PassOff" .. p457) ~= true
    end
    return v458
end
v_u_26.EyeSoundIds = {}
v_u_26.PowerSoundIds = {
    ["push"] = 90372329291935,
    ["pull"] = 79009336060557,
    ["devastationRise"] = 71424146532256,
    ["devastationCrush"] = 98889502728172,
    ["meteorFall"] = 100053059277286,
    ["meteorImpact"] = 94770405759188,
    ["amaterasu"] = 123838053487543,
    ["tsukuyomi"] = 93711237912407,
    ["limboHit"] = 137268318000446,
    ["swap"] = 113338655661219,
    ["mirage"] = 94012180273514,
    ["fireCast"] = 88669775557074,
    ["fireImpact"] = 79222865855500,
    ["waterCast"] = 98326331389230,
    ["waterImpact"] = 127960129341308,
    ["lightningCast"] = 114902180186096,
    ["lightningImpact"] = 138969664435811,
    ["windCast"] = 74026443956248,
    ["windImpact"] = 79560134190289,
    ["earthCast"] = 125322926825889,
    ["earthImpact"] = 96400226301799,
    ["finisher"] = 124317275836539,
    ["knockDown"] = 109438929853680,
    ["tornado"] = 123812440037767,
    ["tornadoCatch"] = 119573908217733,
    ["rasengan"] = 84317873848171,
    ["rasenganGrind"] = 90789171931196,
    ["rasenganBurst"] = 131794614393147,
    ["rotation"] = 9120710054,
    ["palmsFinish"] = 91288569991875,
    ["beastRise"] = 9113980512,
    ["beastRoar"] = 9113980319,
    ["beastDie"] = 9113985445,
    ["beastRumble"] = 125305081498422,
    ["beastSpikes"] = 112627943804905,
    ["beastWhoosh"] = 9120710054,
    ["beastDebris"] = 120212342534790,
    ["beastWind"] = 119573908217733,
    ["beastSandPour"] = 9117861745,
    ["beastSandSilt"] = 9118770617,
    ["beastCrush"] = 9114105936,
    ["beastThud"] = 9114105199,
    ["beastStep"] = 124499547710959,
    ["beastGrowl"] = 129162115855106,
    ["beastInhale"] = 119289690075581,
    ["beastDrum"] = 1837830639,
    ["castFire1"] = 9114444008,
    ["castFire2"] = 9114444126,
    ["castFire3"] = 9117985933,
    ["castFire4"] = 9114442370,
    ["castFire5"] = 9114446277,
    ["castFire6"] = 9114444052,
    ["castFire7"] = 9117983605,
    ["castFire8"] = 9114439997,
    ["castFire9"] = 9114445526,
    ["castFire10"] = 107105111698066,
    ["castWater1"] = 9120502958,
    ["castWater2"] = 9125409840,
    ["castWater3"] = 9120503525,
    ["castWater4"] = 9120502978,
    ["castWater5"] = 9120611452,
    ["castWater6"] = 9120310416,
    ["castWater7"] = 9120503127,
    ["castWater8"] = 9113612888,
    ["castWater9"] = 9125629904,
    ["castWater10"] = 9120611634,
    ["castLightning1"] = 9116275998,
    ["castLightning2"] = 9126082657,
    ["castLightning3"] = 9114277402,
    ["castLightning4"] = 9116281189,
    ["castLightning5"] = 9116276946,
    ["castLightning6"] = 9119841134,
    ["castLightning7"] = 9114277338,
    ["castLightning8"] = 9116274415,
    ["castLightning9"] = 9114277623,
    ["castLightning10"] = 9116276051,
    ["castWind1"] = 98988586485880,
    ["castWind2"] = 122276495774142,
    ["castWind3"] = 120568222164096,
    ["castWind4"] = 130317074796316,
    ["castWind5"] = 74215939319319,
    ["castWind6"] = 6341248673,
    ["castWind7"] = 76425555746372,
    ["castWind8"] = 85965765584049,
    ["castWind9"] = 9113840530,
    ["castWind10"] = 113327033538372,
    ["castEarth1"] = 9119042093,
    ["castEarth2"] = 9125869504,
    ["castEarth3"] = 9118614718,
    ["castEarth4"] = 9118617342,
    ["castEarth5"] = 9118598279,
    ["castEarth6"] = 9118615018,
    ["castEarth7"] = 9125702439,
    ["castEarth8"] = 9125869797,
    ["castEarth9"] = 9118614058,
    ["castEarth10"] = 9118613208,
    ["chidoriCharge"] = 9114277709,
    ["chidori"] = 9114277740,
    ["chidoriStab"] = 103538150600971,
    ["chidoriRelease"] = 9114277239,
    ["chidoriSpear"] = 9116279339,
    ["houndLeap"] = 9114277403,
    ["houndEnd"] = 9116273821,
    ["boltWarn"] = 9114277235,
    ["fireballBoom"] = 139900006476219,
    ["fireballMiss"] = 9114446183,
    ["dragonBomb"] = 138533090376585,
    ["phoenixFireWall"] = 9114447022,
    ["ashCloud"] = 9114446134,
    ["ashBlast"] = 138680390593747,
    ["sharkLeap"] = 9120503761,
    ["sharkBite"] = 134143937213440,
    ["sharkBurst"] = 9120503745,
    ["sharkSink"] = 9120310477,
    ["dragonTrap"] = 9125409816,
    ["dragonFizzle"] = 9125702803,
    ["moleDig"] = 9118598469,
    ["moleRun"] = 9118612945,
    ["molePop"] = 9118598470,
    ["flyingSwallow"] = 140180249061198,
    ["rasenshurikenEnd"] = 9126082854,
    ["rasenshurikenFizzle"] = 102564762773138,
    ["bugSwarm"] = 130475614244308,
    ["bugSwarmCover"] = 110106535958901,
    ["kikaichu"] = 130475614244308,
    ["bugCloneBurst"] = 110106535958901,
    ["poisonBugCloud"] = 130475614244308,
    ["bugClone"] = 9113839853,
    ["humanBoulder"] = 9125869138,
    ["humanBoulderWall"] = 9125869505,
    ["butterflyMode"] = 122698243579876,
    ["superArmHammerJump"] = 9113840367,
    ["giantFormRefresh"] = 101385852400684,
    ["giantFormEnd"] = 9113840464,
    ["giantFormPunch"] = 89594750263139,
    ["wildRushBite"] = 123024926216748,
    ["wildRushSlash"] = 77402320934458,
    ["absorbingPalm"] = 118074575456339,
    ["absorbingPalmCatch"] = 112847312841470,
    ["absorbingPalmFire"] = 139366885078517,
    ["healingLeaves"] = 80984744087391,
    ["limbo"] = 100719595855360,
    ["kotoamatsukami"] = 93989620006639,
    ["bodyFlicker"] = 9113840154,
    ["kamuiPhase"] = 76613566776682,
    ["otsuArrive"] = 122439012218772,
    ["kagutsuchi"] = 131953168635796,
    ["kamui"] = 129081570292387,
    ["kamuiSummon"] = 2048663224,
    ["kamuiSink"] = 112494527630513,
    ["universalPull"] = 79695037244252,
    ["otsuWarp"] = 127474496095514,
    ["clonePoof"] = 80756835831375,
    ["greatFireballBoom"] = 139210252225248,
    ["destroyerFlameBurst"] = 134825578212679,
    ["destroyerFlameRoar"] = 128344217763318,
    ["emberCounterHit"] = 138307879334129,
    ["fireAnnihilationHit"] = 140278004623742,
    ["flameFormationHit"] = 83533788421264,
    ["uchihaStorm"] = 92557877426189,
    ["uchihaStormCatch"] = 9114444125,
    ["uchihaStormBurst"] = 118906143474575,
    ["uchihaRain"] = 9114442751,
    ["uchihaRainHit"] = 116147611395994,
    ["chidoriCurrentZap"] = 9114277528,
    ["chakraModeOn"] = 9114277601,
    ["thunderBallLaunch"] = 9116281103,
    ["updraftGust"] = 9113840280,
    ["vacuumBladeCut"] = 121493335012459,
    ["vortexPull"] = 9113840771,
    ["woodCast"] = 9120829478,
    ["woodBurst"] = 9120831000,
    ["kunaiSwing"] = 110842432613805,
    ["kunaiHit"] = 125641973453400,
    ["katanaSwing"] = 125132253621935,
    ["katanaHit"] = 140277245983305,
    ["sharkSwing"] = 107073250463751,
    ["sharkHit"] = 121642440688650,
    ["sharkFeed"] = 109182232826928,
    ["sharkStage"] = 9113834018,
    ["kubiSwing"] = 9120728815,
    ["kubiHit"] = 96226249473822,
    ["gunbaiSwing"] = 9120729007,
    ["gunbaiHit"] = 101309544882556,
    ["shadowCreep"] = 9119434289,
    ["shadowSpikes"] = 9119072899,
    ["shadowStrangle"] = 9125407481,
    ["hyugaPalms"] = 9113573976,
    ["lionFists"] = 9116426727,
    ["fangSpin"] = 9114317646,
    ["tsbOrbs"] = 9117881642,
    ["boneSpear"] = 9113542694,
    ["goldChains"] = 9113760230,
    ["sealChains"] = 9113760085,
    ["reaperSeal"] = 85808151862708,
    ["gateOpen"] = 9119872797,
    ["nightGuy"] = 9116385079,
    ["peacock"] = 9114446802,
    ["daytimeTiger"] = 9113077334,
    ["susanooRise"] = 9125546261,
    ["woodGolemForm"] = 9114496277,
    ["reanimationRise"] = 9125876627,
    ["toadCroak"] = 559490021,
    ["mandaHiss"] = 9120049821
}
v_u_26.SeasonSeconds = 900
v_u_26.MenuMusic = 9038221558
v_u_26.WorldMusic = {
    1838864418,
    84614727409655,
    1838864483,
    1846310773,
    75393540406869,
    1838864680,
    1843006318
}
v_u_26.MusicNames = {
    [1838864418] = "Fushigi",
    [84614727409655] = "Fuji Sengen Mist",
    [1838864483] = "Sensei",
    [1846310773] = "Minimal Koto",
    [75393540406869] = "Hatenashi Pass",
    [1838864680] = "Komekani",
    [1843006318] = "Night Ninja"
}
v_u_26.SageMusic = {
    ["Toad"] = {
        { 85101827497935, "Harp of Heaven", 0.21 },
        { 1841460294, "Celestial Aurora", 0.19 },
        { 104420129453215, "Breath of the Sacred Mountain", 0.11 }
    },
    ["Snake"] = {
        { 80598854482728, "Dark Whispers of the Spirits", 0.125 },
        { 1836952974, "Haunting Pipes", 0.21 },
        { 128789833792265, "Ghostly Japanese Night", 0.09 }
    }
}
v_u_26.BattleMusicTry = {}
v_u_26.SoundShuffle = {
    ["Never"] = {},
    ["Slots"] = {}
}
v_u_26.Christmas = false
v_u_26.DayNight = true
v_u_26.DayLength = 1200
v_u_26.Weather = {
    ["minutes"] = { 3, 7 },
    ["next"] = {
        ["Sunny"] = {},
        ["Cloudy"] = {},
        ["Rain"] = {},
        ["Storm"] = {},
        ["Snow"] = {}
    }
}
local v_u_459 = nil
function v_u_26.clanPerk(p460, p461)
    -- upvalues: (copy) v_u_26, (ref) v_u_459
    local v462
    if type(p460) == "table" then
        v462 = p460.clan or p460
    else
        v462 = p460
    end
    local v463 = (v_u_26.Clans[v462] or {})[p461]
    if type(v463) ~= "number" then
        return 1
    end
    if type(p460) == "table" then
        if p460.hidden ~= true then
            local v464 = p460.model
            if typeof(v464) ~= "Instance" or not v_u_26.clanHidden(p460.model) then
                goto l9
            end
        end
        return 1
    end
    ::l9::
    if type(p460) == "table" and p460.trueClan then
        if v_u_459 == nil then
            local v465 = require
            local v466 = script.Parent
            local v467, v468 = pcall(v465, v466:FindFirstChild("Traits"))
            if not v467 or (type(v468) ~= "table" or not v468) then
                v468 = false
            end
            v_u_459 = v468
        end
        if v_u_459 then
            return v_u_459.perk(v463, true)
        end
    end
    return v463
end
v_u_26.Products = {
    ["Reroll5"] = {},
    ["Reroll15"] = {},
    ["PickReroll5"] = {},
    ["PickReroll15"] = {},
    ["PlusAge"] = {},
    ["Starter"] = {
        ["items"] = {}
    },
    ["XP10"] = {},
    ["XP50"] = {},
    ["XP100"] = {}
}
v_u_26.ProductOrder = {
    "Reroll15",
    "Reroll5",
    "PickReroll15",
    "PickReroll5",
    "XP100",
    "XP50",
    "XP10",
    "PlusAge",
    "Starter"
}
v_u_26.Version = "1.3"
v_u_26.Updates = {
    {
        ["notes"] = {
            {
                ["head"] = "Sage Mode",
                "Two new modes: Toad Sage and Snake Sage. Turn yours on with the Mode key (T). It lasts 90 seconds, then rests for 3 minutes.",
                "In Sage Mode your hits and moves do 40% more damage and you take 25% less. Your armour doesn\'t show, but it still protects you.",
                "Each Sage has its own moves on keys 1 to 4 while the mode is on.",
                "Toad Sage: Frog Strikes, Burning Oil Wave, Giant Rasengan and Summoning: Gamabunta.",
                "Snake Sage: Living Stone, Coil Crush, White Rage and Summoning: Manda.",
                "You ride your summon, standing on its head. Your M1s become its attacks, key 4 again is its big attack, and jumping gets you off. While you ride you take 70% less damage, and two summons can fight each other."
            },
            {
                ["head"] = "Sage trials",
                "To take one you need to be age 150 with 20 kills in this life.",
                "Every 30 minutes a Toad portal and a Snake portal open far from the villages, unless the last one is still there. Only one ninja can be inside at a time.",
                "Walk in, find the training rock and hold X to sit down. First comes a jump course, then a fight with a giant that has 2,500 health. Watch the dark circles, and jump over the shockwaves. Susanoo, Wood Golem and the One-Tail are not allowed in there.",
                "You have 10 minutes from the moment you walk in. The clock is at the top of your screen.",
                "If you fall, lose the fight or run out of time, you are sent out alive, but you can\'t become that Sage in this life. You can still try the other one.",
                "You can dash on the jump course. You can\'t fly or use jutsu there.",
                "New rare trait: Perfect Chakra, 1 in 100. With it you can fail a Sage trial and try again."
            },
            {
                ["head"] = "PvP",
                "All M1s have new animations. The Kunai, Katana, Shark sword, Cleaver sword and War fan each have their own 5-hit combo.",
                "New sprint and walk animations.",
                "You can only have one mode: a Sage Mode, the One-Tail or the Eight Gates.",
                "Taijutsu moves stun the enemy in front of you instead of throwing them away, so you can keep the combo going. They hit animals too.",
                "There is a 1 second wait between two taijutsu moves, and their cooldowns are 25% longer.",
                "The Eight Gates trait is 1 in 150 now (was 1 in 100), and a reroll can take it away. Gate 8 asks if you\'re sure first."
            },
            {
                ["head"] = "Sharingan",
                "New 3 tomoe move: Night Stakes. Black stakes pin the enemy you aim at for 1.5 seconds. It replaces Copy Jutsu.",
                "Itachi gets Crow Genjutsu instead: for up to 10 seconds nobody can see you while a double fights for you, until it bursts into crows.",
                "Shisui gets Many Shisuis instead: a puff of smoke, and there are six of you. Whoever hits a fake one is stunned.",
                "Stabbing Cross is a move you aim now, not a counter. It traps one enemy for 4 seconds. A block stops it.",
                "Kotoamatsukami takes over one enemy for 4 seconds and makes them attack their own side.",
                "Kagutsuchi reaches 69 studs (was 46). Sasuke\'s Mangekyo has Amenotejikara now.",
                "Killing the same player again within 30 minutes no longer counts toward your Sharingan or the leaderboards.",
                "Every half Susanoo has new animations."
            },
            {
                ["head"] = "Rinnegan",
                "Amenotejikara puts you right behind the enemy you aim at. Press it again within 6 seconds to go back to where you were. It is ready again after 20 seconds.",
                "Almighty Push hits everyone within 40 studs on every side and above you.",
                "Universal Pull grabs the enemy, even through a block, and holds them in front of you for your M1s.",
                "Six Paths is its own move now: six bodies fight for you with M1s for 30 seconds.",
                "Almighty Push and Shattered Heaven break trees and rocks."
            },
            {
                ["head"] = "Kage and ANBU",
                "The Kage wears a robe and hat in the village\'s colour, with its crest. The Kage can take them off on the Kage page.",
                "ANBU wear a mask in the village\'s colour. Pick one of six on your Home page, or take it off. A village can have 5 ANBU.",
                "The Kage can send orders that only the ANBU see.",
                "The Kage can call the ANBU every 30 minutes. For 3 minutes they see where the Kage is."
            },
            {
                ["head"] = "Leaderboards",
                "New Leaderboard button on the menu, with a top 100 for kills this week, this life and all time, best life ever, bosses beaten, oldest alive, time played and most Robux spent.",
                "Get into the top 30 of Kills this life with 30 kills or more and you wear the red cloud cloak. You can take it off on that page."
            },
            {
                ["head"] = "Bosses, meteor and map",
                "A boss comes every 30 minutes, unless one is still out.",
                "A meteor falls every 45 minutes. It stays until someone breaks it, and no new one falls while it is there.",
                "Your map shows bosses, Sage portals and the meteor on land your village has explored. The circles around villages are half as wide."
            },
            {
                ["head"] = "Villages",
                "When a Town Hall is destroyed, everyone in that village becomes a rogue, and the village can be claimed again.",
                "After you join a village you have to wait 10 minutes before you can go rogue.",
                "A building that isn\'t finished within 15 minutes goes away. The materials in it go back to the Town Hall."
            },
            {
                ["head"] = "Private servers",
                "Nothing saves in a private server. You can\'t load a saved ninja, use Reanimation or get on a leaderboard there.",
                "The owner\'s Server panel can give powers, items, armour and swords, kick, ban, bring and freeze players, and start a war.",
                "The owner can also give a panel to other players. It only works on their own ninja."
            },
            {
                ["head"] = "Other changes",
                "A warning shows when your hunger is under 10%.",
                "Your age keeps going up past 1,000. Old age sickness still starts there.",
                "The outlaw blade, wood knife, wood club, wood spear and bone spear are gone from the game.",
                "Lightning Strike and Tornado have new effects.",
                "The shadow you leave behind when you dash is always white.",
                "On a controller, hold View for your mode, and tap D-pad Down for your sword skill.",
                "Every update in this window opens and closes when you press it."
            },
            {
                ["head"] = "Fixes",
                "You no longer fall out of the medical bed.",
                "Wagons no longer get stuck."
            }
        }
    },
    {
        ["notes"] = {
            {
                ["head"] = "Eight Gates",
                "New rare trait: Eight Gates, 1 in 100. You can\'t use element jutsu, but you can open the Eight Inner Gates with the Mode key (T). Click a gate or press its number.",
                "Each gate makes you faster and stronger. Gates 1 to 7 stay open for 1 minute, gate 8 for 3 minutes. Higher gates need longer rests.",
                "Get the next gate with XP or with kills since your last gate: gate 2 costs 15 XP or 1 kill, gate 3 30 XP or 2 kills, gate 4 50 XP or 3, gate 5 80 XP or 4, gate 6 120 XP or 5, gate 7 150 XP or 6, gate 8 250 XP or 8.",
                "Gate 8 opens with a short scene where nobody can hit you, then a blast pushes everyone near you away. Your hair turns red, your eyes go white and veins glow on your body. Your hits are 3 times stronger, your cooldowns are cut in half and you can dash every half second.",
                "When gate 8 closes there is a 1 in 2 chance you die, and your gates rest for 20 minutes. While it is open, Night Guy takes key 4: it kills the first enemy it hits, and it kills you too. Its key warns you."
            },
            {
                ["head"] = "Taijutsu",
                "Taijutsu is open to every ninja from age 15: Leaf Hurricane, Leaf Rising Wind, Dynamic Entry and Front Lotus.",
                "Hidden Lotus, Morning Peacock, Daytime Tiger and Evening Elephant are only for the Eight Gates trait, and they work without a gate open. Everyone else sees them locked in the skill tree.",
                "Every taijutsu move has its own effects and animations. Leaf Hurricane spins your whole body. Night Guy comes with a big red flaming dragon.",
                "Dynamic Entry reaches enemies up to 51 studs away and breaks their block. Morning Peacock is a flurry of 42 punches over 3.9 seconds.",
                "With a gate open, your taijutsu moves take its colour. Gates 6, 7 and 8 burst into a thick teal, blue or red flame aura."
            },
            {
                ["head"] = "Legendary swords",
                "Three legendary swords: the Shark sword (Samehada), the Cleaver sword and the War fan. Beat a boss to get its sword.",
                "Each one rests on your back and is pulled out over your shoulder, with its own two-handed swings, block, walk and sprint. They hit 30 to 40% harder than fists and reach farther.",
                "Shark sword: every hit that lands steals chakra and fills a meter for that enemy. At 100% it grows into its Full form for 15 seconds, hits 25% harder and gives you the chakra it steals.",
                "You can carry only one legendary sword. Picking up another drops your old one on the ground. They can\'t be stored, and they are lost when you die.",
                "When you use a jutsu, your sword goes on your back and comes back to your hand after."
            },
            {
                ["head"] = "Sword skills",
                "The katana and each legendary sword have one skill. With the sword in hand, press B (change it in Settings > Controls), or tap the Sword button on phones. Sword skills have a 30 second cooldown.",
                "Katana, Flash Cut: dash 30 studs straight through enemies and cut everyone on the way.",
                "Shark sword, Shark Frenzy: lunge in and bite five times. Each bite steals chakra like a normal hit.",
                "Cleaver sword, Executioner\'s Cleave: one wide sweep around you that breaks blocks and heals you for each enemy hit, up to 3.",
                "War fan, War Fan Cyclone: a big tornado that moves forward, cuts everyone inside and breaks blocks."
            },
            {
                ["head"] = "Bosses",
                "Kisame, Madara and Zabuza now roam the map, one at a time, far from villages. A new boss comes 45 minutes after the last one dies. A message tells everyone, and a health bar shows at the top when you are close.",
                "Bosses have 3,000 health and only heal after 2 minutes without being hurt. They chase you from 30 studs until you are 80 away, sprint and Flash Step, and come after anyone who hits them.",
                "Kisame uses the Shark sword and water moves. Madara uses the War fan, the Rinnegan and fire moves. Zabuza uses the Cleaver sword, water moves and Hidden Mist, and can sink and strike from behind.",
                "When a boss dies, its sword stands in a sealing circle and the first player to pick it up keeps it. Everyone who hurt the boss gets XP for their share of the damage.",
                "Madara has a 1 in 50 chance to leave his Rinnegan behind. Hold X on his body with an eye bag to take it."
            },
            {
                ["head"] = "Meteor and Crimson ore",
                "About once an hour a big meteor falls on open land, never near a village. A message at the top says it is falling and where to look. It does no damage, but it throws everyone near it out of the crater.",
                "Only an iron pickaxe can break the meteor. It takes 300 hits, over 2 minutes alone, and drops 10 Crimson ore. If nobody breaks it, it fades after 20 minutes.",
                "Smelt Crimson ore at the Blacksmith and forge Crimson ingots at the anvil, like iron.",
                "New armour: Warring States armour. A Warrior makes it at the Armoury from 6 Crimson ingots, 4 iron ingots, 2 tanned hides and 4 rope. It blocks 35% of damage, the most of any armour."
            },
            {
                ["head"] = "Sealed arm",
                "New item: the Sealed arm. Make it at an Armoury bench from 10 iron ingots, 2 rope and 2 Crimson ore.",
                "Wear it like armour: it shows in the Worn row of the V window, where you can take it off. If you die, it drops with your bag.",
                "A Doctor seals Sharingan eyes into it at a hospital\'s medical table.",
                "Its only power is Izanagi, on its own key. Below 20% health, with a 3 tomoe or better eye in the arm, it uses up that eye, steps you away and heals 10% of your health each second until you are hit or full."
            },
            {
                ["head"] = "Rinnegan and Otsutsuki",
                "Nobody is born with the Rinnegan any more, except the Otsutsuki. Rerolls have a new Rinnegan part: each reroll has a 1 in 600 chance to give it (1 in 300 with Lucky Eyes) and never takes one away. You can Pick Reroll it too.",
                "Your Rinnegan shows as ??? in your traits until you turn 15.",
                "Otsutsuki are now 1 in 800 and are born with the Rinnegan. They get double health, chakra and regen, 50% stronger jutsu and punches, 25% shorter cooldowns and a 15% faster sprint.",
                "Otsutsuki no longer get a free Flash Step: buy it in Movement. Dimension Travel and Portal Step are gone.",
                "In servers with fewer than 20 players, nobody is born an Otsutsuki, Madara never leaves his Rinnegan, and the Spirit Fruit can\'t grow or be eaten. Rerolls work the same in every server."
            },
            {
                ["head"] = "Spirit Fruit",
                "Every hour there is a 1 in 50 chance that a Spirit Fruit tree grows somewhere on the map. Only one can be out at a time.",
                "A message tells the server when one grows, but not where. Look for a pink fruit in a flame aura.",
                "Hold X at the trunk to eat it and become an Otsutsuki with the Rinnegan."
            },
            {
                ["head"] = "Sharingan and Obito",
                "To get the Mangekyo, a 3 tomoe Uchiha now has to kill anyone with a 3 tomoe or better Sharingan, from any village. The old family and witness ways are gone.",
                "New Mangekyo: Obito. The Mangekyo is now 1 in 4: Itachi, Sasuke, Shisui or Obito.",
                "Kamui while running: for 3 seconds hits pass through you and enemies can\'t see you. Kamui while standing: send the nearest enemy alone into your dark Kamui dimension. Press it again to go in or come back out.",
                "Inside your own dimension, your other keys become Void Arsenal, Chain Bind and Phase Strike.",
                "Obito\'s light blue Susanoo draws a chakra blade when attacking. The fourth cut throws Kamui discs that stun."
            },
            {
                ["head"] = "Susanoo",
                "Every Susanoo has a new model. Half and Perfect Susanoo swing their own four-hit sword combo for each kind.",
                "A Susanoo rises in a big flame aura in its colour, which fades once it has formed.",
                "Perfect Susanoo hold their swords low at their side."
            },
            {
                ["head"] = "True clan moves",
                "If you have the True Clan trait, you can now use your clan\'s two True moves. Everyone else sees them locked in the skill tree.",
                "True Senju: Wood Golem, a 35 stud wooden giant you stand inside. It walks with you, your M1s are its fists, it drains chakra, and pressing the key again lets you out. Gate of the Great God hits along its whole line, not just at the gates.",
                "True Uzumaki: Gold Chains sends one chain for each enemy in range, up to 8, and chained enemies can\'t be moved. Reaper Seal brings a death god behind the enemy that stabs them, stuns them for 2 seconds and stops their jutsu for 20.",
                "True Hyuga: Twin Lion Fists is 4 blows and breaks blocks, and 128 Palms needs your Byakugan on. True Uchiha: Fire Dragon Rain leads its target. True Inuzuka: Fang Breaker breaks blocks.",
                "True Nara: you can walk while Mass Shadow Bind holds, and Shadow Puppet March holds for about 9 seconds. True Akimichi: Butterfly Bomb Punch has a 20 second cooldown and Giant Form punches twice as hard. True Aburame: Poison Bug Cloud follows its target."
            },
            {
                ["head"] = "Clan moves",
                "Nara: Shadow Possession reaches 72 studs and lets go when you press the key again. Shadow Strangle reaches 44 studs. Shadow Spikes Field is wider and quicker and stuns.",
                "Aburame: Bug Swarm hits harder, is faster and stuns. Kikaichu reaches 51 studs. Both wait around a blocking enemy and bite the moment the block drops. Bug Clone throws a real M1 combo that stuns, then ends in a Bug Swarm.",
                "Inuzuka: Fang Over Fang is bigger and quicker, and Tunneling Fang is twice as fast. Akimichi: Human Boulder is bigger, and Super Arm Hammer is bigger and faster.",
                "Uzumaki: Uzumaki Barrage stuns instead of knocking down, is quicker and no longer breaks blocks. Chain Barrier is bigger and holds everyone inside, you too, and no hit or shot gets through it.",
                "Hyuga: Rotation lasts longer and hits harder, and 64 Palms has a shorter cooldown and is easier to land. Senju: Healing Leaves heals less, 10% of your health."
            },
            {
                ["head"] = "Jutsu aim",
                "Jutsu now aim straight ahead of your ninja, the way your camera looks, not at your mouse.",
                "Homing jutsu turn sharper and can catch a late sidestep.",
                "Lightning Hound, Thunder Ball, Shark Bomb, Wood Dragon, Deep Forest Emergence, Shadow Possession and Bug Swarm run the way you aim. The first enemy they see within 30 studs in front gets chased until it is down or gone."
            },
            {
                ["head"] = "Element jutsu",
                "Fire: Fire Dragon has a new dragon and goes for the closest enemy. Blazing Grip reaches 42.5 studs. Burning Ash is twice as big. Destroyer Flame starts in 0.3 seconds.",
                "Water: Hidden Mist is twice as big. Colliding Wave starts twice as fast and is 1.5 times bigger. Water Severing Wave breaks blocks. Water Clone throws a real M1 combo that stuns, and breaks after 3 hits.",
                "Wind: Rasenshuriken is 1.5 times bigger and twice as fast. Flying Swallow lasts 12 seconds. Updraft also throws 4 small wind shuriken. Great Breakthrough and Vacuum Blade break blocks.",
                "Earth: Rock Spike is twice as big. Faultline Slam is instant. Stone Grip grabs the closest enemy in range. Swamp of the Underworld is twice as big. Mole Dive goes twice as far and twice as fast.",
                "Lightning: Chidori Spear breaks blocks and follows your aim. Lightning Strike goes for the nearest enemy. Stun Field starts in 0.2 seconds."
            },
            {
                ["head"] = "Balance",
                "Many of the weaker jutsu and clan moves hit harder, cost less chakra and come back sooner.",
                "Shattered Heaven, Planetary Devastation and Susanoo cuts and discs hit a little softer and take a little longer to come back. Shattered Heaven no longer follows its target, but its blast is bigger.",
                "Clan bonuses are bigger: Hyuga punches +25%, Inuzuka punches +20%, Akimichi strength +25%, Nara and Aburame health +10%, Uzumaki health +15%."
            },
            {
                ["head"] = "Team kill",
                "New Team Kill switch at the bottom right, next to Shift Lock (a round button on phones). It is off when you join.",
                "Ninjas of the same village can only hurt each other when both have Team Kill on and both are 16 or older. Otherwise the hit does nothing and you see \'Cannot attack members of your own civilization.\'",
                "You can\'t switch it on or off during a fight.",
                "Team kills no longer get you warned, marked as a traitor or exiled. This replaces the old rule that let ninjas 25 and older attack anyone in their village."
            },
            {
                ["head"] = "Villages",
                "Every village ninja wears a headband with the village crest, and every chest armour has a crest badge. The Kage picks the crest from 14 designs.",
                "Choose Forehead or No headband on your Home page. Rogues keep the band of the village they left, with a cut through the crest.",
                "The Kage can pick a village colour and a pants colour. The village colour shows on shirts, armour cords, sword sheaths and village buildings. The Kage\'s picks last until the server restarts.",
                "The Kage hat and the Wanted board are gone."
            },
            {
                ["head"] = "Meeting Room and maps",
                "New building: the Meeting Room (tier 2, built by an Engineer, 16 logs and 24 rocks). It is a round hall with 14 chairs, a big chair only your Kage can sit in, and a table that shows a live map.",
                "Maps have a new look. You are a white arrow and other ninjas are small dots. Ground nobody from your village has explored with a Map stays blank.",
                "Carrying a Map uncovers the land around you for your whole village. Your village always shows; other villages show once you explore their Town Hall. Moving your Town Hall resets the map. A rogue\'s map is their own and lasts only on that server.",
                "Make a Map (2 sticks, 1 rope) at the Meeting Room\'s map desk, or at the Town Hall once your village has a Meeting Room. Maps can\'t be dropped or stored, and they are lost when you die."
            },
            {
                ["head"] = "Building and walls",
                "Wooden walls and gates have 1,000 health (was 250). Stone walls and gates have 2,000 (was 600).",
                "Town Halls have 10,000 health (was 1,000). Only players from other villages and rogues can damage them.",
                "To repair a building, hit it with your village\'s repair hammer (35 a hit). The Repair X prompt is gone.",
                "A health bar shows over any building when it is hit or repaired, and hides 20 seconds after.",
                "Buildings now show from far away, so villages don\'t vanish in the distance."
            },
            {
                ["head"] = "Farming and crafting",
                "Wheat and plant fiber can only be planted on a farm. Only a Farmer can harvest a farm\'s wheat and fiber.",
                "Each pick of wheat or plant fiber gives 2 two times out of three, wild or farmed.",
                "New weapon: the Kunai. A Hunter makes it at a tier 2 bench from 2 small rocks, 1 stick and 1 rope. It hits 15% harder than fists.",
                "The Katana is iron now: 3 iron ingots and 1 rope, made only at an Armoury bench.",
                "The axe and pickaxe are now the Stone axe and Stone pickaxe. Iron tools are twice as fast as stone."
            },
            {
                ["head"] = "Movement",
                "Flying always uses stamina: less while hovering or gliding, more the faster you fly. At 0 you fall, and you can\'t take off again until it is full (about 20 seconds).",
                "You walk while an M1 swing plays, even when holding sprint.",
                "You can\'t dash or Flash Step through a jutsu any more.",
                "You can\'t dash or Flash Step inside a Susanoo or the Wood Golem."
            },
            {
                ["head"] = "Shop",
                "The shop has two columns: game passes on the left, one-time purchases on the right.",
                "New XP packs: +10, +50 and +100 XP. You can also buy them next to your XP in the Powers window. XP goes to your living ninja; bought from the menu, it waits for your next ninja.",
                "Gifting a pass asks \'Are you sure?\' first, and the gift always reaches the player you picked.",
                "2x Less Hunger can be bought again. If you own the old 2x Less Hunger pass, you still have it."
            },
            {
                ["head"] = "Saves and rejoining",
                "If you leave for any reason, your ninja waits 5 minutes for you. You get this once every 12 hours. Leaving during a fight still kills your ninja.",
                "When you come back, the game shows your waiting ninja and asks \'Do you want to play this save?\'. Yes puts you back in your old server and village, at the same spot. If that server is gone or full, your ninja comes back in the new one.",
                "When the servers shut down for an update, your ninja keeps its armour, weapons and items. While the update countdown runs, nobody can start playing.",
                "The Reanimation Jutsu is ready 30 minutes after you load a save (was 45). It has its own coffin button on the left (in the Player menu on phones)."
            },
            {
                ["head"] = "Menus and settings",
                "Settings are sorted into tabs: Controls, Graphics, Display, Audio, Codes and Guide.",
                "New Potato graphics for slow devices: it turns off most effects and sets the view distance to 250 studs.",
                "Hold an item in your hotbar to lift it and move it to another slot. Jutsu can\'t be moved.",
                "The Me window (V) has a Chances tab with the chance of every clan and trait. The family tree has a new look: drag it, click someone to see who they were, and zoom with the wheel or a pinch. The power circle zooms with the wheel too.",
                "The phone shift lock button says Shift Lock with ON or OFF. The PLAY button is green."
            },
            {
                ["head"] = "Sounds and effects",
                "Every element jutsu has its own cast sound, and about 40 moves that shared a sound now have their own.",
                "The crow sound only plays with Itachi\'s Amaterasu and Tsukuyomi.",
                "Swords, clan moves, the Eight Gates, Susanoo, the Wood Golem and the Reanimation coffin have new sounds.",
                "No more square blocks, cubes or square rings in ability effects."
            },
            {
                ["head"] = "Private servers",
                "If you own a private server, you get a Server panel there: kick, ban, bring, go to, freeze, a war countdown, team kill and the admin tools for that server.",
                "Private servers still never save anything."
            },
            {
                ["head"] = "Anti-cheat",
                "The anti-cheat now catches flying, hovering, teleporting, going through mountains and walls, speed cheats and hits from too far away.",
                "A hit thrown from inside a mountain, or from a spot you could not have reached, lands on nobody. Finishing, tying up or carrying a knocked ninja only works if you really got there.",
                "You can\'t respawn while knocked down, tied up or carried. Barbers only get XP for a new hairstyle, once per customer every 10 minutes."
            },
            {
                ["head"] = "Fixes",
                "The medical table no longer drops you under the map.",
                "Your skin colours and hair no longer go missing when you spawn.",
                "A held enemy hit by a 4th M1 is stunned instead of flung out of the hold. Using a Susanoo in the One-Tail giant form no longer breaks the giant.",
                "The camera shake no longer moves your aim. Scrolling fast through Building Plans or the Crafting Table no longer lags.",
                "A save that failed to load can no longer be written over. A +10 Years or Starter Pack bought in the menu is kept until your next ninja is born, on any server."
            }
        }
    },
    {
        ["notes"] = {
            {
                ["head"] = "Save slots",
                "You have 2 save slots now. A third slot comes with the Extra Slot game pass.",
                "The Reanimation Jutsu asks which slot to save your ninja in. The SAVES button on the menu shows your slots.",
                "Saving over a slot that already has a ninja asks you first."
            },
            {
                ["head"] = "Old age",
                "You no longer die of old age. Aging stops at 1000.",
                "After 1000, old age sickness sets in: your hair goes grey, and your health, chakra and hits slowly fall back to what they were at age 100."
            },
            {
                ["head"] = "Reanimation Jutsu",
                "After you load a save, the Reanimation Jutsu is ready again in 45 minutes (was 1 hour)."
            }
        }
    },
    {
        ["notes"] = {
            {
                ["head"] = "One-Tail",
                "The host has less health now, and so does the giant form.",
                "Sand Coffin holds you for 0.8 seconds (was 2.5). Some sand moves hit softer.",
                "Sand Shield holds you in place. You can\'t walk while it\'s up.",
                "The transform can be used every 25 minutes.",
                "The wild One-Tail has 10,000 health."
            },
            {
                ["head"] = "Pick Rerolls (new in the Shop)",
                "Reroll only the one thing you pick: Trait, Strength, Health, Chakra, Height or Clan. Everything else stays."
            },
            {
                ["head"] = "Reroll warning",
                "Before a clan reroll that would cost you a 3 tomoe or better Sharingan, a Rinnegan or the Otsutsuki clan, the game asks if you\'re sure."
            },
            {
                ["head"] = "Eye bags",
                "You can drop your eye bag now. The eyes inside go with it. Whoever picks it up gets the bag and the eyes."
            },
            {
                ["head"] = "Team kills",
                "Killing someone from your own village gives no XP.",
                "Killing a marked traitor still gives XP."
            },
            {
                ["head"] = "Under 15",
                "Your clan and your eyes are a secret until you turn 15. No eye powers, no Rinnegan Flash Step, no Byakugan punch bonus and no eye operations before then."
            },
            {
                ["head"] = "Fixes",
                "Blocking with a katana no longer puts the blade through your head.",
                "An eye you picked up from someone else\'s bag can grow like any stolen eye.",
                "The \"are you sure\" boxes have a new look."
            }
        }
    },
    {
        ["notes"] = {
            { "Ninja Civilization is out." }
        }
    }
}
v_u_26.TesterGroup = 971101031
v_u_26.Codes = {
    ["RELEASE"] = {},
    ["BUGS"] = {},
    ["SHUTDOWN"] = {}
}
v_u_26.RerollParts = {
    "Trait",
    "Strength",
    "Health",
    "Chakra",
    "Height",
    "Clan",
    "Rinnegan"
}
v_u_26.VillageRoles = {
    ["order"] = {
        "ShadowHokage",
        "Jonin",
        "Anbu",
        "Chunin"
    },
    ["ShadowHokage"] = {
        ["color"] = Color3.fromRGB(196, 156, 255)
    },
    ["Jonin"] = {
        ["color"] = Color3.fromRGB(120, 200, 255)
    },
    ["Anbu"] = {
        ["color"] = Color3.fromRGB(214, 214, 224)
    },
    ["Chunin"] = {
        ["color"] = Color3.fromRGB(140, 222, 140)
    }
}
function v_u_26.roleLimit(p469, p470)
    -- upvalues: (copy) v_u_26
    local v471 = v_u_26.VillageRoles[p469]
    if type(v471) ~= "table" then
        return 0
    end
    if v471.max then
        return v471.max
    end
    local v472 = v471.min or 0
    local v473 = (p470 or 0) / (v471.perMembers or 1)
    local v474 = math.floor(v473)
    return math.max(v472, v474)
end
v_u_26.JutsuCostCut = 1.5
local v_u_475 = {}
local function v480(p476)
    -- upvalues: (copy) v_u_475, (copy) v_u_26
    for _, v477 in p476 do
        if type(v477) == "table" then
            local v478 = v477.chakra
            if type(v478) == "number" and not v_u_475[v477] then
                v_u_475[v477] = true
                local v479 = v477.chakra / v_u_26.JutsuCostCut + 0.5
                v477.chakra = math.floor(v479)
            end
        end
    end
end
for _, v481 in v_u_26.Jutsu do
    v480(v481)
end
for _, v482 in v_u_26.ClanJutsu do
    v480(v482)
end
v480(v_u_26.EyePowers)
v480(v_u_26.SixPaths)
v480(v_u_26.TailedBeast.moves)
v_u_26.JutsuCooldownUp = 1.2
local v_u_483 = {
    [v_u_26.EyePowers.Susanoo] = true,
    [v_u_26.EyePowers.Swap] = true
}
local function v488(p484)
    -- upvalues: (copy) v_u_483, (copy) v_u_26
    for _, v485 in p484 do
        if type(v485) == "table" then
            local v486 = v485.cooldown
            if type(v486) == "number" and (v485.cooldown < 600 and not v_u_483[v485]) then
                v_u_483[v485] = true
                local v487 = v485.cooldown * v_u_26.JutsuCooldownUp + 0.5
                v485.cooldown = math.floor(v487)
            end
        end
    end
end
for _, v489 in v_u_26.Jutsu do
    v488(v489)
end
for _, v490 in v_u_26.ClanJutsu do
    v488(v490)
end
v488(v_u_26.EyePowers)
v488(v_u_26.SixPaths)
v488(v_u_26.TailedBeast.moves)
local v491 = script.Parent
local v492
if v491 then
    v492 = v491:FindFirstChild("Balance")
else
    v492 = v491
end
if not v492 and (v491 and game:GetService("RunService"):IsClient()) then
    v492 = v491:WaitForChild("Balance", 3)
end
if v492 and v492:IsA("ModuleScript") then
    local v493 = require
    local v494, v495 = pcall(v493, v492)
    if v494 and type(v495) == "function" then
        local v496, v497 = pcall(v495, v_u_26)
        if not v496 then
            warn("[SHC] Balance: " .. tostring(v497))
        end
    else
        warn("[SHC] Balance not loaded: " .. tostring(v495))
    end
end
v_u_26.TaijutsuCooldownUp = 1.25
for _, v498 in v_u_26.ClanJutsu.Taijutsu or {} do
    if type(v498) == "table" then
        local v499 = v498.cooldown
        if type(v499) == "number" then
            v498.cooldown = v498.cooldown * v_u_26.TaijutsuCooldownUp
        end
    end
end
v_u_26.WagonLoad = 20
local function v505(p500)
    local v501 = p500.damage
    local v502 = tonumber(v501) or 0
    local v503 = p500.count
    local v504 = tonumber(v503) or 0
    return v502 * math.max(1, v504)
end
local v_u_615 = {
    ["phoenix"] = v505,
    ["senbon"] = v505,
    ["mudballs"] = v505,
    ["vortex"] = function(p506)
        local v507 = p506.damage
        local v508 = tonumber(v507) or 0
        local v509 = p506.tick
        local v510 = tonumber(v509) or 0
        local v511 = p506.ticks
        return v508 + v510 * (tonumber(v511) or 0)
    end,
    ["vacuum"] = function(p512)
        local v513 = p512.damage
        local v514 = tonumber(v513) or 0
        local v515 = p512.tick
        return v514 + (tonumber(v515) or 0)
    end,
    ["rasengan"] = function(p516)
        local v517 = p516.hit
        local v518 = tonumber(v517) or 0
        local v519 = p516.damage
        local v520 = tonumber(v519) or 0
        local v521 = p516.tick
        local v522 = tonumber(v521) or 0
        local v523 = p516.ticks
        return v518 + (v520 + v522 * (tonumber(v523) or 0))
    end,
    ["clap"] = function(p524)
        local v525 = p524.hit
        local v526 = tonumber(v525) or 0
        local v527 = p524.damage
        return v526 + (tonumber(v527) or 0)
    end,
    ["mole"] = function(p528)
        local v529 = p528.hit
        return tonumber(v529) or 0
    end,
    ["shark"] = function(p530)
        local v531 = p530.bite
        local v532 = tonumber(v531) or 0
        local v533 = p530.damage
        return v532 + (tonumber(v533) or 0)
    end,
    ["flamebox"] = function(p534)
        local v535 = p534.damage
        local v536 = tonumber(v535) or 0
        local v537 = p534.touch
        return v536 + (tonumber(v537) or 0)
    end,
    ["thunderBall"] = function(p538)
        local v539 = p538.damage
        local v540 = tonumber(v539) or 0
        local v541 = p538.touch
        return v540 + (tonumber(v541) or 0)
    end,
    ["swamp"] = function(p542)
        local v543 = p542.dps
        local v544 = tonumber(v543) or 0
        local v545 = p542.time
        return v544 * (tonumber(v545) or 0)
    end,
    ["golem"] = function(p546)
        local v547 = p546.slam
        return tonumber(v547) or 0, true
    end,
    ["waterclone"] = function(p548)
        local v549 = p548.punch
        return tonumber(v549) or 0, true
    end,
    ["kikaichu"] = function(p550)
        local v551 = p550.damage
        local v552 = tonumber(v551) or 0
        local v553 = p550.dps
        local v554 = tonumber(v553) or 0
        local v555 = p550.time
        return v552 + v554 * (tonumber(v555) or 0)
    end,
    ["poisonBugTouch"] = function(p556)
        local v557 = p556.damage
        local v558 = tonumber(v557) or 0
        local v559 = p556.dps
        local v560 = tonumber(v559) or 0
        local v561 = p556.time
        return v558 + v560 * (tonumber(v561) or 0)
    end,
    ["shadowPuppet"] = function(p562)
        local v563 = p562.flingDamage
        return tonumber(v563) or 0
    end,
    ["truthOrbs"] = function(p564)
        local v565 = p564.damage
        local v566 = tonumber(v565) or 0
        local v567 = p564.orbs
        return v566 * (tonumber(v567) or 0)
    end,
    ["ashBones"] = function(p568)
        local v569 = p568.damage
        local v570 = tonumber(v569) or 0
        local v571 = p568.ashDps
        local v572 = tonumber(v571) or 0
        local v573 = p568.ash
        return v570 + v572 * (tonumber(v573) or 0)
    end,
    ["truthSeekingBall"] = function(p574)
        local v575 = p574.impact
        local v576 = tonumber(v575) or 0
        local v577 = p574.tickDamage
        local v578 = tonumber(v577) or 0
        local v579 = p574.dome
        local v580 = tonumber(v579) or 0
        local v581 = p574.tick
        local v582 = tonumber(v581) or 0
        local v583 = v580 / math.max(v582, 0.05)
        return v576 + v578 * math.floor(v583)
    end,
    ["woodGolem"] = function(p584)
        local v585 = p584.damage
        return tonumber(v585) or 0, true
    end,
    ["fireDragonRain"] = function(p586)
        local v587 = p586.damage
        local v588 = tonumber(v587) or 0
        local v589 = p586.maxHits
        return v588 * (tonumber(v589) or 0)
    end,
    ["palms128"] = function(p590)
        local v591 = p590.damage
        local v592 = tonumber(v591) or 0
        local v593 = p590.palms
        local v594 = v592 * (tonumber(v593) or 0)
        local v595 = p590.finish
        return v594 + (tonumber(v595) or 0)
    end,
    ["frontLotus"] = function(p596)
        local v597 = p596.damage
        return (tonumber(v597) or 0) + 4
    end,
    ["hiddenLotus"] = function(p598)
        local v599 = p598.damage
        local v600 = (tonumber(v599) or 0) + 4
        local v601 = p598.hits
        local v602 = tonumber(v601) or 0
        local v603 = p598.hitDamage
        return v600 + v602 * (tonumber(v603) or 0)
    end,
    ["morningPeacock"] = function(p604)
        local v605 = p604.hitDamage
        local v606 = tonumber(v605) or 0
        local v607 = p604.hits
        local v608 = (tonumber(v607) or 0) - 1
        local v609 = v606 * math.max(0, v608)
        local v610 = p604.last
        return v609 + (tonumber(v610) or 0)
    end,
    ["eveningElephant"] = function(p611)
        local v612 = p611.hitDamage
        local v613 = tonumber(v612) or 0
        local v614 = p611.hits
        return v613 * (tonumber(v614) or 0)
    end
}
local v_u_632 = {
    ["Palms64"] = v_u_615.palms128,
    ["Kagutsuchi"] = function(p616)
        local v617 = p616.damage
        local v618 = tonumber(v617) or 0
        local v619 = p616.shatter
        local v620 = v618 + (tonumber(v619) or 0)
        local v621 = p616.burn
        local v622 = tonumber(v621) or 0
        local v623 = p616.dps
        return v620 + v622 * (tonumber(v623) or 0)
    end,
    ["Amaterasu"] = function(p624)
        local v625 = p624.burn
        local v626 = tonumber(v625) or 0
        local v627 = p624.dps
        return v626 * (tonumber(v627) or 0)
    end,
    ["SandCoffin"] = function(p628)
        local v629 = p628.damage
        local v630 = tonumber(v629) or 0
        local v631 = p628.crush
        return v630 + (tonumber(v631) or 0)
    end
}
function v_u_26.moveDamage(p633, p634)
    -- upvalues: (copy) v_u_632, (copy) v_u_615
    if type(p633) == "table" then
        local v635 = v_u_632[p634] or v_u_615[p633.kind]
        local v636 = nil
        local v637
        if v635 then
            v637, v636 = v635(p633)
        else
            local v638 = p633.shown
            v637 = tonumber(v638)
            if not v637 then
                local v639 = p633.damage
                v637 = tonumber(v639) or 0
            end
        end
        local v640 = v637 + 0.5
        local v641 = math.floor(v640)
        local v642 = {}
        local v643 = {}
        if v641 > 0 then
            local v644 = v641 .. (v636 and " a hit" or " dmg")
            table.insert(v642, v644)
            local v645 = v641 .. (v636 and " damage a hit" or " damage")
            table.insert(v643, v645)
        end
        local v646 = p633.punchMult
        if (tonumber(v646) or 0) > 1 then
            local v647 = p633.punchMult .. "x M1"
            table.insert(v642, v647)
            local v648 = p633.punchMult .. "x M1 damage"
            table.insert(v643, v648)
        end
        if #v642 == 0 then
            return nil
        else
            return v642[1], table.concat(v643, " + ")
        end
    else
        return nil
    end
end
return v_u_26