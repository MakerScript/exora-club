-- Script Path: game:GetService("Players").bearcomradio2.PlayerGui.Framework
-- Took 1.03s to decompile.
-- Executor: Madium (2.0.0)

local ContextActionService = game:GetService("ContextActionService")
game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local GroupService = game:GetService("GroupService")
game:GetService("TextService")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local MainGameEvent = ReplicatedStorage.GameRemotes.MainGameEvent
local CurrentCamera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character
local _ = Players.LocalPlayer
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
local MainScreenGui = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainScreenGui")
local BodyEffects = Character:WaitForChild("BodyEffects")
local mouse = LocalPlayer:GetMouse()
Character:WaitForChild("Humanoid")
Character:WaitForChild("FULLY_LOADED_CHAR", math.huge)
local MainModule_m = require(ReplicatedStorage.MainModule)
local Info_m = require(ReplicatedStorage.Info)
local GunHandler_m = require(ReplicatedStorage.Modules.GunHandler)
local Keybinds_m = require(ReplicatedStorage.Modules.Keybinds)
Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.ClientAnimations.Sprint)
local animationTrack_1 = Character.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage.ClientAnimations.SmallGunAim
)
local animationTrack_2 = Character.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage.ClientAnimations.SmallGunAimShot
)
local animationTrack_3 = Character.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage.ClientAnimations.SmallGunShot
)
local animationTrack_4 = Character.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage.ClientAnimations.Stomp
)
local animationTrack_5 = Character.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage.ClientAnimations.Crouching
)
LocalPlayer.CameraMaxZoomDistance = 25
BorderColor = {
    Color3.new(1, 0.690196, 0.882353),
    ColorSequence.new(Color3.new(1, 0.690196, 0.882353), Color3.new(1, 0.929412, 0.964706))
}
MainScreenGui.Enabled = true

if _G.GUN_COMBAT_TOGGLE == nil then
    _G.GUN_COMBAT_TOGGLE = false
end

_G.Reduce_Lag = false
_G.WalletDropConnections = false
_G.AutoSprint = _G.AutoSprint or false
local UpdateServerList = ReplicatedStorage:FindFirstChild("UpdateServerList")
local JoinServer = ReplicatedStorage:FindFirstChild("JoinServer")
local ScrollingFrame = MainScreenGui:FindFirstChild("ServerVCJoin"):FindFirstChild("ScrollingFrame")
local Template = ScrollingFrame:FindFirstChild("Template")
Template.Visible = false
UpdateServerList.OnClientEvent:Connect(function(arguments) -- line: 69
    -- upvalues:
    --  [1] ScrollingFrame (copy)
    --  [2] Template (copy)
    --  [3] JoinServer (copy)

    for _, child in ipairs(ScrollingFrame:GetChildren()) do
        if child:IsA("Frame") and child ~= Template then
            child:Destroy()
        end
    end

    for _, val in ipairs(arguments) do
        local v2 = Template:Clone()
        v2.Visible = true
        v2.Parent = ScrollingFrame
        v2.TextLabel.Text = val.PlayerCount .. " Players"
        v2.Join.MouseButton1Click:Connect(function() -- line: 83
            -- upvalues:
            --  [1] JoinServer (ref)
            --  [2] val (copy)

            JoinServer:FireServer(val.ID)
        end)
    end
end)
local LocalPlayer_2 = Players.LocalPlayer
mouse.TargetFilter = workspace:WaitForChild("Ignored"):WaitForChild("Siren"):WaitForChild("Radius")
CurrentCamera.CameraType = Enum.CameraType.Custom
task.spawn(function() -- line: 93
    -- upvalues:
    --  [1] Character (copy)
    --  [2] CurrentCamera (copy)

    repeat
        task.wait()
    until Character:WaitForChild("Humanoid")

    CurrentCamera.CameraSubject = Character.Humanoid
end)

function changefunc() -- line: 102
    local t_1 = { functions = {}, connect = nil }
    local v3 = nil

    function t_1.connect(_, arg3) -- line: 106
        -- upvalues:
        --  [1] v3 (ref)

        table.insert(v3.functions, arg3)
    end

    v3 = t_1
    local Time = nil

    function v3.updatechanges(_, arg5) -- line: 111
        -- upvalues:
        --  [1] v3 (ref)
        --  [2] Time (ref)

        local v9
        local v5, v6, v7 = pairs(v3.functions)

        while true do
            local v8
            v8, v9 = v5(v6, v7)

            if not v8 then
                break
            end

            v7 = v8
            spawn(function() -- line: 121
                -- upvalues:
                --  [1] v9 (copy)
                --  [2] arg5 (copy)
                --  [3] Time (ref)

                v9(arg5.Press, arg5.Time, Time)
            end)
        end

        Time = arg5.Time
    end

    return v3
end

local t_2 = {}
local t_3 = {}

function t_2.__index(_, arg7) -- line: 131
    -- upvalues:
    --  [1] t_3 (copy)

    if getmetatable(t_3)[arg7] == nil then
        t_3[arg7] = {}
    end

    return getmetatable(t_3)[arg7]
end

function t_2.__newindex(_, arg9, arg10) -- line: 137
    -- upvalues:
    --  [1] t_3 (copy)

    if getmetatable(t_3)[arg9] == nil then
        getmetatable(t_3)[arg9] = { val = arg10, changed = changefunc() }

        return
    end

    getmetatable(t_3)[arg9].val = arg10
    getmetatable(t_3)[arg9].changed:updatechanges(arg10)
end

setmetatable(t_3, t_2)

local function dispatchKey(arg11, arg12) -- line: 153
    -- upvalues:
    --  [1] Keybinds_m (copy)
    --  [2] t_3 (copy)

    if Keybinds_m.IsCapturing() then
        return
    end

    local Name = arg11.Name
    local v10 = Keybinds_m.ActionFor(arg11)

    if v10 then
        t_3[Keybinds_m.Defaults[v10]] = { Press = arg12, Time = tick() }

        return
    end

    for key_2, val_1 in Keybinds_m.Defaults do
        if val_1 == Name and Keybinds_m.Get(key_2) ~= val_1 then
            return
        end
    end

    t_3[Name] = { Press = arg12, Time = tick() }
end

UserInputService.InputBegan:connect(function(input: InputObject, gameProcessedEvent: boolean) -- line: 179
    -- upvalues:
    --  [1] t_3 (copy)
    --  [2] dispatchKey (copy)

    if not gameProcessedEvent then
        if
            input.UserInputType ~= Enum.UserInputType.Keyboard
            and input.UserInputType ~= Enum.UserInputType.Gamepad1
        then
            if input.UserInputType == Enum.UserInputType.MouseButton2 then
                t_3[Enum.UserInputType.MouseButton2.Name] = { Press = true, Time = tick() }
            end

            return
        end
    else
        return
    end

    dispatchKey(input.KeyCode, true)
end)
UserInputService.InputEnded:connect(function(input_1: InputObject, gameProcessedEvent_1: boolean) -- line: 196
    -- upvalues:
    --  [1] t_3 (copy)
    --  [2] dispatchKey (copy)

    if not gameProcessedEvent_1 then
        if
            input_1.UserInputType ~= Enum.UserInputType.Keyboard
            and input_1.UserInputType ~= Enum.UserInputType.Gamepad1
        then
            if input_1.UserInputType == Enum.UserInputType.MouseButton2 then
                t_3[Enum.UserInputType.MouseButton2.Name] = { Press = false, Time = tick() }
            end

            return
        end
    else
        return
    end

    dispatchKey(input_1.KeyCode, false)
end)
local v16 = false
t_3.Q.changed:connect(function(value) -- line: 214
    -- upvalues:
    --  [1] v16 (ref)
    --  [2] MainModule_m (copy)
    --  [3] BodyEffects (copy)
    --  [4] LocalPlayer (copy)
    --  [5] Character (copy)
    --  [6] MainGameEvent (copy)

    if
        value
        and v16 == false
        and MainModule_m.Activate(BodyEffects)
        and LocalPlayer.DataFolder.Information:FindFirstChild("JJARC")
        and BodyEffects.Mask.Value == "[Breathing Mask]"
        and Character:FindFirstChild("In-gameMask")
    then
        v16 = true
        MainGameEvent:FireServer("BreathingHAMON")
        wait(2)
        v16 = false
    end
end)
local animationTrack_6 = Character.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage.ClientAnimations.Block
)
t_3.F.changed:connect(function(arg18, _, _) -- line: 224
    -- upvalues:
    --  [1] MainGameEvent (copy)

    MainGameEvent:FireServer("Block", arg18)
end)
t_3.ButtonY.changed:connect(function(value_1) -- line: 227
    -- upvalues:
    --  [1] MainGameEvent (copy)

    MainGameEvent:FireServer("Block", value_1)
end)
local v17 = false
ContextActionService:BindAction("Block", function(arg22, arg23) -- line: 230
    -- upvalues:
    --  [1] v17 (ref)
    --  [2] MainGameEvent (copy)

    if arg23 then
        if arg23 == Enum.UserInputState.Begin then
            v17 = not v17
            arg22 = v17
        else
            arg22 = v17
        end
    end

    MainGameEvent:FireServer("Block", arg22)
end, true, "Block")
ContextActionService:SetImage("Block", "rbxassetid://5500315691")
ContextActionService:SetPosition("Block", UDim2.new(0.65, 0, 0, -140))

function Blocking(arg24) -- line: 243
    -- upvalues:
    --  [1] animationTrack_6 (copy)

    if arg24 then
        animationTrack_6:Play()

        return
    end

    animationTrack_6:Stop()
end

MainScreenGui:WaitForChild("Leaderboard")

if _G.LeaderBoardVisible == true or _G.LeaderBoardVisible == nil then
    MainScreenGui.Leaderboard.Visible = true
    _G.LeaderBoardVisible = true
else
    MainScreenGui.Leaderboard.Visible = false
end

_G.LeaderBoardVisible = _G.LeaderBoardVisible and false
t_3.Tab.changed:connect(function(value_2) -- line: 258
    -- upvalues:
    --  [1] MainScreenGui (copy)

    if value_2 then
        _G.LeaderBoardVisible = not _G.LeaderBoardVisible
        MainScreenGui.Leaderboard.Visible = _G.LeaderBoardVisible
    end
end)
local v18 = false
MainScreenGui.Leaderboard.TextButton.Activated:connect(function() -- line: 265
    -- upvalues:
    --  [1] v18 (ref)
    --  [2] MainScreenGui (copy)

    if v18 == false then
        game:GetService("TweenService"):Create(
            MainScreenGui.Leaderboard,
            TweenInfo.new(0.5),
            { Position = UDim2.new(1, -205, 0, -200) }
        ):Play()
        MainScreenGui.Leaderboard.TextButton.Text = "OPEN"
        MainScreenGui.Leaderboard.TextButton.BackgroundColor3 = Color3.fromRGB(119, 255, 89)
    else
        game:GetService("TweenService"):Create(
            MainScreenGui.Leaderboard,
            TweenInfo.new(0.5),
            { Position = UDim2.new(1, -205, 0, 5) }
        ):Play()
        MainScreenGui.Leaderboard.TextButton.Text = "CLOSE"
        MainScreenGui.Leaderboard.TextButton.BackgroundColor3 = Color3.fromRGB(255, 131, 131)
    end

    wait(0.5)
    v18 = not v18
end)
local v19 = false
t_3.LeftShift.changed:connect(function(arg26, _, _) -- line: 284
    -- upvalues:
    --  [1] v19 (ref)

    if arg26 then
        v19 = true

        return
    end

    v19 = false
end)
RunService.Heartbeat:Connect(function() -- line: 291
    -- upvalues:
    --  [1] v19 (ref)

    if _G.AutoSprint then
        v19 = true
    end
end)
UserInputService.InputBegan:Connect(function(input_2: InputObject, gameProcessedEvent_2: boolean) -- line: 296
    -- upvalues:
    --  [1] v19 (ref)

    if gameProcessedEvent_2 then
        return
    end

    if
        input_2.UserInputType == Enum.UserInputType.Gamepad1
        and input_2.KeyCode == Enum.KeyCode.ButtonL3
    then
        v19 = not v19
    end
end)
local v20 = false
ContextActionService:BindAction("Sprint", function(_, arg32) -- line: 306
    -- upvalues:
    --  [1] v20 (ref)
    --  [2] v19 (ref)

    if arg32 and arg32 == Enum.UserInputState.Begin then
        v20 = not v20
        v19 = v20
    end
end, true, "Sprint")
ContextActionService:SetImage("Sprint", "rbxassetid://5500316788")
ContextActionService:SetPosition("Sprint", UDim2.new(0.65, 0, 0, 0))
local v21 = true
local v22 = false
t_3.MouseButton2.changed:connect(function(arg33, _, _) -- line: 316
    -- upvalues:
    --  [1] v21 (ref)
    --  [2] v22 (ref)

    if v21 == false then
        return
    end

    v22 = arg33

    if v22 == false then
        v21 = false
        wait(0.1)
        v21 = true
    end
end)
t_3.ButtonL2.changed:connect(function(value_3) -- line: 327
    -- upvalues:
    --  [1] v21 (ref)
    --  [2] v22 (ref)

    if v21 == false then
        return
    end

    v22 = value_3

    if v22 == false then
        v21 = false
        wait(0.1)
        v21 = true
    end
end)
local v23 = false

local function v27_1() --[[ v27 ]] -- line: 339
    -- upvalues:
    --  [1] v23 (ref)
    --  [2] MainModule_m (copy)
    --  [3] BodyEffects (copy)
    --  [4] Character (copy)
    --  [5] animationTrack_4 (copy)
    --  [6] MainGameEvent (copy)

    if v23 == false and MainModule_m.Activate(BodyEffects) then
        v23 = true
        local v27 = workspace:FindPartOnRayWithIgnoreList(
            Ray.new(
                Character.LowerTorso.Position,
                (Vector3.new(0, -Character.UpperTorso.Size.y * 4.5, 0))
            ),
            { Character, unpack(MainModule_m.Ignored) }
        )
        local v28 = nil

        if v27 and v27:IsDescendantOf(workspace.Players) then
            v28 = v27.Parent:FindFirstChild("Humanoid") or v27.Parent.Parent:FindFirstChild(
                "Humanoid"
            ) or v27.Parent.Parent.Parent:FindFirstChild("Humanoid")
        end

        if v28 then
            animationTrack_4:Play(0.100000001, 1, 1.5)
            wait(0.75)
            MainGameEvent:FireServer("Stomp")
            wait(0.4)
        end

        v23 = false
    end
end

ContextActionService:BindAction("Stomp", v27_1, true, "Stomp")
ContextActionService:SetImage("Stomp", "rbxassetid://5500317148")
ContextActionService:SetPosition("Stomp", UDim2.new(0.65, 0, 0, -35))
t_3.E.changed:connect(function(arg37, _, _) -- line: 359
    -- upvalues:
    --  [1] v27_1 (copy)

    if arg37 then
        v27_1()
    end
end)
t_3.DPadDown.changed:connect(function(value_4) -- line: 364
    -- upvalues:
    --  [1] v27_1 (copy)

    if value_4 then
        v27_1()
    end
end)
local v30 = false
local v31 = false
ContextActionService:BindAction("Crouch", function(arg41, arg42) -- line: 371
    -- upvalues:
    --  [1] v31 (ref)
    --  [2] v30 (ref)
    --  [3] BodyEffects (copy)

    if arg42 then
        if arg42 == Enum.UserInputState.Begin then
            v31 = not v31
            arg41 = v31
        else
            arg41 = v31
        end
    end

    v30 = arg41
    BodyEffects.Crouching.Value = true
end, true, "Crouch")
ContextActionService:SetImage("Crouch", "rbxassetid://5500316222")
ContextActionService:SetPosition("Crouch", UDim2.new(0.65, 0, 0, 35))
t_3.LeftControl.changed:connect(function(arg43, _, _) -- line: 386
    -- upvalues:
    --  [1] v30 (ref)

    v30 = arg43
end)
t_3.ButtonB.changed:connect(function(value_5) -- line: 389
    -- upvalues:
    --  [1] v30 (ref)

    v30 = value_5
end)
local v32 = false
UserInputService.InputBegan:Connect(function(input_3: InputObject, gameProcessedEvent_3: boolean) -- line: 394
    -- upvalues:
    --  [1] v32 (ref)
    --  [2] v30 (ref)
    --  [3] MainGameEvent (copy)

    if gameProcessedEvent_3 or v32 then
        return
    end

    if input_3.KeyCode == Enum.KeyCode.E and v30 then
        v32 = true
        MainGameEvent:FireServer("Spit")
        task.delay(1, function() -- line: 404
            -- upvalues:
            --  [1] v32 (ref)

            v32 = false
        end)
    end
end)
local v33 = false

local function v30_1() --[[ v30 ]] -- line: 411
    -- upvalues:
    --  [1] v33 (ref)
    --  [2] BodyEffects (copy)
    --  [3] Character (copy)
    --  [4] MainGameEvent (copy)
    --  [5] v30 (ref)

    if
        v33 == false
        and BodyEffects.Attacking.Value == false
        and BodyEffects["K.O"].Value == false
        and Character:FindFirstChild("GRABBING_CONSTRAINT") == nil
    then
        v33 = true
        MainGameEvent:FireServer("Grabbing", v30)
        wait(0.5)
        v33 = false
    end
end

ContextActionService:BindAction("Carry", v30_1, true, "Carry")
ContextActionService:SetImage("Carry", "rbxassetid://5500315978")
ContextActionService:SetPosition("Carry", UDim2.new(0.65, 0, 0, -70))
t_3.G.changed:connect(function(arg49, _, _) -- line: 422
    -- upvalues:
    --  [1] v30_1 (copy)

    if arg49 then
        v30_1()
    end
end)
t_3.DPadUp.changed:connect(function(value_6) -- line: 427
    -- upvalues:
    --  [1] v30_1 (copy)

    if value_6 then
        v30_1()
    end
end)
ContextActionService:BindAction("Reload", function() -- line: 432
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] Character (copy)
    --  [3] MainGameEvent (copy)

    local v34 = MainModule_m.GunHold(Character)

    if v34 then
        MainGameEvent:FireServer("Reload", v34[1])
    end
end, true, "Reload")
ContextActionService:SetImage("Reload", "rbxassetid://5500316505")
ContextActionService:SetPosition("Reload", UDim2.new(0.65, 0, 0, -105))
t_3.R.changed:connect(function(arg53, _, _) -- line: 440
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] Character (copy)
    --  [3] MainGameEvent (copy)

    if not arg53 then
        return
    end

    local v35 = MainModule_m.GunHold(Character)

    if v35 then
        MainGameEvent:FireServer("Reload", v35[1])
    end
end)
t_3.ButtonX.changed:connect(function(value_7) -- line: 449
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] Character (copy)
    --  [3] MainGameEvent (copy)

    if not value_7 then
        return
    end

    local v36 = MainModule_m.GunHold(Character)

    if v36 then
        MainGameEvent:FireServer("Reload", v36[1])
    end
end)

local function BattleRoyaleWinner(arg57) -- line: 459
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] TweenService (copy)

    coroutine.wrap(function() -- line: 460
        -- upvalues:
        --  [1] arg57 (copy)
        --  [2] MainScreenGui (ref)

        local Players_1 = game:GetService("Players"):GetUserThumbnailAsync(
            arg57.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size352x352
        )
        MainScreenGui.BattleRoyaleFFA.VictoryRoyale.Image = Players_1
    end)()
    MainScreenGui.BattleRoyaleFFA.VictoryRoyale.Size = UDim2.new(0, 0, 0, 0)
    MainScreenGui.BattleRoyaleFFA.VictoryRoyale.Visible = true
    MainScreenGui.BattleRoyaleFFA.VictoryRoyale.Winner.Text = string.format(
        "%s (@%s)",
        arg57.DisplayName,
        arg57.Name
    )
    TweenService:Create(
        MainScreenGui.BattleRoyaleFFA.VictoryRoyale,
        TweenInfo.new(
            0.75,
            Enum.EasingStyle.Bounce,
            Enum.EasingDirection.In,
            0,
            false,
            0
        ),
        { Size = UDim2.new(0, 200, 0, 200) }
    ):Play()
    task.delay(15, function() -- line: 473
        -- upvalues:
        --  [1] TweenService (ref)
        --  [2] MainScreenGui (ref)

        TweenService:Create(
            MainScreenGui.BattleRoyaleFFA.VictoryRoyale,
            TweenInfo.new(5),
            { ImageTransparency = 1 }
        ):Play()
        TweenService:Create(
            MainScreenGui.BattleRoyaleFFA.VictoryRoyale.Trophy,
            TweenInfo.new(5),
            { ImageTransparency = 1 }
        ):Play()
    end)
end

if MainModule_m.IsMobile() then
    MainScreenGui.Crew.BottomLeft.Frame.MouseLock.Visible = true
    _G.UpdateAimed(false)
end

MainScreenGui.Crew.BottomLeft.Frame.Task.MouseButton1Click:connect(function() -- line: 488
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] LocalPlayer (copy)
    --  [3] MainGameEvent (copy)

    MainScreenGui.ChallengeTask.Visible = not MainScreenGui.ChallengeTask.Visible

    if not l_v1029_1 and MainScreenGui.ChallengeTask.Visible then
        l_v1029_1 = true

        for _, val_2 in pairs(MainScreenGui.ChallengeTask.Body.TaskFrame:GetChildren()) do
            if val_2:IsA("Frame") and val_2.Name ~= "Template" then
                val_2:Destroy()
            end
        end

        local v41, v42 = game.ReplicatedStorage.RemoteFunction.RemoteFunction:InvokeServer(
            "LoadTask"
        )
        v42 *= 604800
        local t_13 = {
            day = math.round(v42 / 86400 % 31),
            hour = math.round(v42 / 3600 % 24),
            min = math.round(v42 / 60 % 60)
        }
        MainScreenGui.ChallengeTask.Body.Reset.Text = t_13.day .. ":" .. t_13.hour .. ":" .. t_13.min
        local Value = LocalPlayer.DataFolder.TaskClaimed.Value
        local decodedValue = game:GetService("HttpService"):JSONDecode(
            LocalPlayer.DataFolder.TaskInfo.Value
        )
        local decodedValue_1 = game:GetService("HttpService"):JSONDecode(Value)

        for key_4, val_3 in pairs(v41) do
            local v43 = decodedValue[val_3[2][1]] or 0
            local v44 = MainScreenGui.ChallengeTask.Body.TaskFrame.Template:Clone()
            v44.Visible = true
            v44.Name = val_3[2][1]
            v44.ImageLabel.Image = val_3[3]
            v44.Frame.TaskText.Text = val_3[4]
            v44.Frame.AmountText.Text = v43 .. "/" .. val_3[2][2]
            v44.Frame.Frame.GreenBar.Size = UDim2.new(math.clamp(v43 / val_3[2][2], 0, 1), 0, 1, 0)
            v44.Frame.RewardText.Text = val_3[1][2]

            if decodedValue_1[tostring(key_4)] then
                v44.Frame.ClaimButton.Text = "CLAIMED"
            else
                v44.Frame.UIStroke.Enabled = false
            end

            v44.Parent = MainScreenGui.ChallengeTask.Body.TaskFrame
            v44.Frame.ClaimButton.MouseButton1Click:Connect(function() -- line: 525
                -- upvalues:
                --  [1] MainGameEvent (ref)
                --  [2] key_4 (copy)
                --  [3] v43 (copy)
                --  [4] val_3 (copy)
                --  [5] v44 (copy)

                MainGameEvent:FireServer("ClaimTask", key_4)

                if v43 >= val_3[2][2] then
                    v44.Frame.UIStroke.Enabled = true
                    v44.Frame.ClaimButton.Text = "CLAIMED"
                end
            end)
        end

        task.wait(1)
        l_v1029_1 = false
    end
end)
MainScreenGui.ChallengeTask.Body.CloseButton.MouseButton1Click:connect(function() -- line: 537
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.ChallengeTask.Visible = false
end)
Character:WaitForChild("Humanoid").Jumping:Connect(function(active: boolean) -- line: 541
    -- upvalues:
    --  [1] MainGameEvent (copy)

    if active then
        MainGameEvent:FireServer("TaskJump")
    end
end)

