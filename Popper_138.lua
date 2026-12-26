-- game.StarterPlayer.PlayerModule.CameraModule.ZoomController.Popper
-- Decompiled game.StarterPlayer.PlayerModule.CameraModule.ZoomController.Popper

local v1 = game:GetService("Players")
local v2 = require(script.Parent.Parent.Parent:WaitForChild("CommonUtils"))
local v3 = v2.get("FlagUtil")
local v4 = v2.get("CameraWrapper")
local v5 = v2.get("ConnectionUtil")
local v_u_6 = v3.getUserFlag("UserCurrentCameraUpdate2")
local v_u_7 = v3.getUserFlag("UserPlayerConnectionMemoryLeak")
local v_u_8
if v_u_6 then
    v_u_8 = v4.new()
else
    v_u_8 = nil
end
local v_u_9
if v_u_6 then
    v_u_9 = nil
else
    v_u_9 = game.Workspace.CurrentCamera
end
if v_u_6 then
    v_u_8:Enable()
end
local v_u_10 = math.min
local v_u_11 = math.tan
local v_u_12 = math.rad
local v_u_13 = RaycastParams.new()
v_u_13.IgnoreWater = true
v_u_13.FilterType = Enum.RaycastFilterType.Exclude
v_u_13.RespectCanCollide = true
local v_u_14 = RaycastParams.new()
v_u_14.IgnoreWater = true
v_u_14.FilterType = Enum.RaycastFilterType.Include
local v_u_15
if v_u_7 then
    v_u_15 = v5.new()
else
    v_u_15 = nil
end
local v_u_16 = nil
local v_u_17 = nil
local v_u_18, v_u_19, v_u_20
if v_u_6 then
    local function v25()
        -- upvalues: (copy) v_u_8, (copy) v_u_12, (ref) v_u_17, (copy) v_u_11, (ref) v_u_16
        local v21 = v_u_8:getCamera()
        local v22 = v_u_12(v21.FieldOfView)
        local v23 = v21.ViewportSize
        local v24 = v23.X / v23.Y
        v_u_17 = v_u_11(v22 / 2) * 2
        v_u_16 = v24 * v_u_17
    end
    v_u_8:Connect("FieldOfView", v25)
    v_u_8:Connect("ViewportSize", v25)
    local v26 = v_u_8:getCamera()
    local v27 = v_u_12(v26.FieldOfView)
    local v28 = v26.ViewportSize
    local v29 = v28.X / v28.Y
    local v30 = v_u_11(v27 / 2) * 2
    local v31 = v29 * v30
    local v_u_32 = v_u_8:getCamera().NearPlaneZ
    v_u_8:Connect("NearPlaneZ", function()
        -- upvalues: (ref) v_u_32, (copy) v_u_8
        v_u_32 = v_u_8:getCamera().NearPlaneZ
    end)
    v_u_18 = v30
    v_u_19 = v31
    v_u_20 = v_u_32
else
    local function v36()
        -- upvalues: (ref) v_u_9, (copy) v_u_12, (ref) v_u_17, (copy) v_u_11, (ref) v_u_16
        local v33 = v_u_12(v_u_9.FieldOfView)
        local v34 = v_u_9.ViewportSize
        local v35 = v34.X / v34.Y
        v_u_17 = v_u_11(v33 / 2) * 2
        v_u_16 = v35 * v_u_17
    end
    v_u_9:GetPropertyChangedSignal("FieldOfView"):Connect(v36)
    v_u_9:GetPropertyChangedSignal("ViewportSize"):Connect(v36)
    local v37 = v_u_12(v_u_9.FieldOfView)
    local v38 = v_u_9.ViewportSize
    local v39 = v38.X / v38.Y
    local v40 = v_u_11(v37 / 2) * 2
    local v41 = v39 * v40
    local v_u_42 = v_u_9.NearPlaneZ
    v_u_9:GetPropertyChangedSignal("NearPlaneZ"):Connect(function()
        -- upvalues: (ref) v_u_42, (ref) v_u_9
        v_u_42 = v_u_9.NearPlaneZ
    end)
    v_u_18 = v40
    v_u_19 = v41
    v_u_20 = v_u_42
