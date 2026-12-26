-- game.StarterPlayer.PlayerModule.ControlModule.InputSlots
-- Decompiled game.StarterPlayer.PlayerModule.ControlModule.InputSlots

local v1 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local v_u_2 = game:GetService("StarterPlayer")
local v3 = game:GetService("Players")
local v_u_4 = game:GetService("RunService")
local v_u_5 = game:GetService("UserInputService")
local v_u_6 = require(script.Parent:WaitForChild("InputReplication"))
local v_u_7 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(v3.LocalPlayer)
local v_u_8 = v1.getUserFlag("UserPlayerScriptsPlayerControlState2") or v1.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local v_u_9 = v1.getUserFlag("UserAbilitiesUserInterfaceB")
local v_u_10 = v1.getUserFlag("UserPSUseBindToAnimation")
local v_u_11 = v_u_9 and "ControlState" or "PlayerControlState"
local v_u_12 = {}
v_u_12.__index = v_u_12
local v_u_13 = {}
local v_u_14 = {}
local v_u_15 = {}
local v_u_16 = 0
local v_u_17 = {}
local v_u_18 = {}
local v_u_19 = {}
local v_u_20 = Instance.new("BindableEvent")
local v_u_21 = 0
local v_u_22 = Instance.new("BindableEvent")
local v_u_23 = { "ButtonAssetId", "ButtonPressedAssetId", "ButtonInvalidAssetId" }
local function v_u_36()
    -- upvalues: (copy) v_u_17, (copy) v_u_13, (copy) v_u_7, (copy) v_u_23, (copy) v_u_18
    for v24 = 1, 11 do
        local v25 = v_u_17[v24]
        if v25 then
            local v26 = v_u_13[v24]
            local v_u_27
            if v26 == nil then
                v_u_27 = false
            else
                v_u_27 = v26 ~= ""
            end
            local v28 = not v_u_27 and "" or v26
            local v_u_29
            if v_u_27 then
                v_u_29 = v_u_7:GetAbilityDisplayName(v26)
                if type(v_u_29) ~= "string" or v_u_29 == "" then
                    v_u_29 = v28
                end
            else
                v_u_29 = v28
            end
            local v_u_30
            if v_u_27 then
                v_u_30 = v_u_7:GetAbilityConfig(v26)
            else
                v_u_30 = nil
            end
            local function v34(p31)
                -- upvalues: (copy) v_u_27, (ref) v_u_29, (ref) v_u_23, (copy) v_u_30
                p31.Enabled = v_u_27
                p31.DisplayName = v_u_29
                for _, v32 in v_u_23 do
                    local v33
                    if v_u_30 then
                        v33 = v_u_30[v32]
                    else
                        v33 = nil
                    end
                    p31:SetAttribute(v32, type(v33) ~= "string" and "" or v33)
                end
            end
            v34(v25)
            local v35 = v_u_18[v24]
            if v35 and v35 ~= v25 then
                v34(v35)
            end
        end
    end
end
function v_u_12.GetNumAbilitySlots()
    return 11
end
function v_u_12.GetNumOverflowSlots()
    return 3
end
function v_u_12.getOverflowScrollIndex()
    -- upvalues: (ref) v_u_21
    return v_u_21
end
function v_u_12.setOverflowScrollIndex(p37)
    -- upvalues: (ref) v_u_21, (ref) v_u_14, (copy) v_u_22
    local v38 = v_u_21
    local v39 = #v_u_14 - 3
    local v40 = math.min(v39, p37)
    v_u_21 = math.max(0, v40)
    if v_u_21 ~= v38 then
        v_u_22:Fire()
    end
end
function v_u_12.getScrollIndexChangedEvent()
    -- upvalues: (copy) v_u_22
    return v_u_22.Event
