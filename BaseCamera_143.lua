-- game.StarterPlayer.PlayerModule.CameraModule.BaseCamera
-- Decompiled game.StarterPlayer.PlayerModule.CameraModule.BaseCamera

local v1 = game:GetService("Players")
local v_u_2 = game:GetService("VRService")
local v_u_3 = game:GetService("GuiService")
local v_u_4 = UserSettings():GetService("UserGameSettings")
local v_u_5 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("ConnectionUtil")
local v_u_6 = require(script.Parent:WaitForChild("CameraUtils"))
local v_u_7 = require(script.Parent:WaitForChild("ZoomController"))
local v_u_8 = require(script.Parent:WaitForChild("CameraToggleStateController"))
local v_u_9 = require(script.Parent:WaitForChild("CameraInput"))
local v_u_10 = require(script.Parent:WaitForChild("CameraUI"))
local v_u_11 = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraGamepadZoomAction")
local v_u_12 = v1.LocalPlayer
local v_u_13 = {}
v_u_13.__index = v_u_13
function v_u_13.new()
    -- upvalues: (copy) v_u_13, (copy) v_u_5, (copy) v_u_12, (copy) v_u_11, (copy) v_u_4
    local v14 = v_u_13
    local v_u_15 = setmetatable({}, v14)
    v_u_15._connections = v_u_5.new()
    v_u_15.gamepadZoomLevels = { 0, 10, 20 }
    v_u_15.FIRST_PERSON_DISTANCE_THRESHOLD = 1
    v_u_15.cameraType = nil
    v_u_15.cameraMovementMode = nil
    v_u_15.lastCameraTransform = nil
    v_u_15.lastUserPanCamera = tick()
    v_u_15.humanoidRootPart = nil
    v_u_15.humanoidCache = {}
    v_u_15.lastSubject = nil
    v_u_15.lastSubjectPosition = Vector3.new(0, 5, 0)
    v_u_15.lastSubjectCFrame = CFrame.new(v_u_15.lastSubjectPosition)
    local v16 = v_u_12.CameraMinZoomDistance
    local v17 = v_u_12.CameraMaxZoomDistance
    v_u_15.currentSubjectDistance = math.clamp(12.5, v16, v17)
    v_u_15.inFirstPerson = false
    v_u_15.inMouseLockedMode = false
    v_u_15.resetCameraAngle = true
    v_u_15.enabled = false
    v_u_15.cameraChangedConn = nil
    v_u_15.shouldUseVRRotation = false
    v_u_15.VRRotationIntensityAvailable = false
    v_u_15.lastVRRotationIntensityCheckTime = 0
    v_u_15.lastVRRotationTime = 0
    v_u_15.vrRotateKeyCooldown = {}
    v_u_15.cameraTranslationConstraints = Vector3.new(1, 1, 1)
    v_u_15.humanoidJumpOrigin = nil
    v_u_15.trackingHumanoid = nil
    v_u_15.cameraFrozen = false
    v_u_15.subjectStateChangedConn = nil
    v_u_15.gamepadZoomPressConnection = v_u_11.Pressed:Connect(function()
        -- upvalues: (copy) v_u_15
        v_u_15:GamepadZoomPress()
    end)
    v_u_15.mouseLockOffset = Vector3.new(0, 0, 0)
    v_u_4:SetCameraYInvertVisible()
    v_u_4:SetGamepadCameraSensitivityVisible()
    return v_u_15
end
function v_u_13.GetModuleName(_)
    return "BaseCamera"
end
function v_u_13._setUpConfigurations(p_u_18)
    -- upvalues: (copy) v_u_12, (copy) v_u_3, (copy) v_u_11
    p_u_18._connections:trackConnection("CHARACTER_ADDED", v_u_12.CharacterAdded:Connect(function(p19)
        -- upvalues: (copy) p_u_18
        p_u_18:OnCharacterAdded(p19)
    end))
    p_u_18.humanoidRootPart = nil
    p_u_18._connections:trackConnection("CAMERA_MODE_CHANGED", v_u_12:GetPropertyChangedSignal("CameraMode"):Connect(function()
        -- upvalues: (copy) p_u_18
        p_u_18:OnPlayerCameraPropertyChange()
    end))
    p_u_18._connections:trackConnection("CAMERA_MIN_DISTANCE_CHANGED", v_u_12:GetPropertyChangedSignal("CameraMinZoomDistance"):Connect(function()
        -- upvalues: (copy) p_u_18
        p_u_18:OnPlayerCameraPropertyChange()
    end))
    p_u_18._connections:trackConnection("CAMERA_MAX_DISTANCE_CHANGED", v_u_12:GetPropertyChangedSignal("CameraMaxZoomDistance"):Connect(function()
        -- upvalues: (copy) p_u_18
        p_u_18:OnPlayerCameraPropertyChange()
    end))
    p_u_18._connections:trackConnection("SELECTION_MODE_CHANGED", v_u_3:GetPropertyChangedSignal("SelectedObject"):Connect(function()
        -- upvalues: (ref) v_u_11, (ref) v_u_3
        v_u_11.Enabled = not v_u_3.SelectedObject
    end))
    p_u_18:OnPlayerCameraPropertyChange()
