-- game.ReplicatedStorage.SHC.PunchMotion
-- Decompiled game.ReplicatedStorage.SHC.PunchMotion

local v_u_1 = {}
local v_u_2 = math.rad
local function v_u_6(p3, p4, p5)
    -- upvalues: (copy) v_u_2
    return CFrame.fromEulerAnglesYXZ(v_u_2(p3), v_u_2(p4), (v_u_2(p5)))
end
local function v28(p7, p8, p9, p10, p11, p12, p13, p14, p15)
    -- upvalues: (copy) v_u_2
    local v16 = {}
    local v17 = -p8
    v16.body = CFrame.fromEulerAnglesYXZ(v_u_2(v17), v_u_2(p7), (v_u_2(p9)))
    v16.offset = p10
    local v18 = CFrame.new(p14 or Vector3.new(0, 0, 0))
    local v19 = p11.X
    local v20 = p11.Z
    local v21 = p11.Y
    v16.right = v18 * CFrame.fromEulerAnglesYXZ(v_u_2(v19), v_u_2(v20), (v_u_2(v21)))
    local v22 = CFrame.new(p15 or Vector3.new(0, 0, 0))
    local v23 = p12.X
    local v24 = -p12.Z
    local v25 = -p12.Y
    v16.left = v22 * CFrame.fromEulerAnglesYXZ(v_u_2(v23), v_u_2(v24), (v_u_2(v25)))
    local v26 = -p8 * 0.35
    local v27 = p9 * 0.5
    v16.head = CFrame.fromEulerAnglesYXZ(v_u_2(v26), v_u_2(p13), (v_u_2(v27)))
    return v16
end
local v_u_29 = {}
local v_u_30 = Vector3.new
local function v_u_33(p31, p32)
    -- upvalues: (copy) v_u_2
    return CFrame.Angles(0, v_u_2(p32.Y - p31), 0) * CFrame.Angles(v_u_2(p32.X), 0, 0) * CFrame.Angles(0, v_u_2(p32.Z), 0)
end
local function v50(p34, p35, p36, p37, p38, p39, p40, p41, p42)
    -- upvalues: (copy) v_u_2, (copy) v_u_33, (copy) v_u_30
    local v43 = -p35
    local v44 = CFrame.fromEulerAnglesYXZ(v_u_2(v43), v_u_2(p34), (v_u_2(p36)))
    local v45 = CFrame.Angles(0, v_u_2(p39), 0)
    local v46 = {
        ["body"] = v44,
        ["offset"] = p37 + Vector3.new(0, 3, 0) - v44 * Vector3.new(0, 3, 0)
    }
    local v47 = -p35 * 0.48
    local v48 = p36 * 0.65
    v46.head = CFrame.fromEulerAnglesYXZ(v_u_2(v47), v_u_2(p38), (v_u_2(v48)))
    v46.right = v_u_33(p34, p41)
    v46.left = v_u_33(p34, p42)
    v46.rightFoot = v45 * v_u_30(0.51, math.max(p40, 0), 0.045)
    local v49 = -p40
    v46.leftFoot = v45 * v_u_30(-0.51, math.max(v49, 0), -0.045)
    v46.rightToe = p39 + 4
    v46.leftToe = p39 - 4
    return v46