if UserInputService.GamepadEnabled then
    workspace.DescendantAdded:connect(function(descendant_4: Instance) -- line: 548
        if descendant_4.Name == "Blood_Decal" then
            descendant_4.Transparency = 1

            return
        end

        if descendant_4.Name == "BloodParticle" then
            descendant_4.Transparency = NumberSequence.new(1)
        end
    end)
end

local t_14 = { timer = tick(), times = 0, disabling = false }
LocalPlayer.Backpack.ChildAdded:connect(function(child_13: Instance) -- line: 563
    -- upvalues:
    --  [1] t_14 (copy)
    --  [2] StarterGui (copy)

    if child_13:IsA("Tool") then
        if tick() - t_14.timer < 0.2 then
            t_14.times += 1
        else
            t_14.times = 0
        end

        if t_14.times >= 4 and t_14.disabling == false then
            t_14.disabling = true
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
            delay(1, function() -- line: 573
                -- upvalues:
                --  [1] t_14 (ref)
                --  [2] StarterGui (ref)

                t_14.disabling = false
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
            end)
        end

        t_14.timer = tick()
    end
end)
BodyEffects.ChildAdded:connect(function(child_14: Instance) -- line: 581
    if child_14.Name == "Block" then
        Blocking(true)
    end
end)
BodyEffects.ChildRemoved:connect(function(child_15: Instance) -- line: 586
    if child_15.Name == "Block" then
        Blocking(false)
    end
end)
MainScreenGui.AmmoFrame.Visible = false
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
BodyEffects["K.O"].Changed:Connect(function(arg63) -- line: 595
    -- upvalues:
    --  [1] CurrentCamera (copy)
    --  [2] Character (copy)
    --  [3] StarterGui (copy)

    if arg63 then
        CurrentCamera.CameraSubject = Character.UpperTorso
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

        return
    end

    CurrentCamera.CameraSubject = Character.Humanoid
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
end)

local function makeMoneyChangeGUI(arg64) -- line: 606
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] MainScreenGui (copy)

    script.CurrencySound:Play()
    local color_2

    if arg64 > 0 then
        color_2 = Color3.fromRGB(95, 255, 87)
        arg64 = "+ $" .. MainModule_m.AddComma(arg64)
    else
        color_2 = Color3.fromRGB(194, 0, 0)
        arg64 = "- $" .. MainModule_m.AddComma((math.abs(arg64)))
    end

    local MONEYDELTA_TextLabel = Instance.new("TextLabel")
    MONEYDELTA_TextLabel.Name = "MONEYDELTA"
    MONEYDELTA_TextLabel.Text = arg64
    MONEYDELTA_TextLabel.BackgroundTransparency = 1
    MONEYDELTA_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    MONEYDELTA_TextLabel.Position = UDim2.new(0.5, 0, 0, 40)
    MONEYDELTA_TextLabel.TextColor3 = color_2
    MONEYDELTA_TextLabel.Size = UDim2.new(0, 50, 0, 50)
    MONEYDELTA_TextLabel.Font = Enum.Font.GothamBold
    MONEYDELTA_TextLabel.TextSize = 25
    MONEYDELTA_TextLabel.Parent = MainScreenGui
    delay(0.3, function() -- line: 627
        -- upvalues:
        --  [1] MONEYDELTA_TextLabel (copy)

        game:GetService("TweenService"):Create(
            MONEYDELTA_TextLabel,
            TweenInfo.new(1),
            { Position = UDim2.new(0.5, 0, 0, -40), TextTransparency = 1 }
        ):Play()
        wait(1)
        MONEYDELTA_TextLabel:Destroy()
    end)
end

local Value_2 = LocalPlayer.DataFolder.Currency.Value
LocalPlayer:WaitForChild("DataFolder").Currency.Changed:connect(function() -- line: 637
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] MainModule_m (copy)
    --  [3] LocalPlayer (copy)
    --  [4] Value_2 (ref)
    --  [5] makeMoneyChangeGUI (copy)

    MainScreenGui.MoneyText.Text = "$" .. MainModule_m.AddComma(
        LocalPlayer:WaitForChild("DataFolder").Currency.Value
    )

    if Value_2 ~= nil then
        makeMoneyChangeGUI(LocalPlayer:WaitForChild("DataFolder").Currency.Value - Value_2)
    end

    Value_2 = LocalPlayer:WaitForChild("DataFolder").Currency.Value
end)
MainScreenGui.MoneyText.Text = "$" .. MainModule_m.AddComma(
    LocalPlayer:WaitForChild("DataFolder").Currency.Value
)
BodyEffects:WaitForChild("GunShotChanges")
BodyEffects.GunShotChanges.Changed:connect(function() -- line: 646
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] Character (copy)
    --  [3] animationTrack_2 (copy)
    --  [4] animationTrack_3 (copy)

    local v49 = MainModule_m.GunHold(Character)

    if v49 == nil or v49 == false then
        return
    end

    local v50 = not v49 or not v49[1] or not (v49[1].Ammo.Value <= 0)

    if v49[1].Name == "[Flamethrower]" then
        return
    end

    if
        _G.Aimed
        or v49[1].Name == "[Shotgun]"
        or v49[1].Name == "[Rifle]"
        or v49[1].Name == "[TacticalShotgun]"
        or v49[1].Name == "[AR]"
        or v49[1].Name == "[AUG]"
        or v49[1].Name == "[AK47]"
        or v49[1].Name == "[Scar]"
        or v49[1].Name == "[LMG]"
        or v49[1].Name == "[SilencerAR]"
    then
        if v50 then
            if v49[1].Name ~= "[Minigun]" then
                animationTrack_2:Play()
            end

            return
        end
    elseif v50 and v49[1].Name ~= "[Minigun]" then
        animationTrack_3:Play(0.100000001, 1, 1.25)
    end
end)

function ReplicatedStorage.RemoteFunction.RemoteFunction.OnClientInvoke(arg65, ...) -- line: 673
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] Character (copy)
    --  [3] mouse (copy)
    --  [4] animationTrack_2 (copy)
    --  [5] animationTrack_3 (copy)
    --  [6] MainScreenGui (copy)

    if arg65 == "Aim" then
        local v51, v52 = ...
        local v53 = MainModule_m.GunHold(Character)

        if v53 == nil or v53 == false then
            return
        end

        local v54 = not v53 or not v53[1] or not (v53[1].Ammo.Value <= 0)
        local Unit

        if _G.Aimed or v53[1].Name == "[Shotgun]" or v53[1].Name == "[Rifle]" or v53[1].Name == "[AR]" then
            Unit = (mouse.Hit.p - v51).unit

            if v54 then
                animationTrack_2:Play()
            end
        else
            local P = mouse.Hit.p
            local v56 = math.random() > 0.5 and math.random() or math.random() * -1
            Unit = (P + Vector3.new(0, v56, 0) - v51).unit

            if v54 then
                animationTrack_3:Play(0.100000001, 1, 1.25)
            end
        end

        if _G.GUN_COMBAT_TOGGLE then
            if v52 ~= true then
                for _, val_4 in pairs(workspace.Players:GetChildren()) do
                    if
                        val_4 ~= Character
                        and val_4:FindFirstChild("Humanoid")
                        and val_4.Humanoid.Health > 0
                        and val_4:FindFirstChild("UpperTorso")
                        and (val_4.UpperTorso.Position - Character.UpperTorso.Position).magnitude < 5
                    then
                        return true
                    end
                end

                return Unit
            end

            return Unit
        else
            return Unit
        end
    else
        if arg65 == "MOUSEPOS" then
            return mouse.Hit.p
        end

        if arg65 == "CLOSECOMBAT" then
            local Players_2 = workspace.Players

            for _, val_5 in pairs(Players_2:GetChildren()) do
                if
                    val_5 ~= Character
                    and val_5:FindFirstChild("Humanoid")
                    and val_5.Humanoid.Health > 0
                    and val_5:FindFirstChild("UpperTorso")
                    and (val_5.UpperTorso.Position - Character.UpperTorso.Position).magnitude < 5
                then
                    return true
                end
            end

            return false
        end

        if arg65 ~= "LOCK_PICK" then
            if arg65 == "Join/Leave" then
                local AreYouSure = MainScreenGui.AreYouSure
                AreYouSure.Visible = true
                local v61 = nil
                local v62 = AreYouSure.TextButton2.Activated:connect(function() -- line: 734
                    -- upvalues:
                    --  [1] v61 (ref)

                    v61 = false
                end)

                repeat
                    task.wait()
                until v61 ~= nil

                AreYouSure.TextButton.Activated:connect(function() -- line: 743
                    -- upvalues:
                    --  [1] v61 (ref)

                    v61 = true
                end):disconnect()
                v62:disconnect()
                AreYouSure.Visible = false

                return nil
            end

            return
        else
            local LockPick = MainScreenGui.LockPick
            LockPick.Visible = true
            local v64 = false
            local v65 = nil
            v65 = mouse.Button1Down:connect(function() -- line: 757
                -- upvalues:
                --  [1] v64 (ref)
                --  [2] v65 (ref)

                v64 = true
                v65:disconnect()
            end)
            local v66 = 0

            while v64 == false do
                v66 += 0.01
                local v67 = v66 % 1
                v66 = if not (v67 > 0.3) then v66 else if not (v67 < 0.7) then v66 else v66 + 0.01
                LockPick.Green.Position = UDim2.new(v66 % 1, 0, 0.5, 0)
                game:GetService("RunService").Heartbeat:wait()
            end

            local v68 = v66 % 1
            LockPick.Visible = false

            if v68 > 0.4 and v68 < 0.6 then
                return true
            end

            return false
        end
    end
end

CurrentCamera:ClearAllChildren()
local animationTrack_7 = Character.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage.ClientAnimations.Bicycling
)
local animationTrack_8 = Character.Humanoid.Animator:LoadAnimation(
    ReplicatedStorage.ClientAnimations.CartRide
)
MainGameEvent:FireServer("IS_MOBILE", MainModule_m.IsMobile())

if _G.updateFerrisWheel == nil then
    _G.updateFerrisWheel = false
    _G.updateBullAnimation = false
end

for _, child_1 in pairs(workspace.Ignored.Shop:GetChildren()) do
    if child_1:FindFirstChild("Highlight") then
        child_1.Highlight:Destroy()
    end

    if child_1:FindFirstChild("ClickDetector") then
        local ClickDetector = child_1.ClickDetector
        ClickDetector.MouseHoverEnter:Connect(function() -- line: 795
            -- upvalues:
            --  [1] child_1 (copy)

            local Highlight = Instance.new("Highlight", child_1)
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight.FillTransparency = 1
            Highlight.OutlineTransparency = 1
            Highlight.OutlineColor = Color3.fromRGB(0)
        end)
        ClickDetector.MouseHoverLeave:Connect(function() -- line: 802
            -- upvalues:
            --  [1] child_1 (copy)

            if child_1:FindFirstChild("Highlight") then
                child_1.Highlight:Destroy()
            end
        end)
    end
end

local _ = { "19323823", "19323854" }
local _ = { "19003948", "19003957", "19003971", "19003978", "19003982", "19003990", "19003998" }
local t_19 = {}

function diddy(...) -- line: 814
    local v70 = ...
    game.StarterGui:SetCore("SendNotification", { Duration = 3.5, Title = v70[1], Text = v70[2] })
    script.notification:Play()
end

