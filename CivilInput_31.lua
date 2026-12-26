-- game.ReplicatedStorage.SHC.CivilInput
-- Decompiled game.ReplicatedStorage.SHC.CivilInput

local v_u_1 = game:GetService("UserInputService")
local v_u_2 = game:GetService("Players")
local v_u_3 = {}
local v_u_4 = game:GetService("RunService"):IsStudio()
v_u_3.order = {
    "Jutsu 1",
    "Jutsu 2",
    "Jutsu 3",
    "Jutsu 4",
    "Punch",
    "Block",
    "Dash",
    "Sprint",
    "Eye",
    "Mode",
    "Charge chakra",
    "Item prev",
    "Item next",
    "Drop",
    "Menu",
    "Flight",
    "Rise",
    "Sink",
    "Shift lock",
    "Team kill",
    "Paths",
    "Profile",
    "Settings",
    "Slot 5",
    "Slot 6",
    "Slot 7",
    "Slot 8",
    "Slot 9",
    "Slot 10",
    "Sword skill"
}
local v_u_5 = {
    ["Keyboard"] = {
        ["Jutsu 1"] = "One",
        ["Jutsu 2"] = "Two",
        ["Jutsu 3"] = "Three",
        ["Jutsu 4"] = "Four",
        ["Punch"] = "MouseButton1",
        ["Block"] = "F",
        ["Dash"] = "Q",
        ["Sprint"] = "LeftShift",
        ["Eye"] = "E",
        ["Mode"] = "T",
        ["Charge chakra"] = "C",
        ["Item prev"] = "LeftBracket",
        ["Item next"] = "RightBracket",
        ["Drop"] = "G",
        ["Flight"] = "M",
        ["Rise"] = "Space",
        ["Sink"] = "LeftControl",
        ["Shift lock"] = "LeftAlt",
        ["Paths"] = "R",
        ["Profile"] = "V",
        ["Settings"] = "N",
        ["Slot 5"] = "Five",
        ["Slot 6"] = "Six",
        ["Slot 7"] = "Seven",
        ["Slot 8"] = "Eight",
        ["Slot 9"] = "Nine",
        ["Slot 10"] = "Zero",
        ["Sword skill"] = "B"
    },
    ["Controller"] = {
        ["Jutsu 1"] = "ButtonX",
        ["Jutsu 2"] = "ButtonY",
        ["Jutsu 3"] = "ButtonB",
        ["Jutsu 4"] = "ButtonR1",
        ["Punch"] = "ButtonR2",
        ["Block"] = "ButtonL1",
        ["Dash"] = "ButtonL2",
        ["Sprint"] = "ButtonL3",
        ["Eye"] = "ButtonSelect",
        ["Charge chakra"] = "ButtonR3",
        ["Item prev"] = "DPadLeft",
        ["Item next"] = "DPadRight",
        ["Drop"] = "DPadDown",
        ["Menu"] = "DPadUp",
        ["Rise"] = "ButtonA",
        ["Sink"] = "ButtonL1"
    }
}
local v_u_6 = {}
local v_u_7 = {}
local v_u_8 = {}
function v_u_3.reset(p9)
    -- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_8
    local v10 = {}
    for v11, v12 in v_u_3.order do
        v10[v11] = v_u_5[p9][v12] or "Unknown"
    end
    v_u_8[p9] = v10
end
v_u_3.reset("Keyboard")
v_u_3.reset("Controller")
function v_u_3.key(p13, p14)
    -- upvalues: (copy) v_u_8, (copy) v_u_3
    local v15 = v_u_8[p14 or "Keyboard"]
    local v16 = table.find(v_u_3.order, p13)
    return v15 and (v16 and v15[v16]) or nil
end
function v_u_3.set(p17, p18, p19)
    -- upvalues: (copy) v_u_8, (copy) v_u_3, (copy) v_u_7, (copy) v_u_6
    local v20 = v_u_8[p18]
    local v21
    if v20 then
        v21 = table.find(v_u_3.order, p17)
    else
        v21 = v20
    end
    if not v21 or (type(p19) ~= "string" or v_u_7[p19]) then
        return false
    end
    if p19 ~= "Unknown" then
        local v22 = v_u_6[p17] == true
        for v23, v24 in v20 do
            if v23 ~= v21 and v24 == p19 and v_u_6[v_u_3.order[v23]] == true == v22 then
                v20[v23] = v20[v21]
            end
        end
    end
    v20[v21] = p19
    return true
