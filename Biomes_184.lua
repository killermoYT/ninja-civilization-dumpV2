-- game.ReplicatedStorage.SHC.Biomes
-- Decompiled game.ReplicatedStorage.SHC.Biomes

local v_u_19 = {
    ["halfWidth"] = 9216,
    ["halfDepth"] = 7680,
    ["rowDepth"] = 256,
    ["seamSlope"] = -0.1,
    ["north"] = { "Sand", "Grasslands", "Snow" },
    ["south"] = { "Snow", "Sand", "Grasslands" },
    ["edges"] = function(p1, p2)
        -- upvalues: (copy) v_u_19
        local v3 = p1 / v_u_19.rowDepth
        local v4 = math.floor(v3) * v_u_19.rowDepth
        local v5 = (p1 - v4) / v_u_19.rowDepth
        local v6, v7
        if p2 then
            local v8 = v4 / 1960
            v6 = math.sin(v8) * 380 + -4608
            local v9 = v4 / 1750
            v7 = math.sin(v9) * 460 + 2550
        else
            local v10 = v4 / 1920
            v6 = math.sin(v10) * 390 + -512
            local v11 = v4 / 1540
            v7 = math.sin(v11) * 420 + 4096
        end
        local v12 = v4 + v_u_19.rowDepth
        local v13, v14
        if p2 then
            local v15 = v12 / 1960
            v13 = math.sin(v15) * 380 + -4608
            local v16 = v12 / 1750
            v14 = math.sin(v16) * 460 + 2550
        else
            local v17 = v12 / 1920
            v13 = math.sin(v17) * 390 + -512
            local v18 = v12 / 1540
            v14 = math.sin(v18) * 420 + 4096
        end
        return v6 + (v13 - v6) * v5, v7 + (v14 - v7) * v5
    end
}
local v_u_20 = nil
function v_u_19.at(p21)
    -- upvalues: (ref) v_u_20, (copy) v_u_19
    local v22 = workspace:FindFirstChild("SHC_World")
    local v23
    if v22 == nil then
        v23 = false
    else
        v23 = v22:GetAttribute("Layout") == "Naruto"
    end
    if v23 then
        v_u_20 = v_u_20 or require(script.Parent:WaitForChild("NarutoLands"))
        return v_u_20.biomeAt(p21.X, p21.Z)
    end
    local v24 = p21.Z - v_u_19.seamSlope * p21.X
    local v25 = v24 < 0
    local v26, v27 = v_u_19.edges(v24, v25)
    return (v25 and v_u_19.north or v_u_19.south)[p21.X < v26 and 1 or (p21.X < v27 and 2 or 3)]
end
function v_u_19.isDesert(p28)
    -- upvalues: (copy) v_u_19
    return v_u_19.at(p28) == "Sand"
end
v_u_19.trees = {}
function v_u_19.treeAt(p29)
    -- upvalues: (copy) v_u_19, (ref) v_u_20
    if v_u_19.at(p29) == "Snow" then
        return "snow-pine"
    end
    local v30 = workspace:FindFirstChild("SHC_World")
    local v31
    if v30 == nil then
        v31 = false
    else
        v31 = v30:GetAttribute("Layout") == "Naruto"
    end
    return v31 and v_u_20 and (v_u_19.trees[v_u_20.zoneAt(p29.X, p29.Z) or ""] or "grassland-tree") or "grassland-tree"
end
return v_u_19