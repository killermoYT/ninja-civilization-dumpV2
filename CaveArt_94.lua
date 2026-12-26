-- game.ReplicatedStorage.SHC.CaveArt
-- Decompiled game.ReplicatedStorage.SHC.CaveArt

local v_u_1 = require(script.Parent:WaitForChild("PeakArt"))
local v_u_2 = v_u_1.part
local v_u_3 = v_u_1.ghost
local v_u_4 = Vector3.new
local v_u_5 = CFrame.new
local v_u_6 = Color3.fromRGB
local v_u_7 = Enum.Material
local v8 = {}
local v_u_9 = { v_u_6(98, 93, 92), v_u_6(78, 75, 78) }
local v_u_10 = v_u_6(116, 109, 102)
local v_u_11 = v_u_6(64, 63, 68)
local v_u_12 = v_u_6(92, 84, 74)
local v_u_13 = v_u_6(92, 122, 70)
local v_u_14 = v_u_6(70, 50, 40)
local v_u_15 = v_u_6(150, 232, 170)
local v_u_16 = v_u_6(58, 148, 104)
local v_u_17 = v_u_6(86, 178, 124)
v8.gate = v_u_5(0, 0, 76)
v8.arrive = v_u_5(0, 0, 42)
v8.radius = 96
v8.minute = 19.4
v8.look = "cave"
v8.glide = v_u_5(6, 11, 17)
v8.aim = Vector3.new(-4, 6, -16)
v8.hold = 0.9
v8.sign = Vector3.new(-14.6, 0, -7)
local v18 = v_u_6(14, 16, 20)
local v19 = v_u_6(40, 52, 54)
v8.below = true
v8.veil = v18
v8.puffs = v19
v8.birds = 0
v8.stream = { Vector3.new(20, -2, 6), 0.22 }
local function v_u_26(p20, p21)
    local v22 = p20 / 6 + 0.5
    local v23 = math.floor(v22) * 6
    local v24 = p21 / 6 + 0.5
    local v25 = math.floor(v24) * 6
    return ((v23 - 21) / 17) ^ 2 + ((v25 + 7) / 13) ^ 2 < 1 and -6 or (v23 > 30 and v25 > 14 and (v23 + v25 > 62 and 12 or 6) or (v23 < -20 and v25 > 26 and 6 or 0))
end
local function v_u_37(p27, p28, p29)
    -- upvalues: (copy) v_u_26
    if p29 < v_u_26(p27, p28) then
        return false
    end
    local v30 = math.noise(p27 * 0.06, p28 * 0.06, p29 * 0.05 + 7)
    local v31 = (p27 / 45) ^ 2 + ((p28 - 3) / 38) ^ 2
    local v32 = math.sqrt(v31) + v30 * 0.3
    if v32 < 1 and p29 < 46 * (1 - v32 ^ 2.4) ^ 0.5 + 4 then
        return true
    end
    if p28 < -28 and p28 > -86 then
        local v33 = p28 * 0.09
        local v34 = p27 - math.sin(v33) * 3
        if math.abs(v34) < 9 + v30 * 5 and p29 < 15 + v30 * 7 then
            return true
        end
    end
    local v35 = ((p27 + 46) / 19) ^ 2 + ((p28 - 8) / 15) ^ 2
    if v35 < 1 and p29 < 17 * (1 - v35) ^ 0.4 then
        return true
    end
    local v36
    if p29 > 24 then
        v36 = (p27 - -4) ^ 2 + (p28 - 14) ^ 2 < (8.5 + v30 * 5) ^ 2
    else
        v36 = false
    end
    return v36
end
local v_u_38 = nil
local function v_u_42(p39, p40)
    -- upvalues: (copy) v_u_26, (ref) v_u_38
    local v41 = v_u_26(p39, p40) + 2
    while v41 < 90 and not v_u_38(p39, p40, v41) do
        v41 = v41 + 0.5
    end
    return v41
end
local function v_u_56(p43, p44, p45, p46, p47, p48)
    -- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_4, (copy) v_u_9, (copy) v_u_10
    local v49 = p45 / 1.7
    local v50 = math.ceil(v49)
    local v51 = math.clamp(v50, 3, 9)
    local v52 = p44 * v_u_5(0, p47 * -2, 0)
    local v53 = (p45 + 2) / v51
    for v54 = 1, v51 do
        local v55 = p46 * (1 - (v54 - 1) / v51) ^ 1.35 + 0.22
        v52 = v52 * CFrame.Angles(p48:NextNumber(-0.03, 0.03), p48:NextNumber(0.15, 0.5), p48:NextNumber(-0.03, 0.03))
        v_u_2(p43, p47 < 0 and "Stalactite" or "Stalagmite", v_u_4(v55, v53 + 0.3, v55 * 0.92), v52 * v_u_5(0, p47 * v53 * (v54 - 0.5), 0), v_u_9[1]:Lerp(v_u_10, v54 / v51 * 0.8))
    end
end
local function v_u_71(p57, p58, p59, p60, p61, p62, p63, p64)
    -- upvalues: (copy) v_u_56, (copy) v_u_26, (copy) v_u_42, (copy) v_u_5
    v_u_56(p57, p58, p59, p60, p61, p62)
    for _ = 1, p62:NextInteger(1, 3) do
        local v65 = p62:NextNumber(0, 6.28)
        local v66 = math.cos(v65) * p60 * 0.85
        local v67 = math.sin(v65) * p60 * 0.85
        local v68 = p59 * p62:NextNumber(0.25, 0.55)
        local v69 = p60 * p62:NextNumber(0.35, 0.6)
        if p61 > 0 and v_u_26(p63 + v66, p64 - v67) == v_u_26(p63, p64) then
            ::l5::
            v_u_56(p57, p58 * v_u_5(v66, 0, v67), v68, v69, p61, p62)
        elseif p61 < 0 then
            local v70 = v_u_42(p63 + v66, p64 - v67) - v_u_42(p63, p64)
            if math.abs(v70) < 1 then
                goto l5
            end
        end
    end
