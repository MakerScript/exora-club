-- Script Path: game:GetService("ReplicatedFirst").Handler
-- Took 0s to decompile.
-- Executor: Madium (2.0.0)

for _ = 1, setmetatable({}, {
    __call = function(...) --[[ __call ]] -- line: 3
        return 1
    end
})((function() -- line: 3
    require(script.Info):Setup()

    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    game:GetService("UserInputService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    game:GetService("ContentProvider")
    game:GetService("HttpService")
    game:GetService("LogService")
    local Players = game:GetService("Players")
    local Chat = game:GetService("Chat")
    local TempManager_m = require(ReplicatedStorage.Storage.Modules.Dialect.TempManager)
    Chat:RegisterChatCallback(Enum.ChatCallbackType.OnCreatingChatWindow, function() -- line: 28
        return { BubbleChatEnabled = true, ClassicChatEnabled = false }
    end)

    if not Players.LocalPlayer.Character then
        Players.LocalPlayer.CharacterAdded:Wait()
    end

    local function GFXTable(t1: table) -- line: 37
        -- upvalues:
        --  [1] TempManager_m (copy)

        for _, val in next, t1 do
            for _, val_1 in next, val:GetDescendants() do
                if val_1:IsA("BasePart") and val_1.Material ~= Enum.Material.Neon then
                    table.insert(TempManager_m.GFXParts, { val_1, val_1.Material })
                end
            end
        end
    end

    local v2
    _G.CrewHighlights, v2 = false, GFXTable
    v2({ workspace.Blacklisted, workspace.Map })
end)()) do
    break
end

if nil then
    print("Protected by the HorizonAC Antidecompiler")
end

-- // Function Dumper made by King.Kevin
-- // Script Path: game:GetService("ReplicatedFirst").Handler

--[[
Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = BubbleChatEnabled
        2 [boolean] = true
        3 [string] = ClassicChatEnabled
        4 [boolean] = false
        5 [table]:
        5 [table] table: 0xa12ebdceead8003f
                1 [boolean] = true
                2 [boolean] = false

====================================================================================================

Function Dump: Unknown Name

Function Upvalues: Unknown Name

Function Constants: Unknown Name
        1 [string] = BubbleChatEnabled
        2 [boolean] = true
        3 [string] = ClassicChatEnabled
        4 [boolean] = false
        5 [table]:
        5 [table] table: 0x59f4f1f31571311c
                1 [boolean] = true
                2 [boolean] = false

====================================================================================================
]]