end
function v_u_3.isPad(p25)
    -- upvalues: (copy) v_u_4
    local v26
    if p25 then
        v26 = p25.UserInputType
    else
        v26 = p25
    end
    if typeof(v26) ~= "EnumItem" then
        return false
    end
    if v26.Name:find("^Gamepad") then
        return true
    end
    if not v_u_4 or v26 ~= Enum.UserInputType.Keyboard then
        return false
    end
    local v27 = p25.KeyCode
    local v28
    if typeof(v27) == "EnumItem" then
        local v29 = v27.Name
        if type(v29) == "string" then
            v28 = v29:find("^Button") ~= nil and true or v29:find("^DPad") ~= nil
        else
            v28 = false
        end
    else
        v28 = false
    end
    return v28
end
function v_u_3.read(p30)
    -- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_8, (copy) v_u_6
    local v31 = p30.UserInputType.Name
    local v32 = v_u_3.isPad(p30) and "Controller" or "Keyboard"
    local v33 = v31:find("MouseButton") and v31 and v31 or p30.KeyCode.Name
    if v33 ~= "Unknown" and not v_u_7[v33] then
        local v34 = nil
        for v35, v36 in v_u_8[v32] do
            if v36 == v33 then
                local v37 = v_u_3.order[v35]
                if not v_u_6[v37] then
                    return v37, v32, v33
                end
                v34 = v34 or v37
            end
        end
        return v34, v32, v33
    end
end
local v38 = {
    "One",
    "Two",
    "Three",
    "Four",
    "Five",
    "Six",
    "Seven",
    "Eight",
    "Nine",
    "Zero"
}
local v_u_39 = {}
local v_u_40 = {}
for v41, v42 in v38 do
    local v43 = v41 % 10
    v_u_39[v42] = tostring(v43)
end
function v_u_3.show(p44)
    -- upvalues: (copy) v_u_39
    if type(p44) ~= "string" then
        return v_u_39.Unknown
    end
    local v45 = v_u_39[p44]
    if v45 then
        p44 = v45
    elseif p44:find("^Button") then
        p44 = p44:sub(7) or p44
    end
    return p44
end
local v_u_46 = {
    ["Unknown"] = "",
    ["MouseButton1"] = "M1",
    ["MouseButton2"] = "M2",
    ["MouseButton3"] = "M3",
    ["LeftShift"] = "LSh",
    ["RightShift"] = "RSh",
    ["LeftControl"] = "LCt",
    ["RightControl"] = "RCt",
    ["LeftAlt"] = "LAlt",
    ["RightAlt"] = "RAlt",
    ["Space"] = "Spc",
    ["Backspace"] = "Bksp",
    ["Return"] = "Ent",
    ["LeftBracket"] = "[",
    ["RightBracket"] = "]",
    ["Semicolon"] = ";",
    ["Quote"] = "\'",
    ["Comma"] = ",",
    ["Period"] = ".",
    ["Slash"] = "/",
    ["BackSlash"] = "\\",
    ["Minus"] = "-",
    ["Equals"] = "=",
    ["Backquote"] = "`",
    ["CapsLock"] = "Caps",
    ["ButtonA"] = "A",
    ["ButtonB"] = "B",
    ["ButtonX"] = "X",
    ["ButtonY"] = "Y",
    ["ButtonL1"] = "LB",
    ["ButtonR1"] = "RB",
    ["ButtonL2"] = "LT",
    ["ButtonR2"] = "RT",
    ["ButtonL3"] = "LS",
    ["ButtonR3"] = "RS",
    ["ButtonSelect"] = "View",
    ["ButtonStart"] = "Menu",
    ["Thumbstick1"] = "LS",
    ["Thumbstick2"] = "RS",
    ["DPadUp"] = "Up",
    ["DPadDown"] = "Down",
    ["DPadLeft"] = "Left",
    ["DPadRight"] = "Right"
}
for v47, v48 in v38 do
    local v49 = v47 % 10
    v_u_46[v48] = tostring(v49)