end
local function v_u_82(p72, p73, p74, p75)
    -- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_6, (copy) v_u_7, (copy) v_u_16, (copy) v_u_17, (copy) v_u_15
    for v76 = 1, p74 do
        local v77 = p75:NextNumber(0.7, 2.1)
        local v78 = p75:NextNumber(0.8, 1.7)
        local v79 = p73 * v_u_5(p75:NextNumber(-2, 2), 0, p75:NextNumber(-2, 2)) * CFrame.Angles(p75:NextNumber(-0.15, 0.15), p75:NextNumber(0, 6), 0)
        v_u_3(v_u_2(p72, "Mushroom stem", v_u_4(0.28, v77, 0.28), v79 * v_u_5(0, v77 / 2, 0), v_u_6(150, 164, 146), v_u_7.SmoothPlastic))
        v_u_3(v_u_2(p72, "Mushroom", v_u_4(v78, 0.4, v78), v79 * v_u_5(0, v77, 0), v_u_16, v_u_7.Neon))
        v_u_3(v_u_2(p72, "Mushroom", v_u_4(v78 * 0.62, 0.36, v78 * 0.62), v79 * v_u_5(0, v77 + 0.32, 0), v_u_17, v_u_7.Neon))
        if v76 == 1 then
            local v80 = Instance.new("PointLight")
            v80.Color = v_u_15
            v80.Range = 17
            v80.Brightness = 0.9
            local v81 = v_u_3(v_u_2(p72, "Glow", Vector3.new(0.2, 0.2, 0.2), v79 * v_u_5(0, v77 + 1.6, 0), v_u_15))
            v81.Transparency = 1
            v80.Parent = v81
        end
    end
end
local function v_u_92(p83, p84, p85, p86)
    -- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_6, (copy) v_u_7
    for _ = 1, p85 do
        local v87 = p86:NextNumber(0.5, 1.5)
        local v88 = p84 * v_u_5(p86:NextNumber(-1.2, 1.2), 0, p86:NextNumber(-1, 1))
        v_u_3(v_u_2(p83, "Candle", v_u_4(0.42, v87, 0.42), v88 * v_u_5(0, v87 / 2, 0), v_u_6(226, 212, 184), v_u_7.SmoothPlastic))
        v_u_3(v_u_2(p83, "Candle flame", Vector3.new(0.2, 0.42, 0.2), v88 * v_u_5(0, v87 + 0.19, 0), v_u_6(255, 196, 104), v_u_7.Neon))
    end
    local v89 = v_u_3(v_u_2(p83, "Candle light", Vector3.new(0.2, 0.2, 0.2), p84 * v_u_5(0, 2.6, 0), v_u_6(255, 190, 110)))
    v89.Transparency = 1
    local v90 = Instance.new("PointLight")
    local v91 = v_u_6(255, 184, 104)
    v90.Name = "Flicker"
    v90.Color = v91
    v90.Range = 18
    v90.Brightness = 1.1
    v90.Parent = v89
end
local function v_u_102(p93, p94)
    -- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_6, (copy) v_u_7
    local v95 = Instance.new("Model")
    v95.Name = "Shed skin"
    v95.Parent = p93
    for v96 = 0, 21 do
        local v97 = (v96 + 2) / 25 * 3.141592653589793
        local v98 = math.sin(v97) ^ 0.5 * 2.7
        local v99 = CFrame.Angles
        local v100 = v96 * 0.55
        p94 = p94 * v99(0, math.sin(v100) * 0.42, 0) * v_u_5(0, 0, -1.75)
        for _, v101 in { -1, 1 } do
            v_u_3(v_u_2(v95, "Skin", v_u_4(v98 * 0.52, v98 * 0.5, 1.95), p94 * v_u_5(v101 * v98 * 0.24, v98 * 0.25, 0) * CFrame.Angles(0, 0, v101 * -0.35), v96 % 2 == 0 and v_u_6(232, 222, 196) or v_u_6(196, 186, 158), v_u_7.Fabric)).Transparency = 0.12
        end
    end
