-- game.ReplicatedStorage.Shared_Core.Acrylic.AcrylicBlur
-- Decompiled game.ReplicatedStorage.Shared_Core.Acrylic.AcrylicBlur

local v_u_1 = require(script.Parent.CreateAcrylic)
local v2 = require
local v3 = script.Parent.Utils
local v_u_4, v_u_5 = unpack(v2(v3))
local function v_u_27(p_u_6)
    -- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_5
    local v_u_7 = {}
    local v_u_8 = {
        ["topLeft"] = Vector2.new(),
        ["topRight"] = Vector2.new(),
        ["bottomRight"] = Vector2.new()
    }
    local v_u_9 = v_u_1()
    v_u_9.Parent = workspace
    local function v_u_17()
        -- upvalues: (ref) v_u_4, (copy) v_u_8, (copy) p_u_6, (copy) v_u_9
        local v10 = game:GetService("Workspace").CurrentCamera
        if v10 then
            local v11 = v10.CFrame
            local v12 = v_u_4(v_u_8.topLeft, p_u_6)
            local v13 = v_u_4(v_u_8.topRight, p_u_6)
            local v14 = v_u_4(v_u_8.bottomRight, p_u_6)
            local v15 = (v13 - v12).Magnitude
            local v16 = (v13 - v14).Magnitude
            v_u_9.CFrame = CFrame.fromMatrix((v12 + v14) / 2, v11.XVector, v11.YVector, v11.ZVector)
            v_u_9.Mesh.Scale = Vector3.new(v15, v16, 0)
        end
    end
    local function v22(p18)
        -- upvalues: (ref) v_u_5, (copy) v_u_8, (copy) v_u_17
        if game:GetService("Workspace").CurrentCamera then
            local v19 = v_u_5()
            local v20 = p18.AbsoluteSize - Vector2.new(v19, v19)
            local v21 = p18.AbsolutePosition + Vector2.new(v19 / 2, v19 / 2)
            v_u_8.topLeft = v21
            v_u_8.topRight = v21 + Vector2.new(v20.X, 0)
            v_u_8.bottomRight = v21 + v20
            task.spawn(v_u_17)
        end
    end
    v_u_9.Destroying:Connect(function()
        -- upvalues: (copy) v_u_7
        for _, v_u_23 in v_u_7 do
            pcall(function()
                -- upvalues: (copy) v_u_23
                v_u_23:Disconnect()
            end)
        end
    end)
    local v24 = game:GetService("Workspace").CurrentCamera
    if v24 then
        for _, v25 in { "CFrame", "ViewportSize", "FieldOfView" } do
            local v26 = v24:GetPropertyChangedSignal(v25)
            table.insert(v_u_7, v26:Connect(v_u_17))
        end
        task.spawn(v_u_17)
    end
    return v22, v_u_9
end
return function(p28)
    -- upvalues: (copy) v_u_27
    local v_u_29 = {}
    local v_u_30, v_u_31 = v_u_27(p28 or 0.001)
    local v_u_32 = Instance.new("Frame")
    v_u_32.BackgroundTransparency = 1
    v_u_32.Size = UDim2.fromScale(1, 1)
    v_u_32:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
        -- upvalues: (copy) v_u_30, (copy) v_u_32
        v_u_30(v_u_32)
    end)
    v_u_32:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        -- upvalues: (copy) v_u_30, (copy) v_u_32
        v_u_30(v_u_32)
    end)
    function v_u_29.AddParent(p_u_33)
        -- upvalues: (copy) v_u_29
        p_u_33:GetPropertyChangedSignal("Visible"):Connect(function()
            -- upvalues: (ref) v_u_29, (copy) p_u_33
            v_u_29.SetVisibility(p_u_33.Visible)
        end)
    end
    function v_u_29.SetVisibility(p34)
        -- upvalues: (copy) v_u_31
        v_u_31.Transparency = p34 and 0.98 or 1
    end
    v_u_29.Frame = v_u_32
    v_u_29.Model = v_u_31
    return v_u_29
end