MainGameEvent.OnClientEvent:connect(function(arg66, ...) -- line: 826
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] MainGameEvent (copy)
    --  [3] ReplicatedStorage (copy)
    --  [4] RunService (copy)
    --  [5] Character (copy)
    --  [6] CurrentCamera (copy)
    --  [7] GunHandler_m (copy)
    --  [8] BattleRoyaleWinner (copy)
    --  [9] t_19 (copy)
    --  [10] MainModule_m (copy)
    --  [11] animationTrack_8 (copy)
    --  [12] animationTrack_7 (copy)

    if arg66 == "diddy" then
        diddy(...)
    end

    if arg66 == "KILLED" then
        local Killed = MainScreenGui.Killed
        Killed.TextLabel.Text = "Killed " .. ...
        game:GetService("TweenService"):Create(
            Killed,
            TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
            { BackgroundTransparency = 1 }
        ):Play()
        wait(5)
        Killed.Visible = false
    end

    if arg66 == "HitMarker" then
        if game.ReplicatedStorage.ClientSettings.VIEWHIT.Value == false then
            return
        end

        script.meow:Play()

        for _, child_2 in MainScreenGui.Aim.HitMarker:GetChildren() do
            child_2.BackgroundTransparency = 0
            game.TweenService:Create(child_2, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
        end
    end

    if arg66 == "DROPCASHALL" then
        MainGameEvent:FireServer("DROP_CASH_ALL")
    end

    if arg66 == "MSG" and nil == nil then
        local StormMoving = MainScreenGui.StormMoving
        StormMoving.Visible = true
        local TweenService_6 = game:GetService("TweenService")
        local tweenInfo_8 = TweenInfo.new(1, Enum.EasingStyle.Linear)
        local t_20 = { Position = nil }
        local New_3 = UDim2.new(0.8, 0, 0)
        t_20.Position = New_3
        TweenService_6 = TweenService_6:Create(StormMoving, tweenInfo_8, t_20)
        TweenService_6:Play()
        local v74 = 4

        repeat
            wait(1)
            v74 -= 1
            StormMoving.TextLabel.Text = "Storm is moving in " .. v74 .. " seconds..."
        until v74 == 0

        local TweenService_7 = game:GetService("TweenService")
        local tweenInfo_9 = TweenInfo.new(0.5, Enum.EasingStyle.Linear)
        local t_21 = { Position = nil }
        local New_4 = UDim2.new(0.976, 0, 0)
        t_21.Position = New_4
        TweenService_7:Create(StormMoving, tweenInfo_9, t_21):Play()
        wait(0.5)
        StormMoving.Visible = false
        StormMoving.Position = UDim2.new(0.976, 0, 0)
    end

    if arg66 == "ReportSent" then
        _G.Notification("Report Sent!", 0.7)

        return
    end

    if arg66 == "Shout" then
        local TextLabel_3 = Instance.new("TextLabel")
        local New_5 = UDim2.new(1, 0, 1, 0)
        TextLabel_3.Size = New_5
        local New_6 = Color3.new(0.192157, 0.192157, 0.192157)
        TextLabel_3.BackgroundColor3 = New_6
        TextLabel_3.BackgroundTransparency = 0
        TextLabel_3.Text = ...
        local New_7 = Color3.new(0.956863, 0.956863, 0.956863)
        TextLabel_3.TextColor3 = New_7
        TextLabel_3.TextStrokeTransparency = 0
        local New_8 = Color3.new(0.184314, 0.184314, 0.184314)
        TextLabel_3.TextStrokeColor3 = New_8
        TextLabel_3.TextSize = 30
        TextLabel_3.ZIndex = 10
        TextLabel_3.Font = Enum.Font.Oswald
        local Notified = MainScreenGui.Notified
        TextLabel_3.Parent = Notified
        wait(1.6)
        game:GetService("TweenService"):Create(
            TextLabel_3,
            TweenInfo.new(2, Enum.EasingStyle.Linear),
            { TextTransparency = 1, TextStrokeTransparency = 1 }
        ):Play()
        wait(2)
        TextLabel_3:Destroy()

        return
    end

    local Position_1
    local v93, v94

    if arg66 == "ShotFrom" then
        v93 = ...
        v94 = ReplicatedStorage.DMGIndicator:Clone()
        v94.Parent = MainScreenGui.DamageIndicator
        v94.Visible = true

        for index = 0, 1, 0.01 do
            RunService.Heartbeat:wait()
            Position_1 = Character.LowerTorso.Position
            local Unit_1 = (v93 - Position_1).unit
            local New_9 = CFrame.new(Position_1):toObjectSpace(CurrentCamera.CFrame).p.unit
            v94.Rotation = math.deg((math.atan2(Unit_1.x, -Unit_1.z))) + math.deg(
                (math.atan2(New_9.x, New_9.z))
            )
            v94.ImageTransparency = index
        end

        v94:Destroy()

        return
    end

    if arg66 == "ClientBullet" then
        local v97, v98, v99
        v93, v94, v97, v98, v99, Position_1 = ...

        if v93 == Character then
            return
        end

        GunHandler_m.Shoot(
            {
                Shooter = v93,
                AimPosition = v98,
                Hit = v99,
                Normal = Position_1,
                Handle = v94,
                ForcedOrigin = v97
            }
        )

        return
    else
        local v103, v104, v108

        if arg66 == "ShootingRecoil" then
            v103 = if not (math.random() > 0.5) then -0.008726646259971648 else 0.008726646259971648
            v104 = CurrentCamera
            v108 = CurrentCamera.CFrame * CFrame.Angles(0.004363323129985824, v103 * 0.5, 0)
            v104.CFrame = v108

            return
        end

        if arg66 == "FerrisWheelUPDATE" then
            v103, v104, v108 = ...
            task.spawn(function() -- line: 945
                -- upvalues:
                --  [1] v103 (copy)
                --  [2] v104 (copy)
                --  [3] v108 (copy)

                if _G.updateFerrisWheel == false then
                    _G.updateFerrisWheel = true
                    local Wheel = v103:WaitForChild("Wheel")
                    local Center = Wheel:WaitForChild("Center")

                    for _, val_6 in pairs(Wheel:GetDescendants()) do
                        if val_6:IsA("BasePart") and val_6 ~= Center then
                            val_6.Anchored = false
                        end
                    end

                    local t_23 = {}

                    for _, val_7 in pairs(Wheel:GetDescendants()) do
                        if val_7:IsA("RopeConstraint") then
                            table.insert(t_23, { val_7.Attachment0, val_7.Attachment1 })
                        end
                    end

                    _G.updateFerrisWheel = t_23
                else
                    while true do
                        if _G.updateFerrisWheel ~= true then
                            break
                        end

                        task.wait()
                    end
                end

                v103.Wheel.Center.CFrame = v104 * CFrame.Angles(-1.5707963267948966, 0, 0)
                game:GetService("TweenService"):Create(
                    v103.Wheel.Center,
                    TweenInfo.new(v108, Enum.EasingStyle.Linear),
                    { CFrame = v104 }
                ):Play()
                local v112 = v103.Wheel.Center:GetPropertyChangedSignal("CFrame"):connect(function() -- line: 971
                    for _, val_8 in pairs(_G.updateFerrisWheel) do
                        local _ = val_8[1].WorldPosition
                        local Parent = val_8[2].Parent.Parent.Parent
                        local New_10 = CFrame.new
                        local P_1 = (val_8[1].Parent.CFrame * CFrame.new(val_8[1].Position)).p
                        local v115 = New_10(
                            P_1,
                            (val_8[1].Parent.CFrame * CFrame.new(val_8[1].Position) - Vector3.new(0, 1, 0)).p
                        )
                        Parent:SetPrimaryPartCFrame(
                            v115 * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0)
                        )
                    end
                end)
                task.wait(v108)
                v112:Disconnect()
            end)

            return
        end

        if arg66 == "BullAnimationSteering" then
            v103, v104, v108 = ...
            local BullControls = MainScreenGui.BullControls
            BullControls.Visible = true

            if v103 == 1 then
                BullControls.Up.ImageColor3 = Color3.new(1, 0, 0)
                BullControls.Down.ImageColor3 = Color3.new(0, 0, 0)
            elseif v103 == -1 then
                BullControls.Up.ImageColor3 = Color3.new(0, 0, 0)
                BullControls.Down.ImageColor3 = Color3.new(1, 0, 0)
            else
                BullControls.Up.ImageColor3 = Color3.new(0, 0, 0)
                BullControls.Down.ImageColor3 = Color3.new(0, 0, 0)
            end

            if v104 == 1 then
                BullControls.Right.ImageColor3 = Color3.new(1, 0, 0)
                BullControls.Left.ImageColor3 = Color3.new(0, 0, 0)
            elseif v104 == -1 then
                BullControls.Right.ImageColor3 = Color3.new(0, 0, 0)
                BullControls.Left.ImageColor3 = Color3.new(1, 0, 0)
            else
                BullControls.Right.ImageColor3 = Color3.new(0, 0, 0)
                BullControls.Left.ImageColor3 = Color3.new(0, 0, 0)
            end

            if v108.Throttle == 1 then
                local TweenService_13 = game:GetService("TweenService")
                TweenService_13:Create(
                    BullControls.Up,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0.5, 0, 0, -10) }
                ):Play()
            elseif v108.Throttle == -1 then
                local TweenService_14 = game:GetService("TweenService")
                TweenService_14:Create(
                    BullControls.Down,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0.5, 0, 1, 10) }
                ):Play()
            else
                local TweenService_15 = game:GetService("TweenService")
                TweenService_15:Create(
                    BullControls.Up,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
                local TweenService_16 = game:GetService("TweenService")
                TweenService_16:Create(
                    BullControls.Down,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0.5, 0, 1, 0) }
                ):Play()
            end

            if v108.Steer == 1 then
                local TweenService_17 = game:GetService("TweenService")
                TweenService_17:Create(
                    BullControls.Right,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(1, 10, 0.5, 0) }
                ):Play()
            elseif v108.Steer == -1 then
                local TweenService_18 = game:GetService("TweenService")
                TweenService_18:Create(
                    BullControls.Left,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0, -10, 0.5, 0) }
                ):Play()
            else
                local TweenService_19 = game:GetService("TweenService")
                TweenService_19:Create(
                    BullControls.Right,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(1, 0, 0.5, 0) }
                ):Play()
                local TweenService_20 = game:GetService("TweenService")
                TweenService_20:Create(
                    BullControls.Left,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                    { Position = UDim2.new(0, 0, 0.5, 0) }
                ):Play()
            end

            if _G.updateBullAnimation == false then
                _G.updateBullAnimation = true

                repeat
                    task.wait(0.1)
                until game.Players.LocalPlayer.Character.Humanoid.Sit == false

                _G.updateBullAnimation = false
                BullControls.Visible = false

                return
            end
        elseif arg66 == "GhostVisible" then
            if _G.Halloween ~= true then
                return
            end

            v103, v104 = ...

            if v103 == Character.Name then
                return
            end

            local v159 = ReplicatedStorage.OctoberS:Clone()
            local New_19 = CFrame.new(v104)
            local Angles = CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0)
            v159:SetPrimaryPartCFrame(New_19 * Angles)
            local t_34 = {}

            for _, val_9 in pairs(v159:GetDescendants()) do
                if val_9:IsA("BasePart") then
                    table.insert(t_34, { val_9, val_9.Transparency })
                    val_9.Transparency = 1
                    val_9.CanCollide = false
                    val_9.Anchored = true
                end
            end

            local t_36 = {
                "rbxassetid://6552916415",
                "rbxassetid://3061643137",
                "rbxassetid://1586343289",
                "rbxassetid://2094629128"
            }
            local ContentProvider = game:GetService("ContentProvider")
            local v163 = #t_36
            ContentProvider:PreloadAsync(t_36, function() -- line: 1073
                -- upvalues:
                --  [1] v163 (ref)

                v163 -= 1
            end)

            repeat
                wait()
            until v163 <= 0

            local v164 = false
            v159.Ghost.PrimaryPart.Touched:connect(function(otherPart: BasePart) -- line: 1083
                -- upvalues:
                --  [1] v164 (ref)
                --  [2] Character (ref)
                --  [3] t_34 (copy)
                --  [4] v159 (copy)
                --  [5] ReplicatedStorage (ref)
                --  [6] t_36 (copy)
                --  [7] MainScreenGui (ref)

                if v164 == false and otherPart:IsDescendantOf(Character) then
                    v164 = true

                    for _, val_10 in pairs(t_34) do
                        val_10[1].Transparency = val_10[2]

                        if val_10[1].Name == "CONE" then
                            game:GetService("TweenService"):Create(
                                val_10[1],
                                TweenInfo.new(15, Enum.EasingStyle.Linear),
                                { Size = val_10[1].Size * Vector3.new(0, 1, 0), Transparency = 1 }
                            ):Play()
                        else
                            game:GetService("TweenService"):Create(
                                val_10[1],
                                TweenInfo.new(10, Enum.EasingStyle.Linear),
                                {
                                    CFrame = val_10[1].CFrame + Vector3.new(0, 50, 0),
                                    Transparency = 1
                                }
                            ):Play()
                        end
                    end

                    game:GetService("Debris"):AddItem(v159, 20)
                    ReplicatedStorage.OctoberS["INITIALJS" .. math.random(1, 3)]:Play()
                    local ImageLabel = Instance.new("ImageLabel")
                    ImageLabel.Image = t_36[math.random(#t_36)]
                    ImageLabel.BackgroundTransparency = 1
                    ImageLabel.Size = UDim2.new(1, 0, 1, 0)
                    ImageLabel.Parent = MainScreenGui
                    task.wait(0.5)
                    game:GetService("TweenService"):Create(
                        ImageLabel,
                        TweenInfo.new(1, Enum.EasingStyle.Bounce),
                        { ImageTransparency = 1 }
                    ):Play()
                    game:GetService("Debris"):AddItem(ImageLabel, 1)
                    task.wait(0.5)
                end
            end)
            v159.Parent = workspace.Ignored
            game:GetService("Debris"):AddItem(v159, 120)

            return
        else
            if arg66 == "UPDATEBRWINNER" then
                BattleRoyaleWinner(...)

                return
            end

            if arg66 == "FLAG_LOCATION" then
                local v168 = ...

                if _G.FLAGLOCATION == nil then
                    _G.FLAGLOCATION = {}
                end

                if _G.FLAGLOCATION[v168] ~= true then
                    local FLAGLOCATION = _G.FLAGLOCATION
                    FLAGLOCATION[v168] = true
                    local Main_2

                    repeat
                        if (Character.HumanoidRootPart.Position - v168.Main.Position).magnitude > 0 then
                            local v178 = ReplicatedStorage.DotGui:Clone()
                            local Dot = v178.Dot
                            local Wedge = v168.Wedge.Color
                            Dot.ImageColor3 = Wedge
                            v178.Enabled = true
                            v178.Active = true
                            v178.Parent = v168.Main
                            local v181 = game:GetService("TweenService")
                            local tweenInfo_14 = TweenInfo.new(1, Enum.EasingStyle.Linear)
                            local t_40 = { Size = nil }
                            local New_20 = UDim2.new(0, 1, 0, 1)
                            t_40.Size = New_20
                            v181 = v181:Create(v178, tweenInfo_14, t_40)
                            v181:Play()
                            game:GetService("Debris"):AddItem(v178, 1)
                        end

                        task.wait(1.5)
                        Main_2 = v168.Main.Anchored
                    until Main_2 == true

                    local FLAGLOCATION_1 = _G.FLAGLOCATION
                    FLAGLOCATION_1[v168] = false

                    return
                end
            elseif arg66 == "UPDATEBRFFA" then
                local v187 = ...

                if tonumber(v187) then
                    local v189 = MainScreenGui.BattleRoyaleFFA.Teams:FindFirstChild(v187)

                    if v189 then
                        t_19[v187] = t_19[v187] and 0
                        t_19[v187] = t_19[v187] + 1
                        v189.KillText.Text = t_19[v187] .. " Kills"

                        return
                    end
                end
            else
                if arg66 == "BAGGED" then
                    local TextLabel_4 = Instance.new("TextLabel")
                    local New_21 = Vector2.new(0.5, 0)
                    TextLabel_4.AnchorPoint = New_21
                    local New_22 = UDim2.new(0.5, 0, 0.5, 0)
                    TextLabel_4.Position = New_22
                    TextLabel_4.BackgroundTransparency = 1
                    TextLabel_4.Text = ... .. " bagged you"
                    local New_23 = Color3.new(1, 0, 0)
                    TextLabel_4.TextColor3 = New_23
                    TextLabel_4.TextSize = 35
                    TextLabel_4.Font = Enum.Font.SourceSans
                    TextLabel_4.Parent = MainScreenGui
                    wait(1)
                    game:GetService("TweenService"):Create(
                        TextLabel_4,
                        TweenInfo.new(1, Enum.EasingStyle.Linear),
                        { TextTransparency = 1 }
                    ):Play()
                    wait(1)
                    TextLabel_4:Destroy()

                    return
                end

                if arg66 == "Notified" then
                    local TextLabel_5 = Instance.new("TextLabel")
                    local New_24 = UDim2.new(1, 0, 1, 0)
                    TextLabel_5.Size = New_24
                    local New_25 = Color3.new(0.192157, 0.192157, 0.192157)
                    TextLabel_5.BackgroundColor3 = New_25
                    TextLabel_5.BackgroundTransparency = 0
                    TextLabel_5.Text = ...
                    local New_26 = Color3.new(0.956863, 0.956863, 0.956863)
                    TextLabel_5.TextColor3 = New_26
                    TextLabel_5.TextStrokeTransparency = 0
                    local New_27 = Color3.new(0.184314, 0.184314, 0.184314)
                    TextLabel_5.TextStrokeColor3 = New_27
                    TextLabel_5.TextSize = 30
                    TextLabel_5.ZIndex = 10
                    TextLabel_5.Font = Enum.Font.Oswald
                    local Notified_1 = MainScreenGui.Notified
                    TextLabel_5.Parent = Notified_1
                    wait(1.6)
                    game:GetService("TweenService"):Create(
                        TextLabel_5,
                        TweenInfo.new(2, Enum.EasingStyle.Linear),
                        { TextTransparency = 1, TextStrokeTransparency = 1 }
                    ):Play()
                    wait(2)
                    TextLabel_5:Destroy()

                    return
                end

                if arg66 == "BountyPostersCooldown" then
                    local v236 = ...
                    local BountyPosters = workspace.MAP.BountyPosters

                    for _, val_11 in BountyPosters:GetChildren() do
                        if val_11:FindFirstChild("Info") and val_11.Info:FindFirstChild(
                            "BillboardGui"
                        ) then
                            task.spawn(function() -- line: 1209
                                -- upvalues:
                                --  [1] v236 (copy)
                                --  [2] val_11 (copy)

                                for index_1 = v236, 0, -1 do
                                    local Timer = val_11.Info.BillboardGui:FindFirstChild("Timer")

                                    if Timer then
                                        Timer.Text = string.format(
                                            "%02d:%02d",
                                            math.floor(index_1 / 60),
                                            index_1 % 60
                                        )
                                    end

                                    task.wait(1)
                                end

                                local Timer_1 = val_11.Info.BillboardGui:FindFirstChild("Timer")

                                if Timer_1 then
                                    Timer_1.Text = ""
                                end
                            end)
                        end
                    end

                    return
                end

                if arg66 == "PlaySetBountySound" then
                    UDim2.new(0.976, 0, 0)

                    for _, child_3 in workspace.MAP.BountyPosters:GetChildren() do
                        if child_3:FindFirstChild("Info") and child_3.Info:FindFirstChild("Sound") then
                            child_3.Info.Sound:Play()
                        end
                    end

                    return
                end

                local v243

                if arg66 == "HighBounty" then
                    local v242
                    v242, v243 = ...

                    if not v242 or not v243 or v243 < 1000000 then
                        return
                    end

                    local NewBounty = game.Players.LocalPlayer.PlayerGui.Bounty.NewBounty
                    local Amount = NewBounty.Amount
                    local v246 = MainModule_m.AddComma(v243)
                    Amount.Text = "$" .. v246
                    NewBounty.PlayerName.Text = "@" .. v242.Name
                    NewBounty.PlayerDisplay.Text = v242.DisplayName
                    local g_pcall = pcall
                    local v248
                    g_pcall, v248 = g_pcall(function() -- line: 1241
                        -- upvalues:
                        --  [1] v242 (copy)

                        return game.Players:GetUserThumbnailAsync(
                            v242.UserId,
                            Enum.ThumbnailType.HeadShot,
                            Enum.ThumbnailSize.Size100x100
                        )
                    end)
                    NewBounty.PlayerAvatar.Image = v248 or ""
                    NewBounty.Position = UDim2.fromScale(0.5, -1)
                    game:GetService("TweenService"):Create(
                        NewBounty,
                        TweenInfo.new(0.4, Enum.EasingStyle.Elastic),
                        { Position = UDim2.fromScale(0.5, 0.13) }
                    ):Play()

                    local function v257() -- line: 1249
                        -- upvalues:
                        --  [1] NewBounty (copy)

                        game:GetService("TweenService"):Create(
                            NewBounty,
                            TweenInfo.new(0.4, Enum.EasingStyle.Back),
                            { Position = UDim2.fromScale(0.5, -1) }
                        ):Play()
                    end

                    task.delay(3, v257)

                    return
                end

                if arg66 == "ExplodeRadius" then
                    local v258
                    v258, v243 = ...

                    for _ = 1, 15, 1 do
                        if v243 >= (Character.LowerTorso.Position - v258).magnitude then
                            local v264 = (1 - (Character.LowerTorso.Position - v258).magnitude / v243) * 2
                            local Humanoid_1 = Character.Humanoid
                            local v266 = v264 * math.random()
                            local v267 = v264 * math.random()
                            local New_28 = Vector3.new(v266, v267, v264 * math.random())
                            Humanoid_1.CameraOffset = New_28
                        end

                        task.wait()
                    end

                    local Humanoid_2 = Character.Humanoid
                    Humanoid_2.CameraOffset = Vector3.new(0, 0, 0)

                    return
                end

                if arg66 == "CartRide" then
                    local SeatPart = Character.Humanoid.SeatPart

                    if SeatPart then
                        if SeatPart:IsA("VehicleSeat") then
                            if SeatPart.Parent:FindFirstChild("RTWheel") then
                                animationTrack_8:Play(0.100000001, 1, 0)

                                while true do
                                    if Character.Humanoid.SeatPart ~= SeatPart then
                                        break
                                    end

                                    if SeatPart.Throttle == 1 then
                                        animationTrack_8:AdjustSpeed(1)
                                    elseif SeatPart.Throttle == -1 then
                                        animationTrack_8:AdjustSpeed(-1)
                                    else
                                        animationTrack_8:AdjustSpeed(0)
                                    end

                                    RunService.Heartbeat:wait()
                                end

                                animationTrack_8:Stop()

                                return
                            end
                        end
                    end
                else
                    local SeatPart_1

                    if arg66 == "Bicycling" then
                        SeatPart_1 = Character.Humanoid.SeatPart

                        if SeatPart_1 then
                            if SeatPart_1:IsA("VehicleSeat") then
                                if SeatPart_1.Parent:FindFirstChild("BikeModel") then
                                    animationTrack_7:Play(0.100000001, 1, 0)

                                    while true do
                                        if Character.Humanoid.SeatPart ~= SeatPart_1 then
                                            break
                                        end

                                        if SeatPart_1.Throttle == 1 then
                                            animationTrack_7:AdjustSpeed(1)
                                        elseif SeatPart_1.Throttle == -1 then
                                            animationTrack_7:AdjustSpeed(-1)
                                        else
                                            animationTrack_7:AdjustSpeed(0)
                                        end

                                        RunService.Heartbeat:wait()
                                    end

                                    animationTrack_7:Stop()

                                    return
                                end
                            end
                        end
                    else
                        local Highlight_4
                        local v297

                        if arg66 == "AddHighlightToItem" then
                            SeatPart_1, v297 = ...

                            if SeatPart_1 then
                                if v297:FindFirstChild("Highlight") then
                                    v297.Highlight:Destroy()
                                end

                                local New_29 = Instance.new("Highlight")
                                local FromRGB = Color3.fromRGB(255, 255, 255)
                                New_29.OutlineColor = FromRGB
                                New_29.Adornee = v297
                                New_29.FillTransparency = 1
                                New_29.OutlineTransparency = 1
                                New_29.Parent = v297
                                game:GetService("TweenService"):Create(
                                    New_29,
                                    TweenInfo.new(0.1),
                                    { OutlineTransparency = 0 }
                                ):Play()

                                return
                            end

                            if v297:FindFirstChild("Highlight") then
                                Highlight_4 = v297.Highlight
                                local tween = game:GetService("TweenService"):Create(
                                    Highlight_4,
                                    TweenInfo.new(0.2),
                                    { OutlineTransparency = 1 }
                                )
                                tween:Play()
                                tween.Completed:Wait()
                                Highlight_4:Destroy()

                                return
                            end
                        end

                        if arg66 == "AddSelectionToItem" then
                            Highlight_4, v297 = ...

                            if Highlight_4 then
                                if v297:FindFirstChild("SelectionBox") == nil then
                                    local New_31 = Instance.new("SelectionBox")
                                    New_31.Name = "SelectionBox"
                                    New_31.LineThickness = 0.02
                                    local Green_1 = BrickColor.Green().Color
                                    New_31.Color3 = Green_1
                                    New_31.SurfaceTransparency = 0.75
                                    local Green_2 = BrickColor.Green().Color
                                    New_31.SurfaceColor3 = Green_2
                                    New_31.Adornee = v297
                                    New_31.Parent = v297
                                    local New_32 = Instance.new("BillboardGui")
                                    New_32.Name = "BillboardGui"
                                    New_32.AlwaysOnTop = true
                                    local New_33 = UDim2.new(3, 0, 3, 0)
                                    New_32.Size = New_33
                                    local New_34 = Instance.new("TextLabel")
                                    New_34.BackgroundTransparency = 1
                                    New_34.TextScaled = true
                                    New_34.Size = UDim2.new(1, 0, 1, 0)
                                    local v318 = MainModule_m.AddComma(v297.Price.Value)
                                    New_34.Text = "$" .. v318
                                    New_34.Font = Enum.Font.GothamBold
                                    New_34.TextStrokeColor3 = Color3.new(0, 0, 0)
                                    New_34.TextStrokeTransparency = 0
                                    New_34.TextColor3 = BrickColor.Green().Color
                                    New_34.Parent = New_32
                                    New_32.Parent = v297

                                    return
                                end
                            elseif v297.FindFirstChild(v297, "SelectionBox") then
                                local SelectionBox_1 = v297.SelectionBox
                                SelectionBox_1.Destroy(SelectionBox_1)
                                local BillboardGui = v297.BillboardGui
                                BillboardGui.Destroy(BillboardGui)

                                return
                            end
                        elseif arg66 == "SelectionBoxAdd" then
                            Highlight_4, v297 = ...
                            local v322

                            if v297 then
                                v322 = Highlight_4.FindFirstChild(Highlight_4, "SelectionBox")

                                if v322 == nil then
                                    v322 = false

                                    if Highlight_4.Parent.Name ~= "Apartment" then
                                        v322 = true
                                        local New_35 = Instance.new("BillboardGui")
                                        New_35.Name = "BillboardGui"
                                        New_35.AlwaysOnTop = true
                                        New_35.Size = UDim2.new(3, 0, 3, 0)
                                        local TextLabel_1 = Instance.new("TextLabel")
                                        TextLabel_1.BackgroundTransparency = 1
                                        TextLabel_1.TextScaled = true
                                        TextLabel_1.Size = UDim2.new(1, 0, 1, 0)
                                        local Parent_4 = Highlight_4.Parent.Name
                                        TextLabel_1.Text = Parent_4 .. "'s House"
                                        TextLabel_1.Font = Enum.Font.SourceSansItalic
                                        TextLabel_1.TextColor3 = Color3.new(1, 1, 1)
                                        TextLabel_1.Parent = New_35
                                        New_35.Parent = Highlight_4
                                    else
                                        local New_36 = Instance.new("BillboardGui")
                                        New_36.Name = "BillboardGui"
                                        New_36.AlwaysOnTop = true
                                        New_36.Size = UDim2.new(3, 0, 3, 0)
                                        local TextLabel_2 = Instance.new("TextLabel")
                                        TextLabel_2.BackgroundTransparency = 1
                                        TextLabel_2.TextScaled = true
                                        TextLabel_2.Size = UDim2.new(1, 0, 1, 0)
                                        local v336 = MainModule_m.AddComma(
                                            ReplicatedStorage.HouseRentValue.Value
                                        )
                                        TextLabel_2.Text = "Rent $" .. v336
                                        TextLabel_2.Font = Enum.Font.GothamBold
                                        TextLabel_2.TextStrokeColor3 = Color3.new(0, 0, 0)
                                        TextLabel_2.TextStrokeTransparency = 0
                                        TextLabel_2.TextColor3 = BrickColor.Green().Color
                                        TextLabel_2.Parent = New_36
                                        New_36.Parent = Highlight_4
                                    end

                                    local New_37 = Instance.new("SelectionBox")
                                    New_37.Name = "SelectionBox"
                                    New_37.LineThickness = 0.02
                                    local v339 = BrickColor.Red().Color
                                    v339 = v322 and v339 or BrickColor.Green().Color
                                    New_37.Color3 = v339
                                    New_37.SurfaceTransparency = 0.75
                                    v339 = BrickColor.Red().Color
                                    v339 = v322 and v339 or BrickColor.Green().Color
                                    New_37.SurfaceColor3 = v339
                                    New_37.Adornee = Highlight_4
                                    New_37.Parent = Highlight_4

                                    return
                                end
                            else
                                v322 = Highlight_4.FindFirstChild(Highlight_4, "SelectionBox")

                                if v322 then
                                    local SelectionBox_2 = Highlight_4.SelectionBox
                                    SelectionBox_2.Destroy(SelectionBox_2)
                                end

                                if Highlight_4.FindFirstChild(Highlight_4, "BillboardGui") then
                                    local BillboardGui_1 = Highlight_4.BillboardGui
                                    BillboardGui_1.Destroy(BillboardGui_1)

                                    return
                                end
                            end
                        elseif arg66 == "CheckPlayerClose" then
                            if _G.GUN_COMBAT_TOGGLE then
                                local Players_3 = workspace.Players
                                local v342 = pairs
                                local v343 = Players_3
                                local v344
                                v342, v344, v343 = v342(Players_3.GetChildren(v343))

                                while true do
                                    task.wait()
                                    local v345 = v342
                                    local v346 = v344
                                    v345, v346 = v345(v346, v343)

                                    if not v345 then
                                        break
                                    end

                                    v343 = v345
                                    local v348 = Character
                                    local FindFirstChild_2 = v346.FindFirstChild(v346, "Humanoid")
                                    local Humanoid = v346.Humanoid.Health
                                    local FindFirstChild_3 = v346.FindFirstChild(v346, "UpperTorso")
                                    local Magnitude = (v346.UpperTorso.Position - Character.UpperTorso.Position).magnitude

                                    if v346 ~= v348 and FindFirstChild_2 and Humanoid > 0 and FindFirstChild_3 and Magnitude < 5 then
                                        MainGameEvent.FireServer(
                                            MainGameEvent,
                                            "GunCombatToggle",
                                            true
                                        )

                                        return
                                    end
                                end

                                MainGameEvent.FireServer(MainGameEvent, "GunCombatToggle", false)

                                return
                            end

                            MainGameEvent.FireServer(MainGameEvent, "GunCombatToggle", false)

                            return
                        else
                            if arg66 == "BOOMBOX" then
                                local v360 = ...
                                local Activated_2 = MainScreenGui.BoomboxFrame.TextButton.Activated
                                Activated_2.connect(Activated_2, function() -- line: 1476
                                    -- upvalues:
                                    --  [1] MainGameEvent (ref)
                                    --  [2] MainScreenGui (ref)

                                    MainGameEvent.FireServer(
                                        MainGameEvent,
                                        "Boombox",
                                        MainScreenGui.BoomboxFrame.TextBox.Text
                                    )
                                end)
                                local Activated_3 = MainScreenGui.BoomboxFrame.TextButton2.Activated
                                Activated_3.connect(Activated_3, function() -- line: 1480
                                    -- upvalues:
                                    --  [1] MainGameEvent (ref)

                                    MainGameEvent.FireServer(MainGameEvent, "BoomboxStop")
                                end)
                                local BoomboxFrame = MainScreenGui.BoomboxFrame
                                BoomboxFrame.Visible = true
                                local Equipped = v360.Equipped
                                Equipped.connect(Equipped, function() -- line: 1485
                                    -- upvalues:
                                    --  [1] MainScreenGui (ref)

                                    MainScreenGui.BoomboxFrame.Visible = true
                                end)
                                local Unequipped = v360.Unequipped
                                Unequipped.connect(Unequipped, function() -- line: 1489
                                    -- upvalues:
                                    --  [1] MainScreenGui (ref)

                                    MainScreenGui.BoomboxFrame.Visible = false
                                end)

                                return
                            end

                            if arg66 == "updateCrewStuff" then
                                updateCrewStuff()

                                return
                            end

                            if arg66 == "FireworkText" then
                                if MainScreenGui.FindFirstChild(MainScreenGui, "Fireworktext_") then
                                    return
                                end

                                local Fireworktext_TextBox = Instance.new("TextBox")
                                Fireworktext_TextBox.Name = "Fireworktext_"
                                local New_38 = UDim2.new(0, 300, 0, 50)
                                Fireworktext_TextBox.Size = New_38
                                local New_39 = Color3.new(1, 1, 1)
                                Fireworktext_TextBox.BackgroundColor3 = New_39
                                Fireworktext_TextBox.BorderSizePixel = 0
                                local New_40 = Vector2.new(0.5, 0.5)
                                Fireworktext_TextBox.AnchorPoint = New_40
                                local New_41 = UDim2.new(0.5, 0, 0.5, 0)
                                Fireworktext_TextBox.Position = New_41
                                Fireworktext_TextBox.Text = "Write anything less than 40 characters"
                                local New_42 = Instance.new("TextButton")
                                local New_43 = Vector2.new(0.5, 0)
                                New_42.AnchorPoint = New_43
                                local New_44 = UDim2.new(0.5, 0, 1.25, 0)
                                New_42.Position = New_44
                                New_42.BorderSizePixel = 0
                                local New_45 = UDim2.new(0.5, 0, 1, 0)
                                New_42.Size = New_45
                                New_42.Text = "CONFIRM"
                                New_42.Font = Enum.Font.SourceSansSemibold
                                New_42.TextSize = 30
                                New_42.TextStrokeTransparency = 0
                                local New_46 = Color3.new(1, 1, 1)
                                New_42.TextColor3 = New_46
                                local New_47 = Color3.new(0, 0, 0)
                                New_42.TextStrokeColor3 = New_47
                                local New_48 = Color3.new(0.333333, 1, 0.498039)
                                New_42.BackgroundColor3 = New_48
                                New_42.Parent = Fireworktext_TextBox
                                local New_49 = Instance.new("UICorner")
                                local New_50 = UDim.new(0.5, 0)
                                New_49.CornerRadius = New_50
                                New_49.Parent = New_42
                                local Clone = New_49.Clone(New_49)
                                Clone.Parent = Fireworktext_TextBox
                                Fireworktext_TextBox.Parent = MainScreenGui
                                local Changed = Fireworktext_TextBox.Changed
                                Changed.connect(Changed, function() -- line: 1529
                                    -- upvalues:
                                    --  [1] Fireworktext_TextBox (copy)

                                    Fireworktext_TextBox.Text = string.sub(
                                        Fireworktext_TextBox.Text,
                                        0,
                                        40
                                    )
                                end)
                                local Activated = New_42.Activated
                                local v400 = false

                                local function v401() -- line: 1534
                                    -- upvalues:
                                    --  [1] MainGameEvent (ref)
                                    --  [2] Fireworktext_TextBox (copy)
                                    --  [3] v400 (ref)

                                    MainGameEvent.FireServer(
                                        MainGameEvent,
                                        "FireworkText",
                                        Fireworktext_TextBox.Text
                                    )
                                    v400 = true
                                end

                                Activated.connect(Activated, v401)
                                local v403

                                repeat
                                    local Heartbeat = RunService.Heartbeat
                                    Heartbeat.wait(Heartbeat)
                                    v403 = "[Firework]"
                                until Character.FindFirstChild(Character, v403) == nil or v400 == true

                                Fireworktext_TextBox.Destroy(Fireworktext_TextBox)

                                return
                            elseif arg66 == "DropMoney" then
                                if ... == false then
                                    MainScreenGui.WalletDrop.Visible = false
                                else
                                    local Visible = MainScreenGui.WalletDrop.Visible
                                    MainScreenGui.WalletDrop.Visible = not Visible
                                end

                                if not _G.WalletDropConnections then
                                    _G.WalletDropConnections = true
                                    local Activated_1 = MainScreenGui.WalletDrop.TextButton.Activated
                                    local v408 = false
                                    Activated_1.connect(Activated_1, function() -- line: 1563
                                        -- upvalues:
                                        --  [1] v408 (ref)
                                        --  [2] MainGameEvent (ref)
                                        --  [3] MainScreenGui (ref)

                                        if v408 == false then
                                            v408 = true
                                            MainGameEvent.FireServer(
                                                MainGameEvent,
                                                "DropMoney",
                                                MainScreenGui.WalletDrop.TextBox.Text
                                            )
                                            task.wait(0.1)
                                            v408 = false
                                        end
                                    end)
                                end
                            end
                        end
                    end
                end
            end
        end

        return
    end
end)

if _G.GUN_COMBAT_TOGGLE then
    MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(176, 255, 102)
else
    MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(255, 108, 89)
end

MainScreenGui.GunCombatToggle.Activated:connect(function() -- line: 1585
    -- upvalues:
    --  [1] MainScreenGui (copy)

    _G.GUN_COMBAT_TOGGLE = not _G.GUN_COMBAT_TOGGLE

    if _G.GUN_COMBAT_TOGGLE then
        MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(176, 255, 102)

        return
    end

    MainScreenGui.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(255, 108, 89)
end)
MainScreenGui.AmmoFrame:WaitForChild("Frame")
Character.ChildAdded:connect(function(child_16: Instance) -- line: 1595
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] Character (copy)
    --  [3] MainScreenGui (copy)
    --  [4] ReplicatedStorage (copy)

    if child_16:IsA("Tool") then
        local v410 = MainModule_m.GunHold(Character)

        if v410 then
            for _, val_12 in pairs(MainScreenGui.AmmoFrame.Frame:GetChildren()) do
                if val_12:IsA("ImageLabel") then
                    val_12:Destroy()
                end
            end

            local Value_3 = v410[1].MaxAmmo.Value

            for index_3 = 1, Value_3 do
                local v412 = ReplicatedStorage.AmmoG:Clone()
                v412.Name = Value_3 + 1 - index_3
                v412.Parent = MainScreenGui.AmmoFrame.Frame
            end
        end
    end
end)
RunService:BindToRenderStep("GunAmmo", Enum.RenderPriority.Last.Value - 1, function() -- line: 1614
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] Character (copy)
    --  [3] MainScreenGui (copy)
    --  [4] LocalPlayer (copy)

    local v414 = MainModule_m.GunHold(Character)

    if v414 then
        if MainScreenGui.AmmoFrame.Visible == false then
            MainScreenGui.AmmoFrame.Visible = true
        end

        if v414[1] then
            local Value_4 = v414[1].Ammo.Value

            if LocalPlayer.DataFolder.Inventory:FindFirstChild(v414[1].Name) then
                local _ = LocalPlayer.DataFolder.Inventory[v414[1].Name].Value
            end

            MainScreenGui.AmmoFrame.AmmoText.Text = "\226\136\158"

            for index_4 = 1, v414[1].MaxAmmo.Value do
                if Value_4 >= index_4 then
                    MainScreenGui.AmmoFrame.Frame[tostring(index_4)].ImageColor3 = Color3.fromRGB(
                        255,
                        255,
                        255
                    )
                else
                    MainScreenGui.AmmoFrame.Frame[tostring(index_4)].ImageColor3 = Color3.fromRGB(
                        121,
                        121,
                        121
                    )
                end
            end

            return
        end
    elseif MainScreenGui.AmmoFrame.Visible == true then
        MainScreenGui.AmmoFrame.Visible = false
    end
