-- game.ReplicatedStorage.Shared_Core.Acrylic.CreateAcrylic
-- Decompiled game.ReplicatedStorage.Shared_Core.Acrylic.CreateAcrylic

return function()
    local v1 = Instance.new("Part")
    v1.Name = "Body"
    v1.Color = Color3.new(0, 0, 0)
    v1.Material = Enum.Material.Glass
    v1.Size = Vector3.new(1, 1, 0)
    v1.Anchored = true
    v1.CanCollide = false
    v1.Locked = true
    v1.CastShadow = false
    v1.Transparency = 0.98
    local v2 = Instance.new("SpecialMesh")
    v2.Name = "Mesh"
    v2.MeshType = Enum.MeshType.Brick
    v2.Offset = Vector3.new(0, 0, -0.000001)
    v2.Parent = v1
    return v1
end