end
function v_u_13.OnCharacterAdded(p20, _)
    p20.resetCameraAngle = p20.resetCameraAngle or p20:GetEnabled()
    p20.humanoidRootPart = nil
end
function v_u_13.GetHumanoidRootPart(p21)
    -- upvalues: (copy) v_u_12
    local v22 = (not p21.humanoidRootPart and v_u_12.Character and true or false) and v_u_12.Character:FindFirstChildOfClass("Humanoid")
    if v22 then
        p21.humanoidRootPart = v22.RootPart
    end
    return p21.humanoidRootPart
end
function v_u_13.GetSubjectCFrame(p23)
    local v24 = p23.lastSubjectCFrame
    local v25 = workspace.CurrentCamera
    if v25 then
        v25 = v25.CameraSubject
    end
    if not v25 then
        return v24
    end
    if v25:IsA("Humanoid") then
        local v26 = v25:GetState() == Enum.HumanoidStateType.Dead
        local v27 = v25.CameraOffset
        if p23:GetIsMouseLocked() then
            v27 = Vector3.new()
        end
        local v28 = v25.RootPart
        if v26 and (v25.Parent and v25.Parent:IsA("Model")) then
            v28 = v25.Parent:FindFirstChild("Head") or v28
        end
        if v28 and v28:IsA("BasePart") then
            local v29
            if v25.RigType == Enum.HumanoidRigType.R15 then
                if v25.AutomaticScalingEnabled then
                    v29 = Vector3.new(0, 1.5, 0)
                    local v30 = v25.RootPart
                    if v28 == v30 then
                        local v31 = (v30.Size.Y - 2) / 2
                        v29 = v29 + Vector3.new(0, v31, 0)
                    end
                else
                    v29 = Vector3.new(0, 2, 0)
                end
            else
                v29 = Vector3.new(0, 1.5, 0)
            end
            v24 = v28.CFrame * CFrame.new((v26 and Vector3.new(0, 0, 0) or v29) + v27)
        end
    elseif v25:IsA("BasePart") then
        v24 = v25.CFrame
    elseif v25:IsA("Model") then
        if v25.PrimaryPart then
            v24 = v25:GetPrimaryPartCFrame()
        else
            v24 = CFrame.new()
        end
    end
    if v24 then
        p23.lastSubjectCFrame = v24
    end
    return v24
end
function v_u_13.GetSubjectVelocity(_)
    local v32 = workspace.CurrentCamera
    if v32 then
        v32 = v32.CameraSubject
    end
    if not v32 then
        return Vector3.new(0, 0, 0)
    end
    if v32:IsA("BasePart") then
        return v32.Velocity
    end
    if v32:IsA("Humanoid") then
        local v33 = v32.RootPart
        if v33 then
            return v33.Velocity
        end
    else
        local v34 = v32:IsA("Model") and v32.PrimaryPart
        if v34 then
            return v34.Velocity
        end
    end
    return Vector3.new(0, 0, 0)
end
function v_u_13.GetSubjectRotVelocity(_)
    local v35 = workspace.CurrentCamera
    if v35 then
        v35 = v35.CameraSubject
    end
    if not v35 then
        return Vector3.new(0, 0, 0)
    end
    if v35:IsA("BasePart") then
        return v35.RotVelocity
    end
    if v35:IsA("Humanoid") then
        local v36 = v35.RootPart
        if v36 then
            return v36.RotVelocity
        end
    else
        local v37 = v35:IsA("Model") and v35.PrimaryPart
        if v37 then
            return v37.RotVelocity
        end
    end
    return Vector3.new(0, 0, 0)