end)
local v417 = _G.TimerMoney
local v418 = _G

if not v417 then
    v417 = tick()
end

v418.TimerMoney = v417
Character:WaitForChild("Humanoid")
local t_45 = { Timer = tick(), Time = 0 }
local v419 = false
Character.Humanoid.Jumping:connect(function() -- line: 1647
    -- upvalues:
    --  [1] t_45 (copy)
    --  [2] v419 (ref)

    if tick() - t_45.Timer > 2 then
        t_45.Time = 0
    end

    t_45.Time += 1
    t_45.Timer = tick()

    if t_45.Time > 4 and v419 == false then
        v419 = true
        task.wait(1.5)
        v419 = false
    end
end)
tick()
game.Lighting.PepperSprayBlur.Enabled = false
local ProximityPrompt = Instance.new("ProximityPrompt")
ProximityPrompt.ActionText = "Pick"
ProximityPrompt.ObjectText = "ff"
ProximityPrompt.HoldDuration = 1
ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.Q
local v421 = false
ProximityPrompt.Triggered:connect(function() -- line: 1667
    -- upvalues:
    --  [1] v421 (ref)
    --  [2] MainGameEvent (copy)

    if v421 == false then
        v421 = true
        MainGameEvent:FireServer("fgwge")
        task.wait(2)
        v421 = false
    end
end)

local _ = function(arg69, arg70) --[[ u36 ]] -- line: 1676
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] mouse (copy)
    --  [3] animationTrack_1 (copy)

    pcall(function() -- line: 1677
        -- upvalues:
        --  [1] MainScreenGui (ref)
        --  [2] arg69 (copy)
        --  [3] mouse (ref)
        --  [4] animationTrack_1 (ref)
        --  [5] arg70 (copy)

        if CursorImageCheck() then
            MainScreenGui.Aim.BackgroundTransparency = 1
            MainScreenGui.Aim.CursorImage.Visible = true
            MainScreenGui.Aim.Top.Visible = false
            MainScreenGui.Aim.Bottom.Visible = false
            MainScreenGui.Aim.Right.Visible = false
            MainScreenGui.Aim.Left.Visible = false
        else
            MainScreenGui.Aim.BackgroundTransparency = 0
            MainScreenGui.Aim.CursorImage.Visible = false
            MainScreenGui.Aim.Top.Visible = true
            MainScreenGui.Aim.Bottom.Visible = true
            MainScreenGui.Aim.Right.Visible = true
            MainScreenGui.Aim.Left.Visible = true
        end

        if arg69 then
            _G.Aimed = true
            _G.UpdateAimed(true)
            MainScreenGui.Aim.Visible = true
            MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                UDim2.new(0, 20, 0, 20),
                0.8
            )
            MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                UDim2.new(0.5, 0, 0.5, -9),
                0.8
            )
            MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                UDim2.new(0.5, 0, 0.5, 9),
                0.8
            )
            MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                UDim2.new(0.5, 9, 0.5, 0),
                0.8
            )
            MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                UDim2.new(0.5, -9, 0.5, 0),
                0.8
            )

            if not _G.MobileShiftLock then
                MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
            else
                MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
            end

            mouse.Icon = "rbxassetid://33410686"

            if not animationTrack_1.IsPlaying then
                animationTrack_1:Play()

                return
            end
        else
            _G.Aimed = false
            MainScreenGui.Aim.Visible = if not arg70 then false else true
            MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                UDim2.new(0, 28, 0, 28),
                1
            )
            MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                UDim2.new(0.5, 0, 0.5, -15),
                1
            )
            MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                UDim2.new(0.5, 0, 0.5, 15),
                1
            )
            MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                UDim2.new(0.5, 15, 0.5, 0),
                1
            )
            MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                UDim2.new(0.5, -15, 0.5, 0),
                1
            )

            if not _G.MobileShiftLock then
                MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
            else
                MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
            end

            mouse.Icon = if not arg70 then "" else "rbxassetid://33410686"

            if animationTrack_1.IsPlaying then
                animationTrack_1:Stop()
                _G.UpdateAimed(false)
            end
        end
    end)
end

_G.MobileShiftLock = false
MainScreenGui.Crew.BottomLeft.Frame.MouseLock.Activated:connect(function() -- line: 1747
    -- upvalues:
    --  [1] v22 (ref)

    v22 = not v22
    _G.MobileShiftLock = v22
    _G.UpdateAimed(v22)
end)
local Humanoid_3 = Character:FindFirstChildOfClass("Humanoid")
local v424 = 0
local v425 = false
local v426 = false
RunService.Heartbeat:connect(function() -- line: 1763
    -- upvalues:
    --  [1] BodyEffects (copy)
    --  [2] Character (copy)
    --  [3] v30 (ref)
    --  [4] MainScreenGui (copy)
    --  [5] v421 (ref)
    --  [6] ProximityPrompt (copy)
    --  [7] v19 (ref)
    --  [8] v419 (ref)
    --  [9] LocalPlayer (copy)
    --  [10] MainGameEvent (copy)
    --  [11] ReplicatedStorage (copy)
    --  [12] animationTrack_5 (copy)
    --  [13] MainModule_m (copy)
    --  [14] CurrentCamera (copy)
    --  [15] mouse (copy)
    --  [16] v22 (ref)
    --  [17] animationTrack_1 (copy)
    --  [18] v425 (ref)
    --  [19] StarterGui (copy)
    --  [20] v426 (ref)
    --  [21] Humanoid_3 (copy)
    --  [22] v424 (ref)

    local v427 = 16
    local v428 = 50

    if
        not BodyEffects.Attacking.Value
        and Character:FindFirstChild("[Knife]")
        and not BodyEffects.Reload.Value
    then
        v428 += 10
        v427 += 5
    end

    if BodyEffects.Movement:FindFirstChild("SuperSpeed") then
        v427 = 70
    end

    if BodyEffects.Movement:FindFirstChild("HighJump") then
        v428 = 75
    end

    if v30 or Character.Head:FindFirstChild("GOT_PEPPER_SPRAY") then
        v427 *= 0.4
    end

    if Character.Head:FindFirstChild("GOT_PEPPER_SPRAY") then
        if MainScreenGui.PepperSpray.Visible == false then
            MainScreenGui.PepperSpray.Visible = true
            game.Lighting.PepperSprayBlur.Enabled = true
        end

        local v429 = tick() / 2 % 1
        MainScreenGui.PepperSpray.BackgroundTransparency = 0.6 + v429 * 0.2
        local PepperSpray = MainScreenGui.PepperSpray
        local color_3 = Color3.fromRGB(255, 33, 33)
        local v430 = Color3.fromRGB(255, 120, 75)
        PepperSpray.BackgroundColor3 = color_3:Lerp(v430, v429)
        local v431 = tick() * 10
        local PepperSprayBlur = game.Lighting.PepperSprayBlur
        v430 = math.floor(v431 / 6) % 2 == 0 and v431 % 6 or 6 - v431 % 6
        PepperSprayBlur.Size = 8 + v430
    elseif MainScreenGui.PepperSpray.Visible == true then
        MainScreenGui.PepperSpray.Visible = false
        game.Lighting.PepperSprayBlur.Enabled = false
    end

    if Character.Humanoid.Health < 55 then
        v427 *= 0.8
    end

    if BodyEffects.Grabbed.Value ~= nil then
        v427 -= 4
    end

    if Character.Humanoid.FloorMaterial == Enum.Material.Snow and v421 == false and v30 == true then
        ProximityPrompt.Parent = Character
    else
        ProximityPrompt.Parent = nil
    end

    if
        not v30
        and v19
        and Character.Humanoid.Health > 55
        and Character.Humanoid.MoveDirection.magnitude > 0
        and BodyEffects["K.O"].Value == false
        and BodyEffects.Movement:FindFirstChild("NoWalkSpeed") == nil
        and BodyEffects.Movement:FindFirstChild("ReduceWalk") == nil
        and BodyEffects.Movement:FindFirstChild("NoJumping") == nil
        and BodyEffects:FindFirstChild("Block") == nil
    then
        if not (if BodyEffects:findFirstChild("Symbiote") and BodyEffects.Symbiote.Value == false then true else false) then
            v427 += 6

            if BodyEffects.Movement:findFirstChild("SuperSpeed") then
                v427 += 30
            end

            if BodyEffects.Movement:findFirstChild("FastSprint") then
                v427 += 9
            end
        end
    end

    if BodyEffects:FindFirstChild("Block") then
        v427 = 5
    end

    if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild("NoWalkSpeed") then
        v427 = 0
    end

    if BodyEffects.Movement:FindFirstChild("HulkJump") then
        v428 = 90
    end

    if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild("NoJumping") or v419 then
        v428 = 0
    end

    if BodyEffects.Movement:FindFirstChild("ReduceWalk") or BodyEffects.Reload.Value == true then
        v427 -= 9
    end

    if
        LocalPlayer.DataFolder.Information.Sprint.Value == true
        and Character.Humanoid.MoveDirection.magnitude > 0
        and BodyEffects["K.O"].Value == false
        and BodyEffects.Movement:FindFirstChild("NoWalkSpeed") == nil
        and BodyEffects:FindFirstChild("Block") == nil
    then
        v427 = 22
    end

    if Character:FindFirstChild("Parachute-BattleRoyale") then
        v427 = 65

        if workspace.Gravity > 150 then
            workspace.Gravity = 5
        end

        if workspace:FindPartOnRayWithWhitelist(
            Ray.new(
                Character.HumanoidRootPart.Position,
                (Vector3.new(0, -5 * Character.HumanoidRootPart.Size.y, 0))
            ),
            { workspace.MAP }
        ) then
            MainGameEvent:FireServer("RemoveParachute")
        end
    elseif workspace.Gravity < 150 then
        workspace.Gravity = 196.2
    end

    local maximum = math.max(0, v427)
    _G.CurrentWS = maximum
    Character.Humanoid.WalkSpeed = maximum
    Character.Humanoid.JumpPower = math.max(0, v428)
    MainScreenGui.Bar.Energy.bar.Size = UDim2.new(
        BodyEffects.Defense.Value / 100 * 0.95,
        0,
        0.83,
        0
    )
    MainScreenGui.Bar.Armor.bar.Size = UDim2.new(
        BodyEffects.Armor.Value / ReplicatedStorage.MaxArmor.Value * 0.95,
        0,
        0.83,
        0
    )
    MainScreenGui.Bar.Armor.firebar.Size = UDim2.new(
        BodyEffects.FireArmor.Value / ReplicatedStorage.MaxArmor.Value * 0.95,
        0,
        0.83,
        0
    )
    MainScreenGui.Bar.HP.bar.Size = UDim2.new(
        Character.Humanoid.Health / Character.Humanoid.MaxHealth * 0.95,
        0,
        0.83,
        0
    )
    local floorValue_1 = math.floor(Character.Humanoid.Health)
    v428 = math.floor(Character.Humanoid.MaxHealth)
    v427 = math.floor(ReplicatedStorage.MaxArmor.Value)
    local floorValue_2 = math.floor(BodyEffects.Armor.Value)
    MainScreenGui.Bar.HP.TextLabel.Text = tostring(floorValue_1 .. "/" .. v428)
    MainScreenGui.Bar.Armor.TextLabel.Text = tostring(floorValue_2 .. "/" .. v427)

    if v30 then
        if not animationTrack_5.IsPlaying then
            animationTrack_5:Play()
        end

        if Character.Humanoid.MoveDirection.magnitude > 0 then
            animationTrack_5:AdjustSpeed(1)
        else
            animationTrack_5:AdjustSpeed(0)
        end
    elseif animationTrack_5.IsPlaying then
        animationTrack_5:Stop()
    end

    local v439 = MainModule_m.GunHold(Character)
    _G.HoldGunBool = v439

    if v439 and BodyEffects:FindFirstChild("Block") == nil then
        MainGameEvent:FireServer(
            "Z3eHooDMSOUEPoS233^+",
            if not _G.MobileShiftLock then mouse.Hit.p else CurrentCamera.CFrame.p + CurrentCamera.CFrame.LookVector * 60
        )

        if MainModule_m.IsMobile() then
            MainScreenGui.ShootButton.Visible = true
        end

        if v22 then
            local v441 = nil
            local v442 = true
            pcall(function() -- line: 1677
                -- upvalues:
                --  [1] MainScreenGui (ref)
                --  [2] v442 (copy)
                --  [3] mouse (ref)
                --  [4] animationTrack_1 (ref)
                --  [5] v441 (copy)

                if CursorImageCheck() then
                    MainScreenGui.Aim.BackgroundTransparency = 1
                    MainScreenGui.Aim.CursorImage.Visible = true
                    MainScreenGui.Aim.Top.Visible = false
                    MainScreenGui.Aim.Bottom.Visible = false
                    MainScreenGui.Aim.Right.Visible = false
                    MainScreenGui.Aim.Left.Visible = false
                else
                    MainScreenGui.Aim.BackgroundTransparency = 0
                    MainScreenGui.Aim.CursorImage.Visible = false
                    MainScreenGui.Aim.Top.Visible = true
                    MainScreenGui.Aim.Bottom.Visible = true
                    MainScreenGui.Aim.Right.Visible = true
                    MainScreenGui.Aim.Left.Visible = true
                end

                if v442 then
                    _G.Aimed = true
                    _G.UpdateAimed(true)
                    MainScreenGui.Aim.Visible = true
                    MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                        UDim2.new(0, 20, 0, 20),
                        0.8
                    )
                    MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, -9),
                        0.8
                    )
                    MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, 9),
                        0.8
                    )
                    MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                        UDim2.new(0.5, 9, 0.5, 0),
                        0.8
                    )
                    MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                        UDim2.new(0.5, -9, 0.5, 0),
                        0.8
                    )

                    if not _G.MobileShiftLock then
                        MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                    else
                        MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                    end

                    mouse.Icon = "rbxassetid://33410686"

                    if not animationTrack_1.IsPlaying then
                        animationTrack_1:Play()

                        return
                    end
                else
                    _G.Aimed = false
                    MainScreenGui.Aim.Visible = if not v441 then false else true
                    MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                        UDim2.new(0, 28, 0, 28),
                        1
                    )
                    MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, -15),
                        1
                    )
                    MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, 15),
                        1
                    )
                    MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                        UDim2.new(0.5, 15, 0.5, 0),
                        1
                    )
                    MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                        UDim2.new(0.5, -15, 0.5, 0),
                        1
                    )

                    if not _G.MobileShiftLock then
                        MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                    else
                        MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                    end

                    mouse.Icon = if not v441 then "" else "rbxassetid://33410686"

                    if animationTrack_1.IsPlaying then
                        animationTrack_1:Stop()
                        _G.UpdateAimed(false)
                    end
                end
            end)
        else
            local v445 = true
            local v446 = false
            pcall(function() -- line: 1677
                -- upvalues:
                --  [1] MainScreenGui (ref)
                --  [2] v446 (copy)
                --  [3] mouse (ref)
                --  [4] animationTrack_1 (ref)
                --  [5] v445 (copy)

                if CursorImageCheck() then
                    MainScreenGui.Aim.BackgroundTransparency = 1
                    MainScreenGui.Aim.CursorImage.Visible = true
                    MainScreenGui.Aim.Top.Visible = false
                    MainScreenGui.Aim.Bottom.Visible = false
                    MainScreenGui.Aim.Right.Visible = false
                    MainScreenGui.Aim.Left.Visible = false
                else
                    MainScreenGui.Aim.BackgroundTransparency = 0
                    MainScreenGui.Aim.CursorImage.Visible = false
                    MainScreenGui.Aim.Top.Visible = true
                    MainScreenGui.Aim.Bottom.Visible = true
                    MainScreenGui.Aim.Right.Visible = true
                    MainScreenGui.Aim.Left.Visible = true
                end

                if v446 then
                    _G.Aimed = true
                    _G.UpdateAimed(true)
                    MainScreenGui.Aim.Visible = true
                    MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                        UDim2.new(0, 20, 0, 20),
                        0.8
                    )
                    MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, -9),
                        0.8
                    )
                    MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, 9),
                        0.8
                    )
                    MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                        UDim2.new(0.5, 9, 0.5, 0),
                        0.8
                    )
                    MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                        UDim2.new(0.5, -9, 0.5, 0),
                        0.8
                    )

                    if not _G.MobileShiftLock then
                        MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                    else
                        MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                    end

                    mouse.Icon = "rbxassetid://33410686"

                    if not animationTrack_1.IsPlaying then
                        animationTrack_1:Play()

                        return
                    end
                else
                    _G.Aimed = false
                    MainScreenGui.Aim.Visible = if not v445 then false else true
                    MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                        UDim2.new(0, 28, 0, 28),
                        1
                    )
                    MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, -15),
                        1
                    )
                    MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, 15),
                        1
                    )
                    MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                        UDim2.new(0.5, 15, 0.5, 0),
                        1
                    )
                    MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                        UDim2.new(0.5, -15, 0.5, 0),
                        1
                    )

                    if not _G.MobileShiftLock then
                        MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                    else
                        MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                    end

                    mouse.Icon = if not v445 then "" else "rbxassetid://33410686"

                    if animationTrack_1.IsPlaying then
                        animationTrack_1:Stop()
                        _G.UpdateAimed(false)
                    end
                end
            end)
        end

        MainScreenGui.GunCombatToggle.Visible = false
    else
        MainScreenGui.GunCombatToggle.Visible = false
        MainScreenGui.ShootButton.Visible = false
        local v449 = false
        local v450 = nil
        pcall(function() -- line: 1677
            -- upvalues:
            --  [1] MainScreenGui (ref)
            --  [2] v449 (copy)
            --  [3] mouse (ref)
            --  [4] animationTrack_1 (ref)
            --  [5] v450 (copy)

            if CursorImageCheck() then
                MainScreenGui.Aim.BackgroundTransparency = 1
                MainScreenGui.Aim.CursorImage.Visible = true
                MainScreenGui.Aim.Top.Visible = false
                MainScreenGui.Aim.Bottom.Visible = false
                MainScreenGui.Aim.Right.Visible = false
                MainScreenGui.Aim.Left.Visible = false
            else
                MainScreenGui.Aim.BackgroundTransparency = 0
                MainScreenGui.Aim.CursorImage.Visible = false
                MainScreenGui.Aim.Top.Visible = true
                MainScreenGui.Aim.Bottom.Visible = true
                MainScreenGui.Aim.Right.Visible = true
                MainScreenGui.Aim.Left.Visible = true
            end

            if v449 then
                _G.Aimed = true
                _G.UpdateAimed(true)
                MainScreenGui.Aim.Visible = true
                MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                    UDim2.new(0, 20, 0, 20),
                    0.8
                )
                MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, -9),
                    0.8
                )
                MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, 9),
                    0.8
                )
                MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                    UDim2.new(0.5, 9, 0.5, 0),
                    0.8
                )
                MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                    UDim2.new(0.5, -9, 0.5, 0),
                    0.8
                )

                if not _G.MobileShiftLock then
                    MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                else
                    MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                end

                mouse.Icon = "rbxassetid://33410686"

                if not animationTrack_1.IsPlaying then
                    animationTrack_1:Play()

                    return
                end
            else
                _G.Aimed = false
                MainScreenGui.Aim.Visible = if not v450 then false else true
                MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                    UDim2.new(0, 28, 0, 28),
                    1
                )
                MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, -15),
                    1
                )
                MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, 15),
                    1
                )
                MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                    UDim2.new(0.5, 15, 0.5, 0),
                    1
                )
                MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                    UDim2.new(0.5, -15, 0.5, 0),
                    1
                )

                if not _G.MobileShiftLock then
                    MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                else
                    MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                end

                mouse.Icon = if not v450 then "" else "rbxassetid://33410686"

                if animationTrack_1.IsPlaying then
                    animationTrack_1:Stop()
                    _G.UpdateAimed(false)
                end
            end
        end)
    end

    if tick() - _G.TimerMoney > 360 then
        _G.TimerMoney = tick()
        MainGameEvent:FireServer("TimerMoney")
    end

    if MainModule_m.IsMobile() then
        if
            Character:FindFirstChild("Combat")
            or Character:FindFirstChild("[Pitchfork]")
            or Character:FindFirstChild("[Knife]")
            or Character:FindFirstChild("[Bat]")
            or Character:FindFirstChild("[Shovel]")
            or Character:FindFirstChild("[SledgeHammer]")
            or Character:FindFirstChild("[StopSign]")
            or Character:FindFirstChild("[Katana]")
        then
            MainScreenGui.ChargeButton.Visible = true
        else
            MainScreenGui.ChargeButton.Visible = false
        end

        if Character:FindFirstChild("[Taser]") then
            MainScreenGui.TaseButton.Visible = true
        else
            MainScreenGui.TaseButton.Visible = false
        end

        MainScreenGui.Leaderboard.Visible = false

        if v425 == false then
            v425 = true
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
        end
    else
        MainScreenGui.Leaderboard.Size = UDim2.new(0, 200, 0, 320)
        MainScreenGui.Leaderboard.TextButton.Visible = false

        if v425 then
            v425 = false
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        end
    end

    if _G.Snowing and _G.Reduce_Lag ~= true then
        if _G.SnowingDebug == nil then
            _G.SnowingDebug = tick()
        end

        local v455 = _G.SnowBlock

        if v455 == nil then
            v455 = ReplicatedStorage.SnowBlock:Clone()
            v455.Parent = workspace.Ignored
            _G.SnowBlock = v455
        end

        v455.CFrame = CFrame.new(CurrentCamera.CFrame.p) + Vector3.new(0, 10, 0) + CurrentCamera.CFrame.lookVector * Vector3.new(3, 0, 3)

        if tick() - _G.SnowingDebug > 0.8 then
            local P_2 = CurrentCamera.CFrame.p
            local v458 = workspace:FindPartOnRayWithWhitelist(
                Ray.new(Vector3.new(P_2.x, 250, P_2.z), (Vector3.new(0, P_2.y - 250, 0))),
                { workspace.MAP }
            )

            if v458 then
                if v458.Material ~= Enum.Material.Grass then
                    v455.ParticleEmitter.Enabled = false
                    game.Lighting.SnowBlur.Enabled = false
                else
                    game.Lighting.SnowBlur.Enabled = true
                    v455.ParticleEmitter.Enabled = true
                end
            else
                game.Lighting.SnowBlur.Enabled = true
                v455.ParticleEmitter.Enabled = true
            end

            _G.SnowingDebug = tick()
        end

        if game.ReplicatedStorage.BattleRoyale.Value then
            if workspace.Ignored:FindFirstChild("CylinderFF") then
                v455 = workspace.Ignored.CylinderFF.Size.x * 0.5
                local Position_35 = workspace.Ignored.CylinderFF.Position

                if v455 <= (Vector3.new(
                    CurrentCamera.CFrame.x,
                    Position_35.y,
                    CurrentCamera.CFrame.z
                ) - Position_35).magnitude then
                    if MainScreenGui:FindFirstChild("ZONE_FF") == nil then
                        local Frame_2 = Instance.new("Frame")
                        Frame_2.Name = "ZONE_FF"
                        Frame_2.BackgroundColor3 = workspace.Ignored.CylinderFF.Color
                        Frame_2.BackgroundTransparency = 0.5
                        Frame_2.Size = UDim2.new(1, 0, 1, 50)
                        Frame_2.Position = UDim2.new(0, 0, 0, -50)
                        Frame_2.Parent = MainScreenGui
                    end
                elseif MainScreenGui:FindFirstChild("ZONE_FF") then
                    MainScreenGui.ZONE_FF:Destroy()
                end

                if v455 <= (Vector3.new(
                    Character.LowerTorso.Position.x,
                    Position_35.y,
                    Character.LowerTorso.Position.z
                ) - Position_35).magnitude then
                    MainGameEvent:FireServer("TakePoisonDamage")
                end
            end

            MainScreenGui.BattleRoyaleFFA.Remaining.Text = game.ReplicatedStorage.BattleRoyale.Alive.Value
            MainScreenGui.BattleRoyaleFFA.Visible = true

            if
                workspace.Ignored:FindFirstChild("HELICOPTER1")
                and workspace.Ignored:FindFirstChild("HELICOPTER2")
            then
                CurrentCamera.CameraType = Enum.CameraType.Custom

                if tonumber(string.byte(LocalPlayer.Name)) % 2 == 0 then
                    CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER1

                    return
                end

                CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER2

                return
            end

            if BodyEffects.Dead.Value == false then
                if v426 == false and workspace.Ignored:FindFirstChild("CylinderFF") then
                    v426 = true
                    CurrentCamera.CameraSubject = Humanoid_3

                    return
                end
            else
                MainScreenGui.BattleRoyaleFFA.Next.Visible = true
                MainScreenGui.BattleRoyaleFFA.Back.Visible = true
                MainScreenGui.BattleRoyaleFFA.Spectate.Visible = true
                MainScreenGui.BattleRoyaleFFA.BG.Visible = true
                local v461 = game.Players:GetChildren()[v424 % #game.Players:GetChildren() + 1]
                CurrentCamera.CameraSubject = v461.Character.Humanoid
                MainScreenGui.BattleRoyaleFFA.Spectate.Text = v461.Name
            end
        end
    end
end)
MainScreenGui.BattleRoyaleFFA.Next.MouseButton1Click:connect(function() -- line: 2031
    -- upvalues:
    --  [1] v424 (ref)

    v424 += 1
end)
MainScreenGui.BattleRoyaleFFA.Back.MouseButton1Click:connect(function() -- line: 2035
    -- upvalues:
    --  [1] v424 (ref)

    v424 = 1
end)
BodyEffects.ChildAdded:connect(function(child_17: Instance) -- line: 2039
    -- upvalues:
    --  [1] CurrentCamera (copy)
    --  [2] Character (copy)

    if
        child_17.Name == "CharCam"
        and child_17.Value ~= nil
        and child_17.Value:findFirstChild("Humanoid")
    then
        CurrentCamera.CameraSubject = child_17.Value.Humanoid
        child_17.Value.Changed:connect(function() -- line: 2042
            -- upvalues:
            --  [1] child_17 (copy)
            --  [2] CurrentCamera (ref)
            --  [3] Character (ref)

            if child_17.Value.Parent == nil then
                child_17:Destroy()
                CurrentCamera.CameraSubject = Character.Humanoid
            end
        end)
    end
end)
BodyEffects.ChildRemoved:connect(function(child_18: Instance) -- line: 2051
    -- upvalues:
    --  [1] CurrentCamera (copy)
    --  [2] Character (copy)

    if child_18.Name == "CharCam" then
        CurrentCamera.CameraSubject = Character.Humanoid
    end
end)
local v462 = false
MainScreenGui.ChargeButton.Activated:connect(function() -- line: 2059
    -- upvalues:
    --  [1] v462 (ref)
    --  [2] MainGameEvent (copy)

    if v462 == false then
        v462 = true
        MainGameEvent:FireServer("ChargeButton")
        wait(0.5)
        v462 = false
    end
end)
MainScreenGui.ShootButton.Activated:connect(function() -- line: 2068
    -- upvalues:
    --  [1] v462 (ref)
    --  [2] MainGameEvent (copy)

    if v462 == false then
        v462 = true
        MainGameEvent:FireServer("ShootButton")
        wait()
        v462 = false
    end
end)
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)

