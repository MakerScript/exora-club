-- Script Path: game:GetService("ReplicatedFirst").Handler.Info
-- Took 0s to decompile.
-- Executor: Madium (2.0.0)

local t = {
    GetCallerFromXPCall = function(_, arg2) --[[ GetCallerFromXPCall ]] -- line: 6
        return select(2, xpcall(arg2, function() -- line: 7
            return debug.info(2, "f")
        end))
    end
}
local v1 = nil
local v2 = nil

function t.Setup(_) -- line: 10
    -- upvalues:
    --  [1] v1 (ref)
    --  [2] t (copy)
    --  [3] v2 (ref)

    v1 = t:GetCallerFromXPCall(function() -- line: 11
        return game.____
    end)
    v2 = t:GetCallerFromXPCall(function() -- line: 12
        game:____()
    end)
end

function t.CheckCredibility(arg4) -- line: 15
    -- upvalues:
    --  [1] v1 (ref)
    --  [2] v2 (ref)

    if select(2, pcall(v1)) == select(2, pcall(v1, nil)) then
        return false
    end

    if v2 ~= arg4:GetCallerFromXPCall(function() -- line: 20
        game:____()
    end) then
        return false
    end

    return true
end

return t

-- // Function Dumper made by King.Kevin
-- // Script Path: game:GetService("ReplicatedFirst").Handler.Info

--[[
Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = game
        3 [string] = ____

====================================================================================================

Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = game
        3 [string] = ____

====================================================================================================

Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = game
        3 [string] = ____

====================================================================================================

Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = debug
        2 [string] = info
        4 [string] = f

====================================================================================================

Function Dump: Setup

Function Upvalues: Setup
        1 [function] = Unknown Name
        2 [table]:
        2 [table] table: 0xd58ad5cb1ac3fc51
                1 [function] = Setup
                2 [function] = GetCallerFromXPCall
                3 [function] = CheckCredibility
        3 [function] = Unknown Name

Function Constants: Setup
        2 [string] = GetCallerFromXPCall

====================================================================================================

Function Dump: CheckCredibility

Function Upvalues: CheckCredibility
        1 [function] = Unknown Name
        2 [function] = Unknown Name

Function Constants: CheckCredibility
        1 [string] = select
        3 [string] = pcall
        6 [string] = GetCallerFromXPCall

====================================================================================================

Function Dump: GetCallerFromXPCall

Function Upvalues: GetCallerFromXPCall

Function Constants: GetCallerFromXPCall
        1 [string] = select
        4 [string] = xpcall

====================================================================================================

Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = game
        2 [Instance] = Ugc
        3 [string] = ____

====================================================================================================

Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = game
        2 [Instance] = Ugc
        3 [string] = ____

====================================================================================================

Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = game
        2 [Instance] = Ugc
        3 [string] = ____

====================================================================================================

Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = debug
        2 [string] = info
        4 [string] = f

====================================================================================================
]]
