-- game.ReplicatedStorage.SHC.KatanaArt
-- Decompiled game.ReplicatedStorage.SHC.KatanaArt

local v_u_1 = {}
local v_u_2 = Vector3.new
local v_u_3 = CFrame.new
local v_u_4 = CFrame.Angles
local v_u_5 = Color3.fromRGB(156, 164, 174)
local v_u_6 = Color3.fromRGB(226, 231, 236)
local v_u_7 = Color3.fromRGB(104, 111, 121)
local v_u_8 = Color3.fromRGB(38, 36, 40)
local v_u_9 = Color3.fromRGB(196, 158, 78)
local v_u_10 = Color3.fromRGB(28, 26, 32)
local v_u_11 = Color3.fromRGB(232, 226, 210)
local v_u_12 = Color3.fromRGB(26, 24, 30)
local v_u_13 = Color3.fromRGB(70, 58, 50)
local v_u_14 = Color3.fromRGB(30, 28, 34)
v_u_1.HOLD = 0.4
v_u_1.LENGTH = 4.38
local v_u_15 = {
    ["Blade"] = 0.12,
    ["Edge"] = 0.22,
    ["Point"] = 0.12,
    ["Point edge"] = 0.22,
    ["Scabbard"] = 0.06,
    ["Scabbard end"] = 0.06
}
local function v_u_26(p16, p17, p18, p19, p20, p21, p22)
    -- upvalues: (copy) v_u_15
    local v23 = Instance.new(p22 or "Part")
    v23.Name = p17
    v23.Size = p18
    v23.CFrame = p19
    v23.Color = p20
    v23.Material = p21 or Enum.Material.SmoothPlastic
    v23.Reflectance = v_u_15[p17] or 0
    v23.Anchored = true
    v23.CanCollide = false
    v23.CanTouch = false
    v23.CanQuery = false
    v23.Massless = true
    local v24 = Enum.SurfaceType.Smooth
    local v25 = Enum.SurfaceType.Smooth
    v23.TopSurface = v24
    v23.BottomSurface = v25
    v23.Parent = p16
    return v23
end
local function v_u_30()
    -- upvalues: (copy) v_u_3, (copy) v_u_4
    local v27 = v_u_3(0, 1.24, 0)
    local v28 = {}
    for v29 = 1, 4 do
        v28[v29] = v27
        v27 = v27 * v_u_3(0, 0.7, 0) * v_u_4(0.041887902047863905, 0, 0)
    end
    v28[5] = v27
    return v28
end
local function v_u_35(p31)
    -- upvalues: (copy) v_u_26, (copy) v_u_3, (copy) v_u_9, (copy) v_u_8, (copy) v_u_10, (copy) v_u_4, (copy) v_u_11
    v_u_26(p31, "Pommel", Vector3.new(0.15, 0.08, 0.21), v_u_3(0, 0.04, 0), v_u_9, Enum.Material.Metal)
    v_u_26(p31, "Pommel band", Vector3.new(0.155, 0.025, 0.215), v_u_3(0, 0.09, 0), v_u_8, Enum.Material.Metal)
    v_u_26(p31, "Handle wrap", Vector3.new(0.13, 0.93, 0.19), v_u_3(0, 0.5349999999999999, 0), v_u_10, Enum.Material.Fabric)
    for v32 = 0, 4 do
        local v33 = v32 * 0.18 + 0.17
        for _, v34 in { -1, 1 } do
            if v32 == 2 then
                v_u_26(p31, "Ornament", Vector3.new(0.016, 0.16, 0.07), v_u_3(v34 * 0.067, v33, 0), v_u_9, Enum.Material.Metal)
            else
                v_u_26(p31, "Diamond", Vector3.new(0.012, 0.075, 0.075), v_u_3(v34 * 0.066, v33, 0) * v_u_4(0.7853981633974483, 0, 0), v_u_11)
            end
        end
    end
    v_u_26(p31, "Collar", Vector3.new(0.15, 0.06, 0.21), v_u_3(0, 1.03, 0), v_u_9, Enum.Material.Metal)
    v_u_26(p31, "Guard", Vector3.new(0.06, 0.46, 0.46), v_u_3(0, 1.09, 0) * v_u_4(0, 0, 1.5707963267948966), v_u_8, Enum.Material.Metal, "Part").Shape = Enum.PartType.Cylinder
    v_u_26(p31, "Guard rim", Vector3.new(0.035, 0.52, 0.52), v_u_3(0, 1.09, 0) * v_u_4(0, 0, 1.5707963267948966), v_u_9, Enum.Material.Metal).Shape = Enum.PartType.Cylinder
    v_u_26(p31, "Blade collar", Vector3.new(0.085, 0.12, 0.215), v_u_3(0, 1.1800000000000002, 0), v_u_9, Enum.Material.Metal)