local function v_u_682(arg73) -- line: 2078
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] MainModule_m (copy)

    local v463 = MainScreenGui.Leaderboard.PlayerScroll.CloneExample:Clone()
    v463.Name = arg73.UserId
    v463.Visible = true
    v463.PlayerName.Text = arg73.DisplayName
    task.spawn(function() -- line: 2083
        -- upvalues:
        --  [1] arg73 (copy)
        --  [2] v463 (copy)
        --  [3] MainModule_m (ref)
        --  [4] MainScreenGui (ref)

        arg73:WaitForChild("leaderstats")
        arg73.leaderstats:WaitForChild("Wanted")
        v463.PlayerWanted.Text = math.abs(arg73.leaderstats.Wanted.Value)
        local ChangedConnection = arg73.leaderstats.Wanted.Changed:Connect(function() -- line: 2089
            -- upvalues:
            --  [1] v463 (ref)
            --  [2] arg73 (ref)

            v463.PlayerWanted.Text = math.abs(arg73.leaderstats.Wanted.Value)
        end)
        arg73:WaitForChild("DataFolder")
        arg73.DataFolder:WaitForChild("Officer")

        local function v_u_678() -- line: 2096
            -- upvalues:
            --  [1] arg73 (ref)
            --  [2] v463 (ref)
            --  [3] MainModule_m (ref)

            local v464

            if arg73.DataFolder.Officer.Value == 0 then
                v463.PlayerName.TextColor3 = Color3.new(1, 1, 1)
                v463.PlayerName.TextStrokeColor3 = Color3.new(0, 0, 0)
                v464 = MainModule_m.GroupImage(arg73)
            else
                v463.PlayerName.TextColor3 = Color3.new(0, 0.333333, 1)
                v463.PlayerName.TextStrokeColor3 = Color3.new(1, 1, 1)
                v464 = "rbxassetid://5078542968"
            end

            v463.Check.Visible = arg73.HasVerifiedBadge

            if table.find({ 0 }, arg73.UserId) then
                v463.Check.Image = "rbxassetid://135969516158478"
                v463.Check.Visible = true
                v463.Check.Size = UDim2.new(0, 14, 0, 14)
            else
                v463.Check.Visible = false
            end

            if v464 then
                v463.ImageLabel.Image = v464
                v463.ImageLabel.Visible = true

                return
            end

            v463.ImageLabel.Visible = false
        end

        v_u_678()
        local v465 = arg73.DataFolder.Officer.Changed:connect(function() -- line: 2126
            -- upvalues:
            --  [1] v_u_678 (copy)

            v_u_678()
        end)
        local v466 = arg73.CharacterAdded:connect(function() -- line: 2129
            -- upvalues:
            --  [1] v_u_678 (copy)

            v_u_678()
        end)
        v463.PlayerName.MouseEnter:Connect(function() -- line: 2132
            -- upvalues:
            --  [1] v463 (ref)
            --  [2] arg73 (ref)

            v463.PlayerName.Text = arg73.Name
        end)
        v463.PlayerName.MouseLeave:Connect(function() -- line: 2135
            -- upvalues:
            --  [1] v463 (ref)
            --  [2] arg73 (ref)

            v463.PlayerName.Text = arg73.DisplayName
        end)
        local BindableEvent = Instance.new("BindableEvent")
        BindableEvent.Name = "bindableevent"
        BindableEvent.Event:Connect(function() -- line: 2140
            -- upvalues:
            --  [1] ChangedConnection (copy)
            --  [2] v465 (copy)
            --  [3] v466 (copy)
            --  [4] v463 (ref)

            ChangedConnection:Disconnect()
            v465:Disconnect()
            v466:Disconnect()
            v463:Destroy()
        end)
        BindableEvent.Parent = v463
        v463.Parent = MainScreenGui.Leaderboard.PlayerScroll
    end)
end

v_u_682(LocalPlayer)

for _, val_13 in pairs(game.Players:GetPlayers()) do
    if val_13 ~= LocalPlayer then
        v_u_682(val_13)
    end
end

game.Players.PlayerAdded:Connect(function(player: Player) -- line: 2156
    -- upvalues:
    --  [1] v_u_682 (copy)

    v_u_682(player)
end)
game.Players.PlayerRemoving:Connect(function(arg75) -- line: 2159
    -- upvalues:
    --  [1] MainScreenGui (copy)

    local v468 = MainScreenGui.Leaderboard.PlayerScroll:FindFirstChild(arg75.UserId)

    if v468 then
        v468:WaitForChild("bindableevent")
        v468.bindableevent:Fire()
    end
end)
local Crew = MainScreenGui.Crew.BottomLeft.Frame.Crew
local CloseButton = MainScreenGui.Crew.CrewJoin.CloseButton
closeTop25Button = MainScreenGui.Crew.Top50.CloseButton
local Image = MainScreenGui.Crew.ImageLabel.Image
local CrewJoin = MainScreenGui.Crew.CrewJoin
local Current = MainScreenGui.Crew.Current
local CloseCurrent = MainScreenGui.Crew.Current.CloseCurrent
local LeaveCrew = MainScreenGui.Crew.Current.LeaveCrew

function openCrewUI() -- line: 2174
    -- upvalues:
    --  [1] CrewJoin (copy)
    --  [2] Current (copy)

    CrewJoin.Visible = true
    Current.Visible = false
    Current.Parent.TopButton.Visible = false
    Current.Parent.CurrentButton.Visible = false
    CrewJoin.Parent.Top50.Visible = false
end

function closeCrewUI() -- line: 2181
    -- upvalues:
    --  [1] CrewJoin (copy)
    --  [2] Current (copy)

    CrewJoin.Visible = false
    Current.Visible = false
    Current.Parent.TopButton.Visible = false
    Current.Parent.CurrentButton.Visible = false
    CrewJoin.Parent.Top50.Visible = false
end

function updateCrewStuff() -- line: 2188
    -- upvalues:
    --  [1] CrewJoin (copy)
    --  [2] Current (copy)
    --  [3] MainModule_m (copy)
    --  [4] LocalPlayer (copy)
    --  [5] Image (copy)

    CrewJoin.Visible = true
    Current.Visible = false
    Current.Parent.TopButton.Visible = false
    Current.Parent.CurrentButton.Visible = false
    local ScrollingFrame_1 = Current.ScrollingFrame

    for _, child_4 in ipairs(ScrollingFrame_1:GetChildren()) do
        if child_4:IsA("Frame") then
            child_4:Destroy()
        end
    end

    for _, val_14 in ipairs(game:GetService("Players"):GetPlayers()) do
        pcall(function() -- line: 2200
            -- upvalues:
            --  [1] MainModule_m (ref)
            --  [2] LocalPlayer (ref)
            --  [3] val_14 (copy)
            --  [4] Current (ref)
            --  [5] ScrollingFrame_1 (copy)

            if MainModule_m.CheckTeam(LocalPlayer, val_14, true) then
                local v471 = Current.TemplateHolder:Clone()
                v471.Visible = true
                local Template_1 = v471.Template
                Template_1.Visible = true
                Template_1.PlrName.Text = val_14.Name
                Template_1.Icon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_14.UserId .. "&w=150&h=150"
                v471.Parent = ScrollingFrame_1
            end
        end)
    end

    local v472 = MainModule_m.GetGroupInfo(LocalPlayer)

    if v472 then
        Current.GroupIcon.Image = v472.EmblemUrl
        Current.Frame.GroupID.Text = tostring(v472.Id)
        Current.Frame.GroupName.Text = v472.Name

        return
    end

    Current.GroupIcon.Image = Image
    Current.Frame.GroupID.Text = ""
    Current.Frame.GroupName.Text = ""
end

local v473 = MainModule_m.GetGroupInfo(LocalPlayer)

if v473 then
    Current.GroupIcon.Image = v473.EmblemUrl
    Current.Frame.GroupID.Text = tostring(v473.Id)
    Current.Frame.GroupName.Text = v473.Name
else
    Current.GroupIcon.Image = Image
    Current.Frame.GroupID.Text = ""
    Current.Frame.GroupName.Text = ""
end

Crew.MouseButton1Click:Connect(function() -- line: 2237
    -- upvalues:
    --  [1] CrewJoin (copy)
    --  [2] Current (copy)

    if CrewJoin.Visible or Current.Visible then
        closeCrewUI()

        return
    end

    openCrewUI()
end)
Current.Parent.TopButton.MouseButton1Click:Connect(function() -- line: 2244
    -- upvalues:
    --  [1] Current (copy)
    --  [2] CrewJoin (copy)

    Current.Visible = false
    CrewJoin.Parent.Top50.Visible = true
end)
Current.Parent.CurrentButton.MouseButton1Click:Connect(function() -- line: 2248
    -- upvalues:
    --  [1] Current (copy)
    --  [2] CrewJoin (copy)

    Current.Visible = true
    CrewJoin.Parent.Top50.Visible = false
end)
CloseButton.MouseButton1Click:Connect(function() -- line: 2252
    closeCrewUI()
end)
closeTop25Button.MouseButton1Click:Connect(function() -- line: 2255
    closeCrewUI()
end)
CloseCurrent.MouseButton1Click:Connect(function() -- line: 2258
    closeCrewUI()
end)
LeaveCrew.MouseButton1Click:Connect(function() -- line: 2261
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] LocalPlayer (copy)
    --  [3] MainGameEvent (copy)
    --  [4] Current (copy)
    --  [5] Image (copy)
    --  [6] CrewJoin (copy)

    if MainModule_m.CheckInCrew(LocalPlayer) then
        MainGameEvent:FireServer("LeaveCrew")
        Current.GroupIcon.Image = Image
        Current.Frame.GroupID.Text = ""
        Current.Frame.GroupName.Text = ""
        closeCrewUI()
        CrewJoin.Visible = true
    end
end)
local ScrollingFrame_2 = MainScreenGui.Crew.Top50.ScrollingFrame
local Template_2 = ScrollingFrame_2.Template

local function v1160() -- line: 2273
    -- upvalues:
    --  [1] ScrollingFrame_2 (copy)
    --  [2] Template_2 (copy)

    for _, child_5 in ipairs(ScrollingFrame_2:GetChildren()) do
        if child_5:IsA("Frame") and child_5.Name == Template_2.Name and child_5 ~= Template_2 then
            child_5:Destroy()
        end
    end
end

local function v1161() -- line: 2280
    -- upvalues:
    --  [1] ReplicatedStorage (copy)

    local GameRemoteFunction = ReplicatedStorage.GameRemotes:FindFirstChild("GameRemoteFunction")

    if not GameRemoteFunction then
        return nil
    end

    local v476 = nil
    local Success, Result = pcall(function() -- line: 2286
        -- upvalues:
        --  [1] v476 (ref)
        --  [2] GameRemoteFunction (copy)

        v476 = GameRemoteFunction:InvokeServer("GetCrewTopLeaderboard")
    end)

    if not Success then
        warn("Error invoking GameRemoteFunction: " .. tostring(Result))

        return nil
    end

    if typeof(v476) ~= "table" then
        warn("MainRemoteFunction did not return a table. Received:", (typeof(v476)))

        return nil
    end

    return v476
end

local function GetDaysRemainingInMonth() -- line: 2300
    local date = os.date("*t")

    return os.date("%d", os.time({ year = date.year, month = date.month + 1, day = 0 })) - date.day
end

local function v1164() -- line: 2310
    -- upvalues:
    --  [1] v1160 (copy)
    --  [2] v1161 (copy)
    --  [3] v1164 (copy)
    --  [4] GetDaysRemainingInMonth (copy)
    --  [5] MainScreenGui (copy)
    --  [6] Template_2 (copy)
    --  [7] GroupService (copy)
    --  [8] ScrollingFrame_2 (copy)

    v1160()
    local v479 = v1161()

    if not v479 then
        task.delay(1, v1164)

        return
    end

    local v480 = GetDaysRemainingInMonth()

    if v480 ~= nil then
        local DaysTillResetLabel = MainScreenGui.Crew.Top50:FindFirstChild("DaysTillResetLabel")

        if DaysTillResetLabel and DaysTillResetLabel:IsA("TextLabel") then
            DaysTillResetLabel.Text = "Days till reset: " .. tostring(v480)
        else
            warn("DaysTillResetLabel not found or is not a TextLabel.")
        end
    end

    for _, val_15 in ipairs(v479) do
        local v481 = val_15[1]
        local v482 = val_15[3]
        local v483 = val_15[2]
        local v484 = Template_2:Clone()
        v484.Visible = true

        if v484:FindFirstChild("GroupId") and v484.GroupId:IsA("TextLabel") then
            v484.GroupId.Text = tostring(v481)
        end

        if v484:FindFirstChild("Amount") and v484.Amount:IsA("TextLabel") then
            v484.Amount.Text = tostring(v483)
        end

        task.spawn(function() -- line: 2339
            -- upvalues:
            --  [1] GroupService (ref)
            --  [2] v481 (copy)
            --  [3] v484 (copy)

            local Success_1, Result_1 = pcall(function() -- line: 2340
                -- upvalues:
                --  [1] GroupService (ref)
                --  [2] v481 (ref)

                return GroupService:GetGroupInfoAsync(v481)
            end)

            if Success_1 and Result_1 then
                if v484:FindFirstChild("GroupIcon") and v484.GroupIcon:IsA("ImageLabel") then
                    v484.GroupIcon.Image = "rbxthumb://type=GroupIcon&id=" .. v481 .. "&w=150&h=150"
                end

                if v484:FindFirstChild("GroupName") and v484.GroupName:IsA("TextLabel") then
                    v484.GroupName.Text = Result_1.Name
                end
            end
        end)

        if v482 == 1 and v484:FindFirstChild("1") and v484["1"]:IsA("Frame") then
            v484["1"].Visible = true
        elseif v482 == 2 and v484:FindFirstChild("2") and v484["2"]:IsA("Frame") then
            v484["2"].Visible = true
        elseif v482 == 3 and v484:FindFirstChild("3") and v484["3"]:IsA("Frame") then
            v484["3"].Visible = true
        end

        v484.LayoutOrder = v482
        v484.Parent = ScrollingFrame_2
    end
end

task.delay(2, function() -- line: 2366
    -- upvalues:
    --  [1] v1164 (copy)

    v1164()
    task.spawn(function() -- line: 2368
        -- upvalues:
        --  [1] v1164 (ref)

        while true do
            if not wait(30) then
                break
            end

            v1164()
        end
    end)
end)
MainGameEvent.OnClientEvent:Connect(function(arguments_1) -- line: 2374
    if arguments_1 == "updateCrewStuff" then
        updateCrewStuff()
    end
end)
MainScreenGui:WaitForChild("AnimationPack")
MainScreenGui.AnimationPack.Visible = true
MainScreenGui.AnimationPack.Activated:Connect(function() -- line: 2381
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.AnimationPack.ScrollingFrame.Visible = true
    MainScreenGui.AnimationPack.CloseButton.Visible = true
    MainScreenGui.AnimationPlusPack.Position = UDim2.new(-1, 0, 0.5, 12)
end)
MainScreenGui.AnimationPack.CloseButton.Activated:Connect(function() -- line: 2386
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.AnimationPack.ScrollingFrame.Visible = false
    MainScreenGui.AnimationPack.CloseButton.Visible = false
    MainScreenGui.AnimationPlusPack.Position = UDim2.new(0, 0, 0.5, 12)
end)
AnimationPackDebounce = false

for _, child_6 in pairs(MainScreenGui.AnimationPack.ScrollingFrame:GetChildren()) do
    if child_6:IsA("TextButton") then
        child_6.Activated:connect(function() -- line: 2395
            -- upvalues:
            --  [1] MainGameEvent (copy)
            --  [2] child_6 (copy)

            if AnimationPackDebounce == false then
                AnimationPackDebounce = true
                MainGameEvent:FireServer("AnimationPack", child_6.Text)
                wait(0.2)
                AnimationPackDebounce = false
            end
        end)
    end
end

MainScreenGui:WaitForChild("AnimationPlusPack")
MainScreenGui.AnimationPlusPack.Visible = true
MainScreenGui.AnimationPlusPack.Activated:connect(function() -- line: 2407
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = true
    MainScreenGui.AnimationPlusPack.CloseButton.Visible = true
    MainScreenGui.AnimationPack.Position = UDim2.new(-1, 0, 0.5, -12)
end)
MainScreenGui.AnimationPlusPack.CloseButton.Activated:connect(function() -- line: 2412
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = false
    MainScreenGui.AnimationPlusPack.CloseButton.Visible = false
    MainScreenGui.AnimationPack.Position = UDim2.new(0, 0, 0.5, -12)
end)
AnimationPackDebounce = false

for _, child_7 in pairs(MainScreenGui.AnimationPlusPack.ScrollingFrame:GetChildren()) do
    if child_7:IsA("TextButton") then
        child_7.Activated:connect(function() -- line: 2421
            -- upvalues:
            --  [1] MainGameEvent (copy)
            --  [2] child_7 (copy)

            if AnimationPackDebounce == false then
                AnimationPackDebounce = true
                MainGameEvent:FireServer("AnimationPlusPack", child_7.Text)
                wait(0.2)
                AnimationPackDebounce = false
            end
        end)
    end