end
function v_u_13.StepZoom(p38, p39)
    -- upvalues: (copy) v_u_9, (copy) v_u_7
    local v40 = p38.currentSubjectDistance
    local v41 = v_u_9.getZoomDelta(p39)
    if math.abs(v41) > 0 then
        local v42
        if v41 > 0 then
            local v43 = v40 + v41 * (v40 * 0.5 + 1)
            local v44 = p38.FIRST_PERSON_DISTANCE_THRESHOLD
            v42 = math.max(v43, v44)
        else
            local v45 = (v40 + v41) / (1 - v41 * 0.5)
            v42 = math.max(v45, 0.5)
        end
        p38:SetCameraToSubjectDistance(v42 < p38.FIRST_PERSON_DISTANCE_THRESHOLD and 0.5 or v42)
    end
    return v_u_7.GetZoomRadius()
end
function v_u_13.GetSubjectPosition(p46)
    local v47 = p46.lastSubjectPosition
    local v48 = game.Workspace.CurrentCamera
    if v48 then
        v48 = v48.CameraSubject
    end
    if not v48 then
        return nil
    end
    if v48:IsA("Humanoid") then
        local v49 = v48:GetState() == Enum.HumanoidStateType.Dead
        local v50 = v48.CameraOffset
        if p46:GetIsMouseLocked() then
            v50 = Vector3.new()
        end
        local v51 = v48.RootPart
        if v49 and (v48.Parent and v48.Parent:IsA("Model")) then
            v51 = v48.Parent:FindFirstChild("Head") or v51
        end
        if v51 and v51:IsA("BasePart") then
            local v52
            if v48.RigType == Enum.HumanoidRigType.R15 then
                if v48.AutomaticScalingEnabled then
                    v52 = Vector3.new(0, 1.5, 0)
                    if v51 == v48.RootPart then
                        local v53 = v48.RootPart.Size.Y / 2 - 1
                        v52 = v52 + Vector3.new(0, v53, 0)
                    end
                else
                    v52 = Vector3.new(0, 2, 0)
                end
            else
                v52 = Vector3.new(0, 1.5, 0)
            end
            v47 = v51.CFrame.Position + v51.CFrame:vectorToWorldSpace((v49 and Vector3.new(0, 0, 0) or v52) + v50)
        end
    elseif v48:IsA("VehicleSeat") then
        v47 = v48.CFrame.Position + v48.CFrame:vectorToWorldSpace(Vector3.new(0, 5, 0))
    elseif v48:IsA("SkateboardPlatform") then
        v47 = v48.CFrame.Position + Vector3.new(0, 5, 0)
    elseif v48:IsA("BasePart") then
        v47 = v48.CFrame.Position
    elseif v48:IsA("Model") then
        if v48.PrimaryPart then
            v47 = v48:GetPrimaryPartCFrame().Position
        else
            v47 = v48:GetModelCFrame().Position
        end
    end
    p46.lastSubject = v48
    p46.lastSubjectPosition = v47
    return v47
end
function v_u_13.OnCurrentCameraChanged(p_u_54)
    if p_u_54.cameraSubjectChangedConn then
        p_u_54.cameraSubjectChangedConn:Disconnect()
        p_u_54.cameraSubjectChangedConn = nil
    end
    local v55 = game.Workspace.CurrentCamera
    if v55 then
        p_u_54.cameraSubjectChangedConn = v55:GetPropertyChangedSignal("CameraSubject"):Connect(function()
            -- upvalues: (copy) p_u_54
            p_u_54:OnNewCameraSubject()
        end)
        p_u_54:OnNewCameraSubject()
    end
end
function v_u_13.OnPlayerCameraPropertyChange(p56)
    p56:SetCameraToSubjectDistance(p56.currentSubjectDistance)
end
function v_u_13.InputTranslationToCameraAngleChange(_, p57, p58)
    return p57 * p58