end
function v_u_1.sword()
    -- upvalues: (copy) v_u_35, (copy) v_u_30, (copy) v_u_3, (copy) v_u_26, (copy) v_u_5, (copy) v_u_6, (copy) v_u_7
    local v36 = Instance.new("Model")
    local v37 = CFrame.identity
    v36.Name = "Katana"
    v36.WorldPivot = v37
    v_u_35(v36)
    local v38 = v_u_30()
    for v39 = 1, 4 do
        local v40 = v38[v39] * v_u_3(0, 0.35, 0)
        v_u_26(v36, "Blade", Vector3.new(0.055, 0.72, 0.1406), v40 * v_u_3(0, 0, 0.0247), v_u_5, Enum.Material.Metal)
        v_u_26(v36, "Edge", Vector3.new(0.0385, 0.72, 0.0532), v40 * v_u_3(0, 0, -0.0684), v_u_6, Enum.Material.Metal)
        v_u_26(v36, "Groove", Vector3.new(0.061, 0.72, 0.0266), v40 * v_u_3(0, 0, 0.038000000000000006), v_u_7, Enum.Material.Metal)
    end
    local v41 = v38[5]
    v_u_26(v36, "Point line", Vector3.new(0.061, 0.018, 0.1634), v41 * v_u_3(0, 0.009, -0.0076), v_u_6, Enum.Material.Metal)
    v_u_26(v36, "Point", Vector3.new(0.055, 0.2448, 0.1368), v41 * v_u_3(0, 0.12240000000000001, 0.026600000000000002), v_u_5, Enum.Material.Metal, "WedgePart")
    v_u_26(v36, "Point edge", Vector3.new(0.0385, 0.34, 0.19), v41 * v_u_3(0, 0.17, 0), v_u_6, Enum.Material.Metal, "WedgePart")
    local v42 = v36:FindFirstChild("Blade")
    if v42 then
        local v43 = Instance.new("Attachment")
        local v44 = Instance.new("Attachment")
        v43.Name = "TrailFrom"
        v44.Name = "TrailTo"
        v43.CFrame = v42.CFrame:Inverse() * v38[4] * v_u_3(0, 0.08400000000000007, 0)
        v44.CFrame = v42.CFrame:Inverse() * v41 * v_u_3(0, 0.20400000000000001, 0)
        v43.Parent = v42
        v44.Parent = v42
        local v45 = Instance.new("Trail")
        v45.Name = "SlashTrail"
        v45.Attachment0 = v43
        v45.Attachment1 = v44
        v45.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
        v45.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.6, 0.8), NumberSequenceKeypoint.new(1, 1) })
        v45.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
        v45.Lifetime = 0.13
        v45.MinLength = 0
        v45.LightEmission = 0.6
        v45.FaceCamera = false
        v45.Enabled = false
        v45.Parent = v42
    end
    return v36
end
function v_u_1.paint(p46, p47)
    -- upvalues: (copy) v_u_12
    for _, v48 in p46:GetDescendants() do
        if v48:IsA("BasePart") and (v48.Name == "Scabbard" or v48.Name == "Scabbard end") then
            v48.Color = p47 or v_u_12
        end
    end