end

if _G.CameraFOV and tonumber(_G.CameraFOV) then
    CurrentCamera.FieldOfView = _G.CameraFOV
end

MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FOV.TextButton.Activated:connect(function() -- line: 2437
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] CurrentCamera (copy)

    local Text = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FOV.IDBox.Text

    if Text and tonumber(Text) then
        local clampedValue = math.clamp(tonumber(Text), 70, 120)
        CurrentCamera.FieldOfView = clampedValue
        game.ReplicatedStorage.Remotes.FovRemote:FireServer(CurrentCamera.FieldOfView)
        _G.CameraFOV = clampedValue
    end
end)
MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 2448
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] MainGameEvent (copy)
        --  [3] TweenService (copy)

        local TextButton_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.TextButton
        TextButton_2.Active = false
        local DataFolder = game.Players.LocalPlayer:FindFirstChild("DataFolder")

        if not DataFolder then
            warn(">> Datafolder not found for player.")
            TextButton_2.Active = true

            return
        end

        local Information = DataFolder:FindFirstChild("Information")

        if not Information then
            warn(">> Data information not found for player.")
            TextButton_2.Active = true

            return
        end

        local v488 = Information:FindFirstChild("DisableChairs")

        if not v488 then
            v488 = Instance.new("BoolValue")
            v488.Name = "DisableChairs"
            v488.Value = false
            v488.Parent = Information
        end

        v488.Value = not v488.Value
        MainGameEvent:FireServer("ChangeSettings", "DisableChairs", v488.Value)

        local function disableAllSeats(arg77) -- line: 2478
            for _, descendant in ipairs(workspace:GetDescendants()) do
                if descendant:IsA("Seat") or descendant:IsA("VehicleSeat") then
                    if arg77 then
                        pcall(function() -- line: 2482
                            -- upvalues:
                            --  [1] descendant (copy)

                            descendant:Sit(nil)
                        end)
                        descendant.CanTouch = false
                    else
                        descendant.CanTouch = true
                    end
                end
            end
        end

        if v488.Value then
            disableAllSeats(true)
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()
        else
            for _, val_16 in ipairs(workspace:GetDescendants()) do
                if val_16:IsA("Seat") or val_16:IsA("VehicleSeat") then
                    val_16.CanTouch = true
                end
            end

            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(1, 0, 0.0156863) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0, 0, 0, 0) }
            ):Play()
        end

        TextButton_2.Active = true
    end
)
task.spawn(function() -- line: 2518
    -- upvalues:
    --  [1] LocalPlayer_2 (copy)
    --  [2] TweenService (copy)
    --  [3] MainScreenGui (copy)

    local DisableChairs = LocalPlayer_2:WaitForChild("DataFolder"):WaitForChild("Information"):WaitForChild(
        "DisableChairs"
    )
    task.wait(1)

    if DisableChairs.Value then
        for _, val_17 in ipairs(workspace:GetDescendants()) do
            if val_17:IsA("Seat") or val_17:IsA("VehicleSeat") then
                pcall(function() -- line: 2527
                    -- upvalues:
                    --  [1] val_17 (copy)

                    val_17:Sit(nil)
                end)
                val_17.CanTouch = false
            end
        end

        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { BackgroundColor3 = Color3.new(0, 1, 0) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.Switch.UIStroke,
            TweenInfo.new(0.5),
            { Color = Color3.new(0, 1, 0.0313725) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.DisableChairs.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { Position = UDim2.new(0.5, 0, 0, 0) }
        ):Play()
    end
end)
game.ReplicatedStorage.Remotes.FovRemote.OnClientEvent:Connect(function(arguments_2) -- line: 2543
    -- upvalues:
    --  [1] CurrentCamera (copy)

    CurrentCamera.FieldOfView = arguments_2
end)
local v501 = false
MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 2549
        -- upvalues:
        --  [1] v501 (ref)
        --  [2] MainGameEvent (copy)
        --  [3] TweenService (copy)
        --  [4] MainScreenGui (copy)

        v501 = not v501
        MainGameEvent:FireServer("ChangeSettings", "Headless", v501)

        if v501 then
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()
            _G.Notification("Headless is now applied! (requires reset.)")

            return
        end

        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke,
            TweenInfo.new(0.5),
            { Color = Color3.new(1, 0, 0.0156863) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { Position = UDim2.new(0, 0, 0, 0) }
        ):Play()
        _G.Notification("Headless is now disabled! (requires reset.)")
    end
)
local v508 = false
MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 2580
        -- upvalues:
        --  [1] v508 (ref)
        --  [2] MainGameEvent (copy)
        --  [3] TweenService (copy)
        --  [4] MainScreenGui (copy)

        v508 = not v508
        MainGameEvent:FireServer("ChangeSettings", "Korblox", v508)

        if v508 then
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()
            _G.Notification("Korblox is now applied!")

            return
        end

        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke,
            TweenInfo.new(0.5),
            { Color = Color3.new(1, 0, 0.0156863) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { Position = UDim2.new(0, 0, 0, 0) }
        ):Play()
        _G.Notification("Korblox is now disabled!")
    end
)
local v515 = true
MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 2611
        -- upvalues:
        --  [1] v515 (ref)
        --  [2] MainGameEvent (copy)
        --  [3] TweenService (copy)
        --  [4] MainScreenGui (copy)

        v515 = not v515
        MainGameEvent:FireServer("ChangeSettings", "SpawnTipJar", v515)

        if v515 then
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()
            _G.Notification("You will spawn with TipJar!")

            return
        end

        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke,
            TweenInfo.new(0.5),
            { Color = Color3.new(1, 0, 0.0156863) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { Position = UDim2.new(0, 0, 0, 0) }
        ):Play()
        _G.Notification("You will no longer spawn with TipJar!")
    end
)
MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Loadout.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 2640
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Crew.Loadout.Visible = true
        MainScreenGui.Crew.Settings.Visible = false
    end
)
local AutoReload = LocalPlayer_2.DataFolder.Information:WaitForChild("AutoReload")
local Value_6 = AutoReload.Value

if Value_6 then
    local Switch_18 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch
    local tweenInfo_47 = TweenInfo.new(0.5)
    TweenService:Create(
        Switch_18,
        tweenInfo_47,
        { BackgroundColor3 = Color3.new(0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0) }
    ):Play()
    local UIStroke_9 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch.UIStroke
    local tweenInfo_48 = TweenInfo.new(0.5)
    TweenService:Create(UIStroke_9, tweenInfo_48, { Color = Color3.new(0, 1, 0.0313725) }):Play()
else
    local Switch_19 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch
    local tweenInfo_49 = TweenInfo.new(0.5)
    TweenService:Create(
        Switch_19,
        tweenInfo_49,
        {
            BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392),
            Position = UDim2.new(0, 0, 0, 0)
        }
    ):Play()
    local UIStroke_10 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch.UIStroke
    local tweenInfo_50 = TweenInfo.new(0.5)
    TweenService:Create(UIStroke_10, tweenInfo_50, { Color = Color3.new(1, 0, 0.0156863) }):Play()
end

MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 2666
        -- upvalues:
        --  [1] Value_6 (ref)
        --  [2] AutoReload (copy)
        --  [3] MainGameEvent (copy)
        --  [4] TweenService (copy)
        --  [5] MainScreenGui (copy)

        Value_6 = not Value_6
        AutoReload.Value = Value_6
        MainGameEvent:FireServer("ChangeSettings", "AutoReload", Value_6)

        if Value_6 then
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()

            return
        end

        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch.UIStroke,
            TweenInfo.new(0.5),
            { Color = Color3.new(1, 0, 0.0156863) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AutoReload.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { Position = UDim2.new(0, 0, 0, 0) }
        ):Play()
    end
)
RunService.RenderStepped:Connect(function() -- line: 2694
    -- upvalues:
    --  [1] Value_6 (ref)
    --  [2] LocalPlayer_2 (copy)
    --  [3] MainGameEvent (copy)

    if not Value_6 then
        return
    end

    local Character_1 = LocalPlayer_2.Character

    if not Character_1 then
        return
    end

    local Tool = Character_1:FindFirstChildWhichIsA("Tool")

    if not Tool then
        return
    end

    local Ammo = Tool:FindFirstChild("Ammo")
    local MaxAmmo = Tool:FindFirstChild("MaxAmmo")

    if Ammo and MaxAmmo and Ammo.Value == 0 and Ammo.Value < MaxAmmo.Value then
        MainGameEvent:FireServer("Reload", true)
    end
end)
local t_87 = {}
local MuteGunSounds = LocalPlayer_2.DataFolder.Information:WaitForChild("MuteGunSounds")
local Value_7 = MuteGunSounds.Value

local _ = function(arg79) --[[ rsv ]] -- line: 2715
    -- upvalues:
    --  [1] t_87 (copy)

    if arg79 and t_87[arg79] then
        arg79.Volume = 1
        t_87[arg79] = nil
    end
end

local _ = function(arg80) --[[ ms ]] -- line: 2722
    -- upvalues:
    --  [1] t_87 (copy)

    if not arg80 then
        return
    end

    t_87[arg80] = true
    arg80:Stop()
    arg80.Volume = 0
end

local _ = function(arg81) --[[ ss ]] -- line: 2729
    -- upvalues:
    --  [1] Value_7 (ref)
    --  [2] t_87 (copy)

    if not arg81 then
        return
    end

    if Value_7 and arg81 then
        t_87[arg81] = true
        arg81:Stop()
        arg81.Volume = 0
    end

    arg81.Played:Connect(function() -- line: 2734
        -- upvalues:
        --  [1] Value_7 (ref)
        --  [2] arg81 (copy)
        --  [3] t_87 (ref)

        if Value_7 then
            local v528 = arg81

            if not v528 then
                return
            end

            t_87[v528] = true
            v528:Stop()
            v528.Volume = 0
        end
    end)
end

local function cs() -- line: 2741
    -- upvalues:
    --  [1] Value_7 (ref)
    --  [2] t_87 (copy)

    for _, descendant_1 in pairs(workspace:GetDescendants()) do
        if descendant_1:IsA("Tool") and descendant_1:FindFirstChild("Handle") then
            local ShootSound = descendant_1.Handle:FindFirstChild("ShootSound")

            if ShootSound and ShootSound:IsA("Sound") and ShootSound then
                if Value_7 and ShootSound then
                    t_87[ShootSound] = true
                    ShootSound:Stop()
                    ShootSound.Volume = 0
                end

                ShootSound.Played:Connect(function() -- line: 2734
                    -- upvalues:
                    --  [1] Value_7 (ref)
                    --  [2] ShootSound (copy)
                    --  [3] t_87 (ref)

                    if Value_7 then
                        local v531 = ShootSound

                        if not v531 then
                            return
                        end

                        t_87[v531] = true
                        v531:Stop()
                        v531.Volume = 0
                    end
                end)
            end

            local ShootSound = descendant_1.Handle:FindFirstChild("MG")

            if ShootSound and ShootSound:IsA("Sound") and ShootSound then
                if Value_7 and ShootSound then
                    t_87[ShootSound] = true
                    ShootSound:Stop()
                    ShootSound.Volume = 0
                end

                ShootSound.Played:Connect(function() -- line: 2734
                    -- upvalues:
                    --  [1] Value_7 (ref)
                    --  [2] ShootSound (copy)
                    --  [3] t_87 (ref)

                    if Value_7 then
                        local v532 = ShootSound

                        if not v532 then
                            return
                        end

                        t_87[v532] = true
                        v532:Stop()
                        v532.Volume = 0
                    end
                end)
            end
        end
    end
end

local function has(arg82) -- line: 2756
    -- upvalues:
    --  [1] t_87 (copy)

    for _, descendant_2 in pairs(workspace:GetDescendants()) do
        if descendant_2:IsA("Tool") and descendant_2:FindFirstChild("Handle") then
            local ShootSound_1 = descendant_2.Handle:FindFirstChild("ShootSound")

            if ShootSound_1 and ShootSound_1:IsA("Sound") then
                if arg82 then
                    if ShootSound_1 then
                        t_87[ShootSound_1] = true
                        ShootSound_1:Stop()
                        ShootSound_1.Volume = 0
                    end
                elseif ShootSound_1 and t_87[ShootSound_1] then
                    ShootSound_1.Volume = 1
                    t_87[ShootSound_1] = nil
                end
            end

            local MG = descendant_2.Handle:FindFirstChild("MG")

            if MG and MG:IsA("Sound") then
                if arg82 then
                    if MG then
                        t_87[MG] = true
                        MG:Stop()
                        MG.Volume = 0
                    end
                elseif MG and t_87[MG] then
                    MG.Volume = 1
                    t_87[MG] = nil
                end
            end
        end
    end
end

if Value_7 then
    local Switch_24 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch
    local tweenInfo_57 = TweenInfo.new(0.5)
    TweenService:Create(
        Switch_24,
        tweenInfo_57,
        { BackgroundColor3 = Color3.new(0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0) }
    ):Play()
    local New_53 = TweenInfo.new
    local UIStroke_13 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch.UIStroke
    New_53 = New_53(0.5)
    TweenService:Create(UIStroke_13, New_53, { Color = Color3.new(0, 1, 0.0313725) }):Play()
else
    local New_54 = TweenInfo.new
    local Switch_25 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch
    New_54 = New_54(0.5)
    TweenService:Create(
        Switch_25,
        New_54,
        {
            BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392),
            Position = UDim2.new(0, 0, 0, 0)
        }
    ):Play()
    local New_55 = TweenInfo.new
    local UIStroke_14 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch.UIStroke
    New_55 = New_55(0.5)
    TweenService:Create(UIStroke_14, New_55, { Color = Color3.new(1, 0, 0.0156863) }):Play()
end

MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 2797
        -- upvalues:
        --  [1] Value_7 (ref)
        --  [2] MuteGunSounds (copy)
        --  [3] MainGameEvent (copy)
        --  [4] TweenService (copy)
        --  [5] MainScreenGui (copy)
        --  [6] has (copy)

        Value_7 = not Value_7
        MuteGunSounds.Value = Value_7
        MainGameEvent:FireServer("ChangeSettings", "MuteGunSounds", Value_7)

        if Value_7 then
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()
            has(true)

            return
        end

        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch.UIStroke,
            TweenInfo.new(0.5),
            { Color = Color3.new(1, 0, 0.0156863) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.MuteGuns.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { Position = UDim2.new(0, 0, 0, 0) }
        ):Play()
        has(false)
    end
)
cs()
workspace.DescendantAdded:Connect(function(descendant_5: Instance) -- line: 2826
    -- upvalues:
    --  [1] Value_7 (ref)
    --  [2] t_87 (copy)

    task.wait(0.1)

    if descendant_5:IsA("Tool") then
        if descendant_5:FindFirstChild("Handle") then
            local ShootSound_2 = descendant_5.Handle:FindFirstChild("ShootSound")

            if ShootSound_2 and ShootSound_2:IsA("Sound") and ShootSound_2 then
                if Value_7 and ShootSound_2 then
                    t_87[ShootSound_2] = true
                    ShootSound_2:Stop()
                    ShootSound_2.Volume = 0
                end

                ShootSound_2.Played:Connect(function() -- line: 2734
                    -- upvalues:
                    --  [1] Value_7 (ref)
                    --  [2] ShootSound_2 (copy)
                    --  [3] t_87 (ref)

                    if Value_7 then
                        local v544 = ShootSound_2

                        if not v544 then
                            return
                        end

                        t_87[v544] = true
                        v544:Stop()
                        v544.Volume = 0
                    end
                end)
            end

            local MG_1 = descendant_5.Handle:FindFirstChild("MG")

            if MG_1 and MG_1:IsA("Sound") then
                if not MG_1 then
                    return
                end

                if Value_7 and MG_1 then
                    t_87[MG_1] = true
                    MG_1:Stop()
                    MG_1.Volume = 0
                end

                MG_1.Played:Connect(function() -- line: 2734
                    -- upvalues:
                    --  [1] Value_7 (ref)
                    --  [2] MG_1 (copy)
                    --  [3] t_87 (ref)

                    if Value_7 then
                        local v545 = MG_1

                        if not v545 then
                            return
                        end

                        t_87[v545] = true
                        v545:Stop()
                        v545.Volume = 0
                    end
                end)

                return
            end
        end
    elseif
        (descendant_5.Name == "ShootSound" or descendant_5.Name == "MG")
        and descendant_5:IsA("Sound")
    then
        if not descendant_5 then
            return
        end

        if Value_7 and descendant_5 then
            t_87[descendant_5] = true
            descendant_5:Stop()
            descendant_5.Volume = 0
        end

        descendant_5.Played:Connect(function() -- line: 2734
            -- upvalues:
            --  [1] Value_7 (ref)
            --  [2] descendant_5 (copy)
            --  [3] t_87 (ref)

            if Value_7 then
                local v546 = descendant_5

                if not v546 then
                    return
                end

                t_87[v546] = true
                v546:Stop()
                v546.Volume = 0
            end
        end)
    end
end)
workspace.DescendantAdded:Connect(function(descendant_6: Instance) -- line: 2845
    -- upvalues:
    --  [1] Value_7 (ref)
    --  [2] t_87 (copy)

    if
        (descendant_6.Name == "ShootSound" or descendant_6.Name == "MG")
        and descendant_6:IsA("Sound")
    then
        task.wait(0.1)

        if not descendant_6 then
            return
        end

        if Value_7 and descendant_6 then
            t_87[descendant_6] = true
            descendant_6:Stop()
            descendant_6.Volume = 0
        end

        descendant_6.Played:Connect(function() -- line: 2734
            -- upvalues:
            --  [1] Value_7 (ref)
            --  [2] descendant_6 (copy)
            --  [3] t_87 (ref)

            if Value_7 then
                local v547 = descendant_6

                if not v547 then
                    return
                end

                t_87[v547] = true
                v547:Stop()
                v547.Volume = 0
            end
        end)
    end
end)

for _, child_8 in pairs(
    MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry:GetChildren()
) do
    if child_8:IsA("Frame") and child_8:GetAttribute("SkinPack") then
        local v549 = nil
        local v550 = false
        child_8.info.InputBegan:Connect(function() -- line: 2859
            -- upvalues:
            --  [1] v549 (ref)
            --  [2] child_8 (copy)
            --  [3] MainScreenGui (copy)
            --  [4] TweenService (copy)

            if not v549 then
                v549 = Instance.new("TextLabel")
                v549.Size = UDim2.new(0, 0, 0, 40)
                v549.BackgroundTransparency = 0
                v549.ClipsDescendants = true
                v549.BackgroundColor3 = Color3.new(1, 1, 1)
                v549.AnchorPoint = Vector2.new(0.5, 0.5)
                v549.Position = UDim2.new(
                    0,
                    child_8.info.AbsolutePosition.X,
                    0,
                    child_8.info.AbsolutePosition.Y
                )
                v549.Font = Enum.Font.GothamBold
                v549.TextColor3 = Color3.new(1, 1, 1)
                v549.TextStrokeTransparency = 0
                v549.TextSize = 15
                v549.TextStrokeColor3 = Color3.new(0, 0, 0)
                v549.Text = child_8.info.NewTextValue.Value
                local UICorner = Instance.new("UICorner")
                UICorner.CornerRadius = UDim.new(0.1, 0)
                UICorner.Parent = v549
                v549.Parent = MainScreenGui
                TweenService:Create(
                    v549,
                    TweenInfo.new(0.5),
                    { Size = UDim2.new(0, v549.TextBounds.X + 25, 0, 40) }
                ):Play()
            end
        end)
        child_8.info.InputEnded:Connect(function() -- line: 2884
            -- upvalues:
            --  [1] v550 (ref)
            --  [2] v549 (ref)
            --  [3] TweenService (copy)

            if not v550 and v549 then
                v550 = true
                TweenService:Create(v549, TweenInfo.new(0.5), { Size = UDim2.new(0, 0, 0, 40) }):Play()
                task.wait(0.5)
                v549:Destroy()
                v550 = false
                v549 = nil
            end
        end)
    end
end

for _, val_18 in pairs(MainScreenGui.Crew.BottomLeft.Frame:GetChildren()) do
    if val_18.Name ~= val_18:IsA("ImageButton") and not val_18:IsA("UIListLayout") then
        val_18.ImageTransparency = 1
        local cs = Instance.new("ImageLabel")
        cs.BackgroundTransparency = 1
        cs.Image = val_18.Image
        cs.Size = UDim2.new(1, 0, 1, 0)
        cs.Parent = val_18
        local v565 = false
        val_18.MouseEnter:Connect(function() -- line: 2908
            -- upvalues:
            --  [1] v565 (ref)
            --  [2] cs (copy)

            if not v565 then
                v565 = true
                game:GetService("TweenService"):Create(
                    cs,
                    TweenInfo.new(0.25),
                    { Position = UDim2.new(0, 0, -0.25, 0) }
                ):Play()
            end
        end)
        val_18.MouseLeave:Connect(function() -- line: 2916
            -- upvalues:
            --  [1] v565 (ref)
            --  [2] cs (copy)

            if v565 then
                v565 = false
                game:GetService("TweenService"):Create(
                    cs,
                    TweenInfo.new(0.25),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
            end
        end)
    end
end

local MarketplaceService_1 = game:GetService("MarketplaceService")

function findImageDecal(arg85) -- line: 2928
    -- upvalues:
    --  [1] MarketplaceService_1 (copy)
    --  [2] MainScreenGui (copy)

    local v568 = nil
    local v569 = arg85
    pcall(function() -- line: 2931
        -- upvalues:
        --  [1] v568 (ref)
        --  [2] MarketplaceService_1 (ref)
        --  [3] v569 (ref)

        v568 = MarketplaceService_1:GetProductInfo(v569)
    end)

    if not v568 then
        return false
    end

    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6646175684"
    local v571 = v568
    local v573

    while true do
        if not (arg85 - v569 < 300) then
            break
        end

        v573 = nil
        pcall(function() -- line: 2941
            -- upvalues:
            --  [1] v573 (ref)
            --  [2] MarketplaceService_1 (ref)
            --  [3] v569 (ref)

            v573 = MarketplaceService_1:GetProductInfo(v569)
        end)

        if v573 and v573.AssetTypeId == 1 and v571.Creator.Id == v573.Creator.Id then
            return v569
        end

        v569 -= 1

        if (arg85 - v569) % 25 == 0 then
            task.wait()
        end

        if (arg85 - v569) % 2 == 0 then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.new(
                1,
                0,
                0
            )
        else
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                70,
                70,
                70
            )
        end
    end

    return false
end

u79 = nil
local Value_10 = nil

function CursorImageCheck() -- line: 2965
    -- upvalues:
    --  [1] Value_10 (ref)

    return (tonumber(Value_10))
end

local v576 = false

local function UpdateCursorIcon(arg86) -- line: 2969
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] Value_10 (ref)

    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
        70,
        70,
        70
    )

    if not arg86 or not tonumber(arg86) then
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Enter a valid Image-ID"
        u79 = nil
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"

        return
    end

    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = arg86
    u79 = arg86
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://" .. arg86
    MainScreenGui.Aim.CursorImage.Image = "rbxassetid://" .. Value_10
end

MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.FocusLost:connect(function() -- line: 2982
    -- upvalues:
    --  [1] v576 (ref)
    --  [2] MainScreenGui (copy)
    --  [3] UpdateCursorIcon (copy)

    if v576 == false then
        v576 = true
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Active = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.TextEditable = false
        local Text_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Searching: " .. Text_1

        if tonumber(Text_1) then
            UpdateCursorIcon((findImageDecal((tonumber(Text_1)))))
        else
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                70,
                70,
                70
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Enter a valid Image-ID"
            u79 = nil
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Active = true
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.TextEditable = true
        v576 = false
    end
end)
MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.TextButton.Activated:connect(function() -- line: 2999
    -- upvalues:
    --  [1] v576 (ref)
    --  [2] MainGameEvent (copy)

    if v576 == false then
        v576 = true
        MainGameEvent:FireServer("UpdateCursorImage", u79)
        v576 = false
    end
end)
MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Reset.Activated:connect(function() -- line: 3006
    -- upvalues:
    --  [1] v576 (ref)
    --  [2] MainGameEvent (copy)

    if v576 == false then
        v576 = true
        MainGameEvent:FireServer("ResetCursorImage", u79)
        v576 = false
    end
end)
task.spawn(function() -- line: 3013
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] Value_10 (ref)
    --  [3] UpdateCursorIcon (copy)

    LocalPlayer.DataFolder:WaitForChild("CursorImage")
    Value_10 = LocalPlayer.DataFolder.CursorImage.Value
    UpdateCursorIcon(LocalPlayer.DataFolder.CursorImage.Value)
    LocalPlayer.DataFolder.CursorImage.Changed:connect(function() -- line: 3017
        -- upvalues:
        --  [1] Value_10 (ref)
        --  [2] LocalPlayer (ref)
        --  [3] UpdateCursorIcon (ref)

        Value_10 = LocalPlayer.DataFolder.CursorImage.Value
        UpdateCursorIcon(LocalPlayer.DataFolder.CursorImage.Value)
    end)
end)

local _ = function() --[[ v423 ]] -- line: 3023
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] ReplicatedStorage (copy)

    local v579 = MainModule_m.GetTime()
    game.Lighting.ClockTime = if ReplicatedStorage.BattleRoyale.Value ~= true then v579 else 12
end

LocalPlayer.PlayerGui.ChildAdded:connect(function(child_19: Instance) -- line: 3031
    -- upvalues:
    --  [1] MainGameEvent (copy)

    wait(0.5)

    if
        child_19.Name ~= "ProximityPrompts"
        and child_19.Name ~= "ContextActionGui"
        and child_19.Name ~= "ControlGui"
        and child_19.Name ~= "GoThruGui"
    then
        local v580 = " / extra information: "
        local v581 = 0

        local function u91(arg88) -- line: 3036
            -- upvalues:
            --  [1] v580 (ref)
            --  [2] v581 (ref)
            --  [3] u91 (copy)

            if arg88:IsA("TextLabel") or arg88:isA("TextBox") or arg88:IsA("TextButton") then
                v580 ..= " / " .. arg88.Text
                v581 += 1
            end

            for _, child_9 in pairs(arg88:GetChildren()) do
                u91(child_9)
            end
        end

        u91(child_19)

        if v581 > 0 then
            MainGameEvent:FireServer("GUI_CHECK", child_19, child_19.Name .. v580)
        end
    end
end)
local v584 = _G.LowGFXCache
local v585 = _G

if not v584 then
    v584 = {}
end

v585.LowGFXCache = v584
v584 = false

local function applyLowGFX(arg89) -- line: 3059
    if _G.ShadersEnabled then
        return
    end

    if arg89:IsA("BasePart") and arg89.Material ~= Enum.Material.Snow then
        if not _G.LowGFXCache[arg89] then
            _G.LowGFXCache[arg89] = arg89.Material
        end

        arg89.Material = Enum.Material.SmoothPlastic
    end
end

local function revertLowGFX() -- line: 3070
    for key_32, val_19 in pairs(_G.LowGFXCache) do
        if key_32 and key_32:IsDescendantOf(workspace) then
            key_32.Material = val_19
        end
    end

    _G.LowGFXCache = {}
end

local _ = function() --[[ applyToAllLoadedParts ]] -- line: 3079
    -- upvalues:
    --  [1] applyLowGFX (copy)

    if _G.ShadersEnabled then
        return
    end

    for _, val_20 in ipairs(workspace:GetDescendants()) do
        applyLowGFX(val_20)
    end
end

local _ = function(arg90) --[[ handleSnowEffect ]] -- line: 3087
    local SnowBlock = _G.SnowBlock

    if _G.Snowing and SnowBlock then
        if arg90 then
            SnowBlock.Parent = nil

            return
        end

        SnowBlock.Parent = workspace.Ignored
    end
end

local TextButton_3 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.TextButton
local Switch_30 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
workspace.DescendantAdded:Connect(function(descendant_7: Instance) -- line: 3098
    -- upvalues:
    --  [1] applyLowGFX (copy)

    if _G.Reduce_Lag and not _G.ShadersEnabled then
        applyLowGFX(descendant_7)
    end
end)
MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.CustomSky.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 3103
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Crew.CustomSky.Visible = true
        MainScreenGui.Crew.Settings.Visible = false
    end
)
TextButton_3.MouseButton1Click:Connect(function() -- line: 3108
    -- upvalues:
    --  [1] v584 (ref)
    --  [2] MainGameEvent (copy)
    --  [3] applyLowGFX (copy)
    --  [4] Switch_30 (copy)
    --  [5] revertLowGFX (copy)

    if v584 then
        return
    end

    v584 = true

    if _G.ShadersEnabled then
        _G.Notification("Disable Shaders First")
        v584 = false

        return
    end

    _G.Reduce_Lag = not _G.Reduce_Lag
    MainGameEvent:FireServer("ChangeSettings", "LowGFX", _G.Reduce_Lag)

    if _G.Reduce_Lag then
        local SnowBlock_1 = _G.SnowBlock

        if _G.Snowing and SnowBlock_1 then
            SnowBlock_1.Parent = nil
        end

        if not _G.ShadersEnabled then
            for _, val_21 in ipairs(workspace:GetDescendants()) do
                applyLowGFX(val_21)
            end
        end

        Switch_30.BackgroundColor3 = Color3.new(0, 1, 0)
        Switch_30.Position = UDim2.new(0.5, 0, 0, 0)
        Switch_30.UIStroke.Color = Color3.new(0, 1, 0)
    else
        local SnowBlock_2 = _G.SnowBlock

        if _G.Snowing and SnowBlock_2 then
            SnowBlock_2.Parent = workspace.Ignored
        end

        revertLowGFX()
        Switch_30.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
        Switch_30.Position = UDim2.new(0, 0, 0, 0)
        Switch_30.UIStroke.Color = Color3.new(1, 0, 0.0156863)
    end

    task.spawn(function() -- line: 3137
        -- upvalues:
        --  [1] v584 (ref)

        task.wait(0.2)
        v584 = false
    end)
end)

local function HitmarkerState(arg92) -- line: 3143
    -- upvalues:
    --  [1] MainScreenGui (copy)

    if MainScreenGui.Aim.HitMarker then
        MainScreenGui.Aim.HitMarker.Visible = arg92
    end

    if MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.On then
        if arg92 then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.On.TextColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.On.Text = "ON"
        else
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.On.TextColor3 = Color3.new(
                1,
                1,
                1
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.On.Text = "ON"
        end
    end

    if MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.Off then
        if not arg92 then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.Off.TextColor3 = Color3.new(
                1,
                0,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.Off.Text = "OFF"

            return
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.Off.TextColor3 = Color3.new(
            1,
            1,
            1
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.Off.Text = "OFF"
    end
end

if game.ReplicatedStorage.ClientSettings.VIEWHIT.Value == nil then
    game.ReplicatedStorage.ClientSettings.VIEWHIT.Value = false
end

HitmarkerState(game.ReplicatedStorage.ClientSettings.VIEWHIT.Value)
local Value_8 = game.ReplicatedStorage.ClientSettings.VIEWHIT.Value
MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.On.MouseButton1Click:Connect(function() -- line: 3177
    -- upvalues:
    --  [1] Value_8 (ref)
    --  [2] HitmarkerState (copy)

    if Value_8 == false then
        game.ReplicatedStorage.ClientSettings.VIEWHIT.Value = true
        HitmarkerState(true)
        Value_8 = true

        if _G.Notification then
            _G.Notification("Hitmarker is now enabled.")
        end
    end
end)
MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.HitMarker.Off.MouseButton1Click:Connect(function() -- line: 3188
    -- upvalues:
    --  [1] Value_8 (ref)
    --  [2] HitmarkerState (copy)

    if Value_8 == true then
        game.ReplicatedStorage.ClientSettings.VIEWHIT.Value = false
        HitmarkerState(false)
        Value_8 = false

        if _G.Notification then
            _G.Notification("Hitmarker is now disabled.")
        end
    end
end)
local v592 = false
local v593 = false
MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 3202
        -- upvalues:
        --  [1] v592 (ref)
        --  [2] v593 (ref)
        --  [3] MainGameEvent (copy)
        --  [4] MainScreenGui (copy)
        --  [5] TweenService (copy)

        if v592 then
            return
        end

        v592 = true
        v593 = not v593
        MainGameEvent:FireServer("ChangeSettings", "Sprint", v593)
        local _ = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch

        if v593 then
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()
        else
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(1, 0, 0.0156863) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0, 0, 0, 0) }
            ):Play()
        end

        task.wait(0.2)
        v592 = false
    end
)
local v600

if LocalPlayer.DataFolder.Information.Sprint.Value == true then
    local Switch_36 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch
    local tweenInfo_74 = TweenInfo.new(0.5)
    v600 = { BackgroundColor3 = Color3.new(0, 1, 0) }
    TweenService:Create(Switch_36, tweenInfo_74, v600):Play()
    local New_56 = TweenInfo.new
    v600 = 0.5
    local UIStroke_21 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch.UIStroke
    New_56 = New_56(v600)
    v600 = { Color = Color3.new(0, 1, 0.0313725) }
    TweenService:Create(UIStroke_21, New_56, v600):Play()
    local New_57 = TweenInfo.new
    v600 = 0.5
    local Switch_37 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch
    New_57 = New_57(v600)
    v600 = { Position = UDim2.new(0.5, 0, 0, 0) }
    TweenService:Create(Switch_37, New_57, v600):Play()
else
    local New_58 = TweenInfo.new
    v600 = 0.5
    local Switch_38 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch
    New_58 = New_58(v600)
    v600 = { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
    TweenService:Create(Switch_38, New_58, v600):Play()
    local New_59 = TweenInfo.new
    v600 = 0.5
    local UIStroke_22 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch.UIStroke
    New_59 = New_59(v600)
    v600 = { Color = Color3.new(1, 0, 0.0156863) }
    TweenService:Create(UIStroke_22, New_59, v600):Play()
    local New_60 = TweenInfo.new
    v600 = 0.5
    local Switch_39 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Sprint.SwitchFrame.Switch
    New_60 = New_60(v600)
    v600 = { Position = UDim2.new(0, 0, 0, 0) }
    TweenService:Create(Switch_39, New_60, v600):Play()
end

if game.ReplicatedStorage.ClientSettings.VIEWHIT.Value then
    v600 = 0
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
        0,
        1,
        v600
    )
    v600 = 0
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
        0.5,
        0,
        v600,
        0
    )
    v600 = 0
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.Switch.UIStroke.Color = Color3.new(
        0,
        1,
        v600
    )
end

MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 3266
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] MainGameEvent (copy)

        local TextButton_4 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.TextButton
        TextButton_4.Active = false
        local LocalPlayer_3 = game.Players.LocalPlayer
        local v604 = LocalPlayer_3:FindFirstChild("DataFolder")

        if not v604 then
            warn(">> Datafolder not found for player.")
            TextButton_4.Active = true

            return
        end

        local v605 = v604:FindFirstChild("Information")

        if not v605 then
            warn(">> Data information not found for player.")
            TextButton_4.Active = true

            return
        end

        v604 = v605:FindFirstChild("AntiFling")

        if not v604 then
            v604 = Instance.new("BoolValue")
            v604.Name = "AntiFling"
            v604.Value = false
            v604.Parent = v605
        end

        v604.Value = not v604.Value
        MainGameEvent:FireServer("ChangeSettings", "AntiFling")
        local v606

        if v604.Value then
            v605 = LocalPlayer_3.Character or LocalPlayer_3.CharacterAdded:Wait()
            v606 = v605:WaitForChild("Humanoid")
            v606:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            v606:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            v606:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
            task.delay(0.01, function() -- line: 3303
                -- upvalues:
                --  [1] TextButton_4 (copy)
                --  [2] MainScreenGui (ref)

                TextButton_4.Active = true
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0,
                    1,
                    0
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                    0.5,
                    0,
                    0,
                    0
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                    0,
                    1,
                    0
                )
            end)

            return
        end

        v606 = LocalPlayer_3.Character or LocalPlayer_3.CharacterAdded:Wait()
        local Humanoid_5 = v606:WaitForChild("Humanoid")
        Humanoid_5:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        Humanoid_5:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        Humanoid_5:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
        task.delay(1, function() -- line: 3316
            -- upvalues:
            --  [1] TextButton_4 (copy)
            --  [2] MainScreenGui (ref)

            TextButton_4.Active = true
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0.839216,
                0.180392,
                0.180392
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                0,
                0,
                0,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.AntiMacroFling.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                1,
                0,
                0.0156863
            )
        end)
    end
)
MainScreenGui.Crew.BottomLeft.Frame.Settings.Activated:connect(function() -- line: 3327
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.Crew.Settings.Visible = not MainScreenGui.Crew.Settings.Visible
end)

function _G.Notification(arg93) -- line: 3331
    -- upvalues:
    --  [1] MainScreenGui (copy)

    task.spawn(function() -- line: 3332
        -- upvalues:
        --  [1] arg93 (copy)
        --  [2] MainScreenGui (ref)

        local TextLabel_8 = Instance.new("TextLabel")
        TextLabel_8.Size = UDim2.new(1, 0, 1, 0)
        TextLabel_8.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
        TextLabel_8.BackgroundTransparency = 0
        TextLabel_8.Text = arg93
        TextLabel_8.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
        TextLabel_8.TextStrokeTransparency = 0
        TextLabel_8.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
        TextLabel_8.TextSize = 30
        TextLabel_8.ZIndex = 10
        TextLabel_8.Font = Enum.Font.Oswald
        TextLabel_8.Parent = MainScreenGui.Notified
        wait(1.6)
        game:GetService("TweenService"):Create(
            TextLabel_8,
            TweenInfo.new(2, Enum.EasingStyle.Linear),
            { TextTransparency = 1, TextStrokeTransparency = 1 }
        ):Play()
        wait(2)
        TextLabel_8:Destroy()
    end)
end

local LocalPlayer_4 = game.Players.LocalPlayer
v600 = LocalPlayer_4.displayName
_G.Notification("Welcome to /zeahood " .. v600 .. "! Macro abuse is bannable.")
local v608 = false

function GiftPrompt(arg94, arg95, arg96) -- line: 3360
    -- upvalues:
    --  [1] v608 (ref)
    --  [2] MainScreenGui (copy)
    --  [3] LocalPlayer (copy)
    --  [4] MainGameEvent (copy)
    --  [5] Info_m (copy)

    if not v608 then
        v608 = true
        local GiftPrompt = MainScreenGui.GiftPrompt
        local Commands = GiftPrompt.Commands.Title.TextLabel
        local g_tostring = tostring(arg95)
        Commands.Text = g_tostring
        GiftPrompt.Visible = true
        local v612 = {}
        local New_61 = Instance.new("BindableEvent")

        local function CreatePlayers(arg97) -- line: 3371
            -- upvalues:
            --  [1] GiftPrompt (copy)
            --  [2] v612 (ref)
            --  [3] LocalPlayer (ref)
            --  [4] MainGameEvent (ref)
            --  [5] Info_m (ref)
            --  [6] arg94 (copy)
            --  [7] arg96 (copy)
            --  [8] New_61 (copy)

            local v613 = GiftPrompt.Commands.PlayerList["Z:Player"]:Clone()
            v613.Name = arg97.Name
            v613.Visible = true
            v613.Username.Text = arg97.Name
            v613.Parent = GiftPrompt.Commands.PlayerList
            table.insert(v612, arg97)

            if arg97 ~= LocalPlayer then
                v613.Buy.Text = "GIFT"
                v613.Buy.BackgroundColor3 = Color3.new(0.133333, 0.72549, 1)
            end

            v613.Buy.MouseButton1Click:Connect(function() -- line: 3384
                -- upvalues:
                --  [1] MainGameEvent (ref)
                --  [2] arg97 (copy)
                --  [3] Info_m (ref)
                --  [4] arg94 (ref)
                --  [5] arg96 (ref)
                --  [6] New_61 (ref)

                MainGameEvent:FireServer(
                    "GamePurchase",
                    arg97.Name,
                    Info_m[arg94].GamepassIds[1],
                    Info_m[arg94].ProductId,
                    arg96,
                    arg94
                )
                New_61:Fire()
            end)
        end

        for _, val_22 in pairs(game.Players:GetPlayers()) do
            CreatePlayers(val_22)
        end

        local v615 = MainScreenGui.GiftPrompt.Close.Activated:connect(function() -- line: 3394
            -- upvalues:
            --  [1] New_61 (copy)

            New_61:Fire()
        end)
        New_61.Event:Wait()
        New_61:Destroy()
        v615:Disconnect()

        for _, val_23 in ipairs(GiftPrompt.Commands.PlayerList:GetChildren()) do
            if val_23:IsA("Frame") and val_23.Name ~= "Z:Player" then
                val_23:Destroy()
            end
        end

        v612 = nil
        MainScreenGui.GiftPrompt.Visible = false
        v608 = false
    end
end

for _, child_10 in MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry:GetChildren() do
    if child_10:IsA("Frame") and child_10:GetAttribute("SkinPack") then
        child_10.info.InputBegan:connect(function() -- line: 3416
            -- upvalues:
            --  [1] child_10 (copy)
            --  [2] MainScreenGui (copy)

            local v617 = nil

            if v617 == nil then
                local X = child_10.info.AbsolutePosition.X
                local Y = child_10.info.AbsolutePosition.Y
                v617 = Instance.new("TextLabel")
                v617.Size = UDim2.new(0, 0, 0, 40)
                v617.BackgroundTransparency = 0
                v617.ClipsDescendants = true
                v617.BackgroundColor3 = Color3.new(1, 1, 1)
                v617.AnchorPoint = Vector2.new(0.5, 0.5)
                v617.Position = UDim2.new(0, X, 0, Y)
                v617.Font = Enum.Font.GothamBold
                v617.TextColor3 = Color3.new(1, 1, 1)
                v617.TextStrokeTransparency = 0
                v617.TextStrokeTransparency = 0
                v617.TextSize = 15
                v617.TextStrokeColor3 = Color3.new(0, 0, 0)
                v617.Text = child_10.info.NewTextValue.Value
                local UICorner_1 = Instance.new("UICorner")
                UICorner_1.CornerRadius = UDim.new(0.1, 0)
                UICorner_1.Parent = v617
                v617.Parent = MainScreenGui
                local TweenService_24 = game:GetService("TweenService")
                local tweenInfo_76 = TweenInfo.new(0.5)
                TweenService_24:Create(
                    v617,
                    tweenInfo_76,
                    { Size = UDim2.new(0, v617.TextBounds.X + 25, 0, 40) }
                ):Play()
            end

            local v618 = false
            child_10.info.InputEnded:Connect(function() -- line: 3446
                -- upvalues:
                --  [1] v618 (ref)
                --  [2] v617 (ref)

                if not v618 and v617 then
                    v618 = true
                    game:GetService("TweenService"):Create(
                        v617,
                        TweenInfo.new(0.5),
                        { Size = UDim2.new(0, 0, 0, 40) }
                    ):Play()
                    task.wait(0.5)
                    v617:Destroy()
                    v618 = false
                    v617 = nil
                end
            end)
        end)
    end

    if child_10.Name == "ItemFrame" then
        child_10.ItemList.Food.Buy.MouseButton1Click:Connect(function() -- line: 3464
            GiftPrompt("SpawnFood", "SpawnFood Purchase", false)
        end)
        child_10.ItemList.Stim.Buy.MouseButton1Click:Connect(function() -- line: 3467
            GiftPrompt("SpawnStim", "SpawnStim Purchase", false)
        end)
        child_10.ItemList.Char.Buy.MouseButton1Click:Connect(function() -- line: 3470
            GiftPrompt("Char", "Char Purchase", false)
        end)
        child_10.ItemList.Mask.Buy.MouseButton1Click:Connect(function() -- line: 3473
            GiftPrompt("Mask", "Mask Purchase", false)
        end)
        child_10.ItemList.Armor.Buy.MouseButton1Click:Connect(function() -- line: 3476
            GiftPrompt("Armor", "Armor Purchase", false)
        end)
        child_10.ItemList.Aimview.Buy.MouseButton1Click:Connect(function() -- line: 3479
            GiftPrompt("Aimview", "Aimview Purchase", false)
        end)
        child_10.ItemList.SMG.Buy.MouseButton1Click:Connect(function() -- line: 3482
            GiftPrompt("SMG", "SMG Purchase", false)
        end)
        child_10.ItemList.Silencer.Buy.MouseButton1Click:Connect(function() -- line: 3485
            GiftPrompt("Silencer", "Silencer Purchase", false)
        end)
        child_10.ItemList.Flintlock.Buy.MouseButton1Click:Connect(function() -- line: 3488
            GiftPrompt("Flintlock", "Flintlock Purchase", false)
        end)
        child_10.ItemList.Katana.Buy.MouseButton1Click:Connect(function() -- line: 3491
            GiftPrompt("Katana", "Katana Purchase", false)
        end)
    end
end

MainGameEvent.OnClientEvent:Connect(function(arg98, ...) -- line: 3497
    if arg98:lower() == "notification" then
        _G.Notification(...)
    end
end)
task.spawn(function() -- line: 3503
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] MainScreenGui (copy)
    --  [3] MainGameEvent (copy)

    task.wait(0.1)

    if LocalPlayer.DataFolder.Information.LowGFX.Value == true then
        if _G.ShadersEnabled then
            _G.Reduce_Lag = false
            local Switch_46 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
            Switch_46.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
            local Switch_47 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
            Switch_47.Position = UDim2.new(0, 0, 0, 0)
            local UIStroke_26 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke
            UIStroke_26.Color = Color3.new(1, 0, 0.0156863)
            MainGameEvent:FireServer("ChangeSettings", "LowGFX", false)
            _G.Notification("Disable Shaders First")

            return
        end

        if _G.Reduce_Lag then
            return
        end

        _G.Reduce_Lag = true
        local Switch_48 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
        Switch_48.BackgroundColor3 = Color3.new(0, 1, 0)
        local Switch_49 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
        Switch_49.Position = UDim2.new(0.5, 0, 0, 0)
        local UIStroke_27 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke
        UIStroke_27.Color = Color3.new(0, 1, 0)

        if not _G.LowGFXCache then
            _G.LowGFXCache = {}
        end

        local function Apply(arg99) -- line: 3530
            if
                arg99:IsA("BasePart")
                and not arg99:IsDescendantOf(workspace.Players)
                and arg99.Material ~= Enum.Material.Snow
            then
                if not _G.LowGFXCache[arg99] then
                    _G.LowGFXCache[arg99] = arg99.Material
                end

                arg99.Material = Enum.Material.SmoothPlastic
            end
        end

        for _, val_24 in ipairs(workspace:GetDescendants()) do
            Apply(val_24)
        end

        workspace.DescendantAdded:Connect(function(descendant_3: Instance) -- line: 3543
            -- upvalues:
            --  [1] Apply (copy)

            Apply(descendant_3)
        end)
        local SnowBlock_3 = _G.SnowBlock

        if _G.Snowing and SnowBlock_3 then
            SnowBlock_3.Parent = nil
        end
    end
end)
MainScreenGui.Promotion.Close.Activated:Connect(function() -- line: 3554
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.Promotion.Visible = false
end)
MainScreenGui.Crew.Settings.Frame.CloseButton.Activated:Connect(function() -- line: 3558
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.Crew.Settings.Visible = false
end)

if LocalPlayer.DataFolder.Information.Headless.Value == true then
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
        0,
        1,
        0
    )
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.Position = UDim2.new(
        0.5,
        0,
        0,
        0
    )
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke.Color = Color3.new(
        0,
        1,
        0
    )
end