end
function v8.gateway(p103)
    -- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_5, (copy) v_u_9, (copy) v_u_10, (copy) v_u_56, (copy) v_u_13, (copy) v_u_7, (copy) v_u_14, (copy) v_u_3, (copy) v_u_6, (copy) v_u_15
    local v104 = Instance.new("Model")
    v104.Name = "Sage gate"
    local v105 = Random.new(3)
    for _, v106 in {
        {
            -7.6,
            3.4,
            5.4,
            7.4,
            7
        },
        {
            7.8,
            3.6,
            5.6,
            7.6,
            7.4
        },
        {
            -6.8,
            9.4,
            5,
            5.6,
            6.4
        },
        {
            7,
            9.8,
            5,
            5.6,
            6
        },
        {
            -3.4,
            14,
            8,
            4.4,
            6.8
        },
        {
            4,
            14.4,
            8.4,
            4.2,
            6.4
        },
        {
            0.4,
            17,
            8,
            2.6,
            5.4
        },
        {
            -11.6,
            2,
            4.6,
            4.4,
            5.6
        },
        {
            12,
            1.8,
            4.4,
            4,
            5.2
        },
        {
            -10.4,
            6.4,
            3.4,
            4,
            4.6
        },
        {
            10.8,
            6,
            3.2,
            3.6,
            4.6
        }
    } do
        v_u_2(v104, "Gate stone", v_u_4(v106[3], v106[4], v106[5]), p103 * v_u_5(v106[1], v106[2], 1 + v105:NextNumber(-0.6, 0.6)) * CFrame.Angles(v105:NextNumber(-0.06, 0.06), v105:NextNumber(-0.14, 0.14), v105:NextNumber(-0.07, 0.07)), v_u_9[v105:NextInteger(1, 2)])
    end
    for _, v107 in {
        {
            -8.6,
            2.2,
            -2.8,
            5,
            4.4
        },
        {
            -10.8,
            5.4,
            -1.4,
            5.4,
            4.6
        },
        {
            -8.2,
            8.6,
            -1.8,
            4.6,
            5
        },
        {
            -7.2,
            13,
            -1.8,
            5.6,
            4.4
        },
        {
            -2.6,
            15.6,
            -2,
            6,
            3.8
        },
        {
            2.8,
            16.4,
            -1.8,
            6.4,
            4
        },
        {
            7.6,
            13.4,
            -1.6,
            5.4,
            4.8
        },
        {
            8.6,
            8.8,
            -1.8,
            4.8,
            5.4
        },
        {
            11,
            5,
            -1.6,
            5.2,
            4.8
        },
        {
            8.8,
            2.2,
            -2.8,
            4.8,
            4.6
        },
        {
            -14.4,
            1.4,
            0,
            5,
            3.6
        },
        {
            14.6,
            1.4,
            0,
            4.8,
            3.4
        },
        {
            0,
            18.4,
            1,
            6,
            3
        }
    } do
        v_u_2(v104, "Gate stone", v_u_4(v107[4], v107[5], 4.6), p103 * v_u_5(v107[1], v107[2], v107[3] + 1.4) * CFrame.Angles(v105:NextNumber(-0.22, 0.22), v105:NextNumber(-0.3, 0.3), v105:NextNumber(-0.5, 0.5)), v105:NextNumber() < 0.3 and v_u_10 or v_u_9[v105:NextInteger(1, 2)])
    end
    for _, v108 in {
        { -4.4, 12, 2 },
        { -2.2, 12, 3.2 },
        { 0.8, 12.4, 2.2 },
        { 3.4, 12.4, 3.6 },
        { 5, 12, 1.8 }
    } do
        v_u_56(v104, p103 * v_u_5(v108[1], v108[2], -0.6), v108[3], 1.3, -1, v105)
    end
    v_u_2(v104, "Gate step", Vector3.new(17, 0.8, 9), p103 * v_u_5(0, 0.1, 0), v_u_9[2])
    v_u_2(v104, "Gate moss", Vector3.new(6, 0.7, 5), p103 * v_u_5(-3.6, 16.4, 1), v_u_13, v_u_7.Grass)
    v_u_2(v104, "Gate moss", Vector3.new(3.6, 0.6, 4), p103 * v_u_5(10.8, 8, 1), v_u_13, v_u_7.Grass)
    for _, v109 in { -4.6, 1.6, 5.4 } do
        v_u_2(v104, "Root", v_u_4(0.4, 5 + v109 % 2, 0.4), p103 * v_u_5(v109, 13, -2.7) * CFrame.Angles(0.05, 0, v109 * 0.02), v_u_14, v_u_7.Wood)
    end
    v_u_2(v104, "Gate back", Vector3.new(11.4, 14, 1.4), p103 * v_u_5(0, 6.9, 3.1), v_u_9[2])
    for _, v110 in {
        {
            -3.4,
            2.6,
            3.9,
            7,
            6
        },
        {
            3.6,
            2.2,
            4.1,
            6.8,
            5.2
        },
        {
            0.4,
            5.6,
            4.3,
            6,
            5
        },
        {
            -4.2,
            7.8,
            3.8,
            5.6,
            5.4
        },
        {
            4.6,
            7.6,
            3.8,
            5.4,
            5.6
        },
        {
            0.2,
            10.2,
            4,
            6.6,
            5
        },
        {
            -4,
            12.4,
            3.7,
            5.6,
            4.6
        },
        {
            4,
            12.6,
            3.7,
            5.8,
            4.6
        },
        {
            0,
            14.8,
            3.3,
            7,
            3.6
        }
    } do
        v_u_2(v104, "Gate stone", v_u_4(v110[4], v110[5], 2.8), p103 * v_u_5(v110[1], v110[2], v110[3]) * CFrame.Angles(v105:NextNumber(-0.14, 0.14), v105:NextNumber(-0.24, 0.24), v105:NextNumber(-0.35, 0.35)), v105:NextNumber() < 0.25 and v_u_10 or v_u_9[v105:NextInteger(1, 2)])
    end
    v_u_2(v104, "Gate moss", Vector3.new(3.8, 0.5, 1.8), p103 * v_u_5(0.6, 8.3, 5) * CFrame.Angles(0, 0.1, 0.05), v_u_13, v_u_7.Grass)
    v_u_3(v_u_2(v104, "Dark", Vector3.new(10.6, 13, 0.4), p103 * v_u_5(0, 6.8, 1.6), v_u_6(10, 11, 14), v_u_7.SmoothPlastic)).Name = "Dark"
    local v111 = v_u_3(v_u_2(v104, "Veil", Vector3.new(10, 12.6, 0.3), p103 * v_u_5(0, 6.6, 0), v_u_6(34, 44, 48), v_u_7.SmoothPlastic))
    v111.Transparency = 0.45
    local v112 = Instance.new("ParticleEmitter")
    local v113 = NumberRange.new(2, 3.4)
    local v114 = NumberRange.new(0.4, 1.4)
    v112.Name = "Mist"
    v112.Texture = "rbxasset://textures/particles/smoke_main.dds"
    v112.Rate = 16
    v112.Lifetime = v113
    v112.Speed = v114
    local v115 = NumberSequence.new(2.6, 5)
    local v116 = ColorSequence.new(v_u_6(96, 122, 118))
    v112.Size = v115
    v112.Color = v116
    v112.LightInfluence = 0.8
    v112.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.6), NumberSequenceKeypoint.new(1, 1) })
    local v117 = Enum.NormalId.Front
    local v118 = Vector2.new(35, 35)
    local v119 = NumberRange.new(0, 360)
    local v120 = NumberRange.new(-14, 14)
    v112.EmissionDirection = v117
    v112.SpreadAngle = v118
    v112.Rotation = v119
    v112.RotSpeed = v120
    v112.Parent = v111
    local v121 = Instance.new("PointLight")
    v121.Color = v_u_15
    v121.Range = 18
    v121.Brightness = 0.8
    v121.Parent = v111
    v104.PrimaryPart = v111
    return v104