end
function v_u_1.saya(p49, p50)
    -- upvalues: (copy) v_u_1, (copy) v_u_30, (copy) v_u_26, (copy) v_u_3, (copy) v_u_9, (copy) v_u_2, (copy) v_u_12, (copy) v_u_14, (copy) v_u_13
    local v51 = p49 and v_u_1.sword() or Instance.new("Model")
    local v52 = CFrame.identity
    v51.Name = p49 and "Katana sheathed" or "Katana scabbard"
    v51.WorldPivot = v52
    if p49 then
        for _, v53 in v51:GetChildren() do
            if v53.Name == "Blade" or (v53.Name == "Edge" or (v53.Name == "Groove" or v53.Name:sub(1, 5) == "Point")) then
                v53:Destroy()
            elseif v53:IsA("BasePart") then
                v53:SetAttribute("Hilt", true)
            end
        end
    end
    local v54 = v_u_30()
    v_u_26(v51, "Mouth ring", Vector3.new(0.12, 0.08, 0.25), v_u_3(0, 1.18, 0), v_u_9, Enum.Material.Metal)
    for v55 = 1, 4 do
        local v56 = v55 == 1 and v_u_3(0, 1.22, 0) or v54[v55]
        local v57 = v55 == 1 and 0.7200000000000001 or 0.7
        local v58 = v56 * v_u_3(0, v57 / 2, 0)
        v_u_26(v51, "Scabbard", v_u_2(0.105, v57 + 0.03, 0.235), v58 * v_u_3(0, 0, 0.008), v_u_12, Enum.Material.SmoothPlastic)
        if v55 > 1 then
            v_u_26(v51, "Band", Vector3.new(0.112, 0.03, 0.242), v56 * v_u_3(0, 0.015, 0.008), v_u_9, Enum.Material.Metal)
        end
    end
    local v59 = v54[5]
    v_u_26(v51, "Scabbard end", Vector3.new(0.105, 0.187, 0.235), v59 * v_u_3(0, 0.09350000000000001, 0.008), v_u_12, Enum.Material.SmoothPlastic)
    v_u_26(v51, "End cap", Vector3.new(0.115, 0.07, 0.245), v59 * v_u_3(0, 0.22200000000000003, 0.008), v_u_9, Enum.Material.Metal)
    v_u_26(v51, "Cord", Vector3.new(0.118, 0.03, 0.248), v_u_3(0, 1.44, 0.008), v_u_14, Enum.Material.Fabric)
    v_u_26(v51, "Cord", Vector3.new(0.118, 0.03, 0.248), v_u_3(0, 1.53, 0.008), v_u_14, Enum.Material.Fabric)
    v_u_26(v51, "Cord knob", Vector3.new(0.03, 0.1, 0.07), v_u_3(-0.065, 1.4849999999999999, 0.02), v_u_13)
    v_u_26(v51, "Cord drop", Vector3.new(0.022, 0.028, 0.34), v_u_3(-0.075, 1.4849999999999999, 0.21), v_u_14, Enum.Material.Fabric)
    v_u_26(v51, "Tassel", Vector3.new(0.05, 0.05, 0.13), v_u_3(-0.075, 1.4849999999999999, 0.43), v_u_14, Enum.Material.Fabric)
    v_u_26(v51, "Tassel cap", Vector3.new(0.056, 0.056, 0.03), v_u_3(-0.075, 1.4849999999999999, 0.37), v_u_9, Enum.Material.Metal)
    v_u_1.paint(v51, p50)
    return v51
end
local v60 = (Vector3.new(-0.1391731, -0.25881904, 0.9565255)).Unit
local v61 = -(Vector3.new(0, 1, 0) - v60 * (Vector3.new(0, 1, 0)):Dot(v60)).Unit
local v62 = v60:Cross(v61)
v_u_1.HIP = CFrame.fromMatrix(Vector3.new(-1.28, -1.18, -0.75) - v60 * 1.09, v62, v60, v61)
return v_u_1