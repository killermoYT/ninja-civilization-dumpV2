-- game.StarterPlayer.PlayerModule.CameraModule.Invisicam
-- Decompiled game.StarterPlayer.PlayerModule.CameraModule.Invisicam

local v_u_1 = game:GetService("Players")
local v_u_2 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil").getUserFlag("UserPlayerModuleEngineAPI")
local v_u_3 = {}
local v_u_4 = {
    ["Head"] = true,
    ["Left Arm"] = true,
    ["Right Arm"] = true,
    ["Left Leg"] = true,
    ["Right Leg"] = true,
    ["LeftLowerArm"] = true,
    ["RightLowerArm"] = true,
    ["LeftUpperLeg"] = true,
    ["RightUpperLeg"] = true
}
local v_u_5 = {
    Vector3.new(1, 1, -1),
    Vector3.new(1, -1, -1),
    Vector3.new(-1, -1, -1),
    Vector3.new(-1, 1, -1)
}
local v_u_6 = RaycastParams.new()
v_u_6.FilterType = Enum.RaycastFilterType.Exclude
local v_u_7 = RaycastParams.new()
v_u_7.FilterType = Enum.RaycastFilterType.Include
local function v_u_15(p8, ...)
    local v9 = {}
    local v10 = ""
    for _, v11 in pairs({ ... }) do
        v9[v11] = true
        v10 = v10 .. (v10 == "" and "" or " or ") .. v11
    end
    local v12 = type(p8)
    local v13 = v9[v12]
    local v14 = v10 .. " type expected, got: " .. v12
    assert(v13, v14)
end
local function v_u_51(p16, p17, p18, p19)
    local v20 = p17:Cross(p19)
    local v21 = p18.X - p16.X
    local v22 = p18.Y - p16.Y
    local v23 = p18.Z - p16.Z
    local v24 = p17.X
    local v25 = -p19.X
    local v26 = v20.X
    local v27 = p17.Y
    local v28 = -p19.Y
    local v29 = v20.Y
    local v30 = p17.Z
    local v31 = -p19.Z
    local v32 = v20.Z
    local v33 = v24 * (v28 * v32 - v29 * v31) - v25 * (v27 * v32 - v29 * v30) + v26 * (v27 * v31 - v28 * v30)
    if v33 == 0 then
        return Vector3.new(0, 0, 0)
    end
    local v34 = -p19.X
    local v35 = v20.X
    local v36 = -p19.Y
    local v37 = v20.Y
    local v38 = -p19.Z
    local v39 = v20.Z
    local v40 = (v21 * (v36 * v39 - v37 * v38) - v34 * (v22 * v39 - v37 * v23) + v35 * (v22 * v38 - v36 * v23)) / v33
    local v41 = p17.X
    local v42 = v20.X
    local v43 = p17.Y
    local v44 = v20.Y
    local v45 = p17.Z
    local v46 = v20.Z
    local v47 = (v41 * (v22 * v46 - v44 * v23) - v21 * (v43 * v46 - v44 * v45) + v42 * (v43 * v23 - v22 * v45)) / v33
    local v48 = p16 + v40 * p17
    local v49 = p18 + v47 * p19
    local v50 = v48 + (v49 - v48) * 0.5
    return (v49 - v48).Magnitude >= 0.25 and Vector3.new(0, 0, 0) or v50
end
local v_u_52 = require(script.Parent:WaitForChild("BaseOcclusion"))
local v_u_53 = setmetatable({}, v_u_52)
v_u_53.__index = v_u_53
function v_u_53.new()
    -- upvalues: (copy) v_u_52, (copy) v_u_53, (copy) v_u_3
    local v54 = v_u_52.new()
    local v55 = v_u_53
    local v56 = setmetatable(v54, v55)
    v56.char = nil
    v56.humanoidRootPart = nil
    v56.torsoPart = nil
    v56.headPart = nil
    v56.childAddedConn = nil
    v56.childRemovedConn = nil
    v56.behaviors = {}
    v56.behaviors[v_u_3.LIMBS] = v56.LimbBehavior
    v56.behaviors[v_u_3.MOVEMENT] = v56.MoveBehavior
    v56.behaviors[v_u_3.CORNERS] = v56.CornerBehavior
    v56.behaviors[v_u_3.CIRCLE1] = v56.CircleBehavior
    v56.behaviors[v_u_3.CIRCLE2] = v56.CircleBehavior
    v56.behaviors[v_u_3.LIMBMOVE] = v56.LimbMoveBehavior
    v56.behaviors[v_u_3.SMART_CIRCLE] = v56.SmartCircleBehavior
    v56.behaviors[v_u_3.CHAR_OUTLINE] = v56.CharacterOutlineBehavior
    v56.mode = v_u_3.SMART_CIRCLE
    v56.behaviorFunction = v56.SmartCircleBehavior
    v56.savedHits = {}
    v56.trackedLimbs = {}
    v56.camera = game.Workspace.CurrentCamera
    v56.enabled = false
    return v56
