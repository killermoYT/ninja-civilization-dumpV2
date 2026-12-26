-- game.ReplicatedStorage.SHC.BladeSkills
-- Decompiled game.ReplicatedStorage.SHC.BladeSkills

local v_u_4 = {
    ["ACT"] = "bladeSkill",
    ["CD"] = "Blade",
    ["BIND"] = "Sword skill",
    ["skills"] = {
        ["Katana"] = {},
        ["SharkSword"] = {},
        ["Kubikiribocho"] = {},
        ["Gunbai"] = {}
    },
    ["held"] = function(p1)
        -- upvalues: (copy) v_u_4
        local v2
        if typeof(p1) == "Instance" then
            v2 = p1:GetAttribute("Equipped") or nil
        else
            v2 = nil
        end
        local v3
        if type(v2) == "string" then
            v3 = v_u_4.skills[v2] or nil
        else
            v3 = nil
        end
        if v3 and p1:GetAttribute("KatanaAway") ~= true then
            return v3, v2
        else
            return nil
        end
    end
}
return v_u_4