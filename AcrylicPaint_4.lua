-- game.ReplicatedStorage.Shared_Core.Acrylic.AcrylicPaint
-- Decompiled game.ReplicatedStorage.Shared_Core.Acrylic.AcrylicPaint

local v_u_1 = require(script.Parent.AcrylicBlur)
local v_u_2 = require(script.Parent.Themes)
local v_u_3 = Color3.fromRGB(255, 255, 255)
local v_u_4 = UDim2.new(0, 128, 0, 128)
local function v_u_16(p5, p6, p7)
    -- upvalues: (copy) v_u_4
    local v8 = {
        ["Image"] = p6,
        ["ImageTransparency"] = p7,
        ["ScaleType"] = Enum.ScaleType.Tile,
        ["TileSize"] = v_u_4,
        ["Size"] = UDim2.fromScale(1, 1)
    }
    local v9 = Instance.new("ImageLabel")
    for v10, v11 in v8 do
        v9[v10] = v11
    end
    v9.Parent = p5
    local v12 = {
        ["CornerRadius"] = UDim.new(0, 8)
    }
    local v13 = Instance.new("UICorner")
    for v14, v15 in v12 do
        v13[v14] = v15
    end
    v13.Parent = v9
    return v9
end
return function(p17)
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_16, (copy) v_u_1
    local v18 = v_u_2[(p17 or {}).Theme or "Aqua"] or v_u_2.Aqua
    local v19 = {
        ["Size"] = UDim2.fromScale(1, 1),
        ["BackgroundColor3"] = v_u_3
    }
    local v20 = Instance.new("Frame")
    local v21 = {}
    for v22, v23 in v19 do
        v20[v22] = v23
    end
    v20.Parent = nil
    v21.Frame = v20
    local v24 = {
        ["ScaleType"] = Enum.ScaleType.Slice,
        ["SliceCenter"] = Rect.new(Vector2.new(99, 99), Vector2.new(99, 99)),
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Size"] = UDim2.new(1, 120, 1, 116),
        ["Position"] = UDim2.new(0.5, 0, 0.5, 0),
        ["ImageColor3"] = Color3.fromRGB(0, 0, 0)
    }
    local v25 = Instance.new("ImageLabel")
    for v26, v27 in v24 do
        v25[v26] = v27
    end
    v25.Parent = v20
    local v28 = {
        ["CornerRadius"] = UDim.new(0, 8)
    }
    local v29 = Instance.new("UICorner")
    for v30, v31 in v28 do
        v29[v30] = v31
    end
    v29.Parent = v20
    local v32 = {
        ["BackgroundColor3"] = v18.AcrylicMain,
        ["Size"] = UDim2.fromScale(1, 1)
    }
    local v33 = Instance.new("Frame")
    for v34, v35 in v32 do
        v33[v34] = v35
    end
    v33.Parent = v20
    local v36 = {
        ["CornerRadius"] = UDim.new(0, 8)
    }
    local v37 = Instance.new("UICorner")
    for v38, v39 in v36 do
        v37[v38] = v39
    end
    v37.Parent = v33
    local v40 = {
        ["BackgroundColor3"] = v_u_3,
        ["Size"] = UDim2.fromScale(1, 1)
    }
    local v41 = Instance.new("Frame")
    for v42, v43 in v40 do
        v41[v42] = v43
    end
    v41.Parent = v20
    local v44 = {
        ["CornerRadius"] = UDim.new(0, 8)
    }
    local v45 = Instance.new("UICorner")
    for v46, v47 in v44 do
        v45[v46] = v47
    end
    v45.Parent = v41
    local v48 = {
        ["Color"] = v18.AcrylicGradient
    }
    local v49 = Instance.new("UIGradient")
    for v50, v51 in v48 do
        v49[v50] = v51
    end
    v49.Parent = v41
    v_u_16(v20, "rbxassetid://9968344105", 0.98)
    v_u_16(v20, "rbxassetid://9968344227", v18.AcrylicNoise)
    local v52 = {
        ["Size"] = UDim2.fromScale(1, 1)
    }
    local v53 = Instance.new("Frame")
    for v54, v55 in v52 do
        v53[v54] = v55
    end
    v53.Parent = v20
    local v56 = {
        ["CornerRadius"] = UDim.new(0, 8)
    }
    local v57 = Instance.new("UICorner")
    for v58, v59 in v56 do
        v57[v58] = v59
    end
    v57.Parent = v53
    local v60 = {
        ["Color"] = v18.AcrylicBorder
    }
    local v61 = Instance.new("UIStroke")
    for v62, v63 in v60 do
        v61[v62] = v63
    end
    v61.Parent = v53
    local v64 = v_u_1()
    if v64 then
        v64.Frame.Parent = v21.Frame
        v21.Model = v64.Model
        v21.AddParent = v64.AddParent
        v21.SetVisibility = v64.SetVisibility
    end
    return v21
end