end
function v_u_53.Enable(p57, p58)
    p57.enabled = p58
    if not p58 then
        p57:Cleanup()
    end
end
function v_u_53.GetOcclusionMode(_)
    return Enum.DevCameraOcclusionMode.Invisicam
end
function v_u_53.LimbBehavior(p59, p60)
    for v61, _ in pairs(p59.trackedLimbs) do
        p60[#p60 + 1] = v61.Position
    end
end
function v_u_53.MoveBehavior(p62, p63)
    for v64 = 1, 3 do
        local v65 = p62.humanoidRootPart.Position
        local v66 = p62.humanoidRootPart.Velocity
        local v67 = v66.X
        local v68 = v66.Z
        local v69 = Vector3.new(v67, 0, v68).Magnitude / 2
        local v70 = (v64 - 1) * p62.humanoidRootPart.CFrame.lookVector * v69
        p63[#p63 + 1] = v65 + v70
    end
end
function v_u_53.CornerBehavior(p71, p72)
    -- upvalues: (copy) v_u_5
    local v73 = p71.humanoidRootPart.CFrame
    local v74 = v73.Position
    local v75 = v73 - v74
    local v76 = p71.char:GetExtentsSize() / 2
    p72[#p72 + 1] = v74
    for v77 = 1, #v_u_5 do
        p72[#p72 + 1] = v74 + v75 * (v76 * v_u_5[v77])
    end
end
function v_u_53.CircleBehavior(p78, p79)
    -- upvalues: (copy) v_u_3
    local v80
    if p78.mode == v_u_3.CIRCLE1 then
        v80 = p78.humanoidRootPart.CFrame
    else
        local v81 = p78.camera.CoordinateFrame
        v80 = v81 - v81.Position + p78.humanoidRootPart.Position
    end
    p79[#p79 + 1] = v80.Position
    for v82 = 0, 9 do
        local v83 = 0.6283185307179586 * v82
        local v84 = math.cos(v83)
        local v85 = math.sin(v83)
        local v86 = Vector3.new(v84, v85, 0) * 3
        p79[#p79 + 1] = v80 * v86
    end
end
function v_u_53.LimbMoveBehavior(p87, p88)
    p87:LimbBehavior(p88)
    p87:MoveBehavior(p88)
end
function v_u_53.CharacterOutlineBehavior(p89, p90)
    -- upvalues: (copy) v_u_7
    local v91 = p89.torsoPart.CFrame.upVector.unit
    local v92 = p89.torsoPart.CFrame.rightVector.unit
    p90[#p90 + 1] = p89.torsoPart.CFrame.Position
    p90[#p90 + 1] = p89.torsoPart.CFrame.Position + v91
    p90[#p90 + 1] = p89.torsoPart.CFrame.Position - v91
    p90[#p90 + 1] = p89.torsoPart.CFrame.Position + v92
    p90[#p90 + 1] = p89.torsoPart.CFrame.Position - v92
    if p89.headPart then
        p90[#p90 + 1] = p89.headPart.CFrame.Position
    end
    local v93 = CFrame.new
    local v94 = p89.camera.CoordinateFrame.lookVector.X
    local v95 = p89.camera.CoordinateFrame.lookVector.Z
    local v96 = v93(Vector3.new(0, 0, 0), (Vector3.new(v94, 0, v95)))
    local v97 = p89.torsoPart and p89.torsoPart.Position or p89.humanoidRootPart.Position
    local v98 = { p89.torsoPart }
    if p89.headPart then
        v98[#v98 + 1] = p89.headPart
    end
    for v99 = 1, 24 do
        local v100 = 6.283185307179586 * v99 / 24
        local v101 = math.cos(v100)
        local v102 = math.sin(v100)
        local v103 = v96 * (Vector3.new(v101, v102, 0) * 3)
        local v104 = v103.X
        local v105 = v103.Y
        local v106 = math.max(v105, -2.25)
        local v107 = v103.Z
        local v108 = Vector3.new(v104, v106, v107)
        v_u_7.FilterDescendantsInstances = v98
        local v109 = game.Workspace:Raycast(v97 + v108, -3 * v108, v_u_7)
        if v109 then
            local v110 = v109.Position
            p90[#p90 + 1] = v110 + 0.2 * (v97 - v110).unit
        end
    end
end
function v_u_53.SmartCircleBehavior(p111, p112)
    -- upvalues: (copy) v_u_6, (copy) v_u_51
    local v113 = p111.torsoPart.CFrame.upVector.unit
    local v114 = p111.torsoPart.CFrame.rightVector.unit
    p112[#p112 + 1] = p111.torsoPart.CFrame.Position
    p112[#p112 + 1] = p111.torsoPart.CFrame.Position + v113
    p112[#p112 + 1] = p111.torsoPart.CFrame.Position - v113
    p112[#p112 + 1] = p111.torsoPart.CFrame.Position + v114
    p112[#p112 + 1] = p111.torsoPart.CFrame.Position - v114
    if p111.headPart then
        p112[#p112 + 1] = p111.headPart.CFrame.Position
    end
    local v115 = p111.camera.CFrame - p111.camera.CFrame.Position
    local v116 = Vector3.new(0, 0.5, 0) + (p111.torsoPart and p111.torsoPart.Position or p111.humanoidRootPart.Position)
    for v117 = 1, 24 do
        local v118 = 0.2617993877991494 * v117 - 1.5707963267948966
        local v119 = math.cos(v118)
        local v120 = math.sin(v118)
        local v121 = v116 + v115 * (Vector3.new(v119, v120, 0) * 2.5)
        local v122 = v121 - p111.camera.CFrame.Position
        v_u_6.FilterDescendantsInstances = { p111.char }
        local v123 = game.Workspace:Raycast(v116, v121 - v116, v_u_6)
        if v123 then
            local v124 = v123.Position
            local v125 = v123.Normal
            local v126 = v124 + 0.1 * v125.unit
            local v127 = v126 - v116
            local v128 = v127:Cross(v122).unit:Cross(v125).unit
            local v129 = (v126 - p111.camera.CFrame.Position).unit
            if v127.unit:Dot(-v128) < v127.unit:Dot(v129) then
                v121 = v_u_51(v126, v128, v121, v122)
                if v121.Magnitude > 0 then
                    local v130 = game.Workspace:Raycast(v126, v121 - v126, v_u_6)
                    if v130 then
                        v121 = v130.Position + 0.1 * v130.Normal.Unit
                    end
                else
                    v121 = v126
                end
            else
                v121 = v126
            end
            local v131 = game.Workspace:Raycast(v116, v121 - v116, v_u_6)
            if v131 then
                v121 = v131.Position - 0.1 * (v121 - v116).unit
            end
        end
        p112[#p112 + 1] = v121
    end
end
function v_u_53.CheckTorsoReference(p132)
    if p132.char then
        p132.torsoPart = p132.char:FindFirstChild("Torso")
        if not p132.torsoPart then
            p132.torsoPart = p132.char:FindFirstChild("UpperTorso")
            if not p132.torsoPart then
                p132.torsoPart = p132.char:FindFirstChild("HumanoidRootPart")
            end
        end
        p132.headPart = p132.char:FindFirstChild("Head")
    end
end
function v_u_53.CharacterAdded(p_u_133, p134, p135)
    -- upvalues: (copy) v_u_1, (copy) v_u_4
    if p135 == v_u_1.LocalPlayer then
        if p_u_133.childAddedConn then
            p_u_133.childAddedConn:Disconnect()
            p_u_133.childAddedConn = nil
        end
        if p_u_133.childRemovedConn then
            p_u_133.childRemovedConn:Disconnect()
            p_u_133.childRemovedConn = nil
        end
        p_u_133.char = p134
        p_u_133.trackedLimbs = {}
        local function v137(p136)
            -- upvalues: (ref) v_u_4, (copy) p_u_133
            if p136:IsA("BasePart") then
                if v_u_4[p136.Name] then
                    p_u_133.trackedLimbs[p136] = true
                end
                if p136.Name == "Torso" or p136.Name == "UpperTorso" then
                    p_u_133.torsoPart = p136
                end
                if p136.Name == "Head" then
                    p_u_133.headPart = p136
                end
            end
        end
        p_u_133.childAddedConn = p134.ChildAdded:Connect(v137)
        p_u_133.childRemovedConn = p134.ChildRemoved:Connect(function(p138)
            -- upvalues: (copy) p_u_133
            p_u_133.trackedLimbs[p138] = nil
            p_u_133:CheckTorsoReference()
        end)
        for _, v139 in pairs(p_u_133.char:GetChildren()) do
            if v139:IsA("BasePart") then
                if v_u_4[v139.Name] then
                    p_u_133.trackedLimbs[v139] = true
                end
                if v139.Name == "Torso" or v139.Name == "UpperTorso" then
                    p_u_133.torsoPart = v139
                end
                if v139.Name == "Head" then
                    p_u_133.headPart = v139
                end
            end
        end
    end
end
function v_u_53.SetMode(p140, p141)
    -- upvalues: (copy) v_u_15, (copy) v_u_3
    v_u_15(p141, "number")
    for _, v142 in pairs(v_u_3) do
        if v142 == p141 then
            p140.mode = p141
            p140.behaviorFunction = p140.behaviors[p140.mode]
            return
        end
    end
    error("Invalid mode number")
end
function v_u_53.GetObscuredParts(p143)
    return p143.savedHits
end
function v_u_53.Cleanup(p144)
    for v145, v146 in pairs(p144.savedHits) do
        v145.LocalTransparencyModifier = v146
    end
end
function v_u_53.Update(p_u_147, _, p148, p149, p150)
    -- upvalues: (copy) v_u_2
    local v151 = p150.engineInterface
    local v152 = v151.player
    local v153 = v151.character
    if v_u_2 and (v151.characterChanged and (v152 and v153)) then
        p_u_147:CharacterAdded(v153, v152)
    end
    if not (p_u_147.enabled and p_u_147.char) then
        return p148, p149
    end
    p_u_147.camera = game.Workspace.CurrentCamera
    if not p_u_147.humanoidRootPart then
        local v154 = p_u_147.char:FindFirstChildOfClass("Humanoid")
        if v154 and v154.RootPart then
            p_u_147.humanoidRootPart = v154.RootPart
        else
            p_u_147.humanoidRootPart = p_u_147.char:FindFirstChild("HumanoidRootPart")
            if not p_u_147.humanoidRootPart then
                return p148, p149
            end
        end
        local v_u_155 = nil
        v_u_155 = p_u_147.humanoidRootPart.AncestryChanged:Connect(function(p156, p157)
            -- upvalues: (copy) p_u_147, (ref) v_u_155
            if p156 == p_u_147.humanoidRootPart and not p157 then
                p_u_147.humanoidRootPart = nil
                if v_u_155 and v_u_155.Connected then
                    v_u_155:Disconnect()
                    v_u_155 = nil
                end
            end
        end)
    end
    if not p_u_147.torsoPart then
        p_u_147:CheckTorsoReference()
        if not p_u_147.torsoPart then
            return p148, p149
        end
    end
    local v158 = {}
    p_u_147.behaviorFunction(p_u_147, v158)
    local v159 = { p_u_147.char }
    local v160 = p_u_147.headPart and p_u_147.headPart.CFrame.Position or v158[1]
    local v161 = p_u_147.torsoPart and p_u_147.torsoPart.CFrame.Position or v158[2]
    local v162 = p_u_147.camera:GetPartsObscuringTarget({ v160, v161 }, v159)
    local v163 = 0
    local v164 = {}
    local v165 = 0.75
    local v166 = {}
    local v167 = 0.75
    for v168 = 1, #v162 do
        local v169 = v162[v168]
        v163 = v163 + 1
        v164[v169] = true
        for _, v170 in pairs(v169:GetChildren()) do
            if v170:IsA("Decal") or v170:IsA("Texture") then
                v163 = v163 + 1
                break
            end
        end
    end
    if v163 > 0 then
        local v171 = 0.375 / v163 + 0.375
        local v172 = 1 / v163
        v165 = math.pow(v171, v172)
        local v173 = 0.25 / v163 + 0.25
        local v174 = 1 / v163
        v167 = math.pow(v173, v174)
    end
    local v175 = p_u_147.camera:GetPartsObscuringTarget(v158, v159)
    local v176 = {}
    for v177 = 1, #v175 do
        local v178 = v175[v177]
        v176[v178] = v164[v178] and v165 and v165 or v167
        if v178.Transparency < v176[v178] then
            v166[v178] = true
            if not p_u_147.savedHits[v178] then
                p_u_147.savedHits[v178] = v178.LocalTransparencyModifier
            end
        end
        for _, v179 in pairs(v178:GetChildren()) do
            if (v179:IsA("Decal") or v179:IsA("Texture")) and v179.Transparency < v176[v178] then
                v176[v179] = v176[v178]
                v166[v179] = true
                if not p_u_147.savedHits[v179] then
                    p_u_147.savedHits[v179] = v179.LocalTransparencyModifier
                end
            end
        end
    end
    for v180, v181 in pairs(p_u_147.savedHits) do
        if v166[v180] then
            v180.LocalTransparencyModifier = v180.Transparency < 1 and ((v176[v180] - v180.Transparency) / (1 - v180.Transparency) or 0) or 0
        else
            v180.LocalTransparencyModifier = v181
            p_u_147.savedHits[v180] = nil
        end
    end
    return p148, p149
end
return v_u_53