end
function v_u_13.GamepadZoomPress(p59)
    -- upvalues: (copy) v_u_12
    local v60 = p59:GetCameraToSubjectDistance()
    local v61 = v_u_12.CameraMaxZoomDistance
    for v62 = #p59.gamepadZoomLevels, 1, -1 do
        local v63 = p59.gamepadZoomLevels[v62]
        if v61 >= v63 then
            if v63 < v_u_12.CameraMinZoomDistance then
                v63 = v_u_12.CameraMinZoomDistance
                if v61 == v63 then
                    break
                end
            end
            if v63 + (v61 - v63) / 2 < v60 then
                p59:SetCameraToSubjectDistance(v63)
                return
            end
            v61 = v63
        end
    end
    p59:SetCameraToSubjectDistance(p59.gamepadZoomLevels[#p59.gamepadZoomLevels])
end
function v_u_13.Enable(p64, p65)
    if p64.enabled ~= p65 then
        p64.enabled = p65
        p64:OnEnabledChanged()
    end
end
function v_u_13.OnEnabledChanged(p_u_66)
    -- upvalues: (copy) v_u_9, (copy) v_u_11, (copy) v_u_12
    if p_u_66.enabled then
        p_u_66:_setUpConfigurations()
        v_u_9.setInputEnabled(true)
        v_u_11.Enabled = true
        if v_u_12.CameraMode == Enum.CameraMode.LockFirstPerson then
            p_u_66.currentSubjectDistance = 0.5
            if not p_u_66.inFirstPerson then
                p_u_66:EnterFirstPerson()
            end
        end
        if p_u_66.cameraChangedConn then
            p_u_66.cameraChangedConn:Disconnect()
            p_u_66.cameraChangedConn = nil
        end
        p_u_66.cameraChangedConn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
            -- upvalues: (copy) p_u_66
            p_u_66:OnCurrentCameraChanged()
        end)
        p_u_66:OnCurrentCameraChanged()
    else
        p_u_66._connections:disconnectAll()
        v_u_9.setInputEnabled(false)
        v_u_11.Enabled = false
        p_u_66:Cleanup()
    end
end
function v_u_13.GetEnabled(p67)
    return p67.enabled
end
function v_u_13.Cleanup(p68)
    -- upvalues: (copy) v_u_6
    if p68.subjectStateChangedConn then
        p68.subjectStateChangedConn:Disconnect()
        p68.subjectStateChangedConn = nil
    end
    if p68.cameraChangedConn then
        p68.cameraChangedConn:Disconnect()
        p68.cameraChangedConn = nil
    end
    p68.lastCameraTransform = nil
    p68.lastSubjectCFrame = nil
    v_u_6.restoreMouseBehavior()
end
function v_u_13.UpdateMouseBehavior(p69)
    -- upvalues: (copy) v_u_4, (copy) v_u_10, (copy) v_u_9, (copy) v_u_8, (copy) v_u_6
    local v70 = v_u_4.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove
    if p69.isCameraToggle and v70 == false then
        v_u_10.setCameraModeToastEnabled(true)
        v_u_9.enableCameraToggleInput()
        v_u_8(p69.inFirstPerson)
        return
    else
        v_u_10.setCameraModeToastEnabled(false)
        v_u_9.disableCameraToggleInput()
        if p69.inFirstPerson or p69.inMouseLockedMode then
            v_u_6.setRotationTypeOverride(Enum.RotationType.CameraRelative)
            v_u_6.setMouseBehaviorOverride(Enum.MouseBehavior.LockCenter)
            return
        else
            v_u_6.restoreRotationType()
            if v_u_9.getPanActivated() then
                v_u_6.setMouseBehaviorOverride(Enum.MouseBehavior.LockCurrentPosition)
            else
                v_u_6.restoreMouseBehavior()
            end
        end
    end
end
function v_u_13.UpdateForDistancePropertyChange(p71)
    p71:SetCameraToSubjectDistance(p71.currentSubjectDistance)
end
function v_u_13.SetCameraToSubjectDistance(p72, p73)
    -- upvalues: (copy) v_u_12, (copy) v_u_7
    local v74 = p72.currentSubjectDistance
    if v_u_12.CameraMode == Enum.CameraMode.LockFirstPerson then
        p72.currentSubjectDistance = 0.5
        if not p72.inFirstPerson then
            p72:EnterFirstPerson()
        end
    else
        local v75 = v_u_12.CameraMinZoomDistance
        local v76 = v_u_12.CameraMaxZoomDistance
        local v77 = math.clamp(p73, v75, v76)
        if v77 < 1 then
            p72.currentSubjectDistance = 0.5
            if not p72.inFirstPerson then
                p72:EnterFirstPerson()
            end
        else
            p72.currentSubjectDistance = v77
            if p72.inFirstPerson then
                p72:LeaveFirstPerson()
            end
        end
    end
    local v78 = v_u_7.SetZoomParameters
    local v79 = p72.currentSubjectDistance
    local v80 = p73 - v74
    v78(v79, (math.sign(v80)))
    return p72.currentSubjectDistance
end
function v_u_13.SetCameraType(p81, p82)
    p81.cameraType = p82
end
function v_u_13.GetCameraType(p83)
    return p83.cameraType
end
function v_u_13.SetCameraMovementMode(p84, p85)
    p84.cameraMovementMode = p85
end
function v_u_13.GetCameraMovementMode(p86)
    return p86.cameraMovementMode
end
function v_u_13.SetIsMouseLocked(p87, p88)
    p87.inMouseLockedMode = p88
end
function v_u_13.GetIsMouseLocked(p89)
    return p89.inMouseLockedMode
end
function v_u_13.SetMouseLockOffset(p90, p91)
    p90.mouseLockOffset = p91
end
function v_u_13.GetMouseLockOffset(p92)
    return p92.mouseLockOffset
end
function v_u_13.InFirstPerson(p93)
    return p93.inFirstPerson
end
function v_u_13.EnterFirstPerson(p94)
    p94.inFirstPerson = true
    p94:UpdateMouseBehavior()
end
function v_u_13.LeaveFirstPerson(p95)
    p95.inFirstPerson = false
    p95:UpdateMouseBehavior()
end
function v_u_13.GetCameraToSubjectDistance(p96)
    return p96.currentSubjectDistance
end
function v_u_13.GetMeasuredDistanceToFocus(_)
    local v97 = game.Workspace.CurrentCamera
    if v97 then
        return (v97.CoordinateFrame.Position - v97.Focus.Position).magnitude
    else
        return nil
    end
end
function v_u_13.GetCameraLookVector(_)
    return game.Workspace.CurrentCamera and game.Workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1)
