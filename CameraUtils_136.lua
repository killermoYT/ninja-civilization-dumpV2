-- game.StarterPlayer.PlayerModule.CameraModule.CameraUtils
-- Decompiled game.StarterPlayer.PlayerModule.CameraModule.CameraUtils

local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("UserInputService")
local v_u_3 = UserSettings():GetService("UserGameSettings")
local v_u_4 = {}
local v_u_5 = {}
v_u_5.__index = v_u_5
function v_u_5.new(p6, p7)
    -- upvalues: (copy) v_u_5
    local v8 = v_u_5
    return setmetatable({
        ["freq"] = p6,
        ["goal"] = p7,
        ["pos"] = p7
    }, v8)
end
function v_u_5.step(p9, p10)
    local v11 = p9.freq * 2 * 3.141592653589793
    local v12 = p9.goal
    local v13 = p9.pos
    local v14 = p9.vel
    local v15 = v13 - v12
    local v16 = -v11 * p10
    local v17 = math.exp(v16)
    local v18 = (v15 * (v11 * p10 + 1) + v14 * p10) * v17 + v12
    local v19 = (v14 * (1 - v11 * p10) - v15 * (v11 * v11 * p10)) * v17
    p9.pos = v18
    p9.vel = v19
    return v18
end
v_u_4.Spring = v_u_5
function v_u_4.map(p20, p21, p22, p23, p24)
    return (p20 - p21) * (p24 - p23) / (p22 - p21) + p23
end
function v_u_4.mapClamp(p25, p26, p27, p28, p29)
    local v30 = (p25 - p26) * (p29 - p28) / (p27 - p26) + p28
    local v31 = math.min(p28, p29)
    local v32 = math.max(p28, p29)
    return math.clamp(v30, v31, v32)
end
function v_u_4.getLooseBoundingSphere(p33)
    local v34 = #p33
    local v35 = table.create(v34)
    for v36, v37 in pairs(p33) do
        v35[v36] = v37.Position
    end
    local v38 = v35[1]
    local v39 = v38
    local v40 = 0
    for _, v41 in ipairs(v35) do
        local v42 = (v41 - v38).Magnitude
        if v40 < v42 then
            v39 = v41
            v40 = v42
        end
    end
    local v43 = v39
    local v44 = 0
    for _, v45 in ipairs(v35) do
        local v46 = (v45 - v39).Magnitude
        if v44 < v46 then
            v43 = v45
            v44 = v46
        end
    end
    local v47 = (v39 + v43) * 0.5
    local v48 = (v39 - v43).Magnitude * 0.5
    for _, v49 in ipairs(v35) do
        local v50 = (v49 - v47).Magnitude
        if v48 < v50 then
            v47 = v47 + (v50 - v48) * 0.5 * (v49 - v47).Unit
            v48 = (v50 + v48) * 0.5
        end
    end
    return v47, v48
