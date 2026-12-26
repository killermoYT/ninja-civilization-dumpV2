-- game.ReplicatedStorage.SHC.HandSeals
-- Decompiled game.ReplicatedStorage.SHC.HandSeals

local v_u_1 = {
    ["SEAL_T"] = 0.12,
    ["ALL"] = {
        "Rat",
        "Ox",
        "Tiger",
        "Hare",
        "Dragon",
        "Snake",
        "Horse",
        "Ram",
        "Monkey",
        "Bird",
        "Dog",
        "Boar"
    }
}
local v_u_2 = {
    ["Fire"] = {
        [1] = { "Horse", "Tiger" },
        [3] = {
            "Ram",
            "Horse",
            "Snake",
            "Dragon",
            "Hare",
            "Tiger"
        },
        [5] = {
            "Rat",
            "Dog",
            "Snake",
            "Ram",
            "Ox",
            "Tiger"
        }
    },
    ["Water"] = {
        { "Ox", "Bird" },
        { "Snake", "Horse", "Bird" },
        {
            "Ox",
            "Monkey",
            "Hare",
            "Rat",
            "Boar",
            "Bird",
            "Horse",
            "Bird"
        }
    },
    ["Wind"] = {
        [2] = { "Dog", "Bird" }
    },
    ["Earth"] = {
        [1] = { "Ram", "Dog" },
        [2] = { "Boar", "Ram" },
        [4] = {
            "Dog",
            "Boar",
            "Ox",
            "Snake"
        }
    },
    ["Lightning"] = {
        [2] = { "Snake", "Hare" },
        [4] = { "Ox", "Hare", "Monkey" }
    },
    ["Senju"] = {
        [2] = { "Ram", "Snake", "Tiger" }
    },
    ["ToadSage"] = {
        [1] = {
            "Boar",
            "Dog",
            "Bird",
            "Monkey",
            "Ram"
        },
        [3] = { "Tiger", "Ram" }
    },
    ["SnakeSage"] = {
        [1] = {
            "Boar",
            "Dog",
            "Bird",
            "Monkey",
            "Ram"
        },
        [2] = { "Snake", "Ram" },
        [4] = { "Snake", "Tiger", "Ram" }
    }
}
function v_u_1.list(p3, p4)
    -- upvalues: (copy) v_u_2
    local v5
    if type(p4) == "number" and type(p3) == "string" then
        local v6 = v_u_2[p3]
        v5 = v6 and v6[p4] or nil
    else
        v5 = nil
    end
    return v5 and table.clone(v5) or nil
end
function v_u_1.windup(p7, p8, p9)
    -- upvalues: (copy) v_u_2, (copy) v_u_1
    local v10
    if type(p9) == "table" then
        v10 = p9.charge or nil
    else
        v10 = nil
    end
    local v11
    if type(p8) == "number" and type(p7) == "string" then
        local v12 = v_u_2[p7]
        v11 = v12 and v12[p8] or nil
    else
        v11 = nil
    end
    if v11 then
        if type(v10) == "number" and v10 > 0 then
            return v10
        else
            return #v11 * v_u_1.SEAL_T
        end
    else
        return v10
    end
end
local function v17(p13)
    local v14 = {}
    for v15, v16 in p13 do
        v14[v15] = v16
    end
    return v14
end
v_u_1.POSES = {
    ["Rat"] = v17({}),
    ["Ox"] = v17({}),
    ["Tiger"] = v17({}),
    ["Hare"] = v17({}),
    ["Dragon"] = v17({}),
    ["Snake"] = v17({}),
    ["Horse"] = v17({}),
    ["Ram"] = v17({}),
    ["Monkey"] = v17({}),
    ["Bird"] = v17({}),
    ["Dog"] = v17({}),
    ["Boar"] = v17({})
}
return v_u_1