end
function v_u_3.short(p50)
    -- upvalues: (copy) v_u_46
    if type(p50) ~= "string" then
        return ""
    end
    if v_u_46[p50] then
        return v_u_46[p50]
    end
    if p50:find("^Button") then
        return p50:sub(7)
    end
    if #p50 > 4 then
        p50 = p50:sub(1, 4) or p50
    end
    return p50
end
function v_u_3.label(p51, p52)
    -- upvalues: (copy) v_u_3
    return v_u_3.short(v_u_3.key(p51, p52) or "Unknown")
end
local v_u_53 = {}
local function v_u_58(p_u_54)
    -- upvalues: (copy) v_u_53
    if type(p_u_54) ~= "string" or (p_u_54 == "Unknown" or p_u_54:find("^MouseButton")) then
        return nil
    end
    local v55 = v_u_53[p_u_54]
    if v55 == nil then
        local v56, v57 = pcall(function()
            -- upvalues: (copy) p_u_54
            return Enum.KeyCode[p_u_54]
        end)
        v55 = v56 and v57 and v57 or false
        v_u_53[p_u_54] = v55
    end
    return v55 or nil
end
v_u_3.keyCode = v_u_58
function v_u_3.glyph(p59)
    -- upvalues: (copy) v_u_58, (copy) v_u_3, (copy) v_u_1
    local v_u_60 = v_u_58(v_u_3.key(p59, "Controller"))
    if not v_u_60 then
        return ""
    end
    local function v61()
        -- upvalues: (ref) v_u_1, (copy) v_u_60
        return v_u_1:GetImageForKeyCode(v_u_60)
    end
    local v62, v63 = pcall(v61)
    return (not v62 or (type(v63) ~= "string" or not v63)) and "" or v63
end
function v_u_3.padLockTap()
    -- upvalues: (copy) v_u_3
    local v64 = v_u_3.key("Shift lock", "Controller")
    local v65 = v_u_3.key("Charge chakra", "Controller")
    local v66
    if (v64 == nil or v64 == "Unknown") and v65 ~= nil then
        v66 = v65 ~= "Unknown"
    else
        v66 = false
    end
    return v66
end
function v_u_3.down(p67)
    -- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_58, (copy) v_u_4
    local v_u_68 = v_u_3.key(p67, "Keyboard")
    if v_u_68 and v_u_68:find("^MouseButton") then
        local v69, v70 = pcall(function()
            -- upvalues: (copy) v_u_68
            return Enum.UserInputType[v_u_68]
        end)
        if v69 and v_u_1:IsMouseButtonPressed(v70) then
            return true
        end
    else
        local v71 = v_u_58(v_u_68)
        if v71 and v_u_1:IsKeyDown(v71) then
            return true
        end
    end
    local v_u_72 = v_u_58(v_u_3.key(p67, "Controller"))
    if v_u_72 then
        for _, v73 in v_u_1:GetConnectedGamepads() do
            if v_u_1:IsGamepadButtonDown(v73, v_u_72) then
                return true
            end
        end
        if v_u_4 then
            local function v74()
                -- upvalues: (ref) v_u_1, (copy) v_u_72
                return v_u_1:IsKeyDown(v_u_72)
            end
            local v75, v76 = pcall(v74)
            if v75 and v76 then
                return true
            end
        end
    end
    return false
end
function v_u_3.device()
    -- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_40, (copy) v_u_1
    if v_u_4 then
        local v77 = v_u_2.LocalPlayer
        if v77 then
            v77 = v77:GetAttribute("SHC_ForceInput")
        end
        if v_u_40[v77] then
            return v77
        end
    end
    local v78 = v_u_1.PreferredInput
    return v78 == Enum.PreferredInput.Gamepad and "Controller" or (v78 == Enum.PreferredInput.Touch and "Touch" or "Keyboard")
end
return v_u_3