end
function v8.shut(p122, p123)
    -- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_9
    local v124 = p122.PrimaryPart
    if v124:GetAttribute("Closed") ~= p123 then
        v124:SetAttribute("Closed", p123)
        local v125 = v124.Mist
        local v126 = v124.PointLight
        v125.Enabled = not p123
        v126.Enabled = not p123
        local v127 = p122:FindFirstChild("Boulder") or v_u_2(p122, "Boulder", Vector3.new(11, 12.4, 2.4), v124.CFrame * v_u_5(0, -13, 0.9), v_u_9[1])
        game:GetService("TweenService"):Create(v127, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            ["CFrame"] = v124.CFrame * v_u_5(0, p123 and -0.4 or -13.4, 0.9)
        }):Play()
    end
end
function v8.ground(p128)
    -- upvalues: (copy) v_u_37, (copy) v_u_1, (copy) v_u_9, (copy) v_u_10, (copy) v_u_11, (copy) v_u_7, (copy) v_u_12, (copy) v_u_13, (ref) v_u_38, (copy) v_u_5, (copy) v_u_2, (copy) v_u_4, (copy) v_u_26, (copy) v_u_3, (copy) v_u_6, (copy) v_u_92, (copy) v_u_42, (copy) v_u_71, (copy) v_u_14, (copy) v_u_82, (copy) v_u_102, (copy) v_u_15
    local v129 = Instance.new("Model")
    v129.Name = "Hollowroot Cave"
    local v_u_130 = {}
    local v136 = {
        ["rock"] = v_u_9,
        ["pale"] = v_u_10,
        ["floor"] = function(p131, p132, p133)
            -- upvalues: (ref) v_u_11, (ref) v_u_7, (ref) v_u_12, (ref) v_u_9, (ref) v_u_13
            if p133 < 0 then
                return v_u_11, v_u_7.Pebble
            elseif p133 > 3 then
                return nil
            elseif p132 < -26 then
                return v_u_12:Lerp(v_u_9[2], 0.4), v_u_7.Ground
            elseif p133 > 0 then
                return v_u_13:Lerp(v_u_12, 0.55), v_u_7.Grass
            else
                local v134 = (p131 - -4) ^ 2 + (p132 - 14) ^ 2
                local v135 = math.sqrt(v134) + math.noise(p131 * 0.13, p132 * 0.13, 3) * 9
                if v135 < 11 then
                    return v_u_13, v_u_7.Grass
                elseif v135 < 16 then
                    return v_u_13:Lerp(v_u_12, 0.28), v_u_7.Grass
                elseif v135 < 22 then
                    return v_u_13:Lerp(v_u_12, 0.6), v_u_7.Grass
                else
                    return v_u_12:Lerp(v_u_9[2], 0.25 + math.noise(p131 * 0.2, p132 * 0.2, 9) * 0.5), v_u_7.Ground
                end
            end
        end
    }
    v_u_1.cubes(v129, "Cave rock", p128, 15, -3, 13, function(p137, p138, p139)
        -- upvalues: (copy) v_u_130, (ref) v_u_37
        local v140 = ((p139 + 64) * 128 + p137 + 64) * 128 + p138 + 64
        if v_u_130[v140] == nil then
            v_u_130[v140] = v_u_37(p137 * 6, p138 * 6, (p139 - 0.5) * 6 + 1)
        end
        if v_u_130[v140] then
            return false
        end
        for v141 = -1, 1 do
            for v142 = -1, 1 do
                local v143 = p137 + v141
                local v144 = p138 + v142
                local v145 = p139 + -1
                local v146 = ((v145 + 64) * 128 + v143 + 64) * 128 + v144 + 64
                if v_u_130[v146] == nil then
                    v_u_130[v146] = v_u_37(v143 * 6, v144 * 6, (v145 - 0.5) * 6 + 1)
                end
                if v_u_130[v146] then
                    return true
                end
                local v147 = p137 + v141
                local v148 = p138 + v142
                local v149 = p139 + 0
                local v150 = ((v149 + 64) * 128 + v147 + 64) * 128 + v148 + 64
                if v_u_130[v150] == nil then
                    v_u_130[v150] = v_u_37(v147 * 6, v148 * 6, (v149 - 0.5) * 6 + 1)
                end
                if v_u_130[v150] then
                    return true
                end
                local v151 = p137 + v141
                local v152 = p138 + v142
                local v153 = p139 + 1
                local v154 = ((v153 + 64) * 128 + v151 + 64) * 128 + v152 + 64
                if v_u_130[v154] == nil then
                    v_u_130[v154] = v_u_37(v151 * 6, v152 * 6, (v153 - 0.5) * 6 + 1)
                end
                if v_u_130[v154] then
                    return true
                end
            end
        end
        return false
    end, true, v136)
    v_u_38 = function(p155, p156, p157)
        -- upvalues: (copy) v_u_130, (ref) v_u_37
        local v158 = p155 / 6 + 0.5
        local v159 = math.floor(v158)
        local v160 = p156 / 6 + 0.5
        local v161 = math.floor(v160)
        local v162 = (p157 + 1) / 6
        local v163 = math.ceil(v162)
        local v164
        if v163 > 0 and v163 <= 13 then
            local v165 = ((v163 + 64) * 128 + v159 + 64) * 128 + v161 + 64
            if v_u_130[v165] == nil then
                v_u_130[v165] = v_u_37(v159 * 6, v161 * 6, (v163 - 0.5) * 6 + 1)
            end
            v164 = not v_u_130[v165]
        else
            v164 = false
        end
        return v164
    end
    local v166 = Random.new(17)
    local v167 = Random.new(31)
    for v168 = 1, 10 do
        for v169 = -14, 14 do
            for v170 = -14, 14 do
                local v171 = ((v168 + 64) * 128 + v169 + 64) * 128 + v170 + 64
                if v_u_130[v171] == nil then
                    v_u_130[v171] = v_u_37(v169 * 6, v170 * 6, (v168 - 0.5) * 6 + 1)
                end
                if v_u_130[v171] then
                    local v172 = v169 * 6
                    local v173 = v170 * 6
                    local v174 = (v168 - 0.5) * 6 - 1
                    for _, v175 in {
                        { 1, 0, 0 },
                        { -1, 0, 0 },
                        { 0, 1, 0 },
                        { 0, -1, 0 },
                        { 0, 0, 1 }
                    } do
                        local v176
                        if v172 > 20 and (v173 > -20 and v173 < 2) then
                            v176 = v168 < 4
                        else
                            v176 = false
                        end
                        local v177 = v169 + v175[1]
                        local v178 = v170 + v175[2]
                        local v179 = v168 + v175[3]
                        local v180 = ((v179 + 64) * 128 + v177 + 64) * 128 + v178 + 64
                        if v_u_130[v180] == nil then
                            v_u_130[v180] = v_u_37(v177 * 6, v178 * 6, (v179 - 0.5) * 6 + 1)
                        end
                        if not v_u_130[v180] and (v175[3] ~= 1 or v168 <= 9) and not v176 and v167:NextNumber() < (v168 < 4 and 0.8 or 0.5) then
                            local v181 = v175[3] == 1 and v167:NextNumber(0.5, 2.2) or v167:NextNumber(0.4, 1.7)
                            local v182 = v167:NextNumber(5, 9)
                            local v183 = v167:NextNumber(3.6, 7.4)
                            local v184 = p128 * v_u_5(v172 + v175[1] * (5.2 - v181), v174 + v175[3] * (5.2 - v181), -(v173 + v175[2] * (5.2 - v181))) * ((v175[3] == 1 and CFrame.Angles(1.5707963267948966, 0, 0) or CFrame.Angles(0, v175[1] == 0 and 0 or 1.5707963267948966, 0)) * CFrame.new(v167:NextNumber(-1.4, 1.4), v167:NextNumber(-1.4, 1.4), 0) * CFrame.Angles(v167:NextNumber(-0.24, 0.24), v167:NextNumber(-0.24, 0.24), v167:NextNumber(-0.5, 0.5)))
                            local v185 = v_u_2(v129, "Rough rock", v_u_4(v182, v183, 4.4), v184, v167:NextNumber() < 0.14 and v_u_10 or v_u_9[v167:NextInteger(1, 2)]:Lerp(v_u_10, v167:NextNumber(0, 0.3)))
                            if v168 > 2 then
                                v185.CastShadow = false
                            end
                            if v175[3] == 0 and (v174 - 3 < v_u_26(v172, v173) + 1 and v167:NextNumber() < 0.6) then
                                local v186 = v_u_2
                                local v187 = v_u_4(v167:NextNumber(1.8, 4), v167:NextNumber(1.2, 3), v167:NextNumber(1.8, 3.4))
                                local v188 = v_u_5
                                local v189 = v172 + v175[1] * 2.6
                                local v190 = v167:NextNumber(-2, 2)
                                local v191 = v175[2]
                                local v192 = v189 + v190 * math.abs(v191)
                                local v193 = v_u_26(v172, v173) + 0.3
                                local v194 = v173 + v175[2] * 2.6
                                local v195 = v167:NextNumber(-2, 2)
                                local v196 = v175[1]
                                v186(v129, "Rough rock", v187, p128 * v188(v192, v193, -(v194 + v195 * math.abs(v196))) * CFrame.Angles(v167:NextNumber(-0.4, 0.4), v167:NextNumber(0, 6), v167:NextNumber(-0.4, 0.4)), v_u_9[v167:NextInteger(1, 2)])
                            end
                        end
                    end
                end
            end
        end
    end
    for v197 = 1, 46 do
        local v198 = v167:NextNumber(0, 6.28)
        local v199 = v167:NextNumber(7, 25)
        local v200 = -4 + math.cos(v198) * v199
        local v201 = 14 + math.sin(v198) * v199
        if v_u_26(v200, v201) == 0 and (v_u_26(v200 + 3, v201) == 0 and (v_u_26(v200, v201 - 3) == 0 and (v_u_26(v200 + 3, v201 - 3) == 0 and v_u_37(v200, v201, 3)))) then
            local v202 = v_u_3
            local v203 = v_u_2
            local v204 = v_u_4(v167:NextNumber(2.4, 6), 0.3, v167:NextNumber(2, 5))
            local v205 = p128 * v_u_5(v200, v197 * 0.004 + -0.1, -v201) * CFrame.Angles(0, v167:NextNumber(0, 6), 0)
            local v206 = v_u_13
            local v207 = v_u_12
            local v208 = (v199 - 9) / 26
            v202(v203(v129, "Moss", v204, v205, v206:Lerp(v207, (math.clamp(v208, 0, 0.55))), v_u_7.Grass))
        end
    end
    v_u_3(v_u_2(v129, "Pool water", Vector3.new(37, 0.4, 30), p128 * v_u_5(21, -1.5, 7), v_u_6(70, 128, 128), v_u_7.Glass)).Transparency = 0.3
    local v209 = p128 * v_u_5(-4, 0, -14)
    v_u_2(v129, "Rock foot", Vector3.new(11, 1, 11), v209 * v_u_5(0, 0.3, 0) * CFrame.Angles(0, 0.2, 0), v_u_9[2])
    v_u_2(v129, "Rock foot", Vector3.new(8.6, 1.2, 8.6), v209 * v_u_5(0, 1.2, 0), v_u_9[1])
    v_u_2(v129, "Training rock", Vector3.new(6.2, 2, 6.2), v209 * v_u_5(0, 2.7, 0), v_u_6(150, 146, 138))
    for _, v210 in {
        { -8.2, -4 },
        { 8.2, -3.4 },
        { -7.8, 5 },
        { 8.2, 5.4 }
    } do
        v_u_92(v129, v209 * v_u_5(v210[1], -0.1, v210[2]), 4, v166)
    end
    local v211 = 0
    local v212 = 0
    while v211 < 34 and v212 < 900 do
        v212 = v212 + 1
        local v213 = v166:NextNumber(-56, 42)
        local v214 = v166:NextNumber(-72, 38)
        if v_u_37(v213, v214, v_u_26(v213, v214) + 4) and (v213 - -4) ^ 2 + (v214 - 14) ^ 2 > 169 then
            local v215 = v_u_42(v213, v214)
            local v216 = v215 - v_u_26(v213, v214)
            if v216 > 11 and v215 < 60 then
                v211 = v211 + 1
                local v217 = v166:NextNumber(3, 6) + v216 * v166:NextNumber(0.08, 0.26)
                local v218 = v216 - 8
                local v219 = math.min(v217, v218)
                v_u_71(v129, p128 * v_u_5(v213, v215, -v214), v219, v166:NextNumber(1.7, 2.7) + v216 * 0.04, -1, v166, v213, v214)
                if v211 % 3 == 0 and (math.abs(v213) > 12 and v214 > -30) then
                    local v220 = v213 + 16
                    if (math.abs(v220) > 5 or v214 > 26) and v_u_26(v213, v214) >= 0 then
                        v_u_71(v129, p128 * v_u_5(v213, v_u_26(v213, v214), -v214), v219 * 0.5, v166:NextNumber(2, 3.2), 1, v166, v213, v214)
                    end
                end
            end
        end
    end
    for _, v221 in {
        { -26, -14, 4.6 },
        { 31, 9, 4 }
    } do
        local v222 = v_u_26(v221[1], v221[2])
        local v223 = v_u_42(v221[1], v221[2]) + 3 - v222
        for v224 = 0, 7 do
            local v225 = v221[3] * (((v224 - 3.5) / 3.5) ^ 2 * 0.55 + 1)
            v_u_2(v129, "Column", v_u_4(v225, v223 / 8 + 0.6, v225 * 0.94), p128 * v_u_5(v221[1], v222 + v223 * (v224 + 0.5) / 8, -v221[2]) * CFrame.Angles(0, v224 * 0.5, 0), v224 % 2 == 0 and v_u_9[1] or v_u_10:Lerp(v_u_9[1], 0.5))
        end
    end
    for v226 = 0, 13 do
        local v227 = v226 / 14 * 6.28 + v166:NextNumber(-0.15, 0.15)
        local v228 = v226 % 3 * 3 + 44
        local v229 = 5
        while v229 < 24 do
            if v_u_38(-4 + math.cos(v227) * v229, 14 - math.sin(v227) * v229, v228) then
                local v230 = v229 + 0.7
                if v_u_38(-4 + math.cos(v227) * v230, 14 - math.sin(v227) * v230, v228) then
                    break
                end
            end
            v229 = v229 + 0.25
        end
        if v229 < 24 then
            local v231 = v209 * v_u_5(math.cos(v227) * (v229 + 0.7), v228, math.sin(v227) * (v229 + 0.7)) * CFrame.Angles(0, -v227, 0)
            v_u_3(v_u_2(v129, "Root", Vector3.new(4.4, 0.8, 0.8), v231 * v_u_5(1.9, -0.3, 0) * CFrame.Angles(0, 0, 0.16), v_u_14, v_u_7.Wood))
            local v232 = v166:NextNumber(0.02, 0.1)
            for v233 = 1, v226 * 5 % 7 + 4 do
                local v234 = v231 * CFrame.Angles(v166:NextNumber(-0.09, 0.09), 0, v233 < 3 and -v232 or v166:NextNumber(-0.09, 0.09))
                local v235 = 0.62 - v233 * 0.05
                local v236 = math.max(v235, 0.16)
                v_u_3(v_u_2(v129, "Root", v_u_4(v236, 3.3, v236), v234 * v_u_5(0, -1.5, 0), v_u_14, v_u_7.Wood))
                v231 = v234 * v_u_5(0, -3, 0)
                if v233 > 2 and (v233 + v226) % 2 == 0 then
                    v_u_3(v_u_2(v129, "Leaf", Vector3.new(0.9, 0.16, 0.6), v231 * CFrame.Angles(0.5, v226 + v233, 0.3) * v_u_5(0.4, 0, 0), v_u_13, v_u_7.Grass))
                end
            end
        end
    end
    local v237 = 24
    while v237 < 60 and not v_u_38(v237, -9, 13) do
        v237 = v237 + 0.5
    end
    local v238 = p128 * v_u_5(v237, 14, 9)
    v_u_2(v129, "Spring lip", Vector3.new(3.4, 1, 5.6), v238 * v_u_5(0.6, -0.9, 0), v_u_9[2])
    v_u_3(v_u_2(v129, "Spring", Vector3.new(2.6, 0.5, 4), v238 * v_u_5(0.4, -0.3, 0), v_u_6(120, 190, 196), v_u_7.Glass)).Transparency = 0.35
    for v239 = 0, 2 do
        v_u_3(v_u_2(v129, "Trickle", Vector3.new(0.35, 15.6, 1.2), v238 * v_u_5(-1.1 - v239 % 2 * 0.2, -8, (v239 - 1) * 1.15), v239 == 1 and v_u_6(196, 226, 230) or v_u_6(150, 204, 210), v_u_7.Glass)).Transparency = 0.4
    end
    local v240 = v_u_3(v_u_2(v129, "Splash", Vector3.new(3, 0.4, 4.4), v238 * v_u_5(-1.4, -15.2, 0), Color3.new(1, 1, 1)))
    v240.Transparency = 1
    local v241 = Instance.new("ParticleEmitter")
    local v242 = NumberRange.new(0.9, 1.6)
    local v243 = NumberRange.new(1, 2.4)
    local v244 = Vector2.new(60, 60)
    v241.Texture = "rbxasset://textures/particles/smoke_main.dds"
    v241.Rate = 7
    v241.Lifetime = v242
    v241.Speed = v243
    v241.SpreadAngle = v244
    local v245 = NumberSequence.new(1, 2.6)
    local v246 = ColorSequence.new(v_u_6(206, 230, 232))
    local v247 = NumberRange.new(0, 360)
    v241.Size = v245
    v241.Color = v246
    v241.LightInfluence = 0.9
    v241.Rotation = v247
    v241.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.7), NumberSequenceKeypoint.new(1, 1) })
    v241.Parent = v240
    for _, v248 in {
        { -30, 24 },
        { 37, 21 },
        { -8, -20 },
        { 8, 30 },
        { -50, 2 },
        { -40, 16 },
        { 7, -52 },
        { 36, -4 },
        { -20, -4 }
    } do
        v_u_82(v129, p128 * v_u_5(v248[1], v_u_26(v248[1], v248[2]), -v248[2]), 5, v166)
    end
    v_u_102(v129, p128 * v_u_5(-38, 0.1, 4) * CFrame.Angles(0, 1.2217304763960306, 0))
    for _, v249 in {
        { -22, 14 },
        { 14, 22 },
        { -14, 30 },
        { -13, -9 }
    } do
        v_u_1.stoneNinja(v129, CFrame.lookAt((p128 * v_u_5(v249[1], v_u_26(v249[1], v249[2]), -v249[2])).Position, (v209 * v_u_5(0, v_u_26(v249[1], v249[2]), 0)).Position))
    end
    for _, v250 in {
        { -6.4, -36 },
        { 6.6, -37 }
    } do
        v_u_1.lantern(v129, p128 * v_u_5(v250[1], 0, -v250[2]))
    end
    for v251 = 1, 34 do
        local v252 = v166:NextNumber(-40, 38)
        local v253 = v166:NextNumber(-26, 34)
        if (math.abs(v252) > 7 or v253 > 0) and (v_u_37(v252, v253, v_u_26(v252, v253) + 3) and (v_u_26(v252, v253) >= 0 and (v252 - -4) ^ 2 + (v253 - 14) ^ 2 > 144)) then
            v_u_2(v129, "Stone", v_u_4(v166:NextNumber(1, 3), v166:NextNumber(0.8, 2), v166:NextNumber(1, 2.6)), p128 * v_u_5(v252, v_u_26(v252, v253) + 0.1, -v253) * CFrame.Angles(v166:NextNumber(-0.4, 0.4), v251, v166:NextNumber(-0.4, 0.4)), v_u_9[v251 % 2 + 1])
            local v254 = v252 + v166:NextNumber(-2, 2)
            local v255 = v253 + v166:NextNumber(-1.6, 1.6)
            local v256 = v_u_4(v166:NextNumber(0.6, 1.4), v166:NextNumber(0.6, 1.2), v166:NextNumber(0.6, 1.3))
            if v_u_38(v254, v255, v_u_26(v252, v253) - 1) or v_u_26(v254, v255) == v_u_26(v252, v253) then
                v_u_2(v129, "Stone", v256, p128 * v_u_5(v254, v_u_26(v252, v253) + 0.1, -v255) * CFrame.Angles(0.3, v251 * 2, 0.2), v_u_9[v251 % 2 + 1])
            end
        end
    end
    local v257 = v_u_2(v129, "Edge", Vector3.new(30, 2, 30), v209 * v_u_5(0, 56, 0), v_u_9[1])
    v257.Transparency = 1
    v257.CanQuery = false
    v257.CastShadow = false
    local v258 = v_u_3(v_u_2(v129, "Moon", Vector3.new(1, 1, 1), v209 * v_u_5(0, 54, 0), v_u_6(190, 212, 255)))
    v258.Transparency = 1
    local v259 = Instance.new("SpotLight")
    local v260 = Enum.NormalId.Bottom
    local v261 = v_u_6(190, 212, 255)
    v259.Face = v260
    v259.Angle = 44
    v259.Range = 60
    v259.Brightness = 4.5
    v259.Color = v261
    v259.Shadows = true
    v259.Parent = v258
    local v262 = v_u_3(v_u_2(v129, "Fill", Vector3.new(1, 1, 1), v209 * v_u_5(0, 14, 0), v_u_6(150, 180, 220)))
    v262.Transparency = 1
    local v263 = Instance.new("PointLight")
    v263.Color = v_u_6(150, 178, 214)
    v263.Range = 46
    v263.Brightness = 0.85
    v263.Parent = v262
    local v264 = v_u_3(v_u_2(v129, "Pool glow", Vector3.new(1, 1, 1), p128 * v_u_5(22, 2, 7), v_u_15))
    v264.Transparency = 1
    local v265 = Instance.new("PointLight")
    v265.Color = v_u_6(96, 190, 190)
    v265.Range = 26
    v265.Brightness = 0.9
    v265.Parent = v264
    return v129
