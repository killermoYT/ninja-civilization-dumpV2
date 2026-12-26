-- game.ReplicatedStorage.Shared_Core.Acrylic
-- Decompiled game.ReplicatedStorage.Shared_Core.Acrylic

local v_u_2 = {
    ["AcrylicBlur"] = require(script.AcrylicBlur),
    ["CreateAcrylic"] = require(script.CreateAcrylic),
    ["AcrylicPaint"] = require(script.AcrylicPaint),
    ["init"] = function()
        -- upvalues: (copy) v_u_2
        local v_u_1 = Instance.new("DepthOfFieldEffect")
        v_u_1.FarIntensity = 0
        v_u_1.InFocusRadius = 0.1
        v_u_1.NearIntensity = 1
        function v_u_2.Enable()
            -- upvalues: (copy) v_u_1
            v_u_1.Parent = game:GetService("Lighting")
        end
        function v_u_2.Disable()
            -- upvalues: (copy) v_u_1
            v_u_1.Parent = nil
        end
        v_u_2.Enable()
    end
}
return v_u_2