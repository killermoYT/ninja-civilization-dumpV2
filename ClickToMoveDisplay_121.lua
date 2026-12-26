-- game.StarterPlayer.PlayerModule.ControlModule.ClickToMoveDisplay
-- Decompiled game.StarterPlayer.PlayerModule.ControlModule.ClickToMoveDisplay

local v1 = {}
local v_u_2 = "rbxasset://textures/ui/traildot.png"
local v_u_3 = "rbxasset://textures/ui/waypoint.png"
local v_u_4 = false
local v_u_5 = UDim2.fromOffset(42, 50)
local v_u_6 = Vector2.new(0, 0.5)
local v_u_7 = Vector2.new(0, 1)
local v_u_8 = Vector2.new(0, 0.5)
local v_u_9 = Vector2.new(0.1, 0.5)
local v_u_10 = Vector2.new(-0.1, 0.5)
local v_u_11 = Vector2.new(1.5, 1.5)
local v_u_12 = RaycastParams.new()
v_u_12.FilterType = Enum.RaycastFilterType.Exclude
local v13 = game:GetService("Players")
local v_u_14 = game:GetService("TweenService")
local v_u_15 = game:GetService("RunService")
local v_u_16 = game:GetService("Workspace")
local v_u_17 = v13.LocalPlayer
local function v_u_29()
    -- upvalues: (ref) v_u_11, (ref) v_u_4, (ref) v_u_2, (copy) v_u_5, (copy) v_u_6, (ref) v_u_3, (copy) v_u_8
    local v18 = Instance.new("Part")
    v18.Size = Vector3.new(1, 1, 1)
    v18.Anchored = true
    v18.CanCollide = false
    v18.Name = "TrailDot"
    v18.Transparency = 1
    local v19 = Instance.new("ImageHandleAdornment")
    v19.Name = "TrailDotImage"
    v19.Size = v_u_11
    v19.SizeRelativeOffset = Vector3.new(0, 0, -0.1)
    v19.AlwaysOnTop = v_u_4
    v19.Image = v_u_2
    v19.Adornee = v18
    v19.Parent = v18
    local v20 = Instance.new("Part")
    v20.Size = Vector3.new(2, 2, 2)
    v20.Anchored = true
    v20.CanCollide = false
    v20.Name = "EndWaypoint"
    v20.Transparency = 1
    local v21 = Instance.new("ImageHandleAdornment")
    v21.Name = "TrailDotImage"
    v21.Size = v_u_11
    v21.SizeRelativeOffset = Vector3.new(0, 0, -0.1)
    v21.AlwaysOnTop = v_u_4
    v21.Image = v_u_2
    v21.Adornee = v20
    v21.Parent = v20
    local v22 = Instance.new("BillboardGui")
    v22.Name = "EndWaypointBillboard"
    v22.Size = v_u_5
    v22.LightInfluence = 0
    v22.SizeOffset = v_u_6
    v22.AlwaysOnTop = true
    v22.Adornee = v20
    v22.Parent = v20
    local v23 = Instance.new("ImageLabel")
    v23.Image = v_u_3
    v23.BackgroundTransparency = 1
    v23.Size = UDim2.fromScale(1, 1)
    v23.Parent = v22
    local v24 = Instance.new("Part")
    v24.Size = Vector3.new(2, 2, 2)
    v24.Anchored = true
    v24.CanCollide = false
    v24.Name = "FailureWaypoint"
    v24.Transparency = 1
    local v25 = Instance.new("ImageHandleAdornment")
    v25.Name = "TrailDotImage"
    v25.Size = v_u_11
    v25.SizeRelativeOffset = Vector3.new(0, 0, -0.1)
    v25.AlwaysOnTop = v_u_4
    v25.Image = v_u_2
    v25.Adornee = v24
    v25.Parent = v24
    local v26 = Instance.new("BillboardGui")
    v26.Name = "FailureWaypointBillboard"
    v26.Size = v_u_5
    v26.LightInfluence = 0
    v26.SizeOffset = v_u_8
    v26.AlwaysOnTop = true
    v26.Adornee = v24
    v26.Parent = v24
    local v27 = Instance.new("Frame")
    v27.BackgroundTransparency = 1
    v27.Size = UDim2.new(0, 0, 0, 0)
    v27.Position = UDim2.fromScale(0.5, 1)
    v27.Parent = v26
    local v28 = Instance.new("ImageLabel")
    v28.Image = v_u_3
    v28.BackgroundTransparency = 1
    v28.Position = UDim2.fromOffset(-v_u_5.X.Offset / 2, -v_u_5.Y.Offset)
    v28.Size = v_u_5
    v28.Parent = v27
    return v18, v20, v24