end
function v_u_12.setupSlotActions(p_u_41, p_u_42, p43)
    -- upvalues: (copy) v_u_8, (copy) v_u_10, (copy) v_u_4, (copy) v_u_7, (copy) v_u_6, (copy) v_u_13, (ref) v_u_14, (copy) v_u_5, (copy) v_u_2, (copy) v_u_15, (ref) v_u_16, (copy) v_u_12, (copy) v_u_36, (copy) v_u_20, (copy) v_u_9, (copy) v_u_11, (copy) v_u_17, (copy) v_u_18, (copy) v_u_19, (ref) v_u_21
    local function v_u_47(p44)
        -- upvalues: (ref) v_u_8, (ref) p_u_42, (copy) p_u_41
        if p44 then
            local v45
            if v_u_8 and not p_u_42 then
                v45 = script.Parent.Parent:FindFirstChild("InputContexts")
            else
                v45 = p_u_41:FindFirstChild("InputContexts")
            end
            if v45 then
                local v46 = v45:FindFirstChild("CharacterContext")
                if v46 then
                    return v46:FindFirstChild(p44 .. "Action")
                else
                    return nil
                end
            else
                return nil
            end
        else
            return nil
        end
    end
    if not v_u_8 then
        if v_u_10 then
            v_u_4:BindToAnimation(function(_)
                -- upvalues: (ref) v_u_7, (ref) v_u_6, (copy) p_u_41
                if v_u_7:isEnabled() then
                    v_u_6.FireCustomInputs(p_u_41)
                    v_u_6.SendInputToCCLCharacter(p_u_41)
                end
            end, Enum.StepFrequency.Hz60)
        else
            v_u_4:BindToSimulation(function(_)
                -- upvalues: (ref) v_u_7, (ref) v_u_6, (copy) p_u_41
                if v_u_7:isEnabled() then
                    v_u_6.FireCustomInputs(p_u_41)
                    v_u_6.SendInputToCCLCharacter(p_u_41)
                end
            end, Enum.StepFrequency.Hz60)
        end
    end
    local v_u_48 = {}
    local function v106()
        -- upvalues: (ref) v_u_13, (ref) v_u_14, (ref) v_u_7, (ref) v_u_5, (ref) v_u_2, (copy) v_u_48, (ref) v_u_15, (ref) v_u_16, (ref) v_u_12, (ref) v_u_36, (ref) v_u_20
        -- block 97
        local v49 = table.clone(v_u_13)
        local v50 = table.clone(v_u_14)
        local v51 = v_u_7:GetAbilities()
        local v52 = v_u_5.PreferredInput == Enum.PreferredInput.Touch and 7 or 11
        for v53, v54 in v_u_13 do
            for v57, v56 in v51 do
                if v56 == v54 then
                    goto l9
                end
            end
            local v57 = nil
            ::l9::
            if not v57 or v52 < v53 then
                v_u_13[v53] = nil
            end
        end
        v_u_14 = {}
        local v58 = {}
        for _, v59 in v51 do
            for v62, v61 in v_u_13 do
                if v61 == v59 then
                    goto l19
                end
            end
            local v62 = nil
            ::l19::
            if not v62 then
                table.insert(v58, v59)
            end
        end
        local v63 = v_u_2:FindFirstChild("AbilitySlotConflictFifo")
        local v64 = v63 ~= nil and v63:IsA("BoolValue")
        if v64 then
            v64 = v63.Value
        end
        local v65, v66, v67
        -- GenericForInit
v65, v66, v67 = v58, nil, nil
[internal control] = v67
-- end GenericForInit
        ::l27::
        local v68, v69
        -- GenericForNext