end
local v51 = {
    {
        ["pose"] = v50(-40, 3, -2, Vector3.new(-0.03, -0.03, 0), -30, -38, -0.04, Vector3.new(59, -53, 6), Vector3.new(77, -4, -12))
    },
    {
        ["pose"] = v50(3, 6, -1, Vector3.new(0.02, -0.03, -0.04), -1, -12, 0.02, Vector3.new(74, -27, 8), Vector3.new(74, 14, 5))
    },
    {
        ["pose"] = v50(49, 6, 2, Vector3.new(0.08, 0.02, -0.14), 18, 35, 0.12, Vector3.new(90, 1, 3), Vector3.new(108, 23, -16))
    },
    {
        ["pose"] = v50(57, 4, 3, Vector3.new(0.09, 0.03, -0.13), 27, 47, 0.13, Vector3.new(95, 14, 6), Vector3.new(101, 32, -13))
    },
    {
        ["pose"] = v50(40, 2, 2, Vector3.new(0.05, 0.01, -0.06), 17, 36, 0.08, Vector3.new(79, 22, 12), Vector3.new(80, 49, 4))
    },
    {
        ["pose"] = v50(6, 1, 0, Vector3.new(0, 0, 0), 4, 10, 0.02, Vector3.new(57, -8, 12), Vector3.new(68, 49, 8))
    },
    {},
    ["impact"] = 3,
    ["arm"] = "right"
}
local v52 = {
    {
        ["pose"] = v50(24, 2, 1, Vector3.new(0.04, -0.04, 0.02), 12, 20, 0.05, Vector3.new(53, 6, 8), Vector3.new(59, 60, 11))
    },
    {
        ["pose"] = v50(-27, 4, -1, Vector3.new(-0.03, -0.04, -0.03), -17, -9, -0.04, Vector3.new(52, -38, 12), Vector3.new(82, 39, -15))
    },
    {
        ["pose"] = v50(-64, 3, -3, Vector3.new(-0.07, 0.03, -0.12), -55, -48, -0.13, Vector3.new(64, -48, 12), Vector3.new(94, -3, -13))
    },
    {
        ["pose"] = v50(-66, 2, -2, Vector3.new(-0.07, 0.02, -0.09), -58, -56, -0.1, Vector3.new(60, -53, 12), Vector3.new(94, -23, -9))
    },
    {
        ["pose"] = v50(-17, 5, 1, Vector3.new(-0.03, -0.06, -0.04), -9, -24, -0.04, Vector3.new(42, -31, 9), Vector3.new(76, -17, -4))
    },
    {},
    ["impact"] = 3,
    ["arm"] = "left"
}
local v53 = {
    {
        ["pose"] = v50(-20, 8, 4, Vector3.new(-0.04, -0.14, 0.01), -10, -17, -0.03, Vector3.new(33, -32, 10), Vector3.new(67, -12, -7))
    },
    {
        ["pose"] = v50(5, 4, 3, Vector3.new(0.01, -0.09, -0.04), 1, -5, 0.03, Vector3.new(69, -9, 7), Vector3.new(55, 34, 13))
    },
    {
        ["pose"] = v50(32, -3, 1, Vector3.new(0.05, 0.09, -0.11), 9, 19, 0.12, Vector3.new(121, 21, 8), Vector3.new(69, 40, 14))
    },
    {
        ["pose"] = v50(40, -4, 1, Vector3.new(0.06, 0.1, -0.08), 13, 27, 0.15, Vector3.new(132, 24, 9), Vector3.new(65, 45, 15))
    },
    {
        ["pose"] = v50(15, 6, -1, Vector3.new(0.02, -0.1, 0), 4, 14, 0.06, Vector3.new(89, 20, 18), Vector3.new(64, 30, 7))
    },
    {},
    ["impact"] = 3,
    ["arm"] = "right"
}
local v_u_54 = {
    {
        0,
        22,
        5,
        0,
        -0.07
    },
    {
        0.085,
        2,
        17,
        -3,
        -0.42
    },
    {
        0.155,
        -12,
        11,
        -1,
        -0.19
    },
    {
        0.245,
        -67,
        2,
        0,
        0.02
    },
    {
        0.32,
        -49,
        2,
        -9,
        0.23
    },
    {
        0.405,
        0,
        7,
        -29,
        0.49
    },
    {
        0.52,
        68,
        10,
        -54,
        0.72
    },
    {
        0.635,
        149,
        6,
        -80,
        0.84
    },
    {
        0.72,
        185,
        1,
        -86,
        0.84
    },
    {
        0.82,
        232,
        -4,
        -82,
        0.74
    },
    {
        0.89,
        270,
        -5,
        -73,
        0.6
    },
    {
        1.01,
        318,
        0,
        -46,
        0.32
    },
    {
        1.13,
        349,
        4,
        -21,
        0.08
    },
    {
        1.215,
        360,
        7,
        -2,
        -0.09
    },
    {
        1.28,
        360,
        0,
        0,
        0
    }
}
local function v_u_71(p55, p56, p57)
    -- upvalues: (copy) v_u_54
    local v58 = v_u_54[p55]
    local v59 = v_u_54[p55 + 1]
    local v60 = v59[1] - v58[1]
    local v61 = v_u_54[p55 - 1]
    local v62
    if v61 and v59 then
        local v63 = (v58[p57] - v61[p57]) / (v58[1] - v61[1])
        local v64 = (v59[p57] - v58[p57]) / (v59[1] - v58[1])
        v62 = v63 * v64 <= 0 and 0 or 2 * v63 * v64 / (v63 + v64)
    else
        v62 = 0
    end
    local v65 = v62 * v60
    local v66 = v_u_54[p55 + 2]
    local v67
    if v58 and v66 then
        local v68 = (v59[p57] - v58[p57]) / (v59[1] - v58[1])
        local v69 = (v66[p57] - v59[p57]) / (v66[1] - v59[1])
        v67 = v68 * v69 <= 0 and 0 or 2 * v68 * v69 / (v68 + v69)
    else
        v67 = 0
    end
    local v70 = v67 * v60
    return (1 + 2 * p56) * (1 - p56) ^ 2 * v58[p57] + p56 * (1 - p56) ^ 2 * v65 + p56 * p56 * (3 - 2 * p56) * v59[p57] + p56 * p56 * (p56 - 1) * v70
