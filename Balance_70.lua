-- game.ReplicatedStorage.SHC.Balance
-- Decompiled game.ReplicatedStorage.SHC.Balance

local v_u_1 = {
    ["weak1"] = {},
    ["weak2"] = {},
    ["weak3"] = {},
    ["strong"] = {}
}
local v_u_2 = {
    "damage",
    "dps",
    "ashDps",
    "flingDamage",
    "finish",
    "endDamage",
    "tickDamage"
}
local v_u_3 = {
    "stun",
    "stunCap",
    "hold",
    "pin",
    "root",
    "bind",
    "silence"
}
local v_u_4 = {
    { "Fire", 2, "weak1" },
    { "Fire", 4, "weak1" },
    { "Water", 1, "weak1" },
    { "Wind", 1, "weak1" },
    { "Earth", 1, "weak1" },
    { "Earth", 2, "weak1" },
    { "Earth", 3, "weak1" },
    { "Clan:Aburame", "Bug Swarm", "weak1" },
    { "Clan:Aburame", "Kikaichu", "weak1" },
    {
        "Clan:Aburame",
        "Bug Clone",
        "weak1",
        ["also"] = { "punch" }
    },
    { "Clan:Akimichi", "Super Arm Hammer", "weak1" },
    { "Clan:Inuzuka", "Tunneling Fang", "weak1" },
    { "Clan:Inuzuka", "Four Legs Technique", "weak1" },
    { "Clan:Nara", "Shadow Possession", "weak1" },
    { "Clan:Nara", "Shadow Strangle", "weak1" },
    { "Clan:Nara", "Shadow Spikes Field", "weak1" },
    { "Clan:Akimichi", "Butterfly Mode", "weak1" },
    { "Clan:Akimichi", "Human Boulder", "weak1" },
    {
        "Clan:Inuzuka",
        "Fang Over Fang",
        "weak1",
        ["also"] = { "hit", "dogHit" }
    },
    { "Fire", 10, "weak2" },
    { "Water", 5, "weak2" },
    {
        "Water",
        6,
        "weak2",
        ["also"] = { "punch" }
    },
    { "Water", 7, "weak2" },
    { "Water", 9, "weak2" },
    { "Lightning", 2, "weak2" },
    { "Lightning", 3, "weak2" },
    { "Lightning", 5, "weak2" },
    { "Lightning", 7, "weak2" },
    {
        "Lightning",
        8,
        "weak2",
        ["also"] = { "touch" }
    },
    { "Lightning", 9, "weak2" },
    { "Lightning", 10, "weak2" },
    { "Wind", 5, "weak2" },
    { "Wind", 6, "weak2" },
    { "Wind", 8, "weak2" },
    { "Wind", 9, "weak2" },
    {
        "Earth",
        5,
        "weak2",
        ["also"] = { "hit" }
    },
    { "Earth", 7, "weak2" },
    { "Earth", 8, "weak2" },
    { "Earth", 9, "weak2" },
    { "Earth", 10, "weak2" },
    {
        "Clan:Uzumaki",
        "Uzumaki Barrage",
        "weak2",
        ["also"] = { "kick", "heel" }
    },
    { "Clan:Uzumaki", "Chain Barrier", "weak2" },
    { "Eye", "Rotation", "weak2" },
    { "Fire", 1, "weak3" },
    { "Fire", 5, "weak3" },
    {
        "Fire",
        9,
        "weak3",
        ["also"] = { "touch" }
    },
    { "Water", 3, "weak3" },
    {
        "Water",
        4,
        "weak3",
        ["also"] = { "bite" }
    },
    { "Water", 8, "weak3" },
    { "Water", 10, "weak3" },
    { "Lightning", 4, "weak3" },
    { "Wind", 4, "weak3" },
    {
        "Wind",
        7,
        "weak3",
        ["also"] = { "tick" }
    },
    {
        "Earth",
        6,
        "weak3",
        ["also"] = { "slam" }
    },
    { "Clan:Uzumaki", "Sealing Chains", "weak3" },
    { "Eye", "BodyFlicker", "weak3" },
    { "Eye", "Palms64", "weak3" },
    {
        "Eye",
        "Meteor",
        "strong",
        ["also"] = { "edge" }
    },
    { "Eye", "Devastation", "strong" }
}
local v_u_5 = {
    ["Hyuga"] = {},
    ["Inuzuka"] = {},
    ["Akimichi"] = {},
    ["Nara"] = {},
    ["Aburame"] = {},
    ["Uzumaki"] = {}
}
return function(p6)
    -- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_5
    local v_u_7 = {}
    local function v29(p_u_8, p9, p10, p11)
        -- upvalues: (copy) v_u_7, (ref) v_u_1, (ref) v_u_2, (ref) v_u_3
        if type(p_u_8) == "table" then
            if not v_u_7[p_u_8] then
                v_u_7[p_u_8] = true
                local v12 = v_u_1[p9]
                local function v19(p13, p14)
                    -- upvalues: (copy) p_u_8
                    for _, v15 in p13 do
                        local v16 = p_u_8[v15]
                        if type(v16) == "number" and v16 > 0 then
                            local v17 = p_u_8
                            local v18 = v16 * p14 * 10 + 0.5
                            v17[v15] = math.floor(v18) / 10
                        end
                    end
                end
                v19(v_u_2, v12.dmg)
                if p10 then
                    v19(p10, v12.dmg)
                end
                if v12.ctl ~= 1 then
                    for _, v20 in v_u_3 do
                        local v21 = p_u_8[v20]
                        if type(v21) == "number" and v21 > 0 then
                            local v22 = v21 * v12.ctl * 100 + 0.5
                            p_u_8[v20] = math.floor(v22) / 100
                        end
                    end
                end
                local v23 = p_u_8.cooldown
                if type(v23) == "number" and p_u_8.cooldown > 0 then
                    local v24 = p_u_8.cooldown * v12.cd * 1 + 0.5
                    local v25 = math.floor(v24) / 1
                    p_u_8.cooldown = math.max(1, v25)
                end
                local v26 = p_u_8.chakra
                if type(v26) == "number" and p_u_8.chakra > 0 then
                    local v27 = p_u_8.chakra * v12.cd * 1 + 0.5
                    local v28 = math.floor(v27) / 1
                    p_u_8.chakra = math.max(1, v28)
                end
            end
        else
            warn("[SHC] Balance: no move " .. p11)
            return
        end
    end
    for _, v30 in v_u_4 do
        local v31 = v30[1]
        local v32 = v30[2]
        local v33 = v30[3]
        local v34 = nil
        if v31 == "Eye" then
            v34 = p6.EyePowers
            if v34 then
                v34 = p6.EyePowers[v32]
            end
        elseif string.sub(v31, 1, 5) == "Clan:" then
            for _, v35 in p6.ClanJutsu and (p6.ClanJutsu[string.sub(v31, 6)] or {}) or {} do
                if v35.name == v32 then
                    v34 = v35
                    break
                end
            end
        else
            v34 = p6.Jutsu and p6.Jutsu[v31]
            if v34 then
                v34 = p6.Jutsu[v31][v32]
            end
        end
        v29(v34, v33, v30.also, v31 .. " " .. tostring(v32))
    end
    local v36 = p6.Susanoo
    local v37 = v_u_1.strong
    if type(v36) == "table" then
        for _, v38 in v36.sword or {} do
            local v39 = v38.damage
            if type(v39) == "number" then
                local v40 = v38.damage * v37.dmg * 10 + 0.5
                v38.damage = math.floor(v40) / 10
            end
        end
        local v41 = v36.disc
        if type(v41) == "table" then
            local v42 = v41.damage
            if type(v42) == "number" then
                local v43 = v41.damage * v37.dmg * 10 + 0.5
                v41.damage = math.floor(v43) / 10
            end
            local v44 = v41.stun
            if type(v44) == "number" then
                local v45 = v41.stun * v37.ctl * 100 + 0.5
                v41.stun = math.floor(v45) / 100
            end
        end
    end
    for v46, v47 in v_u_5 do
        local v48 = p6.Clans
        if v48 then
            v48 = p6.Clans[v46]
        end
        if v48 then
            for v49, v50 in v47 do
                v48[v49] = v50
            end
        else
            warn("[SHC] Balance: no clan " .. v46)
        end
    end
end