v68, v69 = v65(v66, [internal control])
if v68 ~= nil
[internal control] = v68
-- end GenericForNext
        ::l9::
        ::l4::
        ::l33::
        ::l44::
        for _, v70 in v58 do
            local v71 = v_u_7:GetAbilityConfig(v70)
            if v71 then
                local v72 = v71.Slot
                if tonumber(v72) == 0 then
                    local v73 = v_u_48[v70]
                    if v73 then
                        if v73 <= v52 and not v_u_13[v73] then
                            v_u_13[v73] = v70
                        else
                            local v74 = v_u_14
                            table.insert(v74, v70)
                        end
                    else
                        local v75 = -1
                        for v76 = 1, v52 do
                            if not v_u_13[v76] then
                                v75 = v76
                                break
                            end
                        end
                        if v75 == -1 then
                            local v77 = v_u_14
                            table.insert(v77, v70)
                        else
                            v_u_13[v75] = v70
                            v_u_48[v70] = v75
                        end
                    end
                end
            end
        end
        local v78 = {}
        for _, v79 in v_u_14 do
            v78[v79] = true
            if v_u_15[v79] == nil then
                v_u_16 = v_u_16 + 1
                v_u_15[v79] = v_u_16
            end
        end
        for v80 in v_u_15 do
            if not v78[v80] then
                v_u_15[v80] = nil
            end
        end
        table.sort(v_u_14, function(p81, p82)
            -- upvalues: (ref) v_u_15
            return v_u_15[p81] < v_u_15[p82]
        end)
        local v83 = v_u_14
        local v84
        if v83 == v50 then
            v84 = true
            ::l71::
            local v85 = not v84
            if v85 then
                v_u_12.setOverflowScrollIndex(#v_u_14 - 3)
            else
                v_u_12.setOverflowScrollIndex(v_u_12.getOverflowScrollIndex())
            end
            local v86 = v_u_13
            local v87
            if v86 == v49 then
                v87 = true
                ::l85::
                if not v87 or v85 then
                    v_u_36()
                    v_u_20:Fire()
                end
                return
            else
                for v88, v89 in v86 do
                    if v49[v88] ~= v89 then
                        v87 = false
                        goto l85
                    end
                end
                for v90, _ in v49 do
                    if v86[v90] == nil then
                        v87 = false
                        goto l85
                    end
                end
                v87 = true
                goto l85
            end
        else
            for v91, v92 in v83 do
                if v50[v91] ~= v92 then
                    v84 = false
                    goto l71
                end
            end
            for v93, _ in v50 do
                if v83[v93] == nil then
                    v84 = false
                    goto l71
                end
            end
            v84 = true
            goto l71
        end
        ::l5::
        goto l31
        ::l6::
        goto l5
        ::l7::
        goto l13
        ::l8::
        goto l7
        ::l10::
        local v94 = nil
        goto l33
        ::l13::
        goto l10
        ::l26::
        local v95 = v_u_7:GetAbilityConfig(v69)
        if not v95 then
            goto l27
        end
        local v96 = v95.Slot
        local v97 = tonumber(v96)
        if v97 > 0 then
            goto l29
        end
        goto l27
        -- block 27
        goto l70
        ::l28::
        goto l30
        ::l29::
        local v98 = v_u_13[v97]
        local v99, v100, v101
        -- GenericForInit
v99, v100, v101 = v49, nil, nil
[internal control] = v101
-- end GenericForInit
        ::l31::
        local v102
        -- GenericForNext
v94, v102 = v99(v100, [internal control])
if v94 ~= nil
[internal control] = v94
-- end GenericForNext
        ::l30::
        if v102 ~= v69 then
            goto l31
        end
        ::l33::
        local v103 = not v94
        if v103 then
            v103 = not table.find(v50, v69)
        end
        if v97 <= v52 and not v98 then
            v_u_13[v97] = v69
        elseif v97 <= v52 and (v64 and v103) then
            local v104 = v_u_14
            table.insert(v104, v98)
            v_u_13[v97] = v69
        else
            local v105 = v_u_14
            table.insert(v105, v69)
        end
        goto l27
        ::l31::
        goto l26
        ::l70::
        goto l93
        -- block 72
        goto l9
        -- block 73
        goto l8
        -- block 75
        goto l6
        ::l93::
        goto l28
    end
    v_u_7:GetAbilitiesChangedSignal():Connect(v106)
    v_u_5:GetPropertyChangedSignal("PreferredInput"):Connect(v106)
    v106()
    local v_u_107 = {}
    local function v_u_109()
        -- upvalues: (ref) v_u_7, (copy) v_u_107, (ref) v_u_36
        for _, v108 in v_u_7:GetAbilities() do
            if not v_u_107[v108] then
                v_u_107[v108] = v_u_7:GetAbilityDisplayNameChangedSignal(v108):Connect(v_u_36)
            end
        end
    end
    v_u_7:GetAbilitiesChangedSignal():Connect(function()
        -- upvalues: (copy) v_u_109, (ref) v_u_36
        v_u_109()
        v_u_36()
    end)
    v_u_109()
    local function v_u_115(p110, p111, p112)
        -- upvalues: (ref) v_u_9, (ref) v_u_11
        local v113 = p110.Character
        if v113 then
            local v114
            if v_u_9 then
                v114 = v113:FindFirstChildOfClass(v_u_11)
            else
                v114 = v113:FindFirstChild(v_u_11)
            end
            if v114 then
                v114:UpdateFields({
                    [p111] = p112
                })
            end
        else
            return
        end
    end
    local v_u_116 = {}
    local v_u_117 = {}
    local v_u_118 = {}
    local v_u_119 = 0
    local function v_u_150()
        -- upvalues: (ref) v_u_119, (copy) v_u_118, (ref) v_u_8, (ref) p_u_42, (copy) p_u_41, (ref) v_u_17, (ref) v_u_18, (copy) v_u_116, (ref) v_u_13, (copy) v_u_115, (copy) v_u_47, (ref) v_u_36, (ref) v_u_19, (copy) v_u_117, (ref) v_u_14, (ref) v_u_21, (ref) v_u_20
        v_u_119 = v_u_119 + 1
        local v120 = v_u_119
        for _, v121 in v_u_118 do
            v121:Disconnect()
        end
        local v122 = v_u_118
        table.clear(v122)
        local v123
        if v_u_8 and not p_u_42 then
            v123 = script.Parent.Parent:WaitForChild("InputContexts", (1 / 0))
        else
            v123 = p_u_41:WaitForChild("InputContexts", (1 / 0))
        end
        local v124 = v123:WaitForChild("CharacterContext")
        if v120 == v_u_119 then
            local v125 = script.Parent.Parent:FindFirstChild("InputContexts")
            if v125 then
                v125 = v125:FindFirstChild("CharacterContext")
            end
            for v_u_126 = 1, 11 do
                local v127 = v124:WaitForChild("AbilityAction" .. tostring(v_u_126))
                if v120 ~= v_u_119 then
                    return
                end
                v_u_17[v_u_126] = v127
                local v128 = v_u_18
                local v129
                if v125 then
                    v129 = v125:FindFirstChild("AbilityAction" .. tostring(v_u_126))
                else
                    v129 = nil
                end
                v128[v_u_126] = v129
                local v130 = v_u_118
                local v131 = v127.StateChanged
                local function v139(p132)
                    -- upvalues: (ref) v_u_116, (copy) v_u_126, (ref) v_u_13, (ref) v_u_8, (ref) v_u_115, (ref) p_u_41, (ref) v_u_47
                    local v133 = v_u_116
                    local v134 = v_u_126
                    local v135 = v_u_13[v_u_126]
                    if p132 then
                        v133[v134] = v135
                    else
                        local v136 = v133[v134]
                        v133[v134] = nil
                        if v136 ~= nil then
                            v135 = v136
                        end
                    end
                    if v_u_8 then
                        if v135 ~= nil and v135 ~= "" then
                            v_u_115(p_u_41, v135, p132)
                            return
                        end
                    else
                        local v137 = v_u_47(v135)
                        local v138 = v137 and v137:FindFirstChild("ScriptableBinding")
                        if v138 then
                            v138:Fire(p132)
                        end
                    end
                end
                table.insert(v130, v131:Connect(v139))
            end
            v_u_36()
            if v_u_8 then
                for v_u_140 = 1, 3 do
                    local v141 = v124:WaitForChild("OverflowAction" .. tostring(v_u_140))
                    if v120 ~= v_u_119 then
                        return
                    end
                    v_u_19[v_u_140] = v141
                    local v142 = v_u_118
                    local v143 = v141.StateChanged
                    local function v149(p144)
                        -- upvalues: (ref) v_u_117, (copy) v_u_140, (ref) v_u_14, (ref) v_u_21, (ref) v_u_115, (ref) p_u_41
                        local v145 = v_u_117
                        local v146 = v_u_140
                        local v147 = v_u_14[v_u_140 + v_u_21]
                        if p144 then
                            v145[v146] = v147
                        else
                            local v148 = v145[v146]
                            v145[v146] = nil
                            if v148 ~= nil then
                                v147 = v148
                            end
                        end
                        if v147 ~= nil and v147 ~= "" then
                            v_u_115(p_u_41, v147, p144)
                        end
                    end
                    table.insert(v142, v143:Connect(v149))
                end
            end
            v_u_20:Fire()
        end
    end
    task.spawn(v_u_150)
    if p43 then
        p43:subscribe("SERVER_AUTHORITY_CHANGED"):Connect(function(p151)
            -- upvalues: (ref) p_u_42, (copy) v_u_150
            if p151 ~= p_u_42 then
                p_u_42 = p151
                task.spawn(v_u_150)
            end
        end)
    end
end
function v_u_12.GetSlotMapChangedSignal()
    -- upvalues: (copy) v_u_20
    return v_u_20.Event
end
function v_u_12.GetSlotMap()
    -- upvalues: (copy) v_u_13
    return v_u_13
end
function v_u_12.GetAbilitiesInOverflow()
    -- upvalues: (ref) v_u_14
    return v_u_14
end
function v_u_12.GetActionInSlot(p152)
    -- upvalues: (copy) v_u_17
    return v_u_17[p152]
end
function v_u_12.GetOverflowAction(p153)
    -- upvalues: (copy) v_u_19
    return v_u_19[p153]
end
return v_u_12