end
local function v89(p72, p73, p74, p75, p76)
    -- upvalues: (copy) v_u_2, (copy) v_u_6
    local v77 = {}
    local v78 = p73.X
    local v79 = p73.Z
    local v80 = p73.Y
    local v81 = CFrame.fromEulerAnglesYXZ(v_u_2(v78), v_u_2(v79), (v_u_2(v80)))
    local v82 = p74.X
    local v83 = -p74.Z
    local v84 = -p74.Y
    local v85 = CFrame.fromEulerAnglesYXZ(v_u_2(v82), v_u_2(v83), (v_u_2(v84)))
    local v86 = p75.X
    local v87 = p75.Z
    local v88 = p75.Y
    __set_list(v77, 1, {p72, v81, v85, CFrame.fromEulerAnglesYXZ(v_u_2(v86), v_u_2(v87), (v_u_2(v88))), v_u_6(p76.X, -p76.Z, -p76.Y)})
    return v77
end
local v_u_90 = {
    v89(0, Vector3.new(87, 7, 8), Vector3.new(60, 14, -6), Vector3.new(8, 2, 0), Vector3.new(-6, 3, 0)),
    v89(0.085, Vector3.new(66, 4, 51), Vector3.new(62, 0, 54), Vector3.new(31, 22, 12), Vector3.new(-16, 28, 6)),
    v89(0.245, Vector3.new(18, 23, -6), Vector3.new(84, 4, 13), Vector3.new(9, 4, 0), Vector3.new(-7, 4, 0)),
    v89(0.43, Vector3.new(20, 47, 0), Vector3.new(45, 53, -8), Vector3.new(5, 5, 0), Vector3.new(37, 13, 14)),
    v89(0.64, Vector3.new(5, 76, 4), Vector3.new(6, 90, -6), Vector3.new(-4, 3, 0), Vector3.new(38, 12, 5)),
    v89(0.89, Vector3.new(3, 81, 5), Vector3.new(11, 91, 0), Vector3.new(2, 6, 0), Vector3.new(41, 13, 9)),
    v89(1.03, Vector3.new(10, 60, 1), Vector3.new(24, 66, -4), Vector3.new(5, 7, 0), Vector3.new(22, 14, 3)),
    v89(1.21, Vector3.new(8, 20, 0), Vector3.new(17, 21, 0), Vector3.new(8, 9, 0), Vector3.new(-7, 9, 0)),
    (v89(1.28, Vector3.new(2, 5, 0), Vector3.new(2, 5, 0), Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)))
}
local function v_u_95(p91, p92)
    local v93 = 1
    while v93 < #p91 - 1 and p91[v93 + 1][1] < p92 do
        v93 = v93 + 1
    end
    local v94 = (p92 - p91[v93][1]) / (p91[v93 + 1][1] - p91[v93][1])
    return v93, math.clamp(v94, 0, 1)
