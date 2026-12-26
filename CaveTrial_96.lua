-- game.ReplicatedStorage.SHC.CaveTrial
-- Decompiled game.ReplicatedStorage.SHC.CaveTrial

local v_u_1 = require(script.Parent:WaitForChild("PeakArt"))
local v_u_2 = require(script.Parent:WaitForChild("PeakTrial"))
local v_u_3 = require(script.Parent:WaitForChild("CaveArt"))
local v_u_4 = v_u_1.part
local v_u_5 = v_u_1.ghost
local v_u_6 = Vector3.new
local v_u_7 = CFrame.new
local v_u_8 = CFrame.Angles
local v_u_9 = Color3.fromRGB
local v_u_10 = Enum.Material
local v11 = {}
local v_u_12 = { v_u_9(104, 99, 100), v_u_9(82, 79, 84) }
local v_u_13 = v_u_9(124, 117, 112)
local v_u_14 = v_u_9(134, 128, 122)
local v_u_15 = v_u_9(92, 88, 90)
local v_u_16 = v_u_9(222, 212, 188)
local v_u_17 = v_u_9(196, 184, 158)
local v_u_18 = v_u_9(190, 212, 255)
local v_u_19 = v_u_2.lay({
    {
        0,
        4,
        4,
        0,
        0
    },
    {
        5.5,
        3,
        3,
        3,
        0
    },
    {
        6,
        2,
        2,
        8,
        -1
    },
    {
        6,
        2,
        2,
        4,
        -2
    },
    {
        6,
        1,
        4,
        0,
        -1
    },
    {
        6,
        2,
        2,
        -5,
        0
    },
    {
        6,
        1,
        1,
        -8,
        1
    },
    {
        6,
        1,
        1,
        -5,
        2
    },
    {
        6,
        3,
        3,
        -1,
        2,
        ["rest"] = true
    },
    {
        19,
        2,
        2,
        0,
        2,
        ["log"] = true
    },
    {
        6,
        2,
        1,
        5,
        3
    },
    {
        6,
        1,
        1,
        8,
        4
    },
    {
        6,
        1,
        1,
        4,
        3
    },
    {
        5.5,
        2,
        2,
        1,
        2
    }
}, Vector3.new(130, 0, 0))
v11.tops = v_u_19
v11.words = "Cross the stones to the ring. Fall and you have lost."
local v20 = v_u_19[#v_u_19]
local v_u_21 = v_u_6(v20.x - v20.w * 5 / 2 - 6.5 - 60, 1, 0)
v11.start = CFrame.lookAlong(v_u_6(v_u_19[1].x + 4, v_u_19[1].y, -v_u_19[1].f), Vector3.new(-1, 0, 0))
v11.arena = CFrame.lookAlong(v_u_6(v_u_21.X, v_u_21.Y, -v_u_21.Z), Vector3.new(1, 0, 0))
v11.low = -8.5
local v22 = v_u_2.inside
local v23 = v_u_2.shut
v11.inside = v22
v11.shut = v23
local v_u_25 = {
    ["rock"] = v_u_12,
    ["pale"] = v_u_13,
    ["floor"] = function(_, _, p24)
        -- upvalues: (copy) v_u_14, (copy) v_u_10, (copy) v_u_15
        if p24 == 0 then
            return v_u_14, v_u_10.Slate
        else
            return v_u_15, v_u_10.Slate
        end
    end
}
local function v_u_39(p26, p27, p28)
    -- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_6, (copy) v_u_16, (copy) v_u_17, (copy) v_u_10, (copy) v_u_8, (copy) v_u_5
    local v29 = p28 / 2.5 + 0.5
    local v30 = math.floor(v29)
    local v31 = p28 / v30
    for v32 = 0, v30 - 1 do
        local v33 = p27 * v_u_7(p28 / 2 - (v32 + 0.5) * v31, 0, 0)
        v_u_4(p26, "Bone", v_u_6(v31 - 0.35, 1.5, 3), v33 * v_u_7(0, -0.75, 0), v32 % 2 == 0 and v_u_16 or v_u_17, v_u_10.Slate)
        v_u_4(p26, "Bone", v_u_6(v31 + 0.1, 1.1, 1.5), v33 * v_u_7(0, -1.2, 0), v_u_17, v_u_10.Slate)
        for v34 = -1, 1, 2 do
            local v35 = (v32 + 0.5) / v30 * 3.141592653589793
            local v36 = math.sin(v35) * 0.5 + 0.8
            local v37 = v33 * v_u_7(0, -0.9, v34 * 1.4) * v_u_8(v34 * -0.45, 0, 0)
            v_u_5(v_u_4(p26, "Rib", v_u_6(0.85, 0.8, v36 * 3.2), v37 * v_u_7(0, 0, v34 * 1.5 * v36), v_u_16, v_u_10.Slate))
            local v38 = v37 * v_u_7(0, 0, v34 * 3 * v36) * v_u_8(v34 * -0.8, 0, 0)
            v_u_5(v_u_4(p26, "Rib", v_u_6(0.75, 0.7, v36 * 3.8), v38 * v_u_7(0, 0, v34 * 1.8 * v36), v_u_16, v_u_10.Slate))
            v_u_5(v_u_4(p26, "Rib", v_u_6(0.6, 0.55, v36 * 3), v38 * v_u_7(0, 0, v34 * 3.6 * v36) * v_u_8(v34 * -0.65, 0, 0) * v_u_7(0, 0, v34 * 1.35 * v36), v_u_17, v_u_10.Slate))
        end
    end
end
function v11.build(p40)
    -- upvalues: (copy) v_u_19, (copy) v_u_2, (copy) v_u_25, (copy) v_u_7, (copy) v_u_39, (copy) v_u_3, (copy) v_u_21, (copy) v_u_12, (copy) v_u_13, (copy) v_u_15, (copy) v_u_10, (copy) v_u_1, (copy) v_u_9
    local v41 = Instance.new("Model")
    v41.Name = "Sage trial"
    local v42 = Random.new(12)
    for v43, v44 in v_u_19 do
        v_u_2.little(v41, p40, v43, v44, v_u_25)
    end
    for v45, v46 in v_u_19 do
        if v46.log then
            local v47 = v_u_19[v45 - 1]
            local v48 = v47.x - v47.w * 5 / 2 + 2
            local v49 = v46.x + v46.w * 5 / 2 - 2
            v_u_39(v41, p40 * v_u_7((v48 + v49) / 2, v46.y + 0.25, -(v47.f + v46.f) / 2), v48 - v49)
        end
    end
    local v50 = v_u_3.candles
    local v51 = v_u_19[1]
    v50(v41, p40 * v_u_7(v51.x + -6, v51.y, -(v51.f + 7.6)), 4, v42)
    local v52 = v_u_3.candles
    local v53 = v_u_19[1]
    v52(v41, p40 * v_u_7(v53.x + 4, v53.y, -(v53.f + -8)), 3, v42)
    for v54, v55 in v_u_19 do
        if v55.rest then
            v_u_3.candles(v41, p40 * v_u_7(v55.x + 0, v55.y, -(v55.f + 5.4)), 4, v42)
        end
        local v56 = v54 % 2 == 0 and 1 or -1
        local v57 = v55.d < 2
        local v58 = v_u_3.mushrooms
        local v59 = v56 * (v55.d * 5 / 2 - (v57 and 0.5 or 1.6))
        v58(v41, p40 * v_u_7(v55.x + 0, v55.y, -(v55.f + v59)) * v_u_7(0, v57 and -0.6 or 0, 0), v57 and 2 or 3, v42)
    end
    v_u_2.ring(v41, p40 * v_u_7(v_u_21.X, v_u_21.Y, -v_u_21.Z), {
        ["fog"] = v_u_21.Y - -40,
        ["rock"] = v_u_12,
        ["pale"] = v_u_13,
        ["moss"] = v_u_15,
        ["mossOf"] = v_u_10.Slate,
        ["lantern"] = v_u_1.lantern,
        ["floor"] = { v_u_9(146, 139, 134), v_u_9(132, 126, 123) },
        ["band"] = v_u_9(98, 93, 98),
        ["rim"] = v_u_9(92, 88, 92),
        ["top"] = v_u_9(126, 120, 118)
    })
    for v60 = 0, 11 do
        local v61 = (v60 + 0.5) / 12 * 2 * 3.141592653589793
        if math.cos(v61) < 0.9 then
            v_u_3.mushrooms(v41, p40 * v_u_7(v_u_21.X + math.cos(v61) * 47.5, v_u_21.Y, -v_u_21.Z + math.sin(v61) * 47.5), 3, v42)
        end
    end
    return v41
end
local v_u_62 = {
    { -150, 120, 26 },
    { -40, 92, 17 },
    { 60, 118, 24 },
    { 165, 76, 20 },
    { -215, 74, 20 },
    { 10, 210, 40 },
    { -120, 260, 46 },
    { 160, 230, 44 },
    { -150, -128, 28 },
    { -30, -100, 19 },
    { 74, -92, 16 },
    { 150, -140, 30 },
    { -240, -76, 22 },
    { 20, -220, 44 },
    { -190, -260, 48 },
    { 210, -290, 50 },
    { -300, 10, 30 },
    { -340, 170, 46 },
    { -370, -150, 44 },
    { 270, 30, 34 },
    { 330, -120, 44 },
    { 320, 170, 46 }
}
function v11.sky(p63, p64)
    -- upvalues: (copy) v_u_7, (copy) v_u_21, (copy) v_u_9, (copy) v_u_5, (copy) v_u_4, (copy) v_u_10, (copy) v_u_6, (copy) v_u_62, (copy) v_u_13, (copy) v_u_12, (copy) v_u_8, (copy) v_u_3, (copy) v_u_18
    local v_u_65 = Instance.new("Folder")
    v_u_65.Name = "SHC_PeakSky"
    v_u_65.Parent = p64
    local v_u_66 = p63 * v_u_7(-30, 0, 0)
    local v_u_67 = p63 * v_u_7(v_u_21.X, v_u_21.Y, -v_u_21.Z)
    local v_u_68 = v_u_9(5, 6, 8)
    local v_u_69 = v_u_9(9, 11, 14)
    for _, v70 in {
        { Vector3.new(1120, 4, 1120), Vector3.new(0, 190, 0) },
        { Vector3.new(4, 600, 1120), Vector3.new(560, 0, 0) },
        { Vector3.new(4, 600, 1120), Vector3.new(-560, 0, 0) },
        { Vector3.new(1120, 600, 4), Vector3.new(0, 0, 560) },
        { Vector3.new(1120, 600, 4), Vector3.new(0, 0, -560) }
    } do
        v_u_5(v_u_4(v_u_65, "Dark", v70[1], v_u_66 * v_u_7(v70[2]), v_u_68, v_u_10.SmoothPlastic))
    end
    for v71 = 0, 9 do
        v_u_5(v_u_4(v_u_65, "Fog sheet", Vector3.new(1120, 1, 1120), v_u_66 * v_u_7(0, -40 - v71 * 7, 0), v_u_69, v_u_10.SmoothPlastic)).Transparency = v71 == 9 and 0 or 0.8 - v71 * 0.06
    end
    local v_u_72 = {}
    local function v_u_89(p73, p74, p75, p76, p77)
        -- upvalues: (ref) v_u_5, (ref) v_u_4, (copy) v_u_65, (ref) v_u_6, (copy) v_u_69, (copy) v_u_72
        local v78 = v_u_5(v_u_4(v_u_65, "Fog bank", v_u_6(p74, 1, p74), p73, v_u_69))
        v78.Transparency = 1
        local v79 = Instance.new("ParticleEmitter")
        local v80 = NumberRange.new(14, 22)
        local v81 = NumberRange.new(0.3, 1)
        v79.Texture = "rbxasset://textures/particles/smoke_main.dds"
        v79.Rate = p77
        v79.Lifetime = v80
        v79.Speed = v81
        v79.Size = NumberSequence.new(p74 * 0.4, p74 * 0.7)
        v79.Color = ColorSequence.new(p75)
        v79.LightInfluence = 0
        v79.LightEmission = 0
        local v82 = Enum.NormalId.Top
        local v83 = Vector2.new(80, 80)
        v79.EmissionDirection = v82
        v79.SpreadAngle = v83
        v79.Acceleration = Vector3.new(0.05, 0, 0.04)
        local v84 = NumberRange.new(0, 360)
        local v85 = NumberRange.new(-3, 3)
        local v86 = NumberSequence.new(-0.35)
        v79.Rotation = v84
        v79.RotSpeed = v85
        v79.Squash = v86
        v79.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.25, p76),
            NumberSequenceKeypoint.new(0.75, p76),
            NumberSequenceKeypoint.new(1, 1)
        })
        v79.Parent = v78
        v79:Emit(6)
        local v87 = v_u_72
        local v88 = {
            v78,
            v78.CFrame,
            #v_u_72 % 5 * 0.2 + 0.6,
            #v_u_72
        }
        table.insert(v87, v88)
    end
    task.spawn(function()
        -- upvalues: (copy) v_u_89, (copy) v_u_66, (ref) v_u_7, (ref) v_u_9, (copy) v_u_67, (ref) v_u_62, (ref) v_u_13, (ref) v_u_12, (copy) v_u_68, (ref) v_u_5, (ref) v_u_4, (copy) v_u_65, (ref) v_u_6, (ref) v_u_8, (ref) v_u_3
        local v90 = Random.new(33)
        for v91 = 1, 26 do
            local v92 = v91 * 2.4
            local v93 = (v91 / 26) ^ 1.1 * 250 + 30
            v_u_89(v_u_66 * v_u_7(math.cos(v92) * v93, v91 % 3 * 3 + -38, math.sin(v92) * v93 * 0.8), v93 * 0.25 + 46, v91 % 3 == 0 and v_u_9(44, 50, 58) or v_u_9(16, 18, 23), v91 % 3 == 0 and 0.72 or 0.45, 1)
        end
        for v94 = 0, 9 do
            local v95 = v94 / 10 * 2 * 3.141592653589793
            v_u_89(v_u_67 * v_u_7(math.cos(v95) * 84, -24, math.sin(v95) * 84), 52, v94 % 2 == 0 and v_u_9(40, 46, 54) or v_u_9(16, 18, 23), v94 % 2 == 0 and 0.74 or 0.5, 1)
        end
        task.wait()
        for v96, v97 in v_u_62 do
            local v98 = v97[1] ^ 2 + v97[2] ^ 2
            local v99 = (math.sqrt(v98) - 90) / 330
            local v100 = math.clamp(v99, 0, 1)
            local v101 = v_u_66 * v_u_7(v97[1], 0, -v97[2])
            for v102 = 0, 12 do
                local v103 = (v102 + 0.5) * 23.615384615384617 + -115
                local v104 = (v103 - 42) / 110
                local v105 = math.clamp(v104, -1.2, 1.2)
                local v106 = v97[3] * (v105 * 1.05 * v105 + 0.62)
                local v107 = v102 * 2.3 + v96
                local v108 = v106 * (math.sin(v107) * 0.09 + 1)
                local v109 = ((v102 + v96) % 5 == 0 and v_u_13 or v_u_12[(v102 + v96) % 2 + 1]):Lerp(v_u_68, v100 * 0.6 + 0.22)
                local v110 = v_u_5
                local v111 = v_u_4
                local v112 = v_u_65
                local v113 = v96 + v102
                local v114 = v_u_6(v108, 24.815384615384616, v108 * (math.sin(v113) * 0.1 + 0.86))
                local v115 = v_u_7
                local v116 = v102 * 0.8 + v96
                local v117 = math.sin(v116) * v97[3] * 0.07
                local v118 = v102 * 0.7 + v96 * 2
                v110(v111(v112, "Pillar", v114, v101 * v115(v117, v103, math.cos(v118) * v97[3] * 0.07) * v_u_8(0, v96 + v102 * 0.34, 0), v109))
            end
            if v100 < 0.75 then
                for _ = 1, v100 < 0.35 and 3 or 2 do
                    local v119 = v90:NextNumber(-22, 52)
                    local v120 = v90:NextNumber(0, 6.28)
                    local v121 = (v119 - 42) / 110
                    local v122 = v97[3] * (0.62 + 1.05 * v121 * v121) * 0.5
                    local v123 = v101 * v_u_7(math.cos(v120) * v122, v119, math.sin(v120) * v122) * v_u_8(0, -v120, 0)
                    v_u_5(v_u_4(v_u_65, "Ledge", Vector3.new(5, 2, 6.5), v123 * v_u_7(0.6, -1, 0), v_u_12[1]:Lerp(v_u_68, v100 * 0.5 + 0.2)))
                    local v124 = Instance.new("Folder")
                    v124.Parent = v_u_65
                    v_u_3.mushrooms(v124, v123 * v_u_7(1.6, 0, 0), 4, v90)
                end
            end
            if v96 % 4 == 0 then
                task.wait()
                if not v_u_65.Parent then
                    return
                end
            end
        end
        for v125 = 1, 30 do
            local v126 = v125 * 2.4 + v90:NextNumber(-0.3, 0.3)
            local v127 = (v125 / 30) ^ 0.8 * 260 + 26
            local v128 = math.cos(v126) * v127
            local v129 = math.sin(v126) * v127 * 0.85
            local v130 = (v127 - 60) / 300
            local v131 = math.clamp(v130, 0, 1)
            local v132 = Instance.new("Folder")
            v132.Parent = v_u_65
            local v133 = v90:NextNumber(46, 92)
            local v134 = v90:NextNumber(9, 17)
            v_u_3.tooth(v132, v_u_66 * v_u_7(v128, 150, v129), v133, v134, -1, v90)
            if v125 % 2 == 0 and (math.abs(v129) > 46 and ((v_u_66 * v_u_7(v128, 0, v129)).Position - v_u_67.Position).Magnitude > 96) then
                v_u_3.tooth(v132, v_u_66 * v_u_7(v128, -52, v129), v90:NextNumber(34, 66), v134, 1, v90)
            end
            for _, v135 in v132:GetDescendants() do
                if v135:IsA("BasePart") then
                    v_u_5(v135)
                    v135.Color = v135.Color:Lerp(v_u_68, v131 * 0.5 + 0.3)
                end
            end
            if v125 % 6 == 0 then
                task.wait()
                if not v_u_65.Parent then
                    return
                end
            end
        end
        v_u_65:SetAttribute("Ready", true)
    end)
    local v136 = v_u_5(v_u_4(v_u_65, "Shaft", Vector3.new(1, 1, 1), v_u_67, Color3.new(1, 1, 1)))
    v136.Transparency = 1
    local v137 = Instance.new("Attachment")
    local v138 = Instance.new("Attachment")
    v137.Position = Vector3.new(0, 150, 0)
    v138.Position = Vector3.new(0, 1, 0)
    v137.Parent = v136
    v138.Parent = v136
    for _, v139 in {
        { 26, 62, 0.955 },
        { 38, 88, 0.97 }
    } do
        local v140 = Instance.new("Beam")
        local v141 = v139[1]
        local v142 = v139[2]
        v140.Attachment0 = v137
        v140.Attachment1 = v138
        v140.Width0 = v141
        v140.Width1 = v142
        v140.FaceCamera = true
        v140.LightEmission = 1
        v140.LightInfluence = 0
        v140.Segments = 1
        local v143 = ColorSequence.new(v_u_9(176, 204, 255))
        local v144 = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.3, v139[3]),
            NumberSequenceKeypoint.new(0.8, v139[3]),
            NumberSequenceKeypoint.new(1, 1)
        })
        v140.Color = v143
        v140.Transparency = v144
        v140.Parent = v136
    end
    for v145 = 0, 4 do
        local v146 = v145 == 0 and 0 or 30
        local v147 = v145 * 3.141592653589793 / 2 + 0.78
        local v148 = v_u_5(v_u_4(v_u_65, "Moon", Vector3.new(1, 1, 1), v_u_67 * v_u_7(math.cos(v147) * v146, v145 == 0 and 52 or 30, math.sin(v147) * v146), v_u_18))
        v148.Transparency = 1
        if v145 == 0 then
            local v149 = Instance.new("SpotLight")
            local v150 = v_u_18
            v149.Face = Enum.NormalId.Bottom
            v149.Angle = 100
            v149.Range = 60
            v149.Brightness = 3
            v149.Color = v150
            v149.Shadows = true
            v149.Parent = v148
        else
            local v151 = Instance.new("PointLight")
            v151.Color = v_u_9(150, 178, 220)
            v151.Range = 56
            v151.Brightness = 0.9
            v151.Parent = v148
        end
    end
    local v152 = v_u_5(v_u_4(v_u_65, "Fireflies", Vector3.new(330, 40, 90), v_u_66 * v_u_7(0, 8, 0), v_u_68))
    v152.Transparency = 1
    local v153 = Instance.new("ParticleEmitter")
    local v154 = NumberRange.new(6, 10)
    local v155 = NumberRange.new(0.5, 1.6)
    local v156 = Vector2.new(180, 180)
    v153.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    v153.Rate = 9
    v153.Lifetime = v154
    v153.Speed = v155
    v153.SpreadAngle = v156
    local v157 = NumberSequence.new(0.36)
    local v158 = ColorSequence.new(v_u_9(150, 232, 170))
    v153.Size = v157
    v153.LightEmission = 1
    v153.LightInfluence = 0
    v153.Color = v158
    v153.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.3),
        NumberSequenceKeypoint.new(0.8, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })
    v153.Parent = v152
    return v_u_65, function(p159)
        -- upvalues: (copy) v_u_72, (ref) v_u_6
        for _, v160 in v_u_72 do
            local v161 = v160[1]
            local v162 = v160[2]
            local v163 = p159 * 0.05 * v160[3] + v160[4]
            local v164 = math.sin(v163) * 12
            local v165 = p159 * 0.2 * v160[3] + v160[4]
            local v166 = math.sin(v165) * 1.2
            local v167 = p159 * 0.04 * v160[3] + v160[4]
            v161.CFrame = v162 + v_u_6(v164, v166, math.cos(v167) * 9)
        end
    end
end
return v11