end
function v8.sky(p266, p267)
    -- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_6, (copy) v_u_15
    local v_u_268 = Instance.new("Folder")
    v_u_268.Name = "SHC_PeakSky"
    local v269 = p266 * v_u_5(-4, 0, -14)
    local v270 = v_u_3(v_u_2(v_u_268, "Shaft", Vector3.new(1, 1, 1), v269, Color3.new(1, 1, 1)))
    v270.Transparency = 1
    local v271 = Instance.new("Attachment")
    local v272 = Instance.new("Attachment")
    v271.Position = Vector3.new(0, 54, 0)
    v272.Position = Vector3.new(0, 2, 0)
    v271.Parent = v270
    v272.Parent = v270
    for _, v273 in {
        { 7, 11, 0.9 },
        { 11, 17, 0.92 },
        { 15, 23, 0.945 }
    } do
        local v274 = Instance.new("Beam")
        local v275 = v273[1]
        local v276 = v273[2]
        v274.Attachment0 = v271
        v274.Attachment1 = v272
        v274.Width0 = v275
        v274.Width1 = v276
        v274.FaceCamera = true
        v274.LightEmission = 1
        v274.LightInfluence = 0
        v274.Segments = 1
        local v277 = ColorSequence.new(v_u_6(176, 204, 255))
        local v278 = NumberSequence.new({ NumberSequenceKeypoint.new(0, v273[3] - 0.06), NumberSequenceKeypoint.new(0.7, v273[3]), NumberSequenceKeypoint.new(1, 1) })
        v274.Color = v277
        v274.Transparency = v278
        v274.Parent = v270
    end
    local function v287(p279, p280, p281, p282)
        -- upvalues: (ref) v_u_3, (ref) v_u_2, (copy) v_u_268
        local v283 = v_u_3(v_u_2(v_u_268, p279, p280, p281, Color3.new(1, 1, 1)))
        v283.Transparency = 1
        local v284 = Instance.new("ParticleEmitter")
        for v285, v286 in p282 do
            v284[v285] = v286
        end
        v284.Parent = v283
        return v284
    end
    local v288 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.3),
        NumberSequenceKeypoint.new(0.8, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })
    v287("Dust", Vector3.new(15, 30, 15), v269 * v_u_5(0, 17, 0), {
        ["Lifetime"] = NumberRange.new(6, 10),
        ["Speed"] = NumberRange.new(0.2, 0.8),
        ["Size"] = NumberSequence.new(0.16),
        ["Color"] = ColorSequence.new(v_u_6(206, 222, 255)),
        ["Transparency"] = v288,
        ["SpreadAngle"] = Vector2.new(180, 180)
    })
    v287("Fireflies", Vector3.new(74, 14, 60), p266 * v_u_5(0, 9, 0), {
        ["Lifetime"] = NumberRange.new(5, 9),
        ["Speed"] = NumberRange.new(0.6, 1.8),
        ["Size"] = NumberSequence.new(0.34),
        ["Color"] = ColorSequence.new(v_u_15),
        ["Transparency"] = v288,
        ["SpreadAngle"] = Vector2.new(180, 180)
    })
    v287("Floor mist", Vector3.new(80, 1, 66), p266 * v_u_5(0, 1, -2), {
        ["Lifetime"] = NumberRange.new(9, 14),
        ["Speed"] = NumberRange.new(0.1, 0.5),
        ["Size"] = NumberSequence.new(9, 16),
        ["Color"] = ColorSequence.new(v_u_6(168, 186, 190)),
        ["Rotation"] = NumberRange.new(0, 360),
        ["RotSpeed"] = NumberRange.new(-3, 3),
        ["Squash"] = NumberSequence.new(-0.5),
        ["SpreadAngle"] = Vector2.new(85, 85),
        ["Transparency"] = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.3, 0.84),
            NumberSequenceKeypoint.new(0.7, 0.84),
            NumberSequenceKeypoint.new(1, 1)
        })
    })
    v287("Drips", Vector3.new(24, 1, 16), p266 * v_u_5(20, 26, 7), {
        ["Lifetime"] = NumberRange.new(1.05),
        ["Speed"] = NumberRange.new(0),
        ["Size"] = NumberSequence.new(0.12),
        ["Color"] = ColorSequence.new(v_u_6(190, 220, 230)),
        ["Squash"] = NumberSequence.new(1.6)
    })
    v_u_268:SetAttribute("Ready", true)
    v_u_268.Parent = p267
    local v_u_289 = nil
    return v_u_268, function(p290)
        -- upvalues: (ref) v_u_289
        if not v_u_289 or p290 % 2 < 0.02 then
            v_u_289 = {}
            for _, v291 in workspace:FindFirstChild("SHC_SagePlaces") and workspace.SHC_SagePlaces:GetChildren() or {} do
                if v291.Name == "Hollowroot Cave" then
                    for _, v292 in v291:GetDescendants() do
                        if v292.Name == "Flicker" then
                            local v293 = v_u_289
                            table.insert(v293, v292)
                        end
                    end
                end
            end
        end
        for v294, v295 in v_u_289 do
            v295.Brightness = 1.05 + 0.22 * math.noise(p290 * 2.2, v294 * 9)
        end
    end
end
v8.tooth = v_u_56
v8.mushrooms = v_u_82
v8.candles = v_u_92
return v8