end
function v_u_13.CalculateNewLookCFrameFromArg(p98, p99, p100)
    local v101 = p99 or p98:GetCameraLookVector()
    local v102 = v101.Y
    local v103 = math.asin(v102)
    local v104 = p100.Y
    local v105 = v103 + -1.3962634015954636
    local v106 = v103 + 1.3962634015954636
    local v107 = math.clamp(v104, v105, v106)
    local v108 = Vector2.new(p100.X, v107)
    local v109 = CFrame.new(Vector3.new(0, 0, 0), v101)
    return CFrame.Angles(0, -v108.X, 0) * v109 * CFrame.Angles(-v108.Y, 0, 0)
end
function v_u_13.CalculateNewLookVectorFromArg(p110, p111, p112)
    return p110:CalculateNewLookCFrameFromArg(p111, p112).LookVector
end
function v_u_13.CalculateNewLookVectorVRFromArg(p113, p114)
    local v115 = ((p113:GetSubjectPosition() - game.Workspace.CurrentCamera.CFrame.Position) * Vector3.new(1, 0, 1)).unit
    local v116 = Vector2.new(p114.X, 0)
    local v117 = CFrame.new(Vector3.new(0, 0, 0), v115)
    return ((CFrame.Angles(0, -v116.X, 0) * v117 * CFrame.Angles(-v116.Y, 0, 0)).LookVector * Vector3.new(1, 0, 1)).unit
end
function v_u_13.GetHumanoid(p118)
    -- upvalues: (copy) v_u_12
    local v119 = v_u_12
    if v119 then
        v119 = v_u_12.Character
    end
    if not v119 then
        return nil
    end
    local v120 = p118.humanoidCache[v_u_12]
    if v120 and v120.Parent == v119 then
        return v120
    end
    p118.humanoidCache[v_u_12] = nil
    local v121 = v119:FindFirstChildOfClass("Humanoid")
    if v121 then
        p118.humanoidCache[v_u_12] = v121
    end
    return v121
end
function v_u_13.OnNewCameraSubject(p122)
    if p122.subjectStateChangedConn then
        p122.subjectStateChangedConn:Disconnect()
        p122.subjectStateChangedConn = nil
    end
end
function v_u_13.IsInFirstPerson(p123)
    return p123.inFirstPerson
end
function v_u_13.Update(_, _)
    error("BaseCamera:Update() This is a virtual function that should never be getting called.", 2)
end
function v_u_13.GetCameraHeight(p124)
    -- upvalues: (copy) v_u_2
    return (not v_u_2.VREnabled or p124.inFirstPerson) and 0 or 0.25881904510252074 * p124.currentSubjectDistance
end
return v_u_13