end
local v_u_43 = {}
local v_u_44 = {}
local function v55(p_u_45)
    -- upvalues: (copy) v_u_44, (ref) v_u_43, (copy) v_u_7, (copy) v_u_15
    local function v49(p46)
        -- upvalues: (ref) v_u_44, (copy) p_u_45, (ref) v_u_43
        v_u_44[p_u_45] = p46
        local v47 = 1
        v_u_43 = {}
        for _, v48 in pairs(v_u_44) do
            v_u_43[v47] = v48
            v47 = v47 + 1
        end
    end
    local function v52()
        -- upvalues: (ref) v_u_44, (copy) p_u_45, (ref) v_u_43
        v_u_44[p_u_45] = nil
        local v50 = 1
        v_u_43 = {}
        for _, v51 in pairs(v_u_44) do
            v_u_43[v50] = v51
            v50 = v50 + 1
        end
    end
    if v_u_7 then
        v_u_15:trackConnection(("%*CharacterAdded"):format(p_u_45.UserId), p_u_45.CharacterAdded:Connect(v49))
        v_u_15:trackConnection(("%*CharacterRemoving"):format(p_u_45.UserId), p_u_45.CharacterRemoving:Connect(v52))
    else
        p_u_45.CharacterAdded:Connect(v49)
        p_u_45.CharacterRemoving:Connect(v52)
    end
    if p_u_45.Character then
        v_u_44[p_u_45] = p_u_45.Character
        local v53 = 1
        v_u_43 = {}
        for _, v54 in pairs(v_u_44) do
            v_u_43[v53] = v54
            v53 = v53 + 1
        end
    end
end
local function v59(p56)
    -- upvalues: (copy) v_u_44, (ref) v_u_43, (copy) v_u_7, (copy) v_u_15
    v_u_44[p56] = nil
    local v57 = 1
    v_u_43 = {}
    for _, v58 in pairs(v_u_44) do
        v_u_43[v57] = v58
        v57 = v57 + 1
    end
    if v_u_7 then
        v_u_15:disconnect((("%*CharacterAdded"):format(p56.UserId)))
        v_u_15:disconnect((("%*CharacterRemoving"):format(p56.UserId)))
    end
end
v1.PlayerAdded:Connect(v55)
v1.PlayerRemoving:Connect(v59)
for _, v60 in ipairs(v1:GetPlayers()) do
    v55(v60)
end
local v61 = 1
v_u_43 = {}
local v_u_62 = v_u_43
for _, v63 in pairs(v_u_44) do
    v_u_62[v61] = v63
    v61 = v61 + 1
end
local v_u_64 = nil
local v_u_65 = nil
if v_u_6 then
    v_u_8:Connect("CameraSubject", function()
        -- upvalues: (copy) v_u_8, (ref) v_u_65
        local v66 = v_u_8:getCamera().CameraSubject
        if v66 and v66:IsA("Humanoid") then
            v_u_65 = v66.RootPart
            return
        elseif v66 and v66:IsA("BasePart") then
            v_u_65 = v66
        else
            v_u_65 = nil
        end
    end)
else
    v_u_9:GetPropertyChangedSignal("CameraSubject"):Connect(function()
        -- upvalues: (ref) v_u_9, (ref) v_u_65
        local v67 = v_u_9.CameraSubject
        if v67:IsA("Humanoid") then
            v_u_65 = v67.RootPart
            return
        elseif v67:IsA("BasePart") then
            v_u_65 = v67
        else
            v_u_65 = nil
        end
    end)
end
local v_u_68 = {
    Vector2.new(0.4, 0),
    Vector2.new(-0.4, 0),
    Vector2.new(0, -0.4),
    Vector2.new(0, 0.4),
    Vector2.new(0, 0.2)
}
local function v_u_85(p69, p70, p71, p72)
    -- upvalues: (ref) v_u_20, (copy) v_u_13, (ref) v_u_62, (ref) v_u_64, (copy) v_u_14
    debug.profilebegin("queryPoint")
    local v73 = p71 + v_u_20
    local v74 = p69 + p70 * v73
    v_u_13.FilterDescendantsInstances = v_u_62
    local v75 = p69
    local v76 = 0
    local v77 = (1 / 0)
    local v78 = (1 / 0)
    while true do
        local v79 = workspace:Raycast(p69, v74 - p69, v_u_13)
        if not v79 then
            v82 = v77
            break
        end
        v76 = v76 + 1
        local v80 = v79.Instance
        local v81 = v79.Position
        local v82 = (v81 - v75).Magnitude
        if v76 >= 64 then
            v78 = v82
            v82 = v77
        else
            local v83
            if 1 - (1 - v80.Transparency) * (1 - v80.LocalTransparencyModifier) < 0.25 and v_u_64 ~= (v80:GetRootPart() or v80) then
                v83 = not v80:IsA("TrussPart")
            else
                v83 = false
            end
            if v83 then
                v_u_14.FilterDescendantsInstances = { v80 }
                if workspace:Raycast(v74, v81 - v74, v_u_14) then
                    local v84
                    if p72 then
                        v84 = workspace:Raycast(p72, v74 - p72, v_u_14) or workspace:Raycast(v74, p72 - v74, v_u_14)
                    else
                        v84 = false
                    end
                    if v84 then
                        v78 = v82
                        v82 = v77
                    elseif v73 >= v77 then
                        v82 = v77
                    end
                else
                    v78 = v82
                    v82 = v77
                end
            else
                v82 = v77
            end
        end
        v_u_13:AddToFilter(v80)
        p69 = v81 - p70 * 0.001
        if v78 < (1 / 0) or not v80 then
            break
        end
        v77 = v82
    end
    debug.profileend()
    return v82 - v_u_20, v78 - v_u_20