end
function v_u_4.sanitizeAngle(p51)
    return (p51 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end
function v_u_4.Round(p52, p53)
    local v54 = 10 ^ p53
    local v55 = p52 * v54 + 0.5
    return math.floor(v55) / v54
end
function v_u_4.IsFinite(p56)
    local v57
    if p56 == p56 and p56 ~= (1 / 0) then
        v57 = p56 ~= (-1 / 0)
    else
        v57 = false
    end
    return v57
end
function v_u_4.IsFiniteVector3(p58)
    -- upvalues: (copy) v_u_4
    local v59 = v_u_4.IsFinite(p58.X) and v_u_4.IsFinite(p58.Y)
    if v59 then
        v59 = v_u_4.IsFinite(p58.Z)
    end
    return v59
end
function v_u_4.GetAngleBetweenXZVectors(p60, p61)
    local v62 = p61.X * p60.Z - p61.Z * p60.X
    local v63 = p61.X * p60.X + p61.Z * p60.Z
    return math.atan2(v62, v63)
end
function v_u_4.RotateVectorByAngleAndRound(p64, p65, p66)
    if p64.Magnitude <= 0 then
        return 0
    end
    local v67 = p64.Unit
    local v68 = v67.Z
    local v69 = v67.X
    local v70 = math.atan2(v68, v69)
    local v71 = v67.Z
    local v72 = v67.X
    local v73 = (math.atan2(v71, v72) + p65) / p66 + 0.5
    return math.floor(v73) * p66 - v70
end
function v_u_4.GamepadLinearToCurve(p74)
    local v75 = Vector2.new
    local v76 = p74.X
    local v77 = v76 < 0 and -1 or 1
    local v78 = math.abs(v76)
    local v79 = (math.abs(v78) * 2 - 1) * 1.1 - 0.1
    local v80 = math.clamp(v79, -1, 1)
    local v81
    if v80 >= 0 then
        v81 = v80 * 0.35 / (0.35 - v80 + 1)
    else
        v81 = -(-v80 * 0.8 / (v80 + 0.8 + 1))
    end
    local v82 = (v81 / 2 + 0.5) * v77
    local v83 = math.clamp(v82, -1, 1)
    local v84 = p74.Y
    local v85 = v84 < 0 and -1 or 1
    local v86 = math.abs(v84)
    local v87 = (math.abs(v86) * 2 - 1) * 1.1 - 0.1
    local v88 = math.clamp(v87, -1, 1)
    local v89
    if v88 >= 0 then
        v89 = v88 * 0.35 / (0.35 - v88 + 1)
    else
        v89 = -(-v88 * 0.8 / (v88 + 0.8 + 1))
    end
    local v90 = (v89 / 2 + 0.5) * v85
    return v75(v83, (math.clamp(v90, -1, 1)))
end
function v_u_4.ConvertCameraModeEnumToStandard(p91)
    if p91 == Enum.TouchCameraMovementMode.Default then
        return Enum.ComputerCameraMovementMode.Follow
    elseif p91 == Enum.ComputerCameraMovementMode.Default then
        return Enum.ComputerCameraMovementMode.Classic
    elseif p91 == Enum.TouchCameraMovementMode.Classic or (p91 == Enum.DevTouchCameraMovementMode.Classic or (p91 == Enum.DevComputerCameraMovementMode.Classic or p91 == Enum.ComputerCameraMovementMode.Classic)) then
        return Enum.ComputerCameraMovementMode.Classic
    elseif p91 == Enum.TouchCameraMovementMode.Follow or (p91 == Enum.DevTouchCameraMovementMode.Follow or (p91 == Enum.DevComputerCameraMovementMode.Follow or p91 == Enum.ComputerCameraMovementMode.Follow)) then
        return Enum.ComputerCameraMovementMode.Follow
    elseif p91 == Enum.TouchCameraMovementMode.Orbital or (p91 == Enum.DevTouchCameraMovementMode.Orbital or (p91 == Enum.DevComputerCameraMovementMode.Orbital or p91 == Enum.ComputerCameraMovementMode.Orbital)) then
        return Enum.ComputerCameraMovementMode.Orbital
    elseif p91 == Enum.ComputerCameraMovementMode.CameraToggle or p91 == Enum.DevComputerCameraMovementMode.CameraToggle then
        return Enum.ComputerCameraMovementMode.CameraToggle
    elseif p91 == Enum.DevTouchCameraMovementMode.UserChoice or p91 == Enum.DevComputerCameraMovementMode.UserChoice then
        return Enum.DevComputerCameraMovementMode.UserChoice
    else
        return Enum.ComputerCameraMovementMode.Classic
    end
end
local v_u_92 = ""
local v_u_93 = nil
function v_u_4.setMouseIconOverride(p94)
    -- upvalues: (copy) v_u_1, (ref) v_u_93, (ref) v_u_92
    local v95 = v_u_1.LocalPlayer
    if not v95 then
        v_u_1:GetPropertyChangedSignal("LocalPlayer"):Wait()
        v95 = v_u_1.LocalPlayer
    end
    assert(v95)
    local v96 = v95:GetMouse()
    if v96.Icon ~= v_u_93 then
        v_u_92 = v96.Icon
    end
    v96.Icon = p94
    v_u_93 = p94
end
function v_u_4.restoreMouseIcon()
    -- upvalues: (copy) v_u_1, (ref) v_u_93, (ref) v_u_92
    local v97 = v_u_1.LocalPlayer
    if not v97 then
        v_u_1:GetPropertyChangedSignal("LocalPlayer"):Wait()
        v97 = v_u_1.LocalPlayer
    end
    assert(v97)
    local v98 = v97:GetMouse()
    if v98.Icon == v_u_93 then
        v98.Icon = v_u_92
    end
    v_u_93 = nil
end
local v_u_99 = Enum.MouseBehavior.Default
local v_u_100 = nil
function v_u_4.setMouseBehaviorOverride(p101)
    -- upvalues: (copy) v_u_2, (ref) v_u_100, (ref) v_u_99
    if v_u_2.MouseBehavior ~= v_u_100 then
        v_u_99 = v_u_2.MouseBehavior
    end
    v_u_2.MouseBehavior = p101
    v_u_100 = p101
end
function v_u_4.restoreMouseBehavior()
    -- upvalues: (copy) v_u_2, (ref) v_u_100, (ref) v_u_99
    if v_u_2.MouseBehavior == v_u_100 then
        v_u_2.MouseBehavior = v_u_99
    end
    v_u_100 = nil
end
local v_u_102 = Enum.RotationType.MovementRelative
local v_u_103 = nil
function v_u_4.setRotationTypeOverride(p104)
    -- upvalues: (copy) v_u_3, (ref) v_u_103, (ref) v_u_102
    if v_u_3.RotationType ~= v_u_103 then
        v_u_102 = v_u_3.RotationType
    end
    v_u_3.RotationType = p104
    v_u_103 = p104
end
function v_u_4.restoreRotationType()
    -- upvalues: (copy) v_u_3, (ref) v_u_103, (ref) v_u_102
    if v_u_3.RotationType == v_u_103 then
        v_u_3.RotationType = v_u_102
    end
    v_u_103 = nil
end
return v_u_4