if LocalPlayer.DataFolder.Information.Korblox.Value == true then
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
        0,
        1,
        0
    )
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.Position = UDim2.new(
        0.5,
        0,
        0,
        0
    )
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke.Color = Color3.new(
        0,
        1,
        0
    )
end

local SpawnTipJar = LocalPlayer.DataFolder.Information:FindFirstChild("SpawnTipJar")

if SpawnTipJar then
    v515 = SpawnTipJar.Value

    if v515 then
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.BackgroundColor3 = Color3.new(
            0,
            1,
            0
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.Position = UDim2.new(
            0.5,
            0,
            0,
            0
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke.Color = Color3.new(
            0,
            1,
            0
        )
    else
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.BackgroundColor3 = Color3.new(
            0.839216,
            0.180392,
            0.180392
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.Position = UDim2.new(
            0,
            0,
            0,
            0
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List["Spawn with TipJar"].SwitchFrame.Switch.UIStroke.Color = Color3.new(
            1,
            0,
            0.0156863
        )
    end
end

MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Time.Morning.MouseButton1Click:Connect(function() -- line: 3592
    game.Lighting.ClockTime = 8
end)
MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Time.Sunset.MouseButton1Click:Connect(function() -- line: 3596
    game.Lighting.ClockTime = 18
end)
MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Time.Night.MouseButton1Click:Connect(function() -- line: 3600
    game.Lighting.ClockTime = 4
end)
local Value_9 = LocalPlayer_4.DataFolder.Information:WaitForChild("Color").Value

if Value_9 then
    game.Lighting.ColorCorrection.Saturation = 1
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
        0,
        1,
        0
    )
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.Switch.UIStroke.Color = Color3.new(
        0,
        1,
        0.0313725
    )
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.Switch.Position = UDim2.new(
        0.5,
        0,
        0,
        0
    )
end

MainGameEvent.OnClientEvent:Connect(function(arg101, arg102) -- line: 3615
    if arg101 == "LoadColor" and arg102 then
        game.Lighting.ColorCorrection.Saturation = 1
    end
end)
MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 3621
        -- upvalues:
        --  [1] Value_9 (ref)
        --  [2] MainGameEvent (copy)
        --  [3] TweenService (copy)
        --  [4] MainScreenGui (copy)

        Value_9 = not Value_9
        MainGameEvent:FireServer("ChangeSettings", "Color", Value_9)

        if Value_9 then
            game.Lighting.ColorCorrection.Saturation = 1
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()

            return
        end

        game.Lighting.ColorCorrection.Saturation = 0.1
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.Switch.UIStroke,
            TweenInfo.new(0.5),
            { Color = Color3.new(1, 0, 0.0156863) }
        ):Play()
        TweenService:Create(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.ColorCorrection.SwitchFrame.Switch,
            TweenInfo.new(0.5),
            { Position = UDim2.new(0, 0, 0, 0) }
        ):Play()
    end
)
local t_124 = {}
local Shaders = LocalPlayer_4.DataFolder.Information:WaitForChild("Shaders")
local LowGFX = LocalPlayer_4.DataFolder.Information:WaitForChild("LowGFX")
local v600 = Shaders.Value
_G.ShadersEnabled = v600
local t_116 = {
    Brightness = Lighting.Brightness,
    GlobalShadows = Lighting.GlobalShadows,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
    EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
    ShadowSoftness = Lighting.ShadowSoftness,
    FogColor = Lighting.FogColor,
    FogEnd = Lighting.FogEnd,
    FogStart = Lighting.FogStart,
    Ambient = Lighting.Ambient,
    ClockTime = Lighting.ClockTime,
    GeographicLatitude = Lighting.GeographicLatitude
}

local _ = function() --[[ isLowGFXEnabled ]] -- line: 3675
    -- upvalues:
    --  [1] LowGFX (copy)

    return _G.Reduce_Lag == true or LowGFX.Value == true
end

local ShaderApplyIDK

if
    (if _G.Reduce_Lag ~= true then if LowGFX.Value ~= true then false else true else true)
    and v600
then
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
        0,
        1,
        0
    )
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
        0,
        1,
        0.0313725
    )
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch.Position = UDim2.new(
        0.5,
        0,
        0,
        0
    )

    for _, val_25 in pairs(Lighting:GetChildren()) do
        if val_25.Name == "ShaderEffect" then
            val_25:Destroy()
        end
    end

    t_124 = {}
    Lighting.Brightness = t_116.Brightness
    Lighting.GlobalShadows = t_116.GlobalShadows
    Lighting.OutdoorAmbient = t_116.OutdoorAmbient
    Lighting.EnvironmentDiffuseScale = t_116.EnvironmentDiffuseScale
    Lighting.EnvironmentSpecularScale = t_116.EnvironmentSpecularScale
    Lighting.ShadowSoftness = t_116.ShadowSoftness
    Lighting.Ambient = t_116.Ambient
    Lighting.ClockTime = t_116.ClockTime
    Lighting.GeographicLatitude = t_116.GeographicLatitude
    Lighting.FogColor = t_116.FogColor
    Lighting.FogEnd = t_116.FogEnd
    Lighting.FogStart = t_116.FogStart
    local ShaderEffect_ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
    ShaderEffect_ColorCorrectionEffect.Name = "ShaderEffect"
    ShaderEffect_ColorCorrectionEffect.Brightness = 0.02
    ShaderEffect_ColorCorrectionEffect.Contrast = 0.15
    ShaderEffect_ColorCorrectionEffect.Saturation = 0.2
    ShaderEffect_ColorCorrectionEffect.TintColor = Color3.new(1, 0.98, 0.95)
    ShaderEffect_ColorCorrectionEffect.Parent = Lighting
    local ShaderEffect_BloomEffect = Instance.new("BloomEffect")
    ShaderEffect_BloomEffect.Name = "ShaderEffect"
    ShaderEffect_BloomEffect.Intensity = 0.15
    ShaderEffect_BloomEffect.Size = 24
    ShaderEffect_BloomEffect.Threshold = 0.8
    ShaderEffect_BloomEffect.Parent = Lighting
    local ShaderEffect_Atmosphere = Instance.new("Atmosphere")
    ShaderEffect_Atmosphere.Name = "ShaderEffect"
    ShaderEffect_Atmosphere.Density = 0.15
    ShaderEffect_Atmosphere.Offset = 0.3
    ShaderEffect_Atmosphere.Color = Color3.new(0.8, 0.85, 1)
    ShaderEffect_Atmosphere.Decay = Color3.new(0.5, 0.5, 0.5)
    ShaderEffect_Atmosphere.Glare = 0.2
    ShaderEffect_Atmosphere.Haze = 0.1
    ShaderEffect_Atmosphere.Parent = Lighting

    function ShaderApplyIDK(u1: userdata) -- line: 3731
        -- upvalues:
        --  [1] t_124 (ref)

        if not u1 then
            return
        end

        for _, val_26 in pairs(u1:GetDescendants()) do
            if val_26:IsA("BasePart") and val_26.Transparency < 0.5 then
                if not val_26:GetAttribute("OriginalMaterial") then
                    val_26:SetAttribute("OriginalMaterial", val_26.Material.Name)
                end

                if not val_26:GetAttribute("OriginalReflectance") then
                    val_26:SetAttribute("OriginalReflectance", val_26.Reflectance)
                end

                local Name_5 = val_26.Material.Name

                if Name_5 == "Wood" or Name_5 == "WoodPlanks" then
                    val_26.Material = Enum.Material.Wood
                    val_26.Reflectance = math.min(val_26.Reflectance + 0.05, 0.2)
                elseif Name_5 == "Metal" or Name_5 == "SmoothMetal" then
                    val_26.Material = Enum.Material.Metal
                    val_26.Reflectance = math.min(val_26.Reflectance + 0.15, 0.4)
                elseif Name_5 == "Glass" then
                    val_26.Material = Enum.Material.Glass
                    val_26.Transparency = math.min(val_26.Transparency + 0.1, 0.7)
                    val_26.Reflectance = math.min(val_26.Reflectance + 0.2, 0.5)
                elseif Name_5 == "Concrete" then
                    val_26.Material = Enum.Material.Concrete
                    val_26.Reflectance = math.min(val_26.Reflectance + 0.03, 0.1)
                elseif Name_5 == "Plastic" or Name_5 == "SmoothPlastic" then
                    val_26.Material = Enum.Material.Plastic
                    val_26.Reflectance = math.min(val_26.Reflectance + 0.1, 0.3)
                elseif Name_5 == "Marble" or Name_5 == "Stone" then
                    val_26.Material = Enum.Material.Slate
                    val_26.Reflectance = math.min(val_26.Reflectance + 0.05, 0.15)
                else
                    val_26.Material = Enum.Material.SmoothPlastic
                    val_26.Reflectance = math.min(val_26.Reflectance + 0.1, 0.25)
                end

                table.insert(t_124, val_26)
            end
        end
    end

    local MAP = workspace:FindFirstChild("MAP")

    if MAP then
        ShaderApplyIDK(MAP:FindFirstChild("Map"))
        ShaderApplyIDK(MAP:FindFirstChild("Indestructible"))
    end
else
    ShaderApplyIDK = _G.Reduce_Lag == true or LowGFX.Value == true

    if not ShaderApplyIDK and v600 then
        v600 = false
        _G.ShadersEnabled = false
        MainGameEvent:FireServer("ChangeSettings", "Shaders", false)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
            0.839216,
            0.180392,
            0.180392
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
            1,
            0,
            0.0156863
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch.Position = UDim2.new(
            0,
            0,
            0,
            0
        )
    end
end

MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.TextButton.Activated:Connect(
    function() -- line: 3789
        -- upvalues:
        --  [1] LowGFX (copy)
        --  [2] v600 (ref)
        --  [3] MainGameEvent (copy)
        --  [4] TweenService (copy)
        --  [5] MainScreenGui (copy)
        --  [6] Lighting (copy)
        --  [7] t_124 (ref)
        --  [8] t_116 (copy)

        if not (_G.Reduce_Lag == true or LowGFX.Value == true) and not v600 then
            _G.Notification("Shaders can only be enabled when LowGFX mode is on")

            return
        end

        v600 = not v600
        _G.ShadersEnabled = v600
        MainGameEvent:FireServer("ChangeSettings", "Shaders", v600)

        if v600 then
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()

            for _, val_27 in pairs(Lighting:GetChildren()) do
                if val_27.Name == "ShaderEffect" then
                    val_27:Destroy()
                end
            end

            t_124 = {}
            Lighting.Brightness = t_116.Brightness
            Lighting.GlobalShadows = t_116.GlobalShadows
            Lighting.OutdoorAmbient = t_116.OutdoorAmbient
            Lighting.EnvironmentDiffuseScale = t_116.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = t_116.EnvironmentSpecularScale
            Lighting.ShadowSoftness = t_116.ShadowSoftness
            Lighting.Ambient = t_116.Ambient
            Lighting.ClockTime = t_116.ClockTime
            Lighting.GeographicLatitude = t_116.GeographicLatitude
            Lighting.FogColor = t_116.FogColor
            Lighting.FogEnd = t_116.FogEnd
            Lighting.FogStart = t_116.FogStart
            local ColorCorrectionEffect_1 = Instance.new("ColorCorrectionEffect")
            ColorCorrectionEffect_1.Name = "ShaderEffect"
            ColorCorrectionEffect_1.Brightness = 0.02
            ColorCorrectionEffect_1.Contrast = 0.15
            ColorCorrectionEffect_1.Saturation = 0.2
            ColorCorrectionEffect_1.TintColor = Color3.new(1, 0.98, 0.95)
            ColorCorrectionEffect_1.Parent = Lighting
            local BloomEffect_1 = Instance.new("BloomEffect")
            BloomEffect_1.Name = "ShaderEffect"
            BloomEffect_1.Intensity = 0.15
            BloomEffect_1.Size = 24
            BloomEffect_1.Threshold = 0.8
            BloomEffect_1.Parent = Lighting
            local Atmosphere_1 = Instance.new("Atmosphere")
            Atmosphere_1.Name = "ShaderEffect"
            Atmosphere_1.Density = 0.15
            Atmosphere_1.Offset = 0.3
            Atmosphere_1.Color = Color3.new(0.8, 0.85, 1)
            Atmosphere_1.Decay = Color3.new(0.5, 0.5, 0.5)
            Atmosphere_1.Glare = 0.2
            Atmosphere_1.Haze = 0.1
            Atmosphere_1.Parent = Lighting

            local function ShaderApplyIDK_1(u2: userdata) --[[ ShaderApplyIDK ]] -- line: 3859
                -- upvalues:
                --  [1] t_124 (ref)

                if not u2 then
                    return
                end

                for _, val_28 in pairs(u2:GetDescendants()) do
                    if val_28:IsA("BasePart") and val_28.Transparency < 0.5 then
                        if not val_28:GetAttribute("OriginalMaterial") then
                            val_28:SetAttribute("OriginalMaterial", val_28.Material.Name)
                        end

                        if not val_28:GetAttribute("OriginalReflectance") then
                            val_28:SetAttribute("OriginalReflectance", val_28.Reflectance)
                        end

                        local Name_6 = val_28.Material.Name

                        if Name_6 == "Wood" or Name_6 == "WoodPlanks" then
                            val_28.Material = Enum.Material.Wood
                            val_28.Reflectance = math.min(val_28.Reflectance + 0.05, 0.2)
                        elseif Name_6 == "Metal" or Name_6 == "SmoothMetal" then
                            val_28.Material = Enum.Material.Metal
                            val_28.Reflectance = math.min(val_28.Reflectance + 0.15, 0.4)
                        elseif Name_6 == "Glass" then
                            val_28.Material = Enum.Material.Glass
                            val_28.Transparency = math.min(val_28.Transparency + 0.1, 0.7)
                            val_28.Reflectance = math.min(val_28.Reflectance + 0.2, 0.5)
                        elseif Name_6 == "Concrete" then
                            val_28.Material = Enum.Material.Concrete
                            val_28.Reflectance = math.min(val_28.Reflectance + 0.03, 0.1)
                        elseif Name_6 == "Plastic" or Name_6 == "SmoothPlastic" then
                            val_28.Material = Enum.Material.Plastic
                            val_28.Reflectance = math.min(val_28.Reflectance + 0.1, 0.3)
                        elseif Name_6 == "Marble" or Name_6 == "Stone" then
                            val_28.Material = Enum.Material.Slate
                            val_28.Reflectance = math.min(val_28.Reflectance + 0.05, 0.15)
                        else
                            val_28.Material = Enum.Material.SmoothPlastic
                            val_28.Reflectance = math.min(val_28.Reflectance + 0.1, 0.25)
                        end

                        table.insert(t_124, val_28)
                    end
                end
            end

            local MAP_1 = workspace:FindFirstChild("MAP")

            if MAP_1 then
                ShaderApplyIDK_1(MAP_1:FindFirstChild("Map"))
                ShaderApplyIDK_1(MAP_1:FindFirstChild("Indestructible"))

                return
            end
        else
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(1, 0, 0.0156863) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Shaders.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0, 0, 0, 0) }
            ):Play()

            for _, val_29 in pairs(Lighting:GetChildren()) do
                if val_29.Name == "ShaderEffect" then
                    val_29:Destroy()
                end
            end

            for _, val_30 in pairs(t_124) do
                if val_30 and val_30.Parent then
                    local OriginalMaterial = val_30:GetAttribute("OriginalMaterial")

                    if OriginalMaterial then
                        local Success_2, Result_2 = pcall(function() -- line: 3928
                            -- upvalues:
                            --  [1] OriginalMaterial (copy)

                            return Enum.Material[OriginalMaterial]
                        end)

                        if Success_2 then
                            val_30.Material = Result_2
                        end
                    end

                    local OriginalReflectance = val_30:GetAttribute("OriginalReflectance")

                    if OriginalReflectance then
                        val_30.Reflectance = OriginalReflectance
                    else
                        val_30.Reflectance = math.max(val_30.Reflectance - 0.1, 0)
                    end
                end
            end

            t_124 = {}
            Lighting.Brightness = t_116.Brightness
            Lighting.GlobalShadows = t_116.GlobalShadows
            Lighting.OutdoorAmbient = t_116.OutdoorAmbient
            Lighting.EnvironmentDiffuseScale = t_116.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = t_116.EnvironmentSpecularScale
            Lighting.ShadowSoftness = t_116.ShadowSoftness
            Lighting.Ambient = t_116.Ambient
            Lighting.ClockTime = t_116.ClockTime
            Lighting.GeographicLatitude = t_116.GeographicLatitude
            Lighting.FogColor = t_116.FogColor
            Lighting.FogEnd = t_116.FogEnd
            Lighting.FogStart = t_116.FogStart
        end
    end
)
local Report = MainScreenGui.Report
local ReportFrame = Report.ReportFrame
local ScrollingFrame_3 = ReportFrame.ScrollingFrame
local SelectReport = Report.SelectReport
local SelectedPlr = SelectReport.SelectedPlr
local ReportSent = Report.ReportSent
local v657 = nil
local SearchBar = ReportFrame.SearchBar
local Template_3 = ScrollingFrame_3.Template

local function v_u_884() -- line: 3971
    -- upvalues:
    --  [1] ScrollingFrame_3 (copy)
    --  [2] SearchBar (copy)
    --  [3] LocalPlayer (copy)
    --  [4] Template_3 (copy)
    --  [5] SelectedPlr (copy)
    --  [6] v657 (ref)
    --  [7] ReportFrame (copy)
    --  [8] SelectReport (copy)

    for _, child_11 in ipairs(ScrollingFrame_3:GetChildren()) do
        if child_11:IsA("Frame") and child_11.Name ~= "Template" then
            child_11:Destroy()
        end
    end

    local players = game.Players:GetPlayers()
    table.sort(players, function(arg103, arg104) -- line: 3978
        return arg103.Name:lower() < arg104.Name:lower() and true
    end)
    local v661 = SearchBar.Text:lower()

    for _, val_31 in ipairs(players) do
        if val_31 ~= LocalPlayer then
            if val_31.DisplayName:lower():find(v661) or val_31.Name:lower():find(v661) then
                local v664 = Template_3:Clone()
                v664.Name = val_31.Name
                v664.UserID.Text = tostring(val_31.UserId)
                v664.PlayerName.Text = val_31.DisplayName .. " (@" .. val_31.Name .. ")"
                v664.PlayerAvatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_31.UserId .. "&w=150&h=150"
                v664.Visible = true
                v664.Parent = ScrollingFrame_3
                v664.Report.MouseButton1Click:Connect(function() -- line: 3996
                    -- upvalues:
                    --  [1] SelectedPlr (ref)
                    --  [2] val_31 (copy)
                    --  [3] v657 (ref)
                    --  [4] ReportFrame (ref)
                    --  [5] SelectReport (ref)

                    SelectedPlr.Visible = true
                    SelectedPlr.UserID.Text = tostring(val_31.UserId)
                    SelectedPlr.PlayerName.Text = val_31.DisplayName .. " (@" .. val_31.Name .. ")"
                    SelectedPlr.AvatarIcon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_31.UserId .. "&w=150&h=150"
                    v657 = val_31
                    ReportFrame.Visible = false
                    SelectReport.Visible = true
                end)
            end
        end
    end
end

local Report_1 = MainScreenGui.Crew.BottomLeft.Frame.Report
MainScreenGui.Crew.BottomLeft.Frame.VC.MouseButton1Click:Connect(function() -- line: 4011
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.ServerVCJoin.Visible = not MainScreenGui.ServerVCJoin.Visible
end)
MainScreenGui.ServerVCJoin.Close.MouseButton1Click:Connect(function() -- line: 4014
    -- upvalues:
    --  [1] MainScreenGui (copy)

    MainScreenGui.ServerVCJoin.Visible = false
end)
SearchBar:GetPropertyChangedSignal("Text"):Connect(function() -- line: 4017
    -- upvalues:
    --  [1] v_u_884 (copy)

    v_u_884()
end)

local function v_u_890(arg105) -- line: 4020
    -- upvalues:
    --  [1] v657 (ref)
    --  [2] MainGameEvent (copy)
    --  [3] SelectedPlr (copy)
    --  [4] SelectReport (copy)
    --  [5] ReportFrame (copy)
    --  [6] ReportSent (copy)
    --  [7] v_u_884 (copy)

    local v665 = v657

    if v665 then
        MainGameEvent:FireServer("REPORT_PLAYER", v665, arg105)
        v657 = nil
        SelectedPlr.Visible = false
        SelectReport.Visible = false
        ReportFrame.Visible = false
        ReportSent.Visible = true
        task.wait(2)
        local tweenInfo_90 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local t_123 = { Position = UDim2.new(3.394, 0, -0.322, 0) }
        local tween_1 = game:GetService("TweenService"):Create(ReportSent, tweenInfo_90, t_123)
        tween_1:Play()
        tween_1.Completed:Connect(function() -- line: 4036
            -- upvalues:
            --  [1] ReportSent (ref)
            --  [2] ReportFrame (ref)
            --  [3] v_u_884 (ref)

            ReportSent.Visible = false
            ReportSent.Position = UDim2.new(0.224, 0, -0.375, 0)
            ReportFrame.Visible = true
            v_u_884()
        end)
    end
end

Report_1.MouseButton1Click:Connect(function() -- line: 4044
    -- upvalues:
    --  [1] Report (copy)
    --  [2] ReportFrame (copy)
    --  [3] v_u_884 (copy)
    --  [4] SelectReport (copy)
    --  [5] ReportSent (copy)
    --  [6] ScrollingFrame_3 (copy)

    Report.Visible = not Report.Visible

    if Report.Visible then
        ReportFrame.Visible = true
        v_u_884()

        return
    end

    ReportFrame.Visible = false
    SelectReport.Visible = false
    ReportSent.Visible = false

    for _, val_32 in ipairs(ScrollingFrame_3:GetChildren()) do
        if val_32:IsA("Frame") and val_32.Name ~= "Template" then
            val_32:Destroy()
        end
    end
end)
ReportFrame.Parent.CloseButton.MouseButton1Click:Connect(function() -- line: 4060
    -- upvalues:
    --  [1] Report (copy)
    --  [2] ReportFrame (copy)
    --  [3] SelectReport (copy)
    --  [4] ReportSent (copy)
    --  [5] ScrollingFrame_3 (copy)

    Report.Visible = false
    ReportFrame.Visible = false
    SelectReport.Visible = false
    ReportSent.Visible = false

    for _, child_12 in ipairs(ScrollingFrame_3:GetChildren()) do
        if child_12:IsA("Frame") and child_12.Name ~= "Template" then
            child_12:Destroy()
        end
    end
end)
wait(5)
local ScrollingFrame_4 = SelectReport.ScrollingFrame
ScrollingFrame_4.AimManipulation.ImageButton.MouseButton1Click:Connect(function() -- line: 4074
    -- upvalues:
    --  [1] v_u_890 (copy)

    v_u_890("AimManipulation")
end)
ScrollingFrame_4.Teleport.ImageButton.MouseButton1Click:Connect(function() -- line: 4077
    -- upvalues:
    --  [1] v_u_890 (copy)

    v_u_890("Teleport")
end)
ScrollingFrame_4.Flying.ImageButton.MouseButton1Click:Connect(function() -- line: 4080
    -- upvalues:
    --  [1] v_u_890 (copy)

    v_u_890("Flying")
end)
local Other = ScrollingFrame_4.Other
Other.ImageButton.MouseButton1Click:Connect(function() -- line: 4084
    -- upvalues:
    --  [1] Other (copy)
    --  [2] v_u_890 (copy)

    local Text_3 = Other.NOTE.Text

    if Text_3 and Text_3 ~= "" then
        v_u_890(Text_3)
        Other.NOTE.Text = ""
    end
end)
local v670 = SelectReport:GetPropertyChangedSignal("Visible")
v670:Connect(function() -- line: 4091
    -- upvalues:
    --  [1] SelectReport (copy)
    --  [2] Other (copy)

    if not SelectReport.Visible then
        Other.NOTE.Text = ""
    end
end)

while true do
    v670 = _G.Reduce_Lag

    if v670 == false then
        wait(1)
        continue
    end

    wait(60)
end