end
local function v_u_101(p86, p87)
    -- upvalues: (ref) v_u_9, (copy) v_u_6, (copy) v_u_8, (ref) v_u_19, (ref) v_u_18, (ref) v_u_20, (copy) v_u_85
    debug.profilebegin("queryViewport")
    local v88 = p86.Position
    local v89 = p86.rightVector
    local v90 = p86.upVector
    local v91 = -p86.lookVector
    local v92
    if v_u_6 then
        v92 = v_u_8:getCamera()
    else
        v92 = v_u_9
    end
    v_u_9 = v92
    local v93 = v_u_9.ViewportSize
    local v94 = (1 / 0)
    local v95 = (1 / 0)
    for v96 = 0, 1 do
        local v97 = v89 * ((v96 - 0.5) * v_u_19)
        for v98 = 0, 1 do
            local v99, v100 = v_u_85(v88 + v_u_20 * (v97 + v90 * ((v98 - 0.5) * v_u_18)), v91, p87, v_u_9:ViewportPointToRay(v93.x * v96, v93.y * v98).Origin)
            if v100 >= v94 then
                v100 = v94
            end
            if v99 < v95 then
                v95 = v99
                v94 = v100
            else
                v94 = v100
            end
        end
    end
    debug.profileend()
    return v95, v94
end
local function v_u_120(p102, p103, p104)
    -- upvalues: (copy) v_u_13, (ref) v_u_62, (copy) v_u_10, (copy) v_u_85, (copy) v_u_68
    debug.profilebegin("testPromotion")
    local v105 = p102.Position
    local v106 = p102.rightVector
    local v107 = p102.upVector
    local v108 = -p102.lookVector
    debug.profilebegin("extrapolate")
    local v109 = p104.posVelocity * 1.25
    v_u_13.FilterDescendantsInstances = v_u_62
    local v110 = workspace:Raycast(v105, v109, v_u_13)
    local v111
    if v110 then
        v111 = v110.Position
    else
        v111 = v105 + v109
    end
    local v112 = (v111 - v105).Magnitude
    local v113 = p104.posVelocity.magnitude
    for v114 = 0, v_u_10(1.25, p104.rotVelocity.magnitude + v112 / v113), 0.0625 do
        local v115 = p104.extrapolate(v114)
        if p103 <= v_u_85(v115.Position, -v115.lookVector, p103) then
            return false
        end
    end
    debug.profileend()
    debug.profilebegin("testOffsets")
    for _, v116 in ipairs(v_u_68) do
        local v117 = v106 * v116.x + v107 * v116.y
        v_u_13.FilterDescendantsInstances = v_u_62
        local v118 = workspace:Raycast(v105, v117, v_u_13)
        local v119
        if v118 then
            v119 = v118.Position
        else
            v119 = v105 + v117
        end
        if v_u_85(v119, (v105 + v108 * p103 - v119).Unit, p103) == (1 / 0) then
            return false
        end
    end
    debug.profileend()
    debug.profileend()
    return true
end
return function(p121, p122, p123)
    -- upvalues: (ref) v_u_64, (ref) v_u_65, (copy) v_u_101, (copy) v_u_120
    debug.profilebegin("popper")
    v_u_64 = v_u_65 and v_u_65:GetRootPart() or v_u_65
    local v124, v125 = v_u_101(p121, p122)
    if v125 >= p122 then
        v125 = p122
    end
    if v124 < v125 then
        if not v_u_120(p121, p122, p123) then
            v124 = v125
        end
    else
        v124 = v125
    end
    v_u_64 = nil
    debug.profileend()
    return v124
end