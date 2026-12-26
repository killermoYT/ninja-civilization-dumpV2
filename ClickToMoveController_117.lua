-- game.StarterPlayer.PlayerModule.ControlModule.ClickToMoveController
-- Decompiled game.StarterPlayer.PlayerModule.ControlModule.ClickToMoveController

local v1, v2 = pcall(function()
    return UserSettings():IsUserFeatureEnabled("UserExcludeNonCollidableForPathfinding")
end)
local v_u_3 = v1 and v2
local v4, v5 = pcall(function()
    return UserSettings():IsUserFeatureEnabled("UserClickToMoveSupportAgentCanClimb2")
end)
local v_u_6 = v4 and v5
local v_u_7 = game:GetService("UserInputService")
local v_u_8 = game:GetService("PathfindingService")
local v9 = game:GetService("Players")
game:GetService("Debris")
local v_u_10 = game:GetService("Workspace")
local v_u_11 = game:GetService("CollectionService")
local v_u_12 = game:GetService("GuiService")
local v13 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local v_u_14 = v13.getUserFlag("UserPSIASClickToMoveRelaxTeleport")
local v_u_15 = v13.getUserFlag("UserPlayerScriptsRefactor2")
local v_u_16 = v13.getUserFlag("UserDoubleJumpButtonFix")
local v17 = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CharacterContext")
local v_u_18 = v17:WaitForChild("ClickToMoveAction")
local v_u_19 = v17:WaitForChild("ClickToMovePositionAction")
local v_u_20 = true
local v_u_21 = true
local v_u_22 = false
local v_u_23 = 1
local v_u_24 = 8
local v_u_25 = v9.LocalPlayer
local v_u_26 = require(script.Parent:WaitForChild("ClickToMoveDisplay"))
local v_u_27 = RaycastParams.new()
v_u_27.FilterType = Enum.RaycastFilterType.Exclude
local v_u_28 = {}
local v_u_29 = nil
local v_u_30 = nil
local v_u_31 = nil
local v_u_32 = nil
local function v_u_43(p33)
    -- upvalues: (ref) v_u_30, (ref) v_u_31, (ref) v_u_32, (ref) v_u_29, (copy) v_u_25, (copy) v_u_11
    if p33 ~= v_u_30 then
        if v_u_31 then
            v_u_31:Disconnect()
            v_u_31 = nil
        end
        if v_u_32 then
            v_u_32:Disconnect()
            v_u_32 = nil
        end
        v_u_30 = p33
        local v34 = {}
        local v35 = v_u_25
        if v35 then
            v35 = v_u_25.Character
        end
        __set_list(v34, 1, {v35})
        v_u_29 = v34
        if v_u_30 ~= nil then
            local v36 = v_u_11:GetTagged(v_u_30)
            for _, v37 in ipairs(v36) do
                local v38 = v_u_29
                table.insert(v38, v37)
            end
            v_u_31 = v_u_11:GetInstanceAddedSignal(v_u_30):Connect(function(p39)
                -- upvalues: (ref) v_u_29
                local v40 = v_u_29
                table.insert(v40, p39)
            end)
            v_u_32 = v_u_11:GetInstanceRemovedSignal(v_u_30):Connect(function(p41)
                -- upvalues: (ref) v_u_29
                for v42 = 1, #v_u_29 do
                    if v_u_29[v42] == p41 then
                        v_u_29[v42] = v_u_29[#v_u_29]
                        table.remove(v_u_29)
                        return
                    end
                end
            end)
        end
    end
end
local function v_u_108(p44)
    if p44 == nil or p44.PrimaryPart == nil then
        return
    else
        assert(p44, "")
        local v45 = p44.PrimaryPart
        assert(v45, "")
        local v46 = p44.PrimaryPart.CFrame:Inverse()
        local v47 = Vector3.new(inf, inf, inf)
        local v48 = Vector3.new(-inf, -inf, -inf)
        for _, v49 in pairs(p44:GetDescendants()) do
            if v49:IsA("BasePart") and v49.CanCollide then
                local v50 = v46 * v49.CFrame
                local v51 = v49.Size.X / 2
                local v52 = v49.Size.Y / 2
                local v53 = v49.Size.Z / 2
                local v54 = Vector3.new(v51, v52, v53)
                local v55 = {}
                local v56 = v54.X
                local v57 = v54.Y
                local v58 = v54.Z
                local v59 = Vector3.new(v56, v57, v58)
                local v60 = v54.X
                local v61 = v54.Y
                local v62 = -v54.Z
                local v63 = Vector3.new(v60, v61, v62)
                local v64 = v54.X
                local v65 = -v54.Y
                local v66 = v54.Z
                local v67 = Vector3.new(v64, v65, v66)
                local v68 = v54.X
                local v69 = -v54.Y
                local v70 = -v54.Z
                local v71 = Vector3.new(v68, v69, v70)
                local v72 = -v54.X
                local v73 = v54.Y
                local v74 = v54.Z
                local v75 = Vector3.new(v72, v73, v74)
                local v76 = -v54.X
                local v77 = v54.Y
                local v78 = -v54.Z
                local v79 = Vector3.new(v76, v77, v78)
                local v80 = -v54.X
                local v81 = -v54.Y
                local v82 = v54.Z
                local v83 = Vector3.new(v80, v81, v82)
                local v84 = -v54.X
                local v85 = -v54.Y
                local v86 = -v54.Z
                __set_list(v55, 1, {v59, v63, v67, v71, v75, v79, v83, (Vector3.new(v84, v85, v86))})
                for _, v87 in ipairs(v55) do
                    local v88 = v50 * v87
                    local v89 = v47.X
                    local v90 = v88.X
                    local v91 = math.min(v89, v90)
                    local v92 = v47.Y
                    local v93 = v88.Y
                    local v94 = math.min(v92, v93)
                    local v95 = v47.Z
                    local v96 = v88.Z
                    local v97 = math.min(v95, v96)
                    v47 = Vector3.new(v91, v94, v97)
                    local v98 = v48.X
                    local v99 = v88.X
                    local v100 = math.max(v98, v99)
                    local v101 = v48.Y
                    local v102 = v88.Y
                    local v103 = math.max(v101, v102)
                    local v104 = v48.Z
                    local v105 = v88.Z
                    local v106 = math.max(v104, v105)
                    v48 = Vector3.new(v100, v103, v106)
                end
            end
        end
        local v107 = v48 - v47
        if v107.X < 0 or (v107.Y < 0 or v107.Z < 0) then
            return nil
        else
            return v107
        end
    end
end
local function v_u_175(p109, p110, p111)
    -- upvalues: (ref) v_u_22, (copy) v_u_25, (copy) v_u_28, (ref) v_u_23, (copy) v_u_3, (copy) v_u_108, (copy) v_u_6, (copy) v_u_8, (ref) v_u_20, (copy) v_u_26, (ref) v_u_24, (copy) v_u_14, (copy) v_u_27, (ref) v_u_29, (copy) v_u_10
    local v_u_112 = {}
    local v113
    if p111 == nil then
        v113 = v_u_22
        p111 = true
    else
        v113 = p111
    end
    v_u_112.Cancelled = false
    v_u_112.Started = false
    v_u_112.Finished = Instance.new("BindableEvent")
    v_u_112.PathFailed = Instance.new("BindableEvent")
    v_u_112.PathComputing = false
    v_u_112.PathComputed = false
    v_u_112.OriginalTargetPoint = p109
    v_u_112.TargetPoint = p109
    v_u_112.TargetSurfaceNormal = p110
    v_u_112.DiedConn = nil
    v_u_112.SeatedConn = nil
    v_u_112.BlockedConn = nil
    v_u_112.TeleportedConn = nil
    v_u_112.CurrentPoint = 0
    v_u_112.HumanoidOffsetFromPath = Vector3.new(0, 0, 0)
    v_u_112.CurrentWaypointPosition = nil
    v_u_112.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
    v_u_112.CurrentWaypointPlaneDistance = 0
    v_u_112.CurrentWaypointNeedsJump = false
    v_u_112.CurrentHumanoidPosition = Vector3.new(0, 0, 0)
    v_u_112.CurrentHumanoidVelocity = 0
    v_u_112.NextActionMoveDirection = Vector3.new(0, 0, 0)
    v_u_112.NextActionJump = false
    v_u_112.Timeout = 0
    local v114 = v_u_25
    local v115
    if v114 then
        v115 = v114.Character
    else
        v115 = v114
    end
    local v116
    if v115 then
        v116 = v_u_28[v114]
        if not v116 or v116.Parent ~= v115 then
            v_u_28[v114] = nil
            v116 = v115:FindFirstChildOfClass("Humanoid")
            if v116 then
                v_u_28[v114] = v116
            end
        end
    else
        v116 = nil
    end
    v_u_112.Humanoid = v116
    v_u_112.OriginPoint = nil
    v_u_112.AgentCanFollowPath = false
    v_u_112.DirectPath = false
    v_u_112.DirectPathRiseFirst = false
    v_u_112.stopTraverseFunc = nil
    v_u_112.setPointFunc = nil
    v_u_112.pointList = nil
    local v117 = v_u_112.Humanoid
    if v117 then
        v117 = v_u_112.Humanoid.RootPart
    end
    if v117 then
        v_u_112.OriginPoint = v117.CFrame.Position
        local v118 = 2
        local v119 = 5
        local v120 = true
        local v121 = v_u_112.Humanoid.SeatPart
        if v121 and v121:IsA("VehicleSeat") then
            local v122 = v121:FindFirstAncestorOfClass("Model")
            if v122 then
                local v123 = v122.PrimaryPart
                v122.PrimaryPart = v121
                if p111 then
                    local v124 = v122:GetExtentsSize()
                    local v125 = v_u_23 * 0.5
                    local v126 = v124.X * v124.X + v124.Z * v124.Z
                    v118 = v125 * math.sqrt(v126)
                    v119 = v_u_23 * v124.Y
                    v_u_112.AgentCanFollowPath = true
                    v_u_112.DirectPath = p111
                    v120 = false
                end
                v122.PrimaryPart = v123
            end
        else
            local v127 = nil
            if v_u_3 then
                local v128 = v_u_25
                if v128 then
                    v128 = v_u_25.Character
                end
                if v128 ~= nil then
                    v127 = v_u_108(v128)
                end
            end
            if v127 == nil then
                local v129 = v_u_25
                if v129 then
                    v129 = v_u_25.Character
                end
                v127 = v129:GetExtentsSize()
            end
            assert(v127, "")
            local v130 = v_u_23 * 0.5
            local v131 = v127.X * v127.X + v127.Z * v127.Z
            v118 = v130 * math.sqrt(v131)
            v119 = v_u_23 * v127.Y
            v120 = v_u_112.Humanoid.JumpPower > 0
            v_u_112.AgentCanFollowPath = true
            v_u_112.DirectPath = v113
            v_u_112.DirectPathRiseFirst = v_u_112.Humanoid.Sit
        end
        if v_u_6 then
            v_u_112.pathResult = v_u_8:CreatePath({
                ["AgentRadius"] = v118,
                ["AgentHeight"] = v119,
                ["AgentCanJump"] = v120
            })
        else
            v_u_112.pathResult = v_u_8:CreatePath({
                ["AgentRadius"] = v118,
                ["AgentHeight"] = v119,
                ["AgentCanJump"] = v120
            })
        end
    end
    function v_u_112.Cleanup(_)
        -- upvalues: (copy) v_u_112
        if v_u_112.stopTraverseFunc then
            v_u_112.stopTraverseFunc()
            v_u_112.stopTraverseFunc = nil
        end
        if v_u_112.BlockedConn then
            v_u_112.BlockedConn:Disconnect()
            v_u_112.BlockedConn = nil
        end
        if v_u_112.DiedConn then
            v_u_112.DiedConn:Disconnect()
            v_u_112.DiedConn = nil
        end
        if v_u_112.SeatedConn then
            v_u_112.SeatedConn:Disconnect()
            v_u_112.SeatedConn = nil
        end
        if v_u_112.TeleportedConn then
            v_u_112.TeleportedConn:Disconnect()
            v_u_112.TeleportedConn = nil
        end
        v_u_112.Started = false
    end
    function v_u_112.Cancel(_)
        -- upvalues: (copy) v_u_112
        v_u_112.Cancelled = true
        v_u_112:Cleanup()
    end
    function v_u_112.IsActive(_)
        -- upvalues: (copy) v_u_112
        local v132 = v_u_112.AgentCanFollowPath and v_u_112.Started
        if v132 then
            v132 = not v_u_112.Cancelled
        end
        return v132
    end
    function v_u_112.OnPathInterrupted(_)
        -- upvalues: (copy) v_u_112
        v_u_112.Cancelled = true
        v_u_112:OnPointReached(false)
    end
    function v_u_112.ComputePath(_)
        -- upvalues: (copy) v_u_112
        if v_u_112.OriginPoint then
            if v_u_112.PathComputed or v_u_112.PathComputing then
                return
            end
            v_u_112.PathComputing = true
            if v_u_112.AgentCanFollowPath then
                if v_u_112.DirectPath then
                    v_u_112.pointList = { PathWaypoint.new(v_u_112.OriginPoint, Enum.PathWaypointAction.Walk), PathWaypoint.new(v_u_112.TargetPoint, v_u_112.DirectPathRiseFirst and Enum.PathWaypointAction.Jump or Enum.PathWaypointAction.Walk) }
                    v_u_112.PathComputed = true
                else
                    v_u_112.pathResult:ComputeAsync(v_u_112.OriginPoint, v_u_112.TargetPoint)
                    v_u_112.pointList = v_u_112.pathResult:GetWaypoints()
                    v_u_112.BlockedConn = v_u_112.pathResult.Blocked:Connect(function(p133)
                        -- upvalues: (ref) v_u_112
                        v_u_112:OnPathBlocked(p133)
                    end)
                    v_u_112.PathComputed = v_u_112.pathResult.Status == Enum.PathStatus.Success
                end
            end
            v_u_112.PathComputing = false
        end
    end
    function v_u_112.IsValidPath(_)
        -- upvalues: (copy) v_u_112
        v_u_112:ComputePath()
        local v134 = v_u_112.PathComputed
        if v134 then
            v134 = v_u_112.AgentCanFollowPath
        end
        return v134
    end
    v_u_112.Recomputing = false
    function v_u_112.OnPathBlocked(_, p135)
        -- upvalues: (copy) v_u_112, (ref) v_u_20, (ref) v_u_26
        if v_u_112.CurrentPoint <= p135 and not v_u_112.Recomputing then
            v_u_112.Recomputing = true
            if v_u_112.stopTraverseFunc then
                v_u_112.stopTraverseFunc()
                v_u_112.stopTraverseFunc = nil
            end
            v_u_112.OriginPoint = v_u_112.Humanoid.RootPart.CFrame.Position
            v_u_112.pathResult:ComputeAsync(v_u_112.OriginPoint, v_u_112.TargetPoint)
            v_u_112.pointList = v_u_112.pathResult:GetWaypoints()
            if #v_u_112.pointList > 0 then
                v_u_112.HumanoidOffsetFromPath = v_u_112.pointList[1].Position - v_u_112.OriginPoint
            end
            v_u_112.PathComputed = v_u_112.pathResult.Status == Enum.PathStatus.Success
            if v_u_20 then
                local v136 = v_u_112
                local v137 = v_u_112
                local v138, v139 = v_u_26.CreatePathDisplay(v_u_112.pointList)
                v136.stopTraverseFunc = v138
                v137.setPointFunc = v139
            end
            if v_u_112.PathComputed then
                v_u_112.CurrentPoint = 1
                v_u_112:OnPointReached(true)
            else
                v_u_112.PathFailed:Fire()
                v_u_112:Cleanup()
            end
            v_u_112.Recomputing = false
        end
    end
    function v_u_112.OnRenderStepped(_, p140)
        -- upvalues: (copy) v_u_112, (ref) v_u_24
        if v_u_112.Started and not v_u_112.Cancelled then
            v_u_112.Timeout = v_u_112.Timeout + p140
            if v_u_24 < v_u_112.Timeout then
                v_u_112:OnPointReached(false)
                return
            end
            v_u_112.CurrentHumanoidPosition = v_u_112.Humanoid.RootPart.Position + v_u_112.HumanoidOffsetFromPath
            v_u_112.CurrentHumanoidVelocity = v_u_112.Humanoid.RootPart.Velocity
            while v_u_112.Started and v_u_112:IsCurrentWaypointReached() do
                v_u_112:OnPointReached(true)
            end
            if v_u_112.Started then
                v_u_112.NextActionMoveDirection = v_u_112.CurrentWaypointPosition - v_u_112.CurrentHumanoidPosition
                if v_u_112.NextActionMoveDirection.Magnitude > 1e-6 then
                    v_u_112.NextActionMoveDirection = v_u_112.NextActionMoveDirection.Unit
                else
                    v_u_112.NextActionMoveDirection = Vector3.new(0, 0, 0)
                end
                if v_u_112.CurrentWaypointNeedsJump then
                    v_u_112.NextActionJump = true
                    v_u_112.CurrentWaypointNeedsJump = false
                    return
                end
                v_u_112.NextActionJump = false
            end
        end
    end
    function v_u_112.IsCurrentWaypointReached(_)
        -- upvalues: (copy) v_u_112
        local v141
        if v_u_112.CurrentWaypointPlaneNormal == Vector3.new(0, 0, 0) then
            v141 = true
        else
            local v142 = v_u_112.CurrentWaypointPlaneNormal:Dot(v_u_112.CurrentHumanoidPosition) - v_u_112.CurrentWaypointPlaneDistance
            local v143 = 0.0625 * -v_u_112.CurrentWaypointPlaneNormal:Dot(v_u_112.CurrentHumanoidVelocity)
            v141 = v142 < math.max(1, v143)
        end
        if v141 then
            v_u_112.CurrentWaypointPosition = nil
            v_u_112.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
            v_u_112.CurrentWaypointPlaneDistance = 0
        end
        return v141
    end
    function v_u_112.OnPointReached(_, p144)
        -- upvalues: (copy) v_u_112
        if p144 and not v_u_112.Cancelled then
            if v_u_112.setPointFunc then
                v_u_112.setPointFunc(v_u_112.CurrentPoint)
            end
            local v145 = v_u_112.CurrentPoint + 1
            if #v_u_112.pointList < v145 then
                if v_u_112.stopTraverseFunc then
                    v_u_112.stopTraverseFunc()
                end
                v_u_112.Finished:Fire()
                v_u_112:Cleanup()
            else
                local v146 = v_u_112.pointList[v_u_112.CurrentPoint]
                local v147 = v_u_112.pointList[v145]
                local v148 = v_u_112.Humanoid:GetState()
                if (v148 == Enum.HumanoidStateType.FallingDown or v148 == Enum.HumanoidStateType.Freefall) and true or v148 == Enum.HumanoidStateType.Jumping then
                    local v149 = v147.Action == Enum.PathWaypointAction.Jump
                    if not v149 and v_u_112.CurrentPoint > 1 then
                        local v150 = v_u_112.pointList[v_u_112.CurrentPoint - 1]
                        local v151 = v146.Position - v150.Position
                        local v152 = v147.Position - v146.Position
                        v149 = Vector2.new(v151.x, v151.z).Unit:Dot(Vector2.new(v152.x, v152.z).Unit) < 0.996
                    end
                    if v149 then
                        v_u_112.Humanoid.FreeFalling:Wait()
                        wait(0.1)
                    end
                end
                v_u_112:MoveToNextWayPoint(v146, v147, v145)
            end
        else
            v_u_112.PathFailed:Fire()
            v_u_112:Cleanup()
            return
        end
    end
    function v_u_112.MoveToNextWayPoint(_, p153, p154, p155)
        -- upvalues: (copy) v_u_112, (ref) v_u_6
        v_u_112.CurrentWaypointPlaneNormal = p153.Position - p154.Position
        if not v_u_6 or p154.Label ~= "Climb" then
            local v156 = v_u_112
            local v157 = v_u_112.CurrentWaypointPlaneNormal.X
            local v158 = v_u_112.CurrentWaypointPlaneNormal.Z
            v156.CurrentWaypointPlaneNormal = Vector3.new(v157, 0, v158)
        end
        if v_u_112.CurrentWaypointPlaneNormal.Magnitude > 1e-6 then
            v_u_112.CurrentWaypointPlaneNormal = v_u_112.CurrentWaypointPlaneNormal.Unit
            v_u_112.CurrentWaypointPlaneDistance = v_u_112.CurrentWaypointPlaneNormal:Dot(p154.Position)
        else
            v_u_112.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
            v_u_112.CurrentWaypointPlaneDistance = 0
        end
        v_u_112.CurrentWaypointNeedsJump = p154.Action == Enum.PathWaypointAction.Jump
        v_u_112.CurrentWaypointPosition = p154.Position
        v_u_112.CurrentPoint = p155
        v_u_112.Timeout = 0
    end
    function v_u_112.Start(_, p159)
        -- upvalues: (copy) v_u_112, (ref) v_u_26, (ref) v_u_20, (ref) v_u_14
        if v_u_112.AgentCanFollowPath then
            if v_u_112.Started then
                return
            else
                v_u_112.Started = true
                v_u_26.CancelFailureAnimation()
                if v_u_20 and (p159 == nil or p159) then
                    local v160 = v_u_112
                    local v161 = v_u_112
                    local v162, v163 = v_u_26.CreatePathDisplay(v_u_112.pointList, v_u_112.OriginalTargetPoint)
                    v160.stopTraverseFunc = v162
                    v161.setPointFunc = v163
                end
                if #v_u_112.pointList > 0 then
                    local v164 = v_u_112
                    local v165 = v_u_112.pointList[1].Position.Y - v_u_112.OriginPoint.Y
                    v164.HumanoidOffsetFromPath = Vector3.new(0, v165, 0)
                    v_u_112.CurrentHumanoidPosition = v_u_112.Humanoid.RootPart.Position + v_u_112.HumanoidOffsetFromPath
                    v_u_112.CurrentHumanoidVelocity = v_u_112.Humanoid.RootPart.Velocity
                    v_u_112.SeatedConn = v_u_112.Humanoid.Seated:Connect(function(_, _)
                        -- upvalues: (ref) v_u_112
                        v_u_112:OnPathInterrupted()
                    end)
                    v_u_112.DiedConn = v_u_112.Humanoid.Died:Connect(function()
                        -- upvalues: (ref) v_u_112
                        v_u_112:OnPathInterrupted()
                    end)
                    if v_u_14 then
                        v_u_112.lastPosition = v_u_112.Humanoid.RootPart.CFrame.Position
                        v_u_112.TeleportedConn = v_u_112.Humanoid.RootPart:GetPropertyChangedSignal("CFrame"):Connect(function()
                            -- upvalues: (ref) v_u_112
                            local v166 = v_u_112.Humanoid.RootPart.CFrame.Position
                            local v167 = (v166 - v_u_112.lastPosition).Magnitude
                            v_u_112.lastPosition = v166
                            if v_u_112.Humanoid.WalkSpeed < v167 then
                                v_u_112:OnPathInterrupted()
                            end
                        end)
                    else
                        v_u_112.TeleportedConn = v_u_112.Humanoid.RootPart:GetPropertyChangedSignal("CFrame"):Connect(function()
                            -- upvalues: (ref) v_u_112
                            v_u_112:OnPathInterrupted()
                        end)
                    end
                    v_u_112.CurrentPoint = 1
                    v_u_112:OnPointReached(true)
                else
                    v_u_112.PathFailed:Fire()
                    if v_u_112.stopTraverseFunc then
                        v_u_112.stopTraverseFunc()
                    end
                end
            end
        else
            v_u_112.PathFailed:Fire()
            return
        end
    end
    local v168 = v_u_112.TargetPoint + v_u_112.TargetSurfaceNormal * 1.5
    local v169 = v_u_27
    local v170
    if v_u_29 then
        v170 = v_u_29
    else
        v_u_29 = {}
        local v171 = v_u_29
        assert(v171, "")
        local v172 = v_u_29
        local v173 = v_u_25
        if v173 then
            v173 = v_u_25.Character
        end
        table.insert(v172, v173)
        v170 = v_u_29
    end
    v169.FilterDescendantsInstances = v170
    local v174 = v_u_10:Raycast(v168, Vector3.new(-0, -50, -0), v_u_27)
    if v174 then
        v_u_112.TargetPoint = v174.Position
    end
    v_u_112:ComputePath()
    return v_u_112
end
local function v_u_178(p176)
    if p176 ~= nil then
        for _, v177 in pairs(p176:GetChildren()) do
            if v177:IsA("Tool") then
                return v177
            end
        end
    end
end
local function v_u_187(p179)
    -- upvalues: (copy) v_u_10
    local v180 = p179.X
    local v181 = p179.Z
    local v182 = Vector3.new(v180, 0, v181)
    if v182.Magnitude < 1e-6 then
        return Vector2.zero
    end
    local v183 = v182.Unit
    local v184 = v_u_10.CurrentCamera
    if not v184 then
        return Vector2.new(v183.X, -v183.Z)
    end
    local _, v185, _ = v184.CFrame:ToEulerAnglesYXZ()
    local v186 = CFrame.Angles(0, v185, 0):VectorToObjectSpace(v183)
    return Vector2.new(v186.X, -v186.Z)
end
local v_u_188 = {}
v_u_188.__index = v_u_188
function v_u_188.new()
    -- upvalues: (copy) v_u_188, (copy) v_u_16
    local v189 = v_u_188
    local v190 = setmetatable({}, v189)
    v190.mouse2DownTime = tick()
    v190.mouse2DownPos = Vector2.new()
    v190.mouse2UpTime = tick()
    v190.humanoidDiedConn = nil
    v190.characterChildAddedConn = nil
    v190.onCharacterAddedConn = nil
    v190.characterChildRemovedConn = nil
    v190.renderSteppedConn = nil
    v190.menuOpenedConnection = nil
    v190.preferredInputChangedConnection = nil
    if not v_u_16 then
        v190.jumpEnabled = true
    end
    v190.clickPressedConn = nil
    v190.clickReleasedConn = nil
    v190.shouldCleanupPath = false
    v190.lastPatherJumped = false
    v190.data = nil
    v190.running = false
    return v190
end
local v_u_191 = nil
local v_u_192 = nil
local v_u_193 = nil
function v_u_188.CleanupPath(p194)
    -- upvalues: (ref) v_u_191, (ref) v_u_192, (ref) v_u_193
    if v_u_191 then
        v_u_191:Cancel()
        v_u_191 = nil
    end
    if v_u_192 then
        v_u_192:Disconnect()
        v_u_192 = nil
    end
    if v_u_193 then
        v_u_193:Disconnect()
        v_u_193 = nil
    end
    p194.shouldCleanupPath = true
end
function v_u_188.HandleMoveTo(p_u_195, p196, p_u_197, p_u_198, p_u_199, p_u_200)
    -- upvalues: (ref) v_u_191, (ref) v_u_192, (copy) v_u_178, (ref) v_u_193, (ref) v_u_21, (copy) v_u_26
    p_u_195.shouldCleanupPath = false
    if v_u_191 then
        p_u_195:CleanupPath()
    end
    v_u_191 = p196
    p196:Start(p_u_200)
    v_u_192 = p196.Finished.Event:Connect(function()
        -- upvalues: (copy) p_u_195, (copy) p_u_198, (ref) v_u_178, (copy) p_u_199
        p_u_195:CleanupPath()
        local v201 = p_u_198 and v_u_178(p_u_199)
        if v201 then
            v201:Activate()
        end
    end)
    v_u_193 = p196.PathFailed.Event:Connect(function()
        -- upvalues: (copy) p_u_195, (copy) p_u_200, (ref) v_u_21, (ref) v_u_191, (ref) v_u_26, (copy) p_u_197
        p_u_195:CleanupPath()
        if p_u_200 == nil or p_u_200 then
            local v202 = v_u_21
            if v202 then
                local v203 = v_u_191
                if v203 then
                    v203 = v_u_191:IsActive()
                end
                v202 = not v203
            end
            if v202 then
                v_u_26.PlayFailureAnimation()
            end
            v_u_26.DisplayFailureWaypoint(p_u_197)
        end
    end)
end
function v_u_188.ShowPathFailedFeedback(_, p204)
    -- upvalues: (ref) v_u_191, (ref) v_u_21, (copy) v_u_26
    if v_u_191 and v_u_191:IsActive() then
        v_u_191:Cancel()
    end
    if v_u_21 then
        v_u_26.PlayFailureAnimation()
    end
    v_u_26.DisplayFailureWaypoint(p204)
end
function v_u_188.OnTap(p205, p206, p207)
    -- upvalues: (copy) v_u_10, (copy) v_u_25, (copy) v_u_28, (ref) v_u_29, (copy) v_u_27, (copy) v_u_175, (copy) v_u_178
    local v208 = v_u_10.CurrentCamera
    local v209 = v_u_25.Character
    local v210 = v_u_25
    local v211
    if v210 then
        v211 = v210.Character
    else
        v211 = v210
    end
    local v212
    if v211 then
        v212 = v_u_28[v210]
        if not v212 or v212.Parent ~= v211 then
            v_u_28[v210] = nil
            v212 = v211:FindFirstChildOfClass("Humanoid")
            if v212 then
                v_u_28[v210] = v212
            end
        end
    else
        v212 = nil
    end
    local v213
    if v212 == nil then
        v213 = false
    else
        v213 = v212.Health > 0
    end
    if not v213 then
        return
    end
    if #p206 ~= 1 and not p207 then
        local v214 = #p206 >= 2 and (v208 and v_u_178(v209))
        if v214 then
            v214:Activate()
        end
        goto l21
    end
    if not v208 then
        ::l21::
        return
    end
    local v215 = v208:ScreenPointToRay(p206[1].X, p206[1].Y)
    local v216 = nil
    local v217
    if v_u_29 then
        v217 = v_u_29
    else
        v_u_29 = {}
        local v218 = v_u_29
        assert(v218, "")
        local v219 = v_u_29
        local v220 = v_u_25
        if v220 then
            v220 = v_u_25.Character
        end
        table.insert(v219, v220)
        v217 = v_u_29
    end
    if not v217 then
        v217 = {}
    end
    while true do
        local v221 = true
        v_u_27.FilterDescendantsInstances = v217
        local v222 = v_u_10:Raycast(v215.Origin, v215.Direction * 1000, v_u_27)
        if v222 then
            local v223 = v222.Instance
            if not v223.CanCollide then
                while true do
                    local v224 = v223:FindFirstChildOfClass("Humanoid")
                    local v225 = v223.Parent
                    if v224 or not v225 then
                        break
                    end
                    v223 = v225
                end
                if v224 or not v225 then
                    v216 = v223
                else
                    table.insert(v217, v225)
                    v221 = false
                    v216 = nil
                end
                goto l30
            end
        end
        ::l30::
        if v221 then
            if v222 and v209 then
                local v226 = v222.Position
                if p207 then
                    v216 = nil
                else
                    p207 = v226
                end
                p205:CleanupPath()
                local v227 = v_u_175(p207, v222.Normal)
                if v227:IsValidPath() then
                    p205:HandleMoveTo(v227, p207, v216, v209)
                else
                    v227:Cleanup()
                    p205:ShowPathFailedFeedback(p207)
                end
            else
                return
            end
        end
    end
end
function v_u_188.DisconnectEvents(p228)
    local v229 = p228.humanoidDiedConn
    if v229 then
        v229:Disconnect()
    end
    local v230 = p228.characterChildAddedConn
    if v230 then
        v230:Disconnect()
    end
    local v231 = p228.onCharacterAddedConn
    if v231 then
        v231:Disconnect()
    end
    local v232 = p228.renderSteppedConn
    if v232 then
        v232:Disconnect()
    end
    local v233 = p228.characterChildRemovedConn
    if v233 then
        v233:Disconnect()
    end
    local v234 = p228.menuOpenedConnection
    if v234 then
        v234:Disconnect()
    end
    local v235 = p228.preferredInputChangedConnection
    if v235 then
        v235:Disconnect()
    end
    local v236 = p228.clickPressedConn
    if v236 then
        v236:Disconnect()
    end
    local v237 = p228.clickReleasedConn
    if v237 then
        v237:Disconnect()
    end
end
function v_u_188.OnPreferredInputChanged(_)
    -- upvalues: (copy) v_u_25, (copy) v_u_7
    local v238 = v_u_25.Character
    if v238 then
        local v239 = v_u_7.PreferredInput == Enum.PreferredInput.Touch
        for _, v240 in pairs(v238:GetChildren()) do
            if v240:IsA("Tool") then
                v240.ManualActivationOnly = v239
            end
        end
    end
end
function v_u_188.OnCharacterAdded(p_u_241, p242)
    -- upvalues: (copy) v_u_18, (copy) v_u_12, (copy) v_u_19, (copy) v_u_15, (ref) v_u_191, (copy) v_u_7
    p_u_241:DisconnectEvents()
    p_u_241.clickPressedConn = v_u_18.Pressed:Connect(function()
        -- upvalues: (ref) v_u_12, (ref) v_u_19, (ref) v_u_15, (copy) p_u_241
        local v243, _ = v_u_12:GetGuiInset()
        local v244 = v_u_19:GetState()
        if v244.X ~= -1 or v244.Y ~= -1 then
            local v245
            if v_u_15 then
                local v246 = v_u_12:GetInsetArea(Enum.ScreenInsets.None).Min
                v245 = Vector2.new(v244.X + v246.X, v244.Y + v246.Y)
            else
                v245 = Vector2.new(v244.X - v243.X, v244.Y - v243.Y)
            end
            p_u_241.mouse2DownPos = v245
            p_u_241.mouse2DownTime = tick()
        end
    end)
    p_u_241.clickReleasedConn = v_u_18.Released:Connect(function()
        -- upvalues: (copy) p_u_241, (ref) v_u_191
        p_u_241.mouse2UpTime = tick()
        local v247 = p_u_241.mouse2DownPos
        if p_u_241.data and p_u_241.data.controlModule.actions.MoveAction then
            local v248 = v_u_191 or p_u_241.data.controlModule.actions.MoveAction:GetState().Magnitude <= 0
            if p_u_241.mouse2UpTime - p_u_241.mouse2DownTime < 0.25 and v248 then
                p_u_241:OnTap({ v247 })
            end
        end
    end)
    p_u_241.menuOpenedConnection = v_u_12.MenuOpened:Connect(function()
        -- upvalues: (copy) p_u_241
        p_u_241:CleanupPath()
    end)
    local function v_u_251(p249)
        -- upvalues: (ref) v_u_7, (copy) p_u_241
        if v_u_7.PreferredInput == Enum.PreferredInput.Touch and p249:IsA("Tool") then
            p249.ManualActivationOnly = true
        end
        if p249:IsA("Humanoid") then
            local v250 = p_u_241.humanoidDiedConn
            if v250 then
                v250:Disconnect()
            end
            p_u_241.humanoidDiedConn = p249.Died:Connect(function() end)
        end
    end
    p_u_241.characterChildAddedConn = p242.ChildAdded:Connect(function(p252)
        -- upvalues: (copy) v_u_251
        v_u_251(p252)
    end)
    p_u_241.characterChildRemovedConn = p242.ChildRemoved:Connect(function(p253)
        -- upvalues: (ref) v_u_7
        if v_u_7.PreferredInput == Enum.PreferredInput.Touch and p253:IsA("Tool") then
            p253.ManualActivationOnly = false
        end
    end)
    for _, v254 in pairs(p242:GetChildren()) do
        v_u_251(v254)
    end
    p_u_241.preferredInputChangedConnection = v_u_7:GetPropertyChangedSignal("PreferredInput"):Connect(function()
        -- upvalues: (copy) p_u_241
        p_u_241:OnPreferredInputChanged()
    end)
end
function v_u_188.Start(p255)
    p255:Enable(true)
end
function v_u_188.Stop(p256)
    p256:Enable(false)
end
function v_u_188.Enable(p_u_257, p258, p259, p260)
    -- upvalues: (copy) v_u_25, (copy) v_u_16, (copy) v_u_7, (copy) v_u_18, (copy) v_u_19
    if p258 then
        if not p_u_257.running then
            if v_u_25.Character then
                p_u_257:OnCharacterAdded(v_u_25.Character)
            end
            p_u_257.onCharacterAddedConn = v_u_25.CharacterAdded:Connect(function(p261)
                -- upvalues: (copy) p_u_257
                p_u_257:OnCharacterAdded(p261)
            end)
            p_u_257.running = true
        end
        if not v_u_16 then
            p_u_257.touchJumpController = p260
            if p_u_257.touchJumpController then
                p_u_257.touchJumpController:Enable(p_u_257.jumpEnabled)
            end
        end
    else
        if p_u_257.running then
            p_u_257:DisconnectEvents()
            p_u_257:CleanupPath()
            if v_u_7.PreferredInput == Enum.PreferredInput.Touch then
                local v262 = v_u_25.Character
                if v262 then
                    for _, v263 in pairs(v262:GetChildren()) do
                        if v263:IsA("Tool") then
                            v263.ManualActivationOnly = false
                        end
                    end
                end
            end
            p_u_257.running = false
        end
        if not v_u_16 then
            if p_u_257.touchJumpController and not p_u_257.jumpEnabled then
                p_u_257.touchJumpController:Enable(true)
            end
            p_u_257.touchJumpController = nil
        end
    end
    v_u_18.Enabled = p258
    v_u_19.Enabled = p258
    p_u_257.wasdEnabled = p258 and p259 and p259 or false
    p_u_257.enabled = p258
end
function v_u_188.Update(p264, p265, p266)
    -- upvalues: (ref) v_u_191, (copy) v_u_187
    local v267 = p265.controlModule.actions.MoveAction
    assert(v267)
    local v268 = p265.controlModule.actions.JumpAction
    assert(v268)
    if not p264.data then
        p264.data = p265
    end
    local v269 = v_u_191
    if v269 then
        v269:OnRenderStepped(p266)
        if v_u_191 and v_u_191 == v269 then
            local v270 = v_u_187(v269.NextActionMoveDirection)
            local v271 = p265.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding")
            if v271 then
                v271:Fire(v270)
            end
            p265.controlModule.moveVector = v270
            if v269.NextActionJump then
                local v272 = p265.controlModule.actions.JumpAction:GetState() ~= true and p265.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")
                if v272 then
                    v272:Fire(true)
                end
                p264.lastPatherJumped = true
                p265.controlModule.isJumping = true
            elseif p264.lastPatherJumped then
                local v273 = p265.controlModule.actions.JumpAction:GetState() == true and p265.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")
                if v273 then
                    v273:Fire(false)
                end
                p264.lastPatherJumped = false
                p265.controlModule.isJumping = false
            end
        elseif p264.lastPatherJumped then
            local v274 = p265.controlModule.actions.JumpAction:GetState() == true and p265.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")
            if v274 then
                v274:Fire(false)
            end
            p264.lastPatherJumped = false
        end
    end
    if p264.shouldCleanupPath then
        p264.shouldCleanupPath = false
        local v275 = p265.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding")
        if v275 then
            v275:Fire(Vector2.zero)
        end
        p265.controlModule.moveVector = Vector2.zero
        p264.lastPatherJumped = false
        local v276 = p265.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")
        if v276 then
            v276:Fire(false)
        end
        p265.controlModule.isJumping = false
    end
end
function v_u_188.SetShowPath(_, p277)
    -- upvalues: (ref) v_u_20
    v_u_20 = p277
end
function v_u_188.GetShowPath(_)
    -- upvalues: (ref) v_u_20
    return v_u_20
end
function v_u_188.SetWaypointTexture(_, p278)
    -- upvalues: (copy) v_u_26
    v_u_26.SetWaypointTexture(p278)
end
function v_u_188.GetWaypointTexture(_)
    -- upvalues: (copy) v_u_26
    return v_u_26.GetWaypointTexture()
end
function v_u_188.SetWaypointRadius(_, p279)
    -- upvalues: (copy) v_u_26
    v_u_26.SetWaypointRadius(p279)
end
function v_u_188.GetWaypointRadius(_)
    -- upvalues: (copy) v_u_26
    return v_u_26.GetWaypointRadius()
end
function v_u_188.SetEndWaypointTexture(_, p280)
    -- upvalues: (copy) v_u_26
    v_u_26.SetEndWaypointTexture(p280)
end
function v_u_188.GetEndWaypointTexture(_)
    -- upvalues: (copy) v_u_26
    return v_u_26.GetEndWaypointTexture()
end
function v_u_188.SetWaypointsAlwaysOnTop(_, p281)
    -- upvalues: (copy) v_u_26
    v_u_26.SetWaypointsAlwaysOnTop(p281)
end
function v_u_188.GetWaypointsAlwaysOnTop(_)
    -- upvalues: (copy) v_u_26
    return v_u_26.GetWaypointsAlwaysOnTop()
end
function v_u_188.SetFailureAnimationEnabled(_, p282)
    -- upvalues: (ref) v_u_21
    v_u_21 = p282
end
function v_u_188.GetFailureAnimationEnabled(_)
    -- upvalues: (ref) v_u_21
    return v_u_21
end
function v_u_188.SetIgnoredPartsTag(_, p283)
    -- upvalues: (copy) v_u_43
    v_u_43(p283)
end
function v_u_188.GetIgnoredPartsTag(_)
    -- upvalues: (ref) v_u_30
    return v_u_30
end
function v_u_188.SetUseDirectPath(_, p284)
    -- upvalues: (ref) v_u_22
    v_u_22 = p284
end
function v_u_188.GetUseDirectPath(_)
    -- upvalues: (ref) v_u_22
    return v_u_22
end
function v_u_188.SetAgentSizeIncreaseFactor(_, p285)
    -- upvalues: (ref) v_u_23
    v_u_23 = p285 / 100 + 1
end
function v_u_188.GetAgentSizeIncreaseFactor(_)
    -- upvalues: (ref) v_u_23
    return (v_u_23 - 1) * 100
end
function v_u_188.SetUnreachableWaypointTimeout(_, p286)
    -- upvalues: (ref) v_u_24
    v_u_24 = p286
end
function v_u_188.GetUnreachableWaypointTimeout(_)
    -- upvalues: (ref) v_u_24
    return v_u_24
end
if not v_u_16 then
    function v_u_188.SetUserJumpEnabled(p287, p288)
        p287.jumpEnabled = p288
        if p287.touchJumpController then
            p287.touchJumpController:Enable(p288)
        end
    end
    function v_u_188.GetUserJumpEnabled(p289)
        return p289.jumpEnabled
    end
end
function v_u_188.MoveTo(p290, p291, p292, p293)
    -- upvalues: (copy) v_u_25, (copy) v_u_175
    local v294 = v_u_25.Character
    if v294 == nil then
        return false
    end
    local v295 = v_u_175(p291, Vector3.new(0, 1, 0), p293)
    if not (v295 and v295:IsValidPath()) then
        return false
    end
    p290:HandleMoveTo(v295, p291, nil, v294, p292)
    return true
end
return v_u_188