end
v_u_1.clips = {
    v52,
    v51,
    v52,
    v53,
    {
        ["procedural"] = function(p96)
            -- upvalues: (copy) v_u_95, (copy) v_u_54, (copy) v_u_71, (copy) v_u_2, (copy) v_u_90, (copy) v_u_30
            local v97 = p96 * 1.5
            local v98, v99 = v_u_95(v_u_54, v97)
            local v100 = v_u_71(v98, v99, 2)
            local v101 = v_u_71(v98, v99, 3)
            local v102 = v_u_71(v98, v99, 4)
            local v103 = v_u_71(v98, v99, 5)
            local v104 = -v101
            local v105 = CFrame.fromEulerAnglesYXZ(v_u_2(v104), v_u_2(v100), (v_u_2(v102)))
            local v106, v107 = v_u_95(v_u_90, v97)
            local v108 = v_u_90[v106]
            local v109 = v_u_90[v106 + 1]
            local v110 = v107 * v107 * (3 - 2 * v107)
            local v111 = {
                ["body"] = v105,
                ["offset"] = v_u_30(0, v103 + 3, 0) - v105 * Vector3.new(0, 3, 0)
            }
            local v112 = 3.141592653589793 * v97 / 1.28
            local v113 = math.sin(v112) * 2
            v111.head = v105 * CFrame.fromEulerAnglesYXZ(v_u_2(v113), 0, 0)
            v111.right = v108[2]:Lerp(v109[2], v110)
            v111.left = v108[3]:Lerp(v109[3], v110)
            v111.rightLeg = v108[4]:Lerp(v109[4], v110)
            v111.leftLeg = v108[5]:Lerp(v109[5], v110)
            return v111
        end,
        ["length"] = v_u_54[#v_u_54][1] / 1.5
    }
}
v_u_1.steps = #v_u_1.clips
v_u_29.flyOut = v28(0, -6, 0, Vector3.new(0, 0, 0.05), Vector3.new(0, 92, 0), Vector3.new(0, 92, 0), 0)
v_u_29.flyMid = v28(0, -4, 0, Vector3.new(0, 0, 0.04), Vector3.new(-4, 102, 0), Vector3.new(-4, 102, 0), 0)
v_u_29.flyRise = v28(0, -3, 0, Vector3.new(0, 0, 0.03), Vector3.new(-6, 132, 0), Vector3.new(-6, 132, 0), 0)
v_u_29.flyHigh = v28(0, -2, 0, Vector3.new(0, 0, 0.02), Vector3.new(-8, 150, 0), Vector3.new(-8, 150, 0), 0)
v_u_29.flyLand = v28(0, 6, 0, Vector3.new(0, -0.1, 0), Vector3.new(8, 95, 0), Vector3.new(8, 95, 0), 0)
local v114 = v_u_29.flyOut
v114.leftFoot = Vector3.new(-0.52, 0.05, 0.12)
v114.rightFoot = Vector3.new(0.5, 0.5, -0.62)
v114.leftToe = -8
v114.rightToe = 6
local v115 = v_u_29.flyMid
v115.leftFoot = Vector3.new(-0.52, 0.05, 0.14)
v115.rightFoot = Vector3.new(0.5, 0.55, -0.66)
v115.leftToe = -8
v115.rightToe = 6
local v116 = v_u_29.flyRise
v116.leftFoot = Vector3.new(-0.52, 0.04, 0.12)
v116.rightFoot = Vector3.new(0.5, 0.5, -0.62)
v116.leftToe = -8
v116.rightToe = 6
local v117 = v_u_29.flyHigh
v117.leftFoot = Vector3.new(-0.52, 0.04, 0.1)
v117.rightFoot = Vector3.new(0.5, 0.4, -0.52)
v117.leftToe = -8
v117.rightToe = 6
local v118 = v_u_29.flyLand
v118.leftFoot = Vector3.new(-0.72, 0, 0.3)
v118.rightFoot = Vector3.new(0.7, 0, -0.35)
v118.leftToe = -12
v118.rightToe = 12
local v_u_119 = {
    { 0, "flyOut" },
    { 0.42, "flyMid" },
    { 0.6, "flyRise" },
    { 0.78, "flyHigh" },
    { 0.92, "flyHigh" },
    { 1, "flyLand" }
}
function v_u_1.flung(p120, p121)
    -- upvalues: (copy) v_u_119, (copy) v_u_1, (copy) v_u_29
    local v122 = p120 / math.max(p121, 0.05)
    local v123 = math.clamp(v122, 0, 1)
    for v124 = 2, #v_u_119 do
        local v125 = v_u_119[v124 - 1]
        local v126 = v_u_119[v124]
        if v123 <= v126[1] then
            local v127 = (v123 - v125[1]) / (v126[1] - v125[1])
            return v_u_1.interpolate(v_u_29[v125[2]], v_u_29[v126[2]], v127 * v127 * (3 - 2 * v127))
        end
    end
    return v_u_29.flyLand
end
v_u_1.clips.land = {
    {
        ["pose"] = v_u_29.flyLand
    },
    {
        ["pose"] = v_u_29[nil]
    }
}
function v_u_1.sample(p128, p129)
    -- upvalues: (copy) v_u_1
    local v130 = v_u_1.clips[p128]
    if not v130 then
        return
    end
    if v130.procedural then
        local v131 = v130.procedural
        local v132 = v130.length
        return v131((math.min(p129, v132)))
    end
    local v133 = nil
    for _, v134 in ipairs(v130) do
        if not v134.pose then
            break
        end
        if p129 < v134.time then
            if v133 then
                return v_u_1.interpolate(v133.pose, v134.pose, (p129 - v133.time) / (v134.time - v133.time))
            else
                return v134.pose
            end
        end
        v133 = v134
    end
    if v133 then
        v133 = v133.pose
    end
    return v133
end
v_u_1.styles = {}
local v135 = {
    ["kunai"] = {
        ["angles"] = {
            0,
            14,
            -16,
            28,
            -32
        }
    },
    ["axe"] = {
        ["angles"] = {
            -8,
            10,
            -26,
            26,
            -44,
            44
        }
    },
    ["pick"] = {
        ["angles"] = {
            -12,
            6,
            -30,
            24,
            -48,
            42
        }
    },
    ["hammer"] = {
        ["angles"] = {
            -14,
            4,
            -32,
            22,
            -50,
            40
        }
    },
    ["hoe"] = {
        ["angles"] = {
            -30,
            -14,
            -46,
            4,
            20
        }
    },
    ["rock"] = {
        ["angles"] = {
            -6,
            12,
            -24,
            28
        }
    },
    ["shield"] = {},
    ["katana"] = {
        ["angles"] = {
            0,
            14,
            -14,
            28,
            -28,
            40
        }
    },
    ["shark"] = {
        ["angles"] = {
            0,
            14,
            -14,
            28,
            -28,
            40
        }
    },
    ["kubi"] = {
        ["angles"] = {
            0,
            14,
            -14,
            28,
            -28,
            40
        }
    },
    ["gunbai"] = {
        ["angles"] = {
            0,
            14,
            -14,
            28,
            -28,
            40
        }
    }
}
v_u_1.tools = v135
function v_u_1.style(p136)
    -- upvalues: (copy) v_u_1
    return v_u_1.styles[p136:GetAttribute("Equipped") or ""]
end
function v_u_1.handsFull(p137)
    -- upvalues: (copy) v_u_1
    local v138 = p137:GetAttribute("Equipped")
    local v139
    if type(v138) == "string" and v138 ~= "" then
        v139 = v_u_1.styles[v138] == nil and true or v138 == "SmallRock"
    else
        v139 = false
    end
    return v139
end
local v_u_140 = {
    0.25,
    0.3,
    0.25,
    0.25,
    0.6
}
function v_u_1.impactTime(p141, p142)
    -- upvalues: (copy) v_u_1, (copy) v_u_140
    if p142 then
        p142 = v_u_1.tools[p142]
    end
    if p142 and p142.heavy then
        return v_u_140[p141]
    end
    if p142 and not p142.fistTiming then
        if not p142.impacts then
            return p142.impact
        end
        if p142.impacts[p141] then
            return p142.impacts[p141]
        end
    end
    local v143 = v_u_1.clips[p141]
    return v143.impactAt or v143[v143.impact].time
end
local v_u_144 = {
    0.31666666666666665,
    0.35,
    0.31666666666666665,
    0.21666666666666667
}
local v_u_145 = {
    0.5,
    0.55,
    0.5,
    0.5
}
function v_u_1.gap(p146, p147)
    -- upvalues: (copy) v_u_1, (copy) v_u_145, (copy) v_u_144
    if p147 then
        p147 = v_u_1.tools[p147]
    end
    if p147 and p147.heavy then
        return v_u_145[p146] or 0
    end
    local v148 = v_u_144[p146]
    if not v148 then
        return 0
    end
    if not (p147 and p147.impact) then
        return v148
    end
    local v149 = p147.impact + 0.055
    return math.max(v148, v149)
end
v_u_1.steadyStyles = {}
v_u_1.SteadyGap = 0.4666666666666667
function v_u_1.steadyGap(p150)
    -- upvalues: (copy) v_u_1
    return p150 ~= nil and (v_u_1.steadyStyles[p150] and v_u_1.SteadyGap) or nil
end
function v_u_1.duration(p151, p152, p153)
    -- upvalues: (copy) v_u_1
    if p151 ~= v_u_1.steps then
        return v_u_1.steadyGap(p152) or v_u_1.gap(p151, p152)
    end
    if p152 then
        p152 = v_u_1.tools[p152]
    end
    return p152 and p152.heavy and p153.HeavyComboEndLag or p153.ComboEndLag
end
function v_u_1.swingTime(p154, p155)
    -- upvalues: (copy) v_u_1, (copy) v_u_140
    local v156 = p154.comboStyle
    if v156 then
        v156 = v_u_1.tools[p154.comboStyle]
    end
    if not v156 or (not v156.heavy or p154.combo ~= v_u_1.steps) then
        return p155.PunchSwing
    end
    local v157 = p155.PunchSwing
    local v158 = v_u_140[p154.combo] + 0.1
    return math.max(v157, v158)
end
function v_u_1.advance(p159, p160, p161, p162, p163)
    -- upvalues: (copy) v_u_1
    local v164 = p159.combo
    local v165 = p161 - p159.lastPunch
    if p161 >= p159.comboLock then
        if v164 <= 0 or (v164 >= v_u_1.steps or v165 >= v_u_1.duration(v164, p159.comboStyle, p162) - (p163 or 0)) then
            local v166 = (v_u_1.steadyGap(p160) or (v_u_1.steps <= v164 and true or (p159.m1Swapped or (p160 ~= p159.comboStyle and true or p162.ComboReset < v165)))) and 1 or v164 + 1
            p159.lastPunch = p161
            p159.combo = v166
            p159.comboStyle = p160
            p159.m1Swapped = nil
            if v166 == v_u_1.steps then
                p159.comboLock = p161 + v_u_1.duration(v166, p160, p162)
            end
            return v166
        end
    end
end
function v_u_1.interpolate(p167, p168, p169)
    return {
        ["seatSleeve"] = p167.seatSleeve,
        ["body"] = p167.body:Lerp(p168.body, p169),
        ["offset"] = p167.offset:Lerp(p168.offset, p169),
        ["right"] = p167.right:Lerp(p168.right, p169),
        ["left"] = p167.left:Lerp(p168.left, p169),
        ["head"] = p167.head:Lerp(p168.head, p169),
        ["leftFoot"] = p167.leftFoot:Lerp(p168.leftFoot, p169),
        ["rightFoot"] = p167.rightFoot:Lerp(p168.rightFoot, p169),
        ["leftToe"] = p167.leftToe + (p168.leftToe - p167.leftToe) * p169,
        ["rightToe"] = p167.rightToe + (p168.rightToe - p167.rightToe) * p169
    }
end
local function v_u_173(p170, p171, p172)
    return CFrame.new(p171.offset * p172) * CFrame.new(0, -3 * p172, 0) * p171.body * CFrame.new(0, 3 * p172, 0) * p170.C0 * p170.C1:Inverse()
end
local function v_u_185(p174, p175, p176)
    local v177 = p174.Part1.Size
    local v178 = 0.35 * v177.Y
    local v179 = p174.C0 * p174.C1:Inverse()
    local v180 = v179.X
    local v181 = math.sign(v180)
    local v182 = -p175.UpVector.X * v181
    local v183 = math.max(0, v182)
    local v184 = p176 and 0.37 * v177.X * v183 or 0
    return v179 * CFrame.new(-v181 * v184, v178, 0) * p175 * CFrame.new(0, -v178, 0)
end
local function v_u_189(p186, p187)
    local v188 = 0.5 * p186.Part1.Size.Y
    return p186.C0 * p186.C1:Inverse() * CFrame.new(0, v188, 0) * p187 * CFrame.new(0, -v188, 0)
end
local function v_u_210(p190, p191, p192, p193, p194)
    -- upvalues: (copy) v_u_2
    local v195 = p190.Part1.Size
    local v196 = p191:PointToWorldSpace((p190.C0 * p190.C1:Inverse()).Position + Vector3.new(0, 1, 0) * (v195.Y * 0.5))
    local v197 = (p192 - Vector3.new(0, 3, 0)) * p194
    local v198 = (v196 - v197).Unit
    local v199 = CFrame.Angles(0, v_u_2(p193), 0).RightVector:Cross(v198).Unit
    local v200 = v198:Cross(v199).Unit
    local v201 = v200.Y
    local v202 = math.abs(v201) * v195.X + v198.Y * v195.Y
    local v203 = v199.Y
    local v204 = (v202 + math.abs(v203) * v195.Z) * 0.5
    local v205 = v197.X + v198.X * v195.Y * 0.5
    local v206 = v197.Y + v204
    local v207 = v197.Z + v198.Z * v195.Y * 0.5
    local v208 = Vector3.new(v205, v206, v207)
    local v209 = CFrame.fromMatrix(v208, v200, v198, v199)
    return p190.C0:Inverse() * p191:ToObjectSpace(v209) * p190.C1
end
function v_u_1.joints(p211, p212)
    -- upvalues: (copy) v_u_173, (copy) v_u_185, (copy) v_u_189, (copy) v_u_210
    local v213 = p211.root.Size.Y * 0.5
    local v214 = p211.neck.C0.Rotation
    local v215 = v_u_173(p211.rj, p212, v213)
    return {
        ["rj"] = p211.rj.C0:Inverse() * v215 * p211.rj.C1,
        ["rs"] = p211.rs.C0:Inverse() * v_u_185(p211.rs, p212.right, p212.seatSleeve) * p211.rs.C1,
        ["ls"] = p211.ls.C0:Inverse() * v_u_185(p211.ls, p212.left, p212.seatSleeve) * p211.ls.C1,
        ["neck"] = v214:Inverse() * p212.body:Inverse() * p212.head * v214,
        ["rh"] = p212.rightLeg and p211.rh.C0:Inverse() * v_u_189(p211.rh, p212.rightLeg) * p211.rh.C1 or v_u_210(p211.rh, v215, p212.rightFoot, p212.rightToe, v213),
        ["lh"] = p212.leftLeg and p211.lh.C0:Inverse() * v_u_189(p211.lh, p212.leftLeg) * p211.lh.C1 or v_u_210(p211.lh, v215, p212.leftFoot, p212.leftToe, v213)
    }
end
function v_u_1.armPose(p216, p217, p218)
    local v219, v220, v221, v222
    if p217 then
        v219 = p216.lsArc or 0
        v220 = p216.lsO or 0
        v221 = -(p216.lsF or 0)
        v222 = p216.leftReach or 0
    else
        v219 = -(p216.rsArc or 0)
        v220 = p216.rsO or 0
        v221 = p216.rsF or 0
        v222 = p216.rightReach or 0
    end
    return CFrame.Angles(0, v219, 0) * CFrame.Angles(-v220, 0, v221) * CFrame.new(0, -v222 * p218, 0)
end
function v_u_1.torsoPose(p223)
    return CFrame.new(0, 0, p223.drop or 0) * CFrame.Angles(p223.lean or 0, p223.roll or 0, p223.yaw or 0)
end
local function v_u_245(p224, p225, p226)
    -- upvalues: (copy) v_u_2
    local v_u_227 = p224:FindFirstChild("HumanoidRootPart")
    if v_u_227 then
        local v228 = v_u_227.Size.Y * 0.5
        local v_u_229 = v_u_227.CFrame
        local v230 = p225.reach * v228
        local v231 = 0.42 * v228
        local function v233(p232)
            -- upvalues: (copy) v_u_227, (copy) v_u_229
            if p232 and (p232.Position - v_u_227.Position):Dot(v_u_229.LookVector) >= 0 then
                return p232
            end
        end
        if p225.thrust then
            local v234 = workspace
            local v235 = 0.3 * v228
            local v236 = 0.35 * v228
            return v233(v234:Spherecast(v_u_229 * Vector3.new(v235, v236, 0), v231, v_u_229.LookVector * v230, p226))
        end
        local v237 = 0.55 * v228
        local v238 = 0.75 * v228
        local v239 = -0.2 * v228
        local v240 = v_u_229 * Vector3.new(v237, v238, v239)
        for _, v241 in p225.angles do
            local v242 = v_u_2(v241)
            local v243 = v_u_229.LookVector * math.cos(v242) + v_u_229.UpVector * math.sin(v242)
            local v244 = workspace:Spherecast(v240, v231, v243 * v230, p226)
            if not v244 or (v244.Position - v_u_227.Position):Dot(v_u_229.LookVector) < 0 then
                v244 = nil
            end
            if v244 then
                return v244
            end
        end
    end
end
function v_u_1.contact(p246, p247, p248, p249)
    -- upvalues: (copy) v_u_1, (copy) v_u_245, (copy) v_u_173, (copy) v_u_189, (copy) v_u_185
    if p249 then
        p249 = v_u_1.tools[p249]
    end
    if p249 then
        return v_u_245(p246, p249, p248)
    else
        local v250 = v_u_1.clips[p247]
        if v250 then
            if v250.arm == "kick" then
                local v251 = p246:FindFirstChild("HumanoidRootPart")
                local v252 = p246:FindFirstChild("Torso")
                local v253
                if v251 then
                    v253 = v251:FindFirstChild("RootJoint")
                else
                    v253 = v251
                end
                if v252 then
                    v252 = v252:FindFirstChild("Right Hip")
                end
                if v253 and (v252 and v252.Part1) then
                    local v254 = v251.Size.Y * 0.5
                    local v255 = v252.Part1
                    local v256 = v255.Size.X
                    local v257 = v255.Size.Z
                    local v258 = math.min(v256, v257) * 0.45
                    local v259 = nil
                    for v260 = 0, 6 do
                        local v261 = v250.procedural(v250.impactAt - (1 - v260 / 6) * 0.06)
                        local v262 = v251.CFrame * v_u_173(v253, v261, v254)
                        local v263 = v262 * v_u_189(v252, v261.rightLeg)
                        local v264 = -v255.Size.Y * 0.5 + v258 * 0.25
                        local v265 = v263 * Vector3.new(0, v264, 0)
                        local v266 = v259 or (v262 * v252.C0).Position
                        local v267 = v265 - v266
                        if v267.Magnitude > 0.001 then
                            local v268 = workspace:Spherecast(v266, v258, v267, p248)
                            if v268 and (v268.Position - v251.Position):Dot(v251.CFrame.LookVector) >= 0 then
                                return v268
                            end
                        end
                        v259 = v265
                    end
                end
            else
                local v269 = v250.arm == "left"
                local v270 = p246:FindFirstChild("HumanoidRootPart")
                local v271 = p246:FindFirstChild("Torso")
                local v272
                if v270 then
                    v272 = v270:FindFirstChild("RootJoint")
                else
                    v272 = v270
                end
                if v271 then
                    v271 = v271:FindFirstChild(v269 and "Left Shoulder" or "Right Shoulder")
                end
                local v273
                if v271 then
                    v273 = v271.Part1
                else
                    v273 = v271
                end
                if v272 and v273 then
                    local v274 = v270.Size.Y * 0.5
                    local v275 = v273.Size.X
                    local v276 = v273.Size.Z
                    local v277 = math.min(v275, v276) * 0.45
                    local v278 = v250.impact - 1
                    local v279 = nil
                    for v280 = 0, 8 * v278 do
                        local v281 = v280 / 8
                        local v282 = math.floor(v281) + 1
                        local v283 = math.min(v282, v278)
                        local v284 = v280 / 8 - (v283 - 1)
                        local v285 = v_u_1.interpolate(v250[v283].pose, v250[v283 + 1].pose, v284)
                        local v286 = v270.CFrame * v_u_173(v272, v285, v274)
                        local v287 = v286 * v271.C0
                        local v288 = v286 * v_u_185(v271, v269 and v285.left or v285.right, v285.seatSleeve)
                        local v289 = -v273.Size.Y * 0.5 + v277 * 0.5
                        local v290 = v288:PointToWorldSpace((Vector3.new(0, v289, 0)))
                        if v279 and (v290 - v279).Magnitude > 0.001 then
                            local v291 = workspace:Spherecast(v279, v277, v290 - v279, p248)
                            if not v291 or (v291.Position - v270.Position):Dot(v270.CFrame.LookVector) < 0 then
                                v291 = nil
                            end
                            if v291 then
                                return v291
                            end
                        end
                        local v292 = v286.Position:Lerp(v287.Position, 0.45)
                        local v293 = workspace:Spherecast(v292, v277, v290 - v292, p248)
                        if not v293 or (v293.Position - v270.Position):Dot(v270.CFrame.LookVector) < 0 then
                            v293 = nil
                        end
                        if v293 then
                            return v293
                        end
                        v279 = v290
                    end
                end
            end
        else
            return
        end
    end
end
return v_u_1