end
local v_u_30, v_u_31, v_u_32 = v_u_29()
local function v_u_38(p33, p34)
    -- upvalues: (copy) v_u_12, (copy) v_u_16, (copy) v_u_17
    v_u_12.FilterDescendantsInstances = { v_u_16.CurrentCamera, v_u_17.Character }
    local v35 = v_u_16:Raycast(p34 + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), v_u_12)
    if v35 then
        p33.CFrame = CFrame.lookAlong(v35.Position, v35.Normal)
        local v36 = v_u_16.CurrentCamera
        local v37 = v36:FindFirstChild("ClickToMoveDisplay")
        if not v37 then
            v37 = Instance.new("Model")
            v37.Name = "ClickToMoveDisplay"
            v37.Parent = v36
        end
        p33.Parent = v37
    end
end
local v_u_39 = {}
v_u_39.__index = v_u_39
function v_u_39.Destroy(p40)
    p40.DisplayModel:Destroy()
end
function v_u_39.NewDisplayModel(_, p41)
    -- upvalues: (ref) v_u_30, (copy) v_u_38
    local v42 = v_u_30:Clone()
    v_u_38(v42, p41)
    return v42
end
function v_u_39.new(p43, p44)
    -- upvalues: (copy) v_u_39
    local v45 = v_u_39
    local v46 = setmetatable({}, v45)
    v46.DisplayModel = v46:NewDisplayModel(p43)
    v46.ClosestWayPoint = p44
    return v46
end
local v_u_47 = {}
v_u_47.__index = v_u_47
function v_u_47.Destroy(p48)
    p48.Destroyed = true
    p48.Tween:Cancel()
    p48.DisplayModel:Destroy()
end
function v_u_47.NewDisplayModel(_, p49)
    -- upvalues: (ref) v_u_31, (copy) v_u_38
    local v50 = v_u_31:Clone()
    v_u_38(v50, p49)
    return v50
end
function v_u_47.CreateTween(p51)
    -- upvalues: (copy) v_u_14, (copy) v_u_7
    local v52 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, true)
    local v53 = {
        ["SizeOffset"] = v_u_7
    }
    local v54 = v_u_14:Create(p51.DisplayModel.EndWaypointBillboard, v52, v53)
    v54:Play()
    return v54
end
function v_u_47.TweenInFrom(p55, p56)
    -- upvalues: (copy) v_u_14
    local v57 = p56 - p55.DisplayModel.Position
    local v58 = p55.DisplayModel.EndWaypointBillboard
    local v59 = v57.Y
    v58.StudsOffset = Vector3.new(0, v59, 0)
    local v60 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local v61 = v_u_14:Create(p55.DisplayModel.EndWaypointBillboard, v60, {})
    v61:Play()
    return v61
end
function v_u_47.new(p62, p63, p64)
    -- upvalues: (copy) v_u_47
    local v65 = v_u_47
    local v_u_66 = setmetatable({}, v65)
    v_u_66.DisplayModel = v_u_66:NewDisplayModel(p62)
    v_u_66.Destroyed = false
    if p64 and (p64 - p62).Magnitude > 5 then
        v_u_66.Tween = v_u_66:TweenInFrom(p64)
        coroutine.wrap(function()
            -- upvalues: (copy) v_u_66
            v_u_66.Tween.Completed:Wait()
            if not v_u_66.Destroyed then
                v_u_66.Tween = v_u_66:CreateTween()
            end
        end)()
    else
        v_u_66.Tween = v_u_66:CreateTween()
    end
    v_u_66.ClosestWayPoint = p63
    return v_u_66
end
local v_u_67 = {}
v_u_67.__index = v_u_67
function v_u_67.Hide(p68)
    p68.DisplayModel.Parent = nil
end
function v_u_67.Destroy(p69)
    p69.DisplayModel:Destroy()
end
function v_u_67.NewDisplayModel(_, p70)
    -- upvalues: (ref) v_u_32, (copy) v_u_38, (copy) v_u_12, (copy) v_u_16, (copy) v_u_17
    local v71 = v_u_32:Clone()
    v_u_38(v71, p70)
    v_u_12.FilterDescendantsInstances = { v_u_16.CurrentCamera, v_u_17.Character }
    local v72 = v_u_16:Raycast(p70 + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), v_u_12)
    if v72 then
        v71.CFrame = CFrame.lookAlong(v72.Position, v72.Normal)
        local v73 = v_u_16.CurrentCamera
        local v74 = v73:FindFirstChild("ClickToMoveDisplay")
        if not v74 then
            v74 = Instance.new("Model")
            v74.Name = "ClickToMoveDisplay"
            v74.Parent = v73
        end
        v71.Parent = v74
    end
    return v71
end
function v_u_67.RunFailureTween(p75)
    -- upvalues: (copy) v_u_14, (copy) v_u_9, (copy) v_u_10, (copy) v_u_8
    wait(0.125)
    local v76 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local v77 = {
        ["SizeOffset"] = v_u_9
    }
    local v78 = v_u_14:Create(p75.DisplayModel.FailureWaypointBillboard, v76, v77)
    v78:Play()
    v_u_14:Create(p75.DisplayModel.FailureWaypointBillboard.Frame, v76, {}):Play()
    v78.Completed:wait()
    local v79 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true)
    local v80 = {
        ["SizeOffset"] = v_u_10
    }
    local v81 = v_u_14:Create(p75.DisplayModel.FailureWaypointBillboard, v79, v80)
    v81:Play()
    local v82 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true)
    v_u_14:Create(p75.DisplayModel.FailureWaypointBillboard.Frame.ImageLabel, v82, {
        ["ImageColor3"] = Color3.new(0.75, 0.75, 0.75)
    }):Play()
    v_u_14:Create(p75.DisplayModel.FailureWaypointBillboard.Frame, v82, {}):Play()
    v81.Completed:wait()
    local v83 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local v84 = {
        ["SizeOffset"] = v_u_8
    }
    local v85 = v_u_14:Create(p75.DisplayModel.FailureWaypointBillboard, v83, v84)
    v85:Play()
    v_u_14:Create(p75.DisplayModel.FailureWaypointBillboard.Frame, v83, {}):Play()
    v85.Completed:wait()
    wait(0.125)
end
function v_u_67.new(p86)
    -- upvalues: (copy) v_u_67
    local v87 = v_u_67
    local v88 = setmetatable({}, v87)
    v88.DisplayModel = v88:NewDisplayModel(p86)
    return v88
end
local v_u_89 = Instance.new("Animation")
v_u_89.AnimationId = "rbxassetid://2874840706"
local v_u_90 = nil
local function v_u_102(p91, p92)
    -- upvalues: (copy) v_u_39, (copy) v_u_47
    local v93 = {}
    local v94 = 1
    for v95 = 1, #p91 - 1 do
        local v96 = (p91[v95].Position - p91[#p91].Position).Magnitude < 3
        local v97
        if v95 % 2 == 0 then
            v97 = not v96
        else
            v97 = false
        end
        if v97 then
            v93[v94] = v_u_39.new(p91[v95].Position, v95)
            v94 = v94 + 1
        end
    end
    local v98 = v_u_47.new(p91[#p91].Position, #p91, p92)
    table.insert(v93, v98)
    local v99 = {}
    local v100 = 1
    for v101 = #v93, 1, -1 do
        v99[v100] = v93[v101]
        v100 = v100 + 1
    end
    return v99
end
local v_u_103 = 0
function v1.CreatePathDisplay(p_u_104, p105)
    -- upvalues: (ref) v_u_103, (copy) v_u_102, (copy) v_u_15, (copy) v_u_16, (ref) v_u_11
    v_u_103 = v_u_103 + 1
    local v_u_106 = v_u_102(p_u_104, p105)
    local function v_u_110(p107)
        -- upvalues: (copy) v_u_106
        for v108 = #v_u_106, 1, -1 do
            local v109 = v_u_106[v108]
            if v109.ClosestWayPoint > p107 then
                break
            end
            v109:Destroy()
            v_u_106[v108] = nil
        end
    end
    local v_u_111 = "ClickToMoveResizeTrail" .. v_u_103
    local function v117()
        -- upvalues: (copy) v_u_106, (ref) v_u_15, (copy) v_u_111, (ref) v_u_16, (ref) v_u_11
        if #v_u_106 == 0 then
            v_u_15:UnbindFromRenderStep(v_u_111)
        else
            local v112 = v_u_16.CurrentCamera.CFrame.Position
            for v113 = 1, #v_u_106 do
                local v114 = v_u_106[v113].DisplayModel:FindFirstChild("TrailDotImage")
                if v114 then
                    local v115 = v_u_11
                    local v116 = (v_u_106[v113].DisplayModel.Position - v112).Magnitude - 10
                    v114.Size = v115 * (math.clamp(v116, 0, 90) / 90 * 1.5 + 1)
                end
            end
        end
    end
    v_u_15:BindToRenderStep(v_u_111, Enum.RenderPriority.Camera.Value - 1, v117)
    return function()
        -- upvalues: (copy) v_u_110, (copy) p_u_104
        v_u_110(#p_u_104)
    end, v_u_110
end
local v_u_118 = nil
function v1.DisplayFailureWaypoint(p119)
    -- upvalues: (ref) v_u_118, (copy) v_u_67
    if v_u_118 then
        v_u_118:Hide()
    end
    local v_u_120 = v_u_67.new(p119)
    v_u_118 = v_u_120
    coroutine.wrap(function()
        -- upvalues: (ref) v_u_120
        v_u_120:RunFailureTween()
        v_u_120:Destroy()
        v_u_120 = nil
    end)()
end
function v1.CreateEndWaypoint(p121)
    -- upvalues: (copy) v_u_47
    return v_u_47.new(p121)
end
function v1.PlayFailureAnimation()
    -- upvalues: (copy) v_u_17, (ref) v_u_90, (copy) v_u_89
    local v122 = v_u_17.Character
    local v123
    if v122 then
        v123 = v122:FindFirstChildOfClass("Humanoid")
    else
        v123 = nil
    end
    if v123 then
        local v124
        if v123 == nil then
            v124 = v_u_90
        else
            v_u_90 = v123:LoadAnimation(v_u_89)
            local v125 = v_u_90
            assert(v125, "")
            v_u_90.Priority = Enum.AnimationPriority.Action
            v_u_90.Looped = false
            v124 = v_u_90
        end
        v124:Play()
    end
end
function v1.CancelFailureAnimation()
    -- upvalues: (ref) v_u_90
    if v_u_90 ~= nil and v_u_90.IsPlaying then
        v_u_90:Stop()
    end
end
function v1.SetWaypointTexture(p126)
    -- upvalues: (ref) v_u_2, (ref) v_u_30, (ref) v_u_31, (ref) v_u_32, (copy) v_u_29
    v_u_2 = p126
    local v127, v128, v129 = v_u_29()
    v_u_30 = v127
    v_u_31 = v128
    v_u_32 = v129
end
function v1.GetWaypointTexture()
    -- upvalues: (ref) v_u_2
    return v_u_2
end
function v1.SetWaypointRadius(p130)
    -- upvalues: (ref) v_u_11, (ref) v_u_30, (ref) v_u_31, (ref) v_u_32, (copy) v_u_29
    v_u_11 = Vector2.new(p130, p130)
    local v131, v132, v133 = v_u_29()
    v_u_30 = v131
    v_u_31 = v132
    v_u_32 = v133
end
function v1.GetWaypointRadius()
    -- upvalues: (ref) v_u_11
    return v_u_11.X
end
function v1.SetEndWaypointTexture(p134)
    -- upvalues: (ref) v_u_3, (ref) v_u_30, (ref) v_u_31, (ref) v_u_32, (copy) v_u_29
    v_u_3 = p134
    local v135, v136, v137 = v_u_29()
    v_u_30 = v135
    v_u_31 = v136
    v_u_32 = v137
end
function v1.GetEndWaypointTexture()
    -- upvalues: (ref) v_u_3
    return v_u_3
end
function v1.SetWaypointsAlwaysOnTop(p138)
    -- upvalues: (ref) v_u_4, (ref) v_u_30, (ref) v_u_31, (ref) v_u_32, (copy) v_u_29
    v_u_4 = p138
    local v139, v140, v141 = v_u_29()
    v_u_30 = v139
    v_u_31 = v140
    v_u_32 = v141
end
function v1.GetWaypointsAlwaysOnTop()
    -- upvalues: (ref) v_u_4
    return v_u_4
end
return v1