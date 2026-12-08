-- Script Path: game:GetService("Players").bearcomradio2.PlayerGui.Framework
-- Took 2.26s to decompile.
-- Executor: Madium (2.0.0)

local InventoryVisibility_m = require(
    game:GetService("ReplicatedStorage"):WaitForChild("InventoryVisibility")
)
local t = setmetatable({}, { __mode = "k" })
local v2 = nil
local v3 = nil
local t_1 = {}
local v4 = true

local function stop() -- line: 8
    -- upvalues:
    --  [1] v4 (ref)
    --  [2] t (copy)
    --  [3] v3 (ref)
    --  [4] v2 (ref)
    --  [5] t_1 (copy)
    --  [6] stop (copy)

    if not v4 then
        return
    end

    v4 = false
    table.clear(t)

    if v3 then
        v3(true)
    end

    if v2 then
        v2:Destroy()
    end

    for _, val in t_1 do
        val:Disconnect()
    end

    table.clear(t_1)

    if _G.StopFramework == stop then
        _G.StopFramework = nil
        _G.ControllerAimHeld = false
        _G.Aimed = false
        _G.HoldGunBool = false

        if _G.UpdateAimed then
            _G.UpdateAimed()
        end

        for _, val_1 in { "GunAmmo", "IndependentBRSpectator" } do
            game:GetService("RunService"):UnbindFromRenderStep(val_1)
        end

        for _, val_2 in { "Block", "Sprint", "Stomp", "Crouch", "Carry", "Reload" } do
            game:GetService("ContextActionService"):UnbindAction(val_2)
        end
    end
end

local function v5(arg1) -- line: 26
    -- upvalues:
    --  [1] v4 (ref)
    --  [2] t_1 (copy)

    if typeof(arg1) == "RBXScriptConnection" then
        if v4 then
            table.insert(t_1, arg1)

            return arg1
        end

        arg1:Disconnect()
    end

    return arg1
end

if _G.StopFramework then
    _G.StopFramework()
end

_G.StopFramework = stop
v5(game:GetService("Players").LocalPlayer.CharacterRemoving:Connect(stop))
script.Destroying:Connect(stop)
local v6 = nil
local t_4 = {}

local function hasVoidRunnerTool() -- line: 39
    -- upvalues:
    --  [1] v6 (ref)
    --  [2] t_4 (ref)

    local LocalPlayer = game:GetService("Players").LocalPlayer
    local v7 = LocalPlayer

    if v7 then
        v7 = LocalPlayer.Character
    end

    if not v7 then
        return false
    end

    if v6 ~= v7 then
        v6 = v7
        local t_5 = {}
        t_4 = t_5

        for _, val_3 in ipairs(v7:GetChildren()) do
            if val_3:IsA("Tool") then
                t_5[val_3] = true
            end
        end

        v7.ChildAdded:Connect(function(child: Instance) -- line: 50
            -- upvalues:
            --  [1] t_5 (copy)

            if child:IsA("Tool") then
                t_5[child] = true
            end
        end)
        v7.ChildRemoved:Connect(function(child_1: Instance) -- line: 51
            -- upvalues:
            --  [1] t_5 (copy)

            t_5[child_1] = nil
        end)
    end

    for key_4, _ in pairs(t_4) do
        if
            key_4:GetAttribute("VoidRunnerTool") == true
            or key_4:GetAttribute("ChromePhantomTool") == true
        then
            return true
        end
    end

    return false
end

local _ = function() --[[ hasVoidRunnerSuit ]] -- line: 59
    local LocalPlayer_1 = game:GetService("Players").LocalPlayer
    local v9 = LocalPlayer_1

    if v9 then
        v9 = if LocalPlayer_1:GetAttribute("VoidRunnerActive") ~= true then if LocalPlayer_1:GetAttribute(
            "ChromePhantomActive"
        ) ~= true then false else true else true
    end

    return v9
end

local _ = function() --[[ isVoidRunnerFlying ]] -- line: 64
    local LocalPlayer_2 = game:GetService("Players").LocalPlayer
    local v10 = LocalPlayer_2

    if v10 then
        v10 = if LocalPlayer_2:GetAttribute("VoidRunnerFlying") ~= true then false else true
    end

    return v10
end

do
    local StarterGui_4 = game:GetService("StarterGui")
    InventoryVisibility_m.SetCoreGuiEnabled(StarterGui_4, Enum.CoreGuiType.Backpack, false)
end
local LocalPlayer_3 = game.Players.LocalPlayer
local v12 = LocalPlayer_3.Character or LocalPlayer_3.CharacterAdded:Wait()
local CurrentCamera = workspace.CurrentCamera
local mouse = LocalPlayer_3:GetMouse()
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local BodyEffects = v12:WaitForChild("BodyEffects")
local UserInputService = game:GetService("UserInputService")
local MainRemoteEvent = ReplicatedStorage.MainRemotes:WaitForChild("MainRemoteEvent")
local v13 = require(ReplicatedStorage:WaitForChild("BackpackNotifications"))(
    LocalPlayer_3:WaitForChild("PlayerGui"),
    "Notified"
)
local StarterGui_1 = game:GetService("StarterGui")
local PlayerGui = LocalPlayer_3:WaitForChild("PlayerGui")
local MainScreenGui = PlayerGui:WaitForChild("MainScreenGui")
local Bar3 = MainScreenGui:FindFirstChild("Bar3")
local Bar = MainScreenGui:FindFirstChild("Bar")

if Bar then
    Bar.Visible = true
end

if Bar3 then
    Bar3.Visible = false
end

local Bar2 = MainScreenGui:FindFirstChild("Bar2")

if Bar2 then
    Bar2.Visible = false
end

local ContextActionService = game:GetService("ContextActionService")
do
    local Lighting = game:GetService("Lighting")
    local players = game:GetService("Players"):GetPlayers()
    local Players = game:GetService("Players")
    local LocalPlayer_4 = Players.LocalPlayer
    local TweenService = game:GetService("TweenService")

    local function setToggle(arg4, arg5) -- line: 99
        if not arg4 then
            return
        end

        local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local color = Color3.new(0, 1, 0)
        local color_1 = Color3.new(0.839216, 0.180392, 0.180392)
        local color_2 = Color3.new(1, 0, 0.0156863)
        local TweenService_1 = game:GetService("TweenService")
        local t_6 = { BackgroundColor3 = nil, Position = nil }
        local v14 = arg5 and color or color_1
        t_6.BackgroundColor3 = v14
        v14 = arg5 and UDim2.new(0.5, 0, 0, 0) or UDim2.new(0, 0, 0, 0)
        t_6.Position = v14
        TweenService_1:Create(arg4, tweenInfo, t_6):Play()
        local UIStroke = arg4:FindFirstChild("UIStroke")

        if UIStroke then
            local TweenService_2 = game:GetService("TweenService")
            TweenService_2:Create(UIStroke, tweenInfo, { Color = arg5 and color or color_2 }):Play()
        end
    end

    task.spawn(function() -- line: 114
        -- upvalues:
        --  [1] PlayerGui (copy)
        --  [2] Players (copy)
        --  [3] LocalPlayer_3 (copy)
        --  [4] v5 (ref)
        --  [5] RunService (copy)
        --  [6] ReplicatedStorage (copy)
        --  [7] MainScreenGui (copy)

        local BRSpectatorGui_ScreenGui = Instance.new("ScreenGui")
        BRSpectatorGui_ScreenGui.Name = "BRSpectatorGui"
        BRSpectatorGui_ScreenGui.IgnoreGuiInset = true
        BRSpectatorGui_ScreenGui.ResetOnSpawn = false
        BRSpectatorGui_ScreenGui.DisplayOrder = 10002
        BRSpectatorGui_ScreenGui.Enabled = false
        BRSpectatorGui_ScreenGui.Parent = PlayerGui
        local Frame = Instance.new("Frame")
        Frame.AnchorPoint = Vector2.new(0.5, 0)
        Frame.Position = UDim2.fromScale(0.5, 0.14)
        Frame.Size = UDim2.fromOffset(238, 46)
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.Parent = BRSpectatorGui_ScreenGui
        local TextButton = Instance.new("TextButton")
        TextButton.Size = UDim2.fromOffset(58, 46)
        TextButton.BackgroundColor3 = Color3.fromRGB(248, 248, 248)
        TextButton.BackgroundTransparency = 1
        TextButton.BorderSizePixel = 0
        TextButton.Text = "BACK"
        TextButton.TextColor3 = Color3.fromRGB(30, 30, 30)
        TextButton.TextScaled = true
        TextButton.Font = Enum.Font.GothamBold
        TextButton.Parent = Frame
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0, 3)
        UICorner.Parent = TextButton
        local UIStroke_1 = Instance.new("UIStroke")
        UIStroke_1.Color = Color3.fromRGB(175, 175, 175)
        UIStroke_1.Thickness = 1
        UIStroke_1.Enabled = false
        UIStroke_1.Parent = TextButton
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Position = UDim2.fromOffset(58, 0)
        TextLabel.Size = UDim2.fromOffset(122, 46)
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextColor3 = Color3.fromRGB(215, 61, 61)
        TextLabel.TextScaled = true
        TextLabel.Font = Enum.Font.GothamBold
        TextLabel.Parent = Frame
        local v15 = TextButton:Clone()
        v15.Position = UDim2.fromOffset(180, 0)
        v15.Size = UDim2.fromOffset(58, 46)
        v15.Text = "NEXT"
        v15.BackgroundColor3 = Color3.fromRGB(248, 248, 248)
        v15.BackgroundTransparency = 1
        v15.TextColor3 = Color3.fromRGB(30, 30, 30)
        v15.Parent = Frame
        local v16 = 1
        local v17 = nil

        local function livingPlayers() -- line: 170
            -- upvalues:
            --  [1] Players (ref)
            --  [2] LocalPlayer_3 (ref)

            local t_8 = {}

            for _, val_5 in ipairs(Players:GetPlayers()) do
                if val_5 ~= LocalPlayer_3 then
                    local v19 = val_5.Character
                    local v20 = v19

                    if v20 then
                        v20 = v19:FindFirstChildOfClass("Humanoid")
                    end

                    local v21 = v19

                    if v21 then
                        v21 = v19:FindFirstChild("BodyEffects")
                    end

                    v19 = v21

                    if v19 then
                        v19 = v21:FindFirstChild("Dead")
                    end

                    if v20 and v20.Health > 0 and (not v19 or not v19.Value) then
                        table.insert(t_8, val_5)
                    end
                end
            end

            return t_8
        end

        local _ = function(arg6) --[[ chooseTarget ]] -- line: 186
            -- upvalues:
            --  [1] livingPlayers (copy)
            --  [2] v17 (ref)
            --  [3] TextLabel (copy)
            --  [4] v16 (ref)

            local v22 = livingPlayers()

            if #v22 == 0 then
                v17 = nil
                TextLabel.Text = "SPECTATE"

                return
            end

            v16 = (v16 - 1 + arg6) % #v22 + 1
            v17 = v22[v16].Character:FindFirstChildOfClass("Humanoid")
            TextLabel.Text = "SPECTATE"
        end

        v5(TextButton.Activated:Connect(function() -- line: 199
            -- upvalues:
            --  [1] livingPlayers (copy)
            --  [2] v17 (ref)
            --  [3] TextLabel (copy)
            --  [4] v16 (ref)

            local v23 = livingPlayers()

            if #v23 == 0 then
                v17 = nil
                TextLabel.Text = "SPECTATE"

                return
            end

            v16 = (v16 - 1 + -1) % #v23 + 1
            v17 = v23[v16].Character:FindFirstChildOfClass("Humanoid")
            TextLabel.Text = "SPECTATE"
        end))
        v5(v15.Activated:Connect(function() -- line: 200
            -- upvalues:
            --  [1] livingPlayers (copy)
            --  [2] v17 (ref)
            --  [3] TextLabel (copy)
            --  [4] v16 (ref)

            local v25 = livingPlayers()

            if #v25 == 0 then
                v17 = nil
                TextLabel.Text = "SPECTATE"

                return
            end

            v16 = (v16 - 1 + 1) % #v25 + 1
            v17 = v25[v16].Character:FindFirstChildOfClass("Humanoid")
            TextLabel.Text = "SPECTATE"
        end))
        local t_9 = {}
        local v27 = false

        local function trackBRSpectatorGui(arg7) -- line: 204
            -- upvalues:
            --  [1] t_9 (copy)
            --  [2] v27 (ref)
            --  [3] v5 (ref)

            if arg7:IsA("ScreenGui") and (arg7.Name == "BRSpectatorGui" or arg7.Name == "BRSpectateGui") then
                t_9[arg7] = true
                v27 = false
                v5(arg7:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 208
                    -- upvalues:
                    --  [1] v27 (ref)

                    v27 = false
                end))
            end
        end

        v5(BRSpectatorGui_ScreenGui:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 211
            -- upvalues:
            --  [1] v27 (ref)

            v27 = false
        end))
        v5(TextLabel:GetPropertyChangedSignal("Visible"):Connect(function() -- line: 212
            -- upvalues:
            --  [1] v27 (ref)

            v27 = false
        end))

        for _, child_2 in ipairs(PlayerGui:GetChildren()) do
            trackBRSpectatorGui(child_2)
        end

        v5(PlayerGui.ChildAdded:Connect(function(child_3: Instance) -- line: 216
            -- upvalues:
            --  [1] trackBRSpectatorGui (copy)
            --  [2] PlayerGui (ref)

            trackBRSpectatorGui(child_3)
            task.defer(function() -- line: 218
                -- upvalues:
                --  [1] child_3 (copy)
                --  [2] PlayerGui (ref)
                --  [3] trackBRSpectatorGui (ref)

                if child_3.Parent == PlayerGui then
                    trackBRSpectatorGui(child_3)
                end
            end)
        end))
        v5(PlayerGui.ChildRemoved:Connect(function(child_4: Instance) -- line: 222
            -- upvalues:
            --  [1] t_9 (copy)

            t_9[child_4] = nil
        end))
        RunService:BindToRenderStep("IndependentBRSpectator", Enum.RenderPriority.Camera.Value + 2, function() -- line: 226
            -- upvalues:
            --  [1] ReplicatedStorage (ref)
            --  [2] v27 (ref)
            --  [3] LocalPlayer_3 (ref)
            --  [4] BRSpectatorGui_ScreenGui (copy)
            --  [5] TextLabel (copy)
            --  [6] t_9 (copy)
            --  [7] PlayerGui (ref)
            --  [8] v17 (ref)
            --  [9] livingPlayers (copy)
            --  [10] v16 (ref)

            local BattleRoyale = ReplicatedStorage:FindFirstChild("BattleRoyale")
            local v35, v36, v37

            if BattleRoyale then
                if not BattleRoyale.Value then
                    if v27 then
                        return
                    end

                    v27 = true
                else
                    v27 = false
                end

                v35 = LocalPlayer_3.Character
                v36 = v35

                if v36 then
                    v36 = v35:FindFirstChild("BodyEffects")
                end

                v35 = v36

                if v35 then
                    v35 = v36:FindFirstChild("Dead")
                end

                v36 = LocalPlayer_3:GetAttribute("BREliminated")

                if not v36 then
                    v36 = v35 and v35.Value
                end

                v35 = BattleRoyale and BattleRoyale.Value and v36
                v37 = BRSpectatorGui_ScreenGui
                v37.Enabled = v35 == true

                if not v35 then
                    if TextLabel.Visible then
                        TextLabel.Visible = false
                    end

                    for key_7, _ in pairs(t_9) do
                        if
                            key_7.Enabled
                            and key_7.Parent == PlayerGui
                            and (key_7.Name == "BRSpectatorGui" or key_7.Name == "BRSpectateGui")
                        then
                            key_7.Enabled = false
                        end
                    end

                    return
                end

                if not v17 or not v17.Parent or not (v17.Health > 0) then
                    v36 = livingPlayers()

                    if #v36 == 0 then
                        v17 = nil
                        TextLabel.Text = "SPECTATE"
                    else
                        v16 = (v16 - 1 + 0) % #v36 + 1
                        v17 = v36[v16].Character:FindFirstChildOfClass("Humanoid")
                        TextLabel.Text = "SPECTATE"
                    end
                end

                if v17 then
                    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                    workspace.CurrentCamera.CameraSubject = v17
                end

                return
            else
                if v27 then
                    return
                end

                v27 = true
                v27 = false
                v35 = LocalPlayer_3.Character
                v36 = v35

                if v36 then
                    v36 = v35:FindFirstChild("BodyEffects")
                end

                v35 = v36

                if v35 then
                    v35 = v36:FindFirstChild("Dead")
                end

                v36 = LocalPlayer_3:GetAttribute("BREliminated")

                if not v36 then
                    v36 = v35 and v35.Value
                end

                v35 = BattleRoyale and BattleRoyale.Value and v36
                v37 = BRSpectatorGui_ScreenGui
                v37.Enabled = v35 == true

                if not v35 then
                    if TextLabel.Visible then
                        TextLabel.Visible = false
                    end

                    for key_8, _ in pairs(t_9) do
                        if
                            key_8.Enabled
                            and key_8.Parent == PlayerGui
                            and (key_8.Name == "BRSpectatorGui" or key_8.Name == "BRSpectateGui")
                        then
                            key_8.Enabled = false
                        end
                    end

                    return
                end

                if not v17 or not v17.Parent or not (v17.Health > 0) then
                    v36 = livingPlayers()

                    if #v36 == 0 then
                        v17 = nil
                        TextLabel.Text = "SPECTATE"
                    else
                        v16 = (v16 - 1 + 0) % #v36 + 1
                        v17 = v36[v16].Character:FindFirstChildOfClass("Humanoid")
                        TextLabel.Text = "SPECTATE"
                    end
                end

                if v17 then
                    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                    workspace.CurrentCamera.CameraSubject = v17
                end

                return
            end
        end)
        local BattleRoyale_1 = ReplicatedStorage:WaitForChild("BattleRoyale", 30)

        if BattleRoyale_1 then
            v5(BattleRoyale_1.Changed:Connect(function(arg10) -- line: 260
                -- upvalues:
                --  [1] BRSpectatorGui_ScreenGui (copy)
                --  [2] v17 (ref)
                --  [3] MainScreenGui (ref)

                if not arg10 then
                    BRSpectatorGui_ScreenGui.Enabled = false
                    v17 = nil

                    for _, val_8 in ipairs(
                        {
                            "BattleRoyale",
                            "BattleRoyaleFFA",
                            "BattleRoyaleAlives",
                            "BattleRoyalePlayerList"
                        }
                    ) do
                        local v39 = MainScreenGui:FindFirstChild(val_8)

                        if v39 then
                            v39.Visible = false
                        end
                    end

                    for _, val_9 in ipairs({ "BRZoneWarning", "BRSpectateBanner" }) do
                        local v40 = MainScreenGui:FindFirstChild(val_9)

                        if v40 then
                            v40:Destroy()
                        end
                    end

                    local BattleRoyalePlayerList = MainScreenGui:FindFirstChild(
                        "BattleRoyalePlayerList"
                    )

                    if BattleRoyalePlayerList then
                        for _, val_10 in ipairs(BattleRoyalePlayerList:GetChildren()) do
                            if val_10.Name:match("^BRPlayer_") then
                                val_10:Destroy()
                            end
                        end
                    end
                end
            end))
        end

        v5(LocalPlayer_3.CharacterAdded:Connect(function() -- line: 282
            -- upvalues:
            --  [1] BRSpectatorGui_ScreenGui (copy)
            --  [2] v17 (ref)

            BRSpectatorGui_ScreenGui.Enabled = false
            v17 = nil
        end))
    end)
    task.spawn(function() -- line: 288
        -- upvalues:
        --  [1] LocalPlayer_3 (copy)
        --  [2] v5 (ref)

        local function applyLocalBRHighlight() -- line: 289
            -- upvalues:
            --  [1] LocalPlayer_3 (ref)

            local Character = LocalPlayer_3.Character

            if not Character then
                return
            end

            local BRLocalTeamHighlight = Character:FindFirstChild("BRLocalTeamHighlight")

            if BRLocalTeamHighlight then
                BRLocalTeamHighlight:Destroy()
            end

            local BRTeam = LocalPlayer_3:GetAttribute("BRTeam")

            if BRTeam ~= 1 and BRTeam ~= 2 then
                return
            end

            local BRLocalTeamHighlight_Highlight = Instance.new("Highlight")
            BRLocalTeamHighlight_Highlight.Name = "BRLocalTeamHighlight"
            BRLocalTeamHighlight_Highlight.Adornee = Character
            BRLocalTeamHighlight_Highlight.Enabled = true
            BRLocalTeamHighlight_Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            BRLocalTeamHighlight_Highlight.FillColor = if BRTeam ~= 1 then Color3.fromRGB(
                255,
                35,
                45
            ) else Color3.fromRGB(20, 105, 255) or Color3.fromRGB(255, 35, 45)
            BRLocalTeamHighlight_Highlight.OutlineColor = if BRTeam ~= 1 then Color3.fromRGB(
                255,
                190,
                190
            ) else Color3.fromRGB(175, 220, 255) or Color3.fromRGB(255, 190, 190)
            BRLocalTeamHighlight_Highlight.FillTransparency = 0.05
            BRLocalTeamHighlight_Highlight.OutlineTransparency = 0
            BRLocalTeamHighlight_Highlight.Parent = Character
        end

        v5(LocalPlayer_3:GetAttributeChangedSignal("BRTeam"):Connect(applyLocalBRHighlight))
        v5(LocalPlayer_3.CharacterAdded:Connect(function() -- line: 311
            -- upvalues:
            --  [1] applyLocalBRHighlight (copy)

            task.defer(applyLocalBRHighlight)
        end))
        applyLocalBRHighlight()
    end)
    task.spawn(function() -- line: 317
        -- upvalues:
        --  [1] ReplicatedStorage (copy)
        --  [2] Players (copy)
        --  [3] MainScreenGui (copy)
        --  [4] v5 (ref)
        --  [5] MainRemoteEvent (copy)

        local BattleRoyale_2 = ReplicatedStorage:WaitForChild("BattleRoyale", 30)

        if not BattleRoyale_2 then
            return
        end

        local _ = function(arg11) --[[ playerCrewId ]] -- line: 323
            local v47 = arg11:FindFirstChild("DataFolder")
            local v48 = v47

            if v48 then
                v48 = v47:FindFirstChild("Information")
            end

            v47 = v48

            if v47 then
                v47 = v48:FindFirstChild("Crew")
            end

            return v47 and tostring(v47.Value) or ""
        end

        local function populateCrewList(arg12, arg13, arg14) -- line: 330
            -- upvalues:
            --  [1] Players (ref)

            for _, child_5 in ipairs(arg12:GetChildren()) do
                if child_5.Name:match("^BRCrewMember_") then
                    child_5:Destroy()
                end
            end

            for _, val_11 in ipairs(Players:GetPlayers()) do
                if tonumber(val_11:GetAttribute("BRTeam")) == arg13 then
                    local Frame_1 = Instance.new("Frame")
                    Frame_1.Name = "BRCrewMember_" .. val_11.UserId
                    Frame_1.Size = UDim2.new(1, -6, 0, 44)
                    Frame_1.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
                    Frame_1.BackgroundTransparency = 0.42
                    Frame_1.BorderSizePixel = 0
                    Frame_1.Parent = arg12
                    local Frame_2 = Instance.new("Frame")
                    Frame_2.Name = "TeamColor"
                    Frame_2.Size = UDim2.fromOffset(3, 44)
                    Frame_2.BackgroundColor3 = arg14
                    Frame_2.BorderSizePixel = 0
                    Frame_2.Parent = Frame_1
                    local Avatar_ImageLabel = Instance.new("ImageLabel")
                    Avatar_ImageLabel.Name = "Avatar"
                    Avatar_ImageLabel.Position = UDim2.fromOffset(9, 6)
                    Avatar_ImageLabel.Size = UDim2.fromOffset(32, 32)
                    Avatar_ImageLabel.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
                    Avatar_ImageLabel.BorderSizePixel = 0
                    Avatar_ImageLabel.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=100&h=100"):format(
                        val_11.UserId
                    )
                    Avatar_ImageLabel.Parent = Frame_1
                    local UICorner_1 = Instance.new("UICorner")
                    UICorner_1.CornerRadius = UDim.new(1, 0)
                    UICorner_1.Parent = Avatar_ImageLabel
                    local TextLabel_1 = Instance.new("TextLabel")
                    TextLabel_1.Name = "DisplayName"
                    TextLabel_1.Position = UDim2.fromOffset(49, 5)
                    TextLabel_1.Size = UDim2.new(1, -55, 0, 19)
                    TextLabel_1.BackgroundTransparency = 1
                    TextLabel_1.Font = Enum.Font.GothamMedium
                    TextLabel_1.Text = val_11.DisplayName
                    TextLabel_1.TextColor3 = Color3.fromRGB(245, 245, 247)
                    TextLabel_1.TextSize = 12
                    TextLabel_1.TextXAlignment = Enum.TextXAlignment.Left
                    TextLabel_1.TextTruncate = Enum.TextTruncate.AtEnd
                    TextLabel_1.Parent = Frame_1
                    local TextLabel_2 = Instance.new("TextLabel")
                    TextLabel_2.Name = "Username"
                    TextLabel_2.Position = UDim2.fromOffset(49, 23)
                    TextLabel_2.Size = UDim2.new(1, -55, 0, 15)
                    TextLabel_2.BackgroundTransparency = 1
                    TextLabel_2.Font = Enum.Font.Gotham
                    TextLabel_2.Text = "@" .. val_11.Name
                    TextLabel_2.TextColor3 = Color3.fromRGB(155, 157, 164)
                    TextLabel_2.TextSize = 9
                    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
                    TextLabel_2.TextTruncate = Enum.TextTruncate.AtEnd
                    TextLabel_2.Parent = Frame_1
                end
            end

            arg12.AutomaticCanvasSize = Enum.AutomaticSize.Y
            arg12.ScrollingDirection = Enum.ScrollingDirection.Y
            arg12.ScrollBarThickness = 3
        end

        local function updateBRVisibility() -- line: 395
            -- upvalues:
            --  [1] BattleRoyale_2 (copy)
            --  [2] MainScreenGui (ref)
            --  [3] populateCrewList (copy)
            --  [4] Players (ref)

            local v52 = BattleRoyale_2.Value == true
            local v53 = if BattleRoyale_2:GetAttribute("Mode") ~= "Crews" then false else true
            local Starting = BattleRoyale_2:FindFirstChild("Starting")
            local v54 = Starting

            if v54 then
                v54 = Starting.Value == true
            end

            local BattleRoyale_3 = MainScreenGui:FindFirstChild("BattleRoyale")

            if BattleRoyale_3 then
                BattleRoyale_3.Visible = v52 and v53
                local TextLabel_3 = BattleRoyale_3:FindFirstChild("TextLabel")

                if TextLabel_3 then
                    TextLabel_3.Text = if not v54 then "FIGHT" else "WAITING"
                end

                local v56 = BattleRoyale_2:GetAttribute("Crew1Icon") or ""
                local v57 = BattleRoyale_2:GetAttribute("Crew2Icon") or ""

                if BattleRoyale_3:FindFirstChild("Team1") then
                    BattleRoyale_3.Team1.Image = v56
                end

                if BattleRoyale_3:FindFirstChild("Team2") then
                    BattleRoyale_3.Team2.Image = v57
                end

                _G.BattleRoyaleTeam1 = v56
                _G.BattleRoyaleTeam2 = v57
                local Team1Player = BattleRoyale_3:FindFirstChild("Team1Player")
                local Team2Player = BattleRoyale_3:FindFirstChild("Team2Player")

                if Team1Player and Team2Player then
                    local v58 = v52 and v53 and v54
                    Team1Player.Visible = v58
                    v58 = v52 and v53 and v54
                    Team2Player.Visible = v58
                    populateCrewList(Team1Player, 1, Color3.fromRGB(60, 145, 255))
                    populateCrewList(Team2Player, 2, Color3.fromRGB(255, 75, 80))
                end
            end

            for _, val_12 in ipairs(
                { "BattleRoyaleAlives", "BattleRoyaleFFA", "BattleRoyalePlayerList" }
            ) do
                v54 = MainScreenGui:FindFirstChild(val_12)

                if v54 then
                    local v61 = v52 and not v53
                    v54.Visible = v61
                end
            end

            local BattleRoyalePlayerList_1 = MainScreenGui:FindFirstChild("BattleRoyalePlayerList")
            local v62 = BattleRoyalePlayerList_1

            if v62 then
                v62 = BattleRoyalePlayerList_1:FindFirstChild("Template")
            end

            if BattleRoyalePlayerList_1 and v62 then
                v62.Visible = false
                local t_13 = {}

                if v52 and not v53 then
                    for _, val_13 in ipairs(Players:GetPlayers()) do
                        local v64 = "BRPlayer_" .. val_13.UserId
                        local v65
                        t_13[v64], v65 = true, v64
                        local v66 = BattleRoyalePlayerList_1:FindFirstChild(v65)

                        if not v66 then
                            v66 = v62:Clone()
                            v66.Name = v64
                            v66.Visible = true
                            v66.Parent = BattleRoyalePlayerList_1
                        end

                        local DisplayNameText = v66:FindFirstChild("DisplayNameText", true)
                        local NameText = v66:FindFirstChild("NameText", true)

                        if DisplayNameText then
                            DisplayNameText.Text = val_13.DisplayName
                        end

                        if NameText then
                            NameText.Text = "@" .. val_13.Name
                        end

                        local PlayerProfile = v66:FindFirstChild("PlayerProfile", true)

                        if PlayerProfile then
                            PlayerProfile.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_13.UserId .. "&w=100&h=100"
                        end
                    end
                end

                for _, val_14 in ipairs(BattleRoyalePlayerList_1:GetChildren()) do
                    if val_14.Name:match("^BRPlayer_") and not t_13[val_14.Name] then
                        val_14:Destroy()
                    end
                end

                BattleRoyalePlayerList_1.AutomaticCanvasSize = Enum.AutomaticSize.Y
            end
        end

        v5(BattleRoyale_2.Changed:Connect(updateBRVisibility))
        local Starting_1 = BattleRoyale_2:FindFirstChild("Starting")

        if Starting_1 then
            v5(Starting_1.Changed:Connect(updateBRVisibility))
        end

        local v70 = BattleRoyale_2:FindFirstChild("Alive") or BattleRoyale_2:FindFirstChild(
            "LeftPlayers"
        )

        if v70 then
            v5(v70.Changed:Connect(updateBRVisibility))
        end

        for _, val_15 in ipairs({ "Mode", "Crew1Id", "Crew2Id", "Crew1Icon", "Crew2Icon" }) do
            v5(BattleRoyale_2:GetAttributeChangedSignal(val_15):Connect(updateBRVisibility))
        end

        v5(MainRemoteEvent.OnClientEvent:Connect(function(arg15, arg16) -- line: 463
            -- upvalues:
            --  [1] updateBRVisibility (copy)

            if arg15 == "BR_CREW_STATE" then
                if type(arg16) == "table" then
                    local v73 = arg16.group1Icon
                    local v74 = _G

                    if not v73 then
                        v73 = _G.BattleRoyaleTeam1
                    end

                    v74.BattleRoyaleTeam1 = v73
                    v73 = arg16.group2Icon
                    local v75 = _G
                    v73 = v73 or _G.BattleRoyaleTeam2
                    v75.BattleRoyaleTeam2 = v73
                end

                task.defer(updateBRVisibility)
            end
        end))

        function v70(arg17) --[[ bindCrewRosterPlayer ]] -- line: 473
            -- upvalues:
            --  [1] v5 (ref)
            --  [2] updateBRVisibility (copy)

            v5(arg17:GetAttributeChangedSignal("BRTeam"):Connect(function() -- line: 474
                -- upvalues:
                --  [1] updateBRVisibility (ref)

                task.defer(updateBRVisibility)
            end))
        end

        for _, val_16 in ipairs(Players:GetPlayers()) do
            v5(val_16:GetAttributeChangedSignal("BRTeam"):Connect(function() -- line: 474
                -- upvalues:
                --  [1] updateBRVisibility (copy)

                task.defer(updateBRVisibility)
            end))
        end

        v5(Players.PlayerAdded:Connect(function(player: Player) -- line: 479
            -- upvalues:
            --  [1] v5 (ref)
            --  [2] updateBRVisibility (copy)

            v5(player:GetAttributeChangedSignal("BRTeam"):Connect(function() -- line: 474
                -- upvalues:
                --  [1] updateBRVisibility (ref)

                task.defer(updateBRVisibility)
            end))
            task.delay(1, updateBRVisibility)
        end))
        v5(Players.PlayerRemoving:Connect(function() -- line: 483
            -- upvalues:
            --  [1] updateBRVisibility (copy)

            task.defer(updateBRVisibility)
        end))
        updateBRVisibility()
    end)
    do
        local v83 = nil
        task.spawn(function() -- line: 488
            -- upvalues:
            --  [1] ReplicatedStorage (copy)
            --  [2] v5 (ref)
            --  [3] StarterGui_1 (copy)
            --  [4] v83 (ref)

            local BattleRoyale_4 = ReplicatedStorage:WaitForChild("BattleRoyale", 30)

            if not BattleRoyale_4 then
                return
            end

            local BindableEvent = Instance.new("BindableEvent")
            v5(BindableEvent.Event:Connect(function() -- line: 495
            end))

            local function updateResetButton() -- line: 496
                -- upvalues:
                --  [1] StarterGui_1 (ref)
                --  [2] BattleRoyale_4 (copy)
                --  [3] BindableEvent (copy)
                --  [4] v83 (ref)

                pcall(function() -- line: 497
                    -- upvalues:
                    --  [1] StarterGui_1 (ref)
                    --  [2] BattleRoyale_4 (ref)
                    --  [3] BindableEvent (ref)
                    --  [4] v83 (ref)

                    pcall(function() -- line: 498
                        -- upvalues:
                        --  [1] StarterGui_1 (ref)
                        --  [2] BattleRoyale_4 (ref)
                        --  [3] BindableEvent (ref)
                        --  [4] v83 (ref)

                        StarterGui_1:SetCore(
                            "ResetButtonCallback",
                            BattleRoyale_4.Value and BindableEvent or v83 or true
                        )
                    end)
                end)
            end

            v5(BattleRoyale_4.Changed:Connect(updateResetButton))
            pcall(function() -- line: 497
                -- upvalues:
                --  [1] StarterGui_1 (ref)
                --  [2] BattleRoyale_4 (copy)
                --  [3] BindableEvent (copy)
                --  [4] v83 (ref)

                pcall(function() -- line: 498
                    -- upvalues:
                    --  [1] StarterGui_1 (ref)
                    --  [2] BattleRoyale_4 (ref)
                    --  [3] BindableEvent (ref)
                    --  [4] v83 (ref)

                    StarterGui_1:SetCore(
                        "ResetButtonCallback",
                        BattleRoyale_4.Value and BindableEvent or v83 or true
                    )
                end)
            end)
        end)
    end
    v12:WaitForChild("Humanoid")
    LocalPlayer_3:WaitForChild("LOAD_SAVE_DATA", math.huge)
    v12:WaitForChild("FULLY_LOADED_CHAR", math.huge)

    if not script.Parent or LocalPlayer_3.Character ~= v12 then
        return
    end

    local MainModule_m = require(ReplicatedStorage.MainModule)
    local Info_m = require(ReplicatedStorage.Info)
    local GunHandler_m = require(ReplicatedStorage.Modules.GunHandler)
    local MarketplaceService = game:GetService("MarketplaceService")
    v12.Humanoid.Animator:LoadAnimation(ReplicatedStorage.ClientAnimations.Sprint)
    local animationTrack_1 = v12.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.SmallGunAim
    )
    local animationTrack_2 = v12.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.SmallGunAimShot
    )
    local animationTrack_3 = v12.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.MinigunHold
    )
    local animationTrack_4 = v12.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.SmallGunShot
    )
    do
        local t_15 = { animationTrack_1, animationTrack_2, animationTrack_4, animationTrack_3 }

        local function v91(arg19) -- line: 522
            -- upvalues:
            --  [1] t_15 (copy)

            for _, val_17 in t_15 do
                val_17:Stop(0)

                if arg19 then
                    val_17:Destroy()
                end
            end

            if arg19 then
                table.clear(t_15)
            end
        end

        v5(v12.Humanoid.Died:Connect(function() -- line: 529
            -- upvalues:
            --  [1] v91 (ref)

            v91(false)
            _G.Aimed, _G.HoldGunBool, _G.ControllerAimHeld = false, false, false
        end))
        v5(v12.ChildRemoved:Connect(function(child_22: Instance) -- line: 533
            -- upvalues:
            --  [1] v12 (copy)
            --  [2] v91 (ref)

            if child_22:IsA("Tool") then
                task.defer(function() -- line: 538
                    -- upvalues:
                    --  [1] v12 (ref)
                    --  [2] v91 (ref)

                    if not v12 or v12.Parent == nil or v12:FindFirstChildOfClass("Tool") then
                        return
                    end

                    v91(false)
                    _G.Aimed = false
                    _G.HoldGunBool = false
                end)
            end
        end))
    end
    local animationTrack_5 = v12.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.Stomp
    )
    local animationTrack_6 = v12.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.Crouching
    )
    LocalPlayer_3.CameraMaxZoomDistance = 25
    BorderColor = {
        Color3.new(1, 0.690196, 0.882353),
        ColorSequence.new(Color3.new(1, 0.690196, 0.882353), Color3.new(1, 0.929412, 0.964706))
    }
    MainScreenGui.Enabled = true

    if _G.GUN_COMBAT_TOGGLE == nil then
        _G.GUN_COMBAT_TOGGLE = false
    end

    _G.Reduce_Lag = false
    _G.DH_ENABLED = false
    LocalPlayer_3:SetAttribute("DH_ENABLED", false)
    ReplicatedStorage:SetAttribute("DH_ENABLED", false)

    if v12 then
        v12:SetAttribute("DH_ENABLED", false)
    end

    _G.WalletDropConnections = false
    local color_5 = Color3.new(1, 0.94902, 0.352941)
    local color_6 = Color3.new(1, 0.545098, 0.14902)

    local _ = function(arg21, arg22) --[[ isSameBeamColor ]] -- line: 567
        local v92 = if math.abs(arg21.R - arg22.R) < 0.02 then if math.abs(arg21.G - arg22.G) < 0.02 then math.abs(
            arg21.B - arg22.B
        ) < 0.02 and true else false else false

        return v92
    end

    local function recolorDHBeam(arg23) -- line: 571
        -- upvalues:
        --  [1] color_5 (copy)
        --  [2] color_6 (copy)

        if if arg23:IsA("Beam") then _G.DH_ENABLED ~= true or arg23:GetAttribute(
            "BulletColorOverride"
        ) == true or arg23.Parent and not (arg23.Parent:GetAttribute("BulletColorOverride") ~= true) else not arg23:IsA(
            "Trail"
        ) or _G.DH_ENABLED ~= true or arg23:GetAttribute("BulletColorOverride") == true or arg23.Parent and not (arg23.Parent:GetAttribute(
            "BulletColorOverride"
        ) ~= true) then
            return
        end

        if arg23:IsA("Beam") or arg23:IsA("Trail") then
            local Keypoints = arg23.Color.Keypoints

            if Keypoints[1] then
                local Value = Keypoints[1].Value
                local v93 = color_5
                local v94 = if math.abs(Value.R - v93.R) < 0.02 then if math.abs(Value.G - v93.G) < 0.02 then math.abs(
                    Value.B - v93.B
                ) < 0.02 and true else false else false

                if v94 then
                    arg23.Color = ColorSequence.new(color_6)
                end
            end
        end
    end

    local function applyDHBloodTexture(arg24) -- line: 585
        if arg24.Name ~= "BloodParticle" or not arg24:IsA("ParticleEmitter") then
            return
        end

        if _G.DH_ENABLED == true then
            arg24.Texture = "rbxassetid://11854613172"
            arg24.Brightness = 0.75
            arg24.Color = ColorSequence.new(Color3.fromRGB(135, 0, 0))
            arg24.LightEmission = 0.3
            arg24.Size = NumberSequence.new(0.3, 2)
            arg24.Transparency = NumberSequence.new(0.5, 1)
            arg24.ZOffset = 0.5
            arg24.Lifetime = NumberRange.new(0.65)
            arg24.Rate = 0
            arg24.Rotation = NumberRange.new(-360, 360)
            arg24.RotSpeed = NumberRange.new(0, 50)
            arg24.Speed = NumberRange.new(1, 3)
            arg24.SpreadAngle = Vector2.new(0, 0)
            arg24.EmissionDirection = Enum.NormalId.Top
            arg24.Enabled = true
            arg24.Shape = Enum.ParticleEmitterShape.Box
            arg24.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
            arg24.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
            arg24.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
            arg24.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
            arg24.FlipbookFramerate = NumberRange.new(16)
        end
    end

    v5(workspace.DescendantAdded:Connect(function(descendant_7: Instance) -- line: 615
        -- upvalues:
        --  [1] recolorDHBeam (copy)
        --  [2] applyDHBloodTexture (copy)

        recolorDHBeam(descendant_7)
        applyDHBloodTexture(descendant_7)
    end))
    local v95 = workspace:FindFirstChild("Ignored")
    do
        local v96 = v95

        if v96 then
            v96 = v95:FindFirstChild("Siren")
        end

        v95 = v96

        if v95 then
            v95 = v96:FindFirstChild("Radius")
        end

        if v95 then
            mouse.TargetFilter = v95
        end

        CurrentCamera.CameraType = Enum.CameraType.Custom
        task.spawn(function() -- line: 627
            -- upvalues:
            --  [1] v12 (copy)
            --  [2] CurrentCamera (copy)

            repeat
                task.wait()
            until v12:WaitForChild("Humanoid")

            CurrentCamera.CameraSubject = v12.Humanoid
        end)

        function changefunc() -- line: 636
            local t_17 = { functions = {}, connect = nil }
            local v97 = nil

            function t_17.connect(_, arg27) -- line: 640
                -- upvalues:
                --  [1] v97 (ref)

                table.insert(v97.functions, arg27)
            end

            v97 = t_17
            local Time = nil

            function v97.updatechanges(_, arg29) -- line: 645
                -- upvalues:
                --  [1] v97 (ref)
                --  [2] Time (ref)

                local v99, v100, v101 = pairs(v97.functions)

                while true do
                    local v102, v103 = v99(v100, v101)

                    if not v102 then
                        break
                    end

                    v101 = v102
                    v103(arg29.Press, arg29.Time, Time)
                end

                Time = arg29.Time
            end

            return v97
        end

        v96 = {}
        v95 = {}

        function v96.__index(_, arg31) -- line: 663
            -- upvalues:
            --  [1] v95 (copy)

            if getmetatable(v95)[arg31] == nil then
                v95[arg31] = {}
            end

            return getmetatable(v95)[arg31]
        end

        function v96.__newindex(_, arg33, arg34) -- line: 669
            -- upvalues:
            --  [1] v95 (copy)

            if getmetatable(v95)[arg33] == nil then
                getmetatable(v95)[arg33] = { val = arg34, changed = changefunc() }

                return
            end

            getmetatable(v95)[arg33].val = arg34
            getmetatable(v95)[arg33].changed:updatechanges(arg34)
        end

        setmetatable(v95, v96)
    end
    do
        local t_19 = {
            Crouch = "LeftControl",
            Reload = "R",
            Stomp = "E",
            Block = "F",
            Carry = "G",
            EmoteWheel = "B",
            Greet = "H",
            Lay = "J",
            Happier = "K"
        }
        local v105 = MainScreenGui:FindFirstChild("ZHDKeybindInput")

        if not v105 then
            v105 = Instance.new("BindableEvent")
            v105.Name = "ZHDKeybindInput"
            v105.Parent = MainScreenGui
        end

        v5(v105.Event:Connect(function(arg35, arg36, arg37) -- line: 700
            -- upvalues:
            --  [1] t_19 (copy)
            --  [2] v95 (copy)

            local v106 = t_19[arg35]

            if not v106 then
                return
            end

            local t_20 = { Press = nil, Time = nil }
            local v107 = v95
            t_20.Press = if arg36 ~= true then false else true
            local v108 = arg37 or tick()
            t_20.Time = v108
            v107[v106] = t_20
        end))
        v5(UserInputService.InputBegan:connect(function(
            input_1: InputObject,
            gameProcessedEvent_1: boolean
        ) -- line: 709
            -- upvalues:
            --  [1] v95 (copy)

            if not gameProcessedEvent_1 then
                if
                    input_1.UserInputType ~= Enum.UserInputType.Keyboard
                    and input_1.UserInputType ~= Enum.UserInputType.Gamepad1
                then
                    if input_1.UserInputType == Enum.UserInputType.MouseButton2 then
                        v95[Enum.UserInputType.MouseButton2.Name] = { Press = true, Time = tick() }
                    end

                    return
                end
            else
                return
            end

            v95[input_1.KeyCode.Name] = { Press = true, Time = tick() }
        end))
        v5(UserInputService.InputEnded:Connect(function(input_2: InputObject) -- line: 729
            -- upvalues:
            --  [1] v95 (copy)

            local v111 = if input_2.UserInputType == Enum.UserInputType.MouseButton2 then "MouseButton2" else input_2.KeyCode.Name

            if v111 ~= "Unknown" then
                v95[v111] = { Press = false, Time = tick() }
            end
        end))
        v5(UserInputService.WindowFocusReleased:Connect(function() -- line: 736
            -- upvalues:
            --  [1] v95 (copy)

            for key_20, val_18 in pairs((getmetatable(v95))) do
                if type(val_18) == "table" and val_18.val and val_18.val.Press then
                    local t_24 = { Press = false, Time = tick() }
                    v95[key_20] = t_24
                end
            end
        end))
        local v115 = false
        v5(v95.Q.changed:connect(function(value) -- line: 745
            -- upvalues:
            --  [1] hasVoidRunnerTool (copy)
            --  [2] v115 (ref)
            --  [3] MainModule_m (copy)
            --  [4] BodyEffects (copy)
            --  [5] LocalPlayer_3 (copy)
            --  [6] v12 (copy)
            --  [7] MainRemoteEvent (copy)

            if value then
                if not hasVoidRunnerTool() then
                    local LocalPlayer_5 = game:GetService("Players").LocalPlayer
                    local v116 = LocalPlayer_5

                    if v116 then
                        v116 = if LocalPlayer_5:GetAttribute("VoidRunnerActive") ~= true then if LocalPlayer_5:GetAttribute(
                            "ChromePhantomActive"
                        ) ~= true then false else true else true
                    end

                    if v116 then
                        return
                    end
                else
                    return
                end
            end

            if
                value
                and v115 == false
                and MainModule_m.Activate(BodyEffects)
                and LocalPlayer_3.DataFolder.Information:FindFirstChild("JJARC")
                and BodyEffects.Mask.Value == "[Breathing Mask]"
                and v12:FindFirstChild("In-gameMask")
            then
                v115 = true
                MainRemoteEvent:FireServer("BreathingHAMON")
                wait(2)
                v115 = false
            end
        end))
        v105 = v12.Humanoid.Animator:LoadAnimation(ReplicatedStorage.ClientAnimations.Block)
        local v117 = false
        v5(v95.F.changed:connect(function(arg42, _, _) -- line: 756
            -- upvalues:
            --  [1] hasVoidRunnerTool (copy)
            --  [2] MainRemoteEvent (copy)

            if not hasVoidRunnerTool() then
                local LocalPlayer_6 = game:GetService("Players").LocalPlayer
                local v118 = LocalPlayer_6

                if v118 then
                    v118 = if LocalPlayer_6:GetAttribute("VoidRunnerActive") ~= true then if LocalPlayer_6:GetAttribute(
                        "ChromePhantomActive"
                    ) ~= true then false else true else true
                end

                if v118 then
                    return
                end

                MainRemoteEvent:FireServer("Block", arg42)

                return
            else
                return
            end
        end))
        v5(v95.ButtonY.changed:connect(function(value_1) -- line: 760
            -- upvalues:
            --  [1] hasVoidRunnerTool (copy)
            --  [2] MainRemoteEvent (copy)

            if hasVoidRunnerTool() then
                return
            end

            MainRemoteEvent:FireServer("Block", value_1)
        end))
        ContextActionService:BindAction("Block", function(arg46, arg47) -- line: 764
            -- upvalues:
            --  [1] v117 (ref)
            --  [2] MainRemoteEvent (copy)

            if arg47 then
                if arg47 == Enum.UserInputState.Begin then
                    v117 = not v117
                    arg46 = v117
                else
                    arg46 = v117
                end
            end

            MainRemoteEvent:FireServer("Block", arg46)
        end, true, "Block")
        ContextActionService:SetImage("Block", "")
        ContextActionService:SetPosition("Block", UDim2.new(0.65, 0, 0, -140))

        function Blocking(arg48) -- line: 777
            -- upvalues:
            --  [1] v105 (copy)

            if arg48 then
                v105:Play()

                return
            end

            v105:Stop()
        end
    end
    do
        local v119 = require(ReplicatedStorage.Modules.LeaderboardUI).Start(
            MainScreenGui,
            MainModule_m,
            v5
        )
        v5(v95.Tab.changed:connect(function(value_2) -- line: 785
            -- upvalues:
            --  [1] v119 (ref)

            if value_2 then
                v119:Toggle()
            end
        end))
    end
    local v120 = false
    v5(v95.LeftShift.changed:connect(function(arg50, _, _) -- line: 791
        -- upvalues:
        --  [1] v120 (ref)

        if arg50 then
            v120 = true

            return
        end

        v120 = false
    end))
    v5(UserInputService.InputBegan:Connect(function(
        input_3: InputObject,
        gameProcessedEvent_2: boolean
    ) -- line: 798
        -- upvalues:
        --  [1] v120 (ref)

        if gameProcessedEvent_2 then
            return
        end

        if
            input_3.UserInputType == Enum.UserInputType.Gamepad1
            and input_3.KeyCode == Enum.KeyCode.ButtonL3
        then
            v120 = not v120
        end
    end))
    do
        local v121 = false
        ContextActionService:BindAction("Sprint", function(_, arg56) -- line: 808
            -- upvalues:
            --  [1] v121 (ref)
            --  [2] v120 (ref)

            if arg56 and arg56 == Enum.UserInputState.Begin then
                v121 = not v121
                v120 = v121
            end
        end, true, "Sprint")
    end
    ContextActionService:SetTitle("Sprint", "Sprint")
    ContextActionService:SetPosition("Sprint", UDim2.new(0.65, 0, 0, 0))
    local v122 = false
    _G.ControllerAimHeld = false
    v5(v95.MouseButton2.changed:connect(function(value_3) -- line: 818
        -- upvalues:
        --  [1] v122 (ref)

        v122 = if value_3 ~= true then false else true

        if _G.AimNow then
            _G.AimNow()
        end
    end))
    v5(v95.ButtonL2.changed:connect(function(value_4) -- line: 822
        -- upvalues:
        --  [1] hasVoidRunnerTool (copy)
        --  [2] MainModule_m (copy)
        --  [3] v12 (copy)
        --  [4] v122 (ref)

        if value_4 then
            local LocalPlayer_7 = game:GetService("Players").LocalPlayer
            local v124 = LocalPlayer_7

            if v124 then
                v124 = if LocalPlayer_7:GetAttribute("VoidRunnerFlying") ~= true then false else true
            end

            if v124 and not hasVoidRunnerTool() and not MainModule_m.GunHold(v12) then
                return
            end
        end

        local v125 = value_4 == true
        v122 = v125
        v125 = _G
        v125.ControllerAimHeld = value_4 == true

        if _G.UpdateAimed then
            _G.UpdateAimed()
        end
    end))
    v5(UserInputService.GamepadDisconnected:Connect(function() -- line: 828
        -- upvalues:
        --  [1] v122 (ref)

        v122 = false
        _G.ControllerAimHeld = false

        if _G.UpdateAimed then
            _G.UpdateAimed()
        end
    end))
    do
        local v127 = false

        local function v27_1(_, arg60) --[[ v27 ]] -- line: 835
            -- upvalues:
            --  [1] v127 (ref)
            --  [2] MainModule_m (copy)
            --  [3] BodyEffects (copy)
            --  [4] v12 (copy)
            --  [5] animationTrack_5 (copy)
            --  [6] hasVoidRunnerTool (copy)
            --  [7] MainRemoteEvent (copy)

            if
                arg60 and arg60 ~= Enum.UserInputState.Begin
                or v127
                or not MainModule_m.Activate(BodyEffects)
            then
                return
            end

            local LowerTorso = v12:FindFirstChild("LowerTorso")
            local UpperTorso = v12:FindFirstChild("UpperTorso")

            if not LowerTorso or not UpperTorso then
                return
            end

            local raycastParams = RaycastParams.new()
            raycastParams.FilterType = Enum.RaycastFilterType.Exclude
            raycastParams.FilterDescendantsInstances = { v12, unpack(MainModule_m.Ignored) }
            local v129 = nil
            local v133

            for _, val_19 in ipairs({ 0, 1.5, -1.5 }) do
                for _, val_20 in ipairs({ 0, 1.5, -1.5 }) do
                    local v131 = workspace:Raycast(
                        LowerTorso.Position,
                        Vector3.new(val_19, -UpperTorso.Size.Y * 4.5, val_20),
                        raycastParams
                    )
                    local v132 = v131

                    if v132 then
                        v132 = v131.Instance:FindFirstAncestorOfClass("Model")
                    end

                    while v132 do
                        if v132:FindFirstChildOfClass("Humanoid") then
                            break
                        end

                        v133 = v132.Parent

                        if v133 then
                            v133 = v132.Parent:FindFirstAncestorOfClass("Model")
                        end

                        v132 = v133
                    end

                    v131 = v132

                    if v131 then
                        v131 = v132:FindFirstChild("BodyEffects")
                    end

                    v133 = v131

                    if v133 then
                        v133 = v131:FindFirstChild("K.O")
                    end

                    local v134 = v131

                    if v134 then
                        v134 = v131:FindFirstChild("Dead")
                    end

                    if
                        v132
                        and v132 ~= v12
                        and v133
                        and v133.Value
                        and v134
                        and not v134.Value
                        and not v132:FindFirstChild("GRABBING_CONSTRAINT")
                    then
                        v129 = v132
                        break
                    end
                end

                if v129 then
                    break
                end
            end

            if not v129 then
                return
            end

            v127 = true
            task.spawn(function() -- line: 862
                -- upvalues:
                --  [1] animationTrack_5 (ref)
                --  [2] v12 (ref)
                --  [3] hasVoidRunnerTool (ref)
                --  [4] MainModule_m (ref)
                --  [5] BodyEffects (ref)
                --  [6] MainRemoteEvent (ref)
                --  [7] v127 (ref)

                local Success, Result = pcall(function() -- line: 863
                    -- upvalues:
                    --  [1] animationTrack_5 (ref)
                    --  [2] v12 (ref)
                    --  [3] hasVoidRunnerTool (ref)
                    --  [4] MainModule_m (ref)
                    --  [5] BodyEffects (ref)
                    --  [6] MainRemoteEvent (ref)

                    animationTrack_5:Play(0.1, 1, 1.5)
                    task.wait(0.75)

                    if v12.Parent and not hasVoidRunnerTool() and MainModule_m.Activate(BodyEffects) then
                        MainRemoteEvent:FireServer("Stomp")
                    end

                    task.wait(0.4)
                end)
                v127 = false

                if not Success then
                    warn("Stomp animation: ", Result)
                end
            end)
        end

        ContextActionService:BindAction("Stomp", v27_1, true, "Stomp")
        ContextActionService:SetTitle("Stomp", "Stomp")
        ContextActionService:SetPosition("Stomp", UDim2.new(0.65, 0, 0, -35))
        v5(v95.E.changed:connect(function(arg61, _, _) -- line: 879
            -- upvalues:
            --  [1] hasVoidRunnerTool (copy)
            --  [2] v27_1 (copy)

            if hasVoidRunnerTool() then
                return
            end

            if arg61 then
                v27_1()
            end
        end))
        v5(v95.DPadDown.changed:connect(function(value_5) -- line: 885
            -- upvalues:
            --  [1] v27_1 (copy)

            if not value_5 then
                local LocalPlayer_8 = game:GetService("Players").LocalPlayer
                local v136 = LocalPlayer_8

                if v136 then
                    v136 = if LocalPlayer_8:GetAttribute("VoidRunnerFlying") ~= true then false else true
                end

                if not v136 and not _G.ControllerMacroUsed then
                    v27_1()
                end
            end
        end))
    end
    local v137 = false
    local v138 = false

    local function setCrouched(arg65) -- line: 893
        -- upvalues:
        --  [1] v138 (ref)
        --  [2] v137 (ref)
        --  [3] BodyEffects (copy)
        --  [4] animationTrack_6 (copy)
        --  [5] v12 (copy)

        if arg65 ~= true then
            arg65 = false
        else
            arg65 = true
        end

        if v138 == arg65 then
            return
        end

        v138 = arg65
        v137 = arg65
        BodyEffects.Crouching.Value = arg65

        if arg65 then
            if not animationTrack_6.IsPlaying then
                animationTrack_6:Play(0.04, 1, 1)
            end

            if v12.Humanoid.MoveDirection.Magnitude > 0 then
                animationTrack_6:AdjustSpeed(1)

                return
            end

            animationTrack_6:AdjustSpeed(0)

            return
        else
            if animationTrack_6.IsPlaying then
                animationTrack_6:Stop(0.04)
            end

            return
        end
    end

    local t_28 = {}

    local _ = function(arg66, arg67) --[[ holdCrouch ]] -- line: 913
        -- upvalues:
        --  [1] t_28 (copy)
        --  [2] setCrouched (copy)

        local v139 = t_28
        local v140 = arg67 == true or nil
        v139[arg66] = v140
        local v141 = setCrouched
        v140 = next(t_28) ~= nil
        v141(v140)
    end

    ContextActionService:BindAction("Crouch", function(_, arg69) -- line: 918
        -- upvalues:
        --  [1] t_28 (copy)
        --  [2] setCrouched (copy)

        local v143

        if arg69 == Enum.UserInputState.Begin then
            t_28.touch = true
            local v142 = setCrouched
            v143 = next(t_28) ~= nil
            v142(v143)
        elseif arg69 == Enum.UserInputState.End or arg69 == Enum.UserInputState.Cancel then
            t_28.touch = nil
            local v144 = setCrouched
            v143 = next(t_28) ~= nil
            v144(v143)
        end

        return Enum.ContextActionResult.Sink
    end, true, "Crouch")
    ContextActionService:SetTitle("Crouch", "Crouch")
    ContextActionService:SetPosition("Crouch", UDim2.new(0.65, 0, 0, 35))
    v5(v95.LeftControl.changed:connect(function(value_6) -- line: 929
        -- upvalues:
        --  [1] t_28 (copy)
        --  [2] setCrouched (copy)

        local v145 = game:GetService("Players").LocalPlayer
        local v146 = v145

        if v146 then
            v146 = if v145:GetAttribute("VoidRunnerFlying") ~= true then false else true
        end

        if v146 then
            return
        end

        v146 = t_28
        v145 = value_6 == true or nil
        v146.keyboard = v145
        local v147 = setCrouched
        v145 = next(t_28) ~= nil
        v147(v145)
    end))
    v5(v95.ButtonB.changed:connect(function(value_7) -- line: 933
        -- upvalues:
        --  [1] hasVoidRunnerTool (copy)
        --  [2] t_28 (copy)
        --  [3] setCrouched (copy)

        if not hasVoidRunnerTool() then
            local v148 = game:GetService("Players").LocalPlayer
            local v149 = v148

            if v149 then
                v149 = if v148:GetAttribute("VoidRunnerActive") ~= true then if v148:GetAttribute(
                    "ChromePhantomActive"
                ) ~= true then false else true else true
            end

            if v149 then
                return
            end

            v149 = t_28
            v148 = value_7 == true or nil
            v149.gamepad = v148
            local v150 = setCrouched
            v148 = next(t_28) ~= nil
            v150(v148)

            return
        else
            return
        end
    end))
    v5(UserInputService.WindowFocusReleased:Connect(function() -- line: 937
        -- upvalues:
        --  [1] t_28 (copy)
        --  [2] setCrouched (copy)

        table.clear(t_28)
        setCrouched(false)
    end))
    v5(v95.B.changed:connect(function(value_8) -- line: 942
        if value_8 then
            pcall(function() -- line: 944
                game:GetService("StarterGui"):SetCore("EmotesMenuOpen", true)
            end)
        end
    end))
    v5(v95.H.changed:connect(function(value_9) -- line: 950
        -- upvalues:
        --  [1] MainRemoteEvent (copy)

        if value_9 then
            MainRemoteEvent:FireServer("AnimationPack", "Greet")
        end
    end))
    v5(v95.J.changed:connect(function(value_10) -- line: 956
        -- upvalues:
        --  [1] MainRemoteEvent (copy)

        if value_10 then
            MainRemoteEvent:FireServer("AnimationPack", "Lay")
        end
    end))
    v5(v95.K.changed:connect(function(value_11) -- line: 962
        -- upvalues:
        --  [1] MainRemoteEvent (copy)

        if value_11 then
            MainRemoteEvent:FireServer("AnimationPlusPack", "Happier")
        end
    end))
    do
        local v151 = false
        v5(UserInputService.InputBegan:Connect(function(
            input_4: InputObject,
            gameProcessedEvent_3: boolean
        ) -- line: 969
            -- upvalues:
            --  [1] hasVoidRunnerTool (copy)
            --  [2] v151 (ref)
            --  [3] v138 (ref)
            --  [4] MarketplaceService (copy)
            --  [5] LocalPlayer_3 (copy)
            --  [6] MainRemoteEvent (copy)

            if gameProcessedEvent_3 or hasVoidRunnerTool() or v151 then
                return
            end

            if
                input_4.KeyCode == Enum.KeyCode.E
                and v138
                and MarketplaceService:UserOwnsGamePassAsync(LocalPlayer_3.UserId, 4)
            then
                v151 = true
                MainRemoteEvent:FireServer("Spit")
                task.delay(1, function() -- line: 980
                    -- upvalues:
                    --  [1] v151 (ref)

                    v151 = false
                end)
            end
        end))
    end
    local v152 = false

    local _ = function() --[[ v30 ]] -- line: 988
        -- upvalues:
        --  [1] v152 (ref)
        --  [2] BodyEffects (copy)
        --  [3] v12 (copy)
        --  [4] MainRemoteEvent (copy)
        --  [5] v138 (ref)

        if
            v152 == false
            and BodyEffects.Attacking.Value == false
            and BodyEffects["K.O"].Value == false
            and v12:FindFirstChild("GRABBING_CONSTRAINT") == nil
        then
            v152 = true
            MainRemoteEvent:FireServer("Grabbing", v138)
            wait(0.5)
            v152 = false
        end
    end

    do
        local v153 = false

        local function CarryFunction(_, arg79, arg80) -- line: 999
            -- upvalues:
            --  [1] v153 (ref)
            --  [2] BodyEffects (copy)
            --  [3] v12 (copy)
            --  [4] MainRemoteEvent (copy)
            --  [5] v138 (ref)
            --  [6] UserInputService (copy)

            if arg79 and arg79 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Sink
            end

            if
                v153 == false
                and BodyEffects["K.O"].Value == false
                and v12:FindFirstChild("GRABBING_CONSTRAINT") == nil
            then
                v153 = true
                local v154 = true
                local v155 = MainRemoteEvent

                if arg80 ~= true then
                    v154 = v138 or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(
                        Enum.KeyCode.RightControl
                    )
                end

                v155:FireServer("Grabbing", v154)
                task.delay(0.2, function() -- line: 1006
                    -- upvalues:
                    --  [1] v153 (ref)

                    v153 = false
                end)
            end

            return Enum.ContextActionResult.Sink
        end

        ContextActionService:BindAction("Carry", CarryFunction, true, "Carry")
        ContextActionService:SetTitle("Carry", "Carry")
        ContextActionService:SetPosition("Carry", UDim2.new(0.65, 0, 0, -70))
        v5(v95.G.changed:connect(function(arg81, _, _) -- line: 1016
            -- upvalues:
            --  [1] CarryFunction (copy)

            if arg81 then
                CarryFunction()
            end
        end))
        v5(v95.DPadUp.changed:connect(function(value_12) -- line: 1021
            -- upvalues:
            --  [1] hasVoidRunnerTool (copy)
            --  [2] CarryFunction (copy)
            --  [3] BodyEffects (copy)

            if not hasVoidRunnerTool() then
                local LocalPlayer_9 = game:GetService("Players").LocalPlayer
                local v156 = LocalPlayer_9

                if v156 then
                    v156 = if LocalPlayer_9:GetAttribute("VoidRunnerActive") ~= true then if LocalPlayer_9:GetAttribute(
                        "ChromePhantomActive"
                    ) ~= true then false else true else true
                end

                if v156 then
                    return
                end

                if value_12 then
                    v156 = CarryFunction
                    v156(nil, nil, BodyEffects.Grabbed.Value ~= nil)
                end

                return
            else
                return
            end
        end))
    end
    ContextActionService:BindAction("Reload", function() -- line: 1027
        -- upvalues:
        --  [1] hasVoidRunnerTool (copy)
        --  [2] LocalPlayer_3 (copy)
        --  [3] ReplicatedStorage (copy)
        --  [4] MainModule_m (copy)
        --  [5] v12 (copy)
        --  [6] MainRemoteEvent (copy)

        if hasVoidRunnerTool() then
            if LocalPlayer_3:GetAttribute("VoidRunnerActive") then
                ReplicatedStorage.VoidRunnerRemote:FireServer("Reload")
            end

            return
        end

        local v158 = MainModule_m.GunHold(v12)

        if v158 then
            MainRemoteEvent:FireServer("Reload", v158[1])
        end
    end, true, "Reload")
    ContextActionService:SetTitle("Reload", "R")
    ContextActionService:SetPosition("Reload", UDim2.new(0.65, 0, 0, -105))
    v5(v95.R.changed:connect(function(arg85, _, _) -- line: 1039
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v12 (copy)
        --  [3] MainRemoteEvent (copy)

        if not arg85 then
            return
        end

        local v159 = MainModule_m.GunHold(v12)

        if v159 then
            MainRemoteEvent:FireServer("Reload", v159[1])
        end
    end))
    v5(v95.ButtonX.changed:connect(function(arg88, _, _) -- line: 1048
        -- upvalues:
        --  [1] hasVoidRunnerTool (copy)
        --  [2] MainModule_m (copy)
        --  [3] v12 (copy)
        --  [4] MainRemoteEvent (copy)

        if hasVoidRunnerTool() or not arg88 then
            return
        end

        local v160 = MainModule_m.GunHold(v12)

        if v160 then
            MainRemoteEvent:FireServer("Reload", v160[1])
        end
    end))

    if MainModule_m.IsMobile() or UserInputService.GamepadEnabled then
        MainScreenGui.Crew.BottomLeft.Frame.MouseLock.Visible = true
        MainScreenGui.Crew.BottomLeft.Frame.MouseLock.Selectable = true
        _G.UpdateAimed(false)
    end

    if
        UserInputService.GamepadEnabled
        or game:GetService("LocalizationService"):GetCountryRegionForPlayerAsync(LocalPlayer_3) == "KR"
    then
        v5(workspace.DescendantAdded:connect(function(descendant_8: Instance) -- line: 1065
            -- upvalues:
            --  [1] applyDHBloodTexture (copy)

            if descendant_8.Name == "Blood_Decal" then
                descendant_8.Transparency = 1

                return
            end

            if descendant_8.Name == "BloodParticle" then
                if _G.DH_ENABLED == true then
                    applyDHBloodTexture(descendant_8)

                    return
                end

                descendant_8.Transparency = NumberSequence.new(1)
            end
        end))
    end

    do
        local v161 = nil
        task.spawn(function() -- line: 1082
            -- upvalues:
            --  [1] v161 (ref)
            --  [2] LocalPlayer_3 (copy)
            --  [3] v5 (ref)

            local v162 = require(
                game:GetService("ReplicatedStorage"):WaitForChild("WorkspacePerformanceIndex")
            ).Get()
            local t_29 = {}
            _G.__FrameworkFxGeneration = t_29
            local v163 = nil
            v163 = v162.OnAdded("effects", function(arg92) -- line: 1087
                -- upvalues:
                --  [1] t_29 (copy)
                --  [2] v163 (ref)
                --  [3] v161 (ref)
                --  [4] LocalPlayer_3 (ref)

                if _G.__FrameworkFxGeneration ~= t_29 or not script.Parent then
                    v163.Disconnect()

                    return
                end

                if not arg92:IsA("ParticleEmitter") then
                    return
                end

                if not v161 or not v161.Parent then
                    local DataFolder = LocalPlayer_3:FindFirstChild("DataFolder")
                    local v164 = DataFolder

                    if v164 then
                        v164 = DataFolder:FindFirstChild("Information")
                    end

                    local v165 = v164

                    if v165 then
                        v165 = v164:FindFirstChild("LowGFX")
                    end

                    v161 = v165
                end

                local Character_1 = LocalPlayer_3.Character

                if if not Character_1 then v161 and not (v161.Value ~= true) else Character_1:GetAttribute(
                    "LowGFX"
                ) or v161 and not (v161.Value ~= true) then
                    arg92.Enabled = false
                end
            end)
            script.Destroying:Connect(function() -- line: 1105
                -- upvalues:
                --  [1] v163 (ref)

                v163.Disconnect()
            end)
            v5(LocalPlayer_3.CharacterRemoving:Connect(function() -- line: 1106
                -- upvalues:
                --  [1] v163 (ref)

                v163.Disconnect()
            end))
        end)
    end
    v5(BodyEffects.ChildAdded:connect(function(child_23: Instance) -- line: 1109
        if child_23.Name == "Block" then
            Blocking(true)
        end
    end))
    v5(BodyEffects.ChildRemoved:connect(function(child_24: Instance) -- line: 1114
        if child_24.Name == "Block" then
            Blocking(false)
        end
    end))
    MainScreenGui.AmmoFrame.Visible = false
    InventoryVisibility_m.SetCoreGuiEnabled(StarterGui_1, Enum.CoreGuiType.Backpack, true)
    v5(BodyEffects["K.O"].Changed:Connect(function(arg95) -- line: 1123
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] v12 (copy)
        --  [3] InventoryVisibility_m (copy)
        --  [4] StarterGui_1 (copy)

        if arg95 then
            CurrentCamera.CameraSubject = v12.UpperTorso
            InventoryVisibility_m.SetCoreGuiEnabled(StarterGui_1, Enum.CoreGuiType.Backpack, false)

            return
        end

        CurrentCamera.CameraSubject = v12.Humanoid
        InventoryVisibility_m.SetCoreGuiEnabled(StarterGui_1, Enum.CoreGuiType.Backpack, true)
    end))
    do
        local BindableEvent_1 = Instance.new("BindableEvent")
        BindableEvent_1.Name = "ZHDResetBindable"
        BindableEvent_1.Parent = script
        v5(BindableEvent_1.Event:Connect(function() -- line: 1136
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)
            --  [2] ReplicatedStorage (copy)

            local Character_2 = LocalPlayer_3.Character
            local v167 = Character_2

            if v167 then
                v167 = Character_2:FindFirstChildOfClass("Humanoid")
            end

            local v168 = Character_2

            if v168 then
                v168 = Character_2:FindFirstChild("BodyEffects")
            end

            if
                not v167
                or not v168
                or v167.Health <= 0
                or Character_2:FindFirstChild("GRABBING_CONSTRAINT")
            then
                return
            end

            v167 = v168:FindFirstChild("K.O")
            local Grabbed = v168:FindFirstChild("Grabbed")
            local Dead = v168:FindFirstChild("Dead")

            if v167 then
                if
                    v167.Value
                    or (if not Grabbed then Dead and Dead.Value else Grabbed.Value or Dead and Dead.Value)
                then
                    return
                end

                ReplicatedStorage:WaitForChild("CharacterResetRequest"):FireServer()

                return
            end

            if if not Grabbed then Dead and Dead.Value else Grabbed.Value or Dead and Dead.Value then
                return
            end

            ReplicatedStorage:WaitForChild("CharacterResetRequest"):FireServer()
        end))

        local function setResetButtonCallback(arg96) -- line: 1149
            -- upvalues:
            --  [1] StarterGui_1 (copy)

            for _ = 1, 12 do
                if pcall(function() -- line: 1151
                    -- upvalues:
                    --  [1] StarterGui_1 (ref)
                    --  [2] arg96 (copy)

                    StarterGui_1:SetCore("ResetButtonCallback", arg96)
                end) then
                    return
                end

                task.wait(0.25)
            end
        end

        task.defer(setResetButtonCallback, BindableEvent_1)
        task.spawn(function() -- line: 1162
            -- upvalues:
            --  [1] ReplicatedStorage (copy)
            --  [2] StarterGui_1 (copy)
            --  [3] BindableEvent_1 (ref)

            while true do
                if not script.Parent then
                    break
                end

                local BattleRoyale_5 = ReplicatedStorage:FindFirstChild("BattleRoyale")

                if not BattleRoyale_5 or not BattleRoyale_5.Value then
                    pcall(function() -- line: 1166
                        -- upvalues:
                        --  [1] StarterGui_1 (ref)
                        --  [2] BindableEvent_1 (ref)

                        StarterGui_1:SetCore("ResetButtonCallback", BindableEvent_1)
                    end)
                end

                task.wait(0.5)
            end
        end)
    end
    do
        local MaterialName = MainScreenGui:WaitForChild("Crew"):WaitForChild("Settings"):WaitForChild(
            "Frame"
        ):WaitForChild("InnerFrame"):WaitForChild("List"):WaitForChild("Cash"):WaitForChild(
            "MaterialName"
        )
        local Value_1 = LocalPlayer_3:WaitForChild("DataFolder").Currency3.Value

        local function makeMoneyChangeGUI(arg97) -- line: 1179
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] MainScreenGui (copy)

            script.CurrencySound:Play()
            local color_7

            if arg97 > 0 then
                color_7 = Color3.fromRGB(95, 255, 87)
                arg97 = "+ $" .. MainModule_m.AddComma(arg97)
            else
                color_7 = Color3.fromRGB(194, 0, 0)
                arg97 = "- $" .. MainModule_m.AddComma((math.abs(arg97)))
            end

            local TextLabel_4 = Instance.new("TextLabel")
            TextLabel_4.Name = "MONEYDELTA"
            TextLabel_4.Text = arg97
            TextLabel_4.BackgroundTransparency = 1
            TextLabel_4.AnchorPoint = Vector2.new(0.5, 0.5)
            TextLabel_4.Position = UDim2.new(0.5, 0, 0, 40)
            TextLabel_4.TextColor3 = color_7
            TextLabel_4.Size = UDim2.new(0, 50, 0, 50)
            TextLabel_4.Font = Enum.Font.GothamBold
            TextLabel_4.TextSize = 25
            TextLabel_4.Parent = MainScreenGui
            delay(0.3, function() -- line: 1200
                -- upvalues:
                --  [1] TextLabel_4 (copy)

                game:GetService("TweenService"):Create(
                    TextLabel_4,
                    TweenInfo.new(1),
                    { Position = UDim2.new(0.5, 0, 0, -40), TextTransparency = 1 }
                ):Play()
                wait(1)
                TextLabel_4:Destroy()
            end)
        end

        v5(LocalPlayer_3:WaitForChild("DataFolder").Currency3.Changed:connect(function() -- line: 1210
            -- upvalues:
            --  [1] MaterialName (copy)
            --  [2] MainModule_m (copy)
            --  [3] LocalPlayer_3 (copy)
            --  [4] Value_1 (ref)
            --  [5] makeMoneyChangeGUI (copy)

            MaterialName.Text = "$" .. MainModule_m.AddComma(
                LocalPlayer_3:WaitForChild("DataFolder").Currency3.Value
            )

            if Value_1 ~= nil then
                makeMoneyChangeGUI(
                    LocalPlayer_3:WaitForChild("DataFolder").Currency3.Value - Value_1
                )
            end

            Value_1 = LocalPlayer_3:WaitForChild("DataFolder").Currency3.Value
        end))
        MaterialName.Text = "$" .. MainModule_m.AddComma(
            LocalPlayer_3:WaitForChild("DataFolder").Currency3.Value
        )
    end
    BodyEffects:WaitForChild("GunShotChanges")
    v5(BodyEffects.GunShotChanges.Changed:connect(function() -- line: 1219
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v12 (copy)
        --  [3] animationTrack_2 (copy)
        --  [4] animationTrack_4 (copy)

        local v173 = MainModule_m.GunHold(v12)

        if v173 == nil or v173 == false then
            return
        end

        local v174 = not v173 or not v173[1] or not (v173[1].Ammo.Value <= 0)

        if v173[1].Name == "[Flamethrower]" then
            return
        end

        if
            _G.Aimed
            or v173[1].Name == "[Shotgun]"
            or v173[1].Name == "[Rifle]"
            or v173[1].Name == "[TacticalShotgun]"
            or v173[1].Name == "[AR]"
            or v173[1].Name == "[AUG]"
            or v173[1].Name == "[AK47]"
            or v173[1].Name == "[Scar]"
            or v173[1].Name == "[LMG]"
            or v173[1].Name == "[SilencerAR]"
        then
            if v174 then
                if v173[1].Name ~= "[Minigun]" then
                    animationTrack_2:Play()
                end

                return
            end
        elseif v174 and v173[1].Name ~= "[Minigun]" then
            animationTrack_4:Play(0.100000001, 1, 1.25)
        end
    end))

    function ReplicatedStorage.RemoteFunction.RemoteFunction.OnClientInvoke(arg98, ...) -- line: 1246
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v12 (copy)
        --  [3] mouse (copy)
        --  [4] animationTrack_2 (copy)
        --  [5] animationTrack_4 (copy)
        --  [6] MainScreenGui (copy)
        --  [7] v5 (ref)

        if arg98 == "Aim" then
            local v175, v176 = ...
            local v177 = MainModule_m.GunHold(v12)

            if v177 == nil or v177 == false then
                return
            end

            local v178 = not v177 or not v177[1] or not (v177[1].Ammo.Value <= 0)
            local Unit

            if
                _G.Aimed
                or v177[1].Name == "[Shotgun]"
                or v177[1].Name == "[Rifle]"
                or v177[1].Name == "[AR]"
            then
                Unit = (mouse.Hit.p - v175).unit

                if v178 then
                    animationTrack_2:Play()
                end
            else
                local P = mouse.Hit.p
                local v180 = math.random() > 0.5 and math.random() or math.random() * -1
                Unit = (P + Vector3.new(0, v180, 0) - v175).unit

                if v178 then
                    animationTrack_4:Play(0.100000001, 1, 1.25)
                end
            end

            if _G.GUN_COMBAT_TOGGLE then
                if v176 ~= true then
                    for _, val_21 in pairs(workspace.Players:GetChildren()) do
                        if
                            val_21 ~= v12
                            and val_21:FindFirstChild("Humanoid")
                            and val_21.Humanoid.Health > 0
                            and val_21:FindFirstChild("UpperTorso")
                            and (val_21.UpperTorso.Position - v12.UpperTorso.Position).magnitude < 5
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
            if arg98 == "MOUSEPOS" then
                return mouse.Hit.p
            end

            if arg98 == "CLOSECOMBAT" then
                local Players_1 = workspace.Players

                for _, val_22 in pairs(Players_1:GetChildren()) do
                    if
                        val_22 ~= v12
                        and val_22:FindFirstChild("Humanoid")
                        and val_22.Humanoid.Health > 0
                        and val_22:FindFirstChild("UpperTorso")
                        and (val_22.UpperTorso.Position - v12.UpperTorso.Position).magnitude < 5
                    then
                        return true
                    end
                end

                return false
            end

            if arg98 ~= "LOCK_PICK" then
                if arg98 == "Join/Leave" then
                    local AreYouSure = MainScreenGui.AreYouSure
                    AreYouSure.Visible = true
                    local v185 = nil
                    local v186 = v5(AreYouSure.TextButton2.Activated:connect(function() -- line: 1307
                        -- upvalues:
                        --  [1] v185 (ref)

                        v185 = false
                    end))

                    repeat
                        task.wait()
                    until v185 ~= nil

                    v5(AreYouSure.TextButton.Activated:connect(function() -- line: 1316
                        -- upvalues:
                        --  [1] v185 (ref)

                        v185 = true
                    end)):disconnect()
                    v186:disconnect()
                    AreYouSure.Visible = false

                    return nil
                end

                return
            else
                local LockPick = MainScreenGui.LockPick
                LockPick.Visible = true
                local v189 = false
                local v190 = nil
                v190 = v5(mouse.Button1Down:connect(function() -- line: 1330
                    -- upvalues:
                    --  [1] v189 (ref)
                    --  [2] v190 (ref)

                    v189 = true
                    v190:disconnect()
                end))
                local v192 = 0

                while v189 == false do
                    v192 += 0.01
                    local v193 = v192 % 1
                    v192 = if not (v193 > 0.3) then v192 else if not (v193 < 0.7) then v192 else v192 + 0.01
                    LockPick.Green.Position = UDim2.new(v192 % 1, 0, 0.5, 0)
                    game:GetService("RunService").Heartbeat:wait()
                end

                local v194 = v192 % 1
                LockPick.Visible = false

                if v194 > 0.4 and v194 < 0.6 then
                    return true
                end

                return false
            end
        end
    end

    CurrentCamera:ClearAllChildren()
    local animationTrack_7 = v12.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.Bicycling
    )
    local animationTrack_8 = v12.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.CartRide
    )
    MainRemoteEvent:FireServer("IS_MOBILE", MainModule_m.IsMobile())

    if _G.updateFerrisWheel == nil then
        _G.updateFerrisWheel = false
        _G.updateBullAnimation = false
    end

    local function BattleRoyaleWinner(arg99) -- line: 1361
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] ReplicatedStorage (copy)
        --  [3] Players (copy)

        local v195 = false

        if type(arg99) == "table" then
            v195 = if arg99.mode ~= "Crews" then false else true
        end

        local v196 = MainScreenGui.BattleRoyaleAlives.VictoryRoyale
        local v197

        if v195 then
            local CrewBRWinner = MainScreenGui:FindFirstChild("CrewBRWinner")

            if CrewBRWinner then
                CrewBRWinner:Destroy()
            end

            v196 = v196:Clone()
            v196.Name = "CrewBRWinner"
            v196.ZIndex = 50
            v197 = v196:FindFirstChild("Trophy")

            if v197 then
                v197.ZIndex = 51
            end

            v196.Parent = MainScreenGui
        end

        v197 = nil

        if v195 then
            v197 = arg99.icon
            local v198

            if v197 then
                if v197 == "" then
                    v198 = arg99.team == 1 and ReplicatedStorage.BattleRoyale:GetAttribute(
                        "Crew1Icon"
                    ) or ReplicatedStorage.BattleRoyale:GetAttribute("Crew2Icon")
                    v197 = v198
                end
            else
                v198 = arg99.team == 1 and ReplicatedStorage.BattleRoyale:GetAttribute("Crew1Icon") or ReplicatedStorage.BattleRoyale:GetAttribute(
                    "Crew2Icon"
                )
                v197 = v198
            end
        elseif typeof(arg99) == "Instance" and arg99:IsA("Player") then
            local Success_1, Result_1 = pcall(function() -- line: 1384
                -- upvalues:
                --  [1] Players (ref)
                --  [2] arg99 (copy)

                return Players:GetUserThumbnailAsync(
                    arg99.UserId,
                    Enum.ThumbnailType.HeadShot,
                    Enum.ThumbnailSize.Size352x352
                )
            end)

            if Success_1 then
                v197 = Result_1
            end
        else
            v197 = if arg99 == 1 then _G.BattleRoyaleTeam1 else _G.BattleRoyaleTeam2
        end

        if v197 then
            v196.Image = v197
        end

        v196.ImageTransparency = 0
        v196.Size = UDim2.new(0, 0, 0, 0)
        v196.Visible = true
        local TweenService_4 = game:GetService("TweenService")
        local tweenInfo_2 = TweenInfo.new(
            0.75,
            Enum.EasingStyle.Bounce,
            Enum.EasingDirection.In,
            0,
            false,
            0
        )
        TweenService_4:Create(v196, tweenInfo_2, { Size = UDim2.new(0, 200, 0, 200) }):Play()
        v197 = v196:FindFirstChild("VictoryMusic")

        if v197 and v197:IsA("Sound") then
            v197:Play()
        end

        delay(15, function() -- line: 1408
            -- upvalues:
            --  [1] v196 (ref)
            --  [2] v195 (copy)

            game:GetService("TweenService"):Create(
                v196,
                TweenInfo.new(5),
                { ImageTransparency = 1 }
            ):Play()
            local Trophy = v196:FindFirstChild("Trophy")

            if Trophy then
                game:GetService("TweenService"):Create(
                    Trophy,
                    TweenInfo.new(5),
                    { ImageTransparency = 1 }
                ):Play()
            end

            if v195 then
                task.delay(5.1, function() -- line: 1419
                    -- upvalues:
                    --  [1] v196 (ref)

                    if v196.Parent then
                        v196:Destroy()
                    end
                end)
            end
        end)
    end

    local _ = function(arg100) --[[ BRWinner ]] -- line: 1425
        -- upvalues:
        --  [1] MainScreenGui (copy)

        local Winner = MainScreenGui.Winner
        Winner.Visible = true
        local v200, _ = game.Players:GetUserThumbnailAsync(
            arg100.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size420x420
        )
        Winner.WinnerIcon.Image = v200
        Winner.WinnerIcon.WinnerName.Text = arg100.Name .. " has won!"
    end

    for _, child_6 in pairs(workspace.Ignored.Shop:GetChildren()) do
        if child_6:FindFirstChild("Highlight") then
            child_6.Highlight:Destroy()
        end

        if child_6:FindFirstChild("ClickDetector") then
            local ClickDetector = child_6.ClickDetector
            v5(ClickDetector.MouseHoverEnter:Connect(function() -- line: 1444
                -- upvalues:
                --  [1] child_6 (copy)

                local Highlight_1 = Instance.new("Highlight", child_6)
                Highlight_1.DepthMode = Enum.HighlightDepthMode.Occluded
                Highlight_1.FillTransparency = 1
                Highlight_1.OutlineTransparency = 1
                Highlight_1.OutlineColor = Color3.fromRGB(0)
            end))
            v5(ClickDetector.MouseHoverLeave:Connect(function() -- line: 1451
                -- upvalues:
                --  [1] child_6 (copy)

                if child_6:FindFirstChild("Highlight") then
                    child_6.Highlight:Destroy()
                end
            end))
        end
    end

    local _ = { "19323823", "19323854" }
    local _ = { "19003948", "19003957", "19003971", "19003978", "19003982", "19003990", "19003998" }
    local t_34 = {}
    tick()
    local _ = {}
    do
        local v203 = nil
        local v204 = 0
        local t_36 = {}
        v5(MainRemoteEvent.OnClientEvent:connect(function(arg101, ...) -- line: 1472
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] BattleRoyaleWinner (copy)
            --  [3] t_36 (copy)
            --  [4] InventoryVisibility_m (copy)

            if arg101 == "UpdateWinner" then
                local v205 = ...
                local Winner_1 = MainScreenGui.Winner
                Winner_1.Visible = true
                local v206, _ = game.Players:GetUserThumbnailAsync(
                    v205.UserId,
                    Enum.ThumbnailType.HeadShot,
                    Enum.ThumbnailSize.Size420x420
                )
                Winner_1.WinnerIcon.Image = v206
                Winner_1.WinnerIcon.WinnerName.Text = v205.Name .. " has won!"

                return
            end

            if arg101 == "UPDATEBRWINNER" then
                BattleRoyaleWinner((...))

                return
            end

            if arg101 == "UPDATEBRFFA" then
                local v208 = ...

                if tonumber(v208) then
                    local v209 = MainScreenGui.BattleRoyaleFFA.Teams:FindFirstChild(v208)

                    if v209 then
                        t_36[v208] = t_36[v208] and 0
                        t_36[v208] += 1
                        v209.KillText.Text = t_36[v208] .. " Kills"

                        return
                    end
                end
            end

            if arg101 == "enableBRframeXD" then
                local BattleRoyaleStarted = MainScreenGui:FindFirstChild("BattleRoyaleStarted")

                if BattleRoyaleStarted then
                    BattleRoyaleStarted.Visible = true
                end
            end

            local StarterGui_2, StarterGui_3

            if arg101 == "ResetButtonCallback" then
                if ... ~= true then
                    local SetCoreGuiEnabled = InventoryVisibility_m.SetCoreGuiEnabled
                    StarterGui_2 = game:GetService("StarterGui")
                    SetCoreGuiEnabled(StarterGui_2, Enum.CoreGuiType.Backpack, false)
                end

                StarterGui_3 = game:GetService("StarterGui")
                StarterGui_3:SetCore("ResetButtonCallback", ...)
            end

            if
                arg101 == "MOVE_STORM"
                and game:GetService("ReplicatedStorage"):FindFirstChild("BattleRoyale").Value
                and workspace.Ignored.Siren.Radius:FindFirstChild("STORM_PART")
            then
                StarterGui_3, StarterGui_2 = ...
                local POISONSTORM = workspace.Ignored.Siren.Radius.STORM_PART.POISON_STORM
                local tweenInfo_5 = TweenInfo.new(StarterGui_2)
                local t_37 = { Size = Vector3.new(StarterGui_3, POISONSTORM.Size.Y, StarterGui_3) }
                game:GetService("TweenService"):Create(POISONSTORM, tweenInfo_5, t_37):Play()
                local MeshPart = workspace.Ignored.Siren.Radius.STORM_PART.MeshPart
                local tweenInfo_6 = TweenInfo.new(StarterGui_2)
                local t_38 = {
                    Size = Vector3.new(
                        StarterGui_3,
                        workspace.Ignored.Siren.Radius.STORM_PART.POISON_STORM.Size.Y,
                        StarterGui_3
                    )
                }
                game:GetService("TweenService"):Create(MeshPart, tweenInfo_6, t_38):Play()
            end
        end))

        local function v383(arg102) -- line: 1523
            local v212 = tostring(arg102)

            for index_1 = #v212 - 3, 1, -3 do
                v212 = v212:sub(1, index_1) .. "," .. v212:sub(index_1 + 1)
            end

            return v212
        end

        v5(MainRemoteEvent.OnClientEvent:connect(function(arg103, ...) -- line: 1531
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)
            --  [2] StarterGui_1 (copy)
            --  [3] MainScreenGui (copy)
            --  [4] InventoryVisibility_m (copy)
            --  [5] v203 (ref)
            --  [6] v204 (ref)
            --  [7] ReplicatedStorage (copy)
            --  [8] RunService (copy)
            --  [9] v12 (copy)
            --  [10] CurrentCamera (copy)
            --  [11] v383 (copy)
            --  [12] v5 (ref)
            --  [13] Players (copy)
            --  [14] GunHandler_m (copy)
            --  [15] t (copy)
            --  [16] t_34 (copy)
            --  [17] v13 (copy)
            --  [18] Lighting (copy)
            --  [19] animationTrack_8 (copy)
            --  [20] animationTrack_7 (copy)
            --  [21] MainModule_m (copy)
            --  [22] MainRemoteEvent (copy)

            if arg103 == "ReportSent" then
                _G.Notification("Report Sent!", 0.7)

                return
            end

            local New_2, Restarting

            if arg103 == "RestartServer" then
                Restarting = script.Restarting
                New_2 = TweenInfo.new(0.65)

                if Restarting then
                    local v216 = Restarting:Clone()
                    v216.Enabled = true
                    local PlayerGui_1 = LocalPlayer_3.PlayerGui
                    v216.Parent = PlayerGui_1
                    local v219 = Restarting:Clone()
                    v219.Enabled = true
                    v219.Parent = StarterGui_1

                    for _, val_23 in v216:GetDescendants(), nil, nil do
                        if val_23.ClassName == "Frame" then
                            game:GetService("TweenService"):Create(
                                val_23,
                                New_2,
                                { BackgroundTransparency = 0 }
                            ):Play()
                        elseif val_23.ClassName == "TextLabel" then
                            game:GetService("TweenService"):Create(
                                val_23,
                                New_2,
                                { TextTransparency = 0 }
                            ):Play()
                        elseif val_23.ClassName == "ImageLabel" then
                            game:GetService("TweenService"):Create(
                                val_23,
                                New_2,
                                { ImageTransparency = 0 }
                            ):Play()
                        end
                    end

                    for _, val_24 in v219:GetDescendants(), nil, nil do
                        if val_24.ClassName == "Frame" then
                            game:GetService("TweenService"):Create(
                                val_24,
                                New_2,
                                { BackgroundTransparency = 0 }
                            ):Play()
                        elseif val_24.ClassName == "TextLabel" then
                            game:GetService("TweenService"):Create(
                                val_24,
                                New_2,
                                { TextTransparency = 0 }
                            ):Play()
                        elseif val_24.ClassName == "ImageLabel" then
                            game:GetService("TweenService"):Create(
                                val_24,
                                New_2,
                                { ImageTransparency = 0 }
                            ):Play()
                        end
                    end

                    MainScreenGui.Enabled = false
                    local MainScreenGui_1 = StarterGui_1.MainScreenGui
                    MainScreenGui_1.Enabled = false
                    InventoryVisibility_m.SetCoreGuiEnabled(
                        StarterGui_1,
                        Enum.CoreGuiType.All,
                        false
                    )
                end

                return
            end

            if arg103 == "StandDialogue" then
                Restarting, New_2 = ...
                local v226 = Restarting
                local v228 = workspace

                if
                    typeof(v226) ~= "Instance"
                    or not Restarting:IsA("BasePart")
                    or not Restarting:IsDescendantOf(v228)
                    or New_2 ~= "Obtaining the corpse is justice. Dirty deeds done, dirt cheap" and New_2 ~= "Did you just try to attack me.."
                then
                    return
                end

                pcall(function() -- line: 1581
                    -- upvalues:
                    --  [1] Restarting (copy)
                    --  [2] New_2 (copy)

                    game:GetService("TextChatService"):DisplayBubble(Restarting, New_2)
                end)

                return
            end

            local v253

            if arg103 == "Shout" then
                v203 = tostring((...)):gsub("^%[ANNOUNCEMENT%]%s*", "")
                v204 = tick()
                local TextLabel_5 = Instance.new("TextLabel")
                local New_3 = UDim2.new(1, 0, 1, 0)
                TextLabel_5.Size = New_3
                local New_4 = Color3.new(0.192157, 0.192157, 0.192157)
                TextLabel_5.BackgroundColor3 = New_4
                TextLabel_5.BackgroundTransparency = 0
                TextLabel_5.Text = ...
                TextLabel_5.RichText = false
                local New_5 = Color3.new(0.956863, 0.956863, 0.956863)
                TextLabel_5.TextColor3 = New_5
                TextLabel_5.TextStrokeTransparency = 0
                local New_6 = Color3.new(0.184314, 0.184314, 0.184314)
                TextLabel_5.TextStrokeColor3 = New_6
                TextLabel_5.TextSize = 30
                TextLabel_5.ZIndex = 10
                TextLabel_5.Font = Enum.Font.Oswald
                local Notified = MainScreenGui:WaitForChild("Notified")
                TextLabel_5.Parent = Notified
                wait(1.6)
                local v250 = game:GetService("TweenService")
                v253 = TweenInfo.new(2, Enum.EasingStyle.Linear)
                v250 = v250:Create(
                    TextLabel_5,
                    v253,
                    { TextTransparency = 1, TextStrokeTransparency = 1 }
                )
                v250:Play()
                wait(2)
                TextLabel_5:Destroy()

                return
            end

            if arg103 == "ShotFrom" then
                local v254 = ...
                local v255 = ReplicatedStorage.DMGIndicator:Clone()
                v255.Parent = MainScreenGui.DamageIndicator
                v255.Visible = true
                v253 = 0

                for index_2 = v253, 1, 0.01 do
                    RunService.Heartbeat:wait()
                    local Position_1 = v12.LowerTorso.Position
                    local Unit_1 = (v254 - Position_1).unit
                    local New_7 = CFrame.new(Position_1):toObjectSpace(CurrentCamera.CFrame).p.unit
                    v255.Rotation = math.deg((math.atan2(Unit_1.x, -Unit_1.z))) + math.deg(
                        (math.atan2(New_7.x, New_7.z))
                    )
                    v255.ImageTransparency = index_2
                end

                v255:Destroy()

                return
            end

            if arg103 == "PlaySetBountySound" then
                for _, child_7 in workspace.MAP.BountyPosters:GetChildren() do
                    if child_7:FindFirstChild("Info") and child_7.Info:FindFirstChild("Sound") then
                        child_7.Info.Sound:Play()
                    end
                end

                return
            end

            local v262

            if arg103 == "HighBounty" then
                local v261
                v261, v262 = ...

                if not v261 or not v262 or v262 < 1000000 then
                    return
                end

                local NewBounty = game.Players.LocalPlayer.PlayerGui.Bounty.NewBounty
                local Amount = NewBounty.Amount
                local v263 = ("$%*"):format((v383(v262)))
                Amount.Text = v263
                local PlayerName = NewBounty.PlayerName
                local v266 = ("@%*"):format(v261.Name)
                PlayerName.Text = v266
                local PlayerDisplay = NewBounty.PlayerDisplay
                local v267 = ("%*"):format(v261.DisplayName)
                PlayerDisplay.Text = v267

                local function v268() -- line: 1646
                    -- upvalues:
                    --  [1] v261 (copy)

                    return game.Players:GetUserThumbnailAsync(
                        v261.UserId,
                        Enum.ThumbnailType.HeadShot,
                        Enum.ThumbnailSize.Size100x100
                    )
                end

                local g_pcall = pcall
                g_pcall, v268 = g_pcall(v268)
                NewBounty.PlayerAvatar.Image = v268 or ""
                NewBounty.Position = UDim2.fromScale(0.5, -1)
                local TweenService_8 = game:GetService("TweenService")
                TweenService_8:Create(
                    NewBounty,
                    TweenInfo.new(0.4, Enum.EasingStyle.Elastic),
                    { Position = UDim2.fromScale(0.5, 0.13) }
                ):Play()

                local function v274() -- line: 1654
                    -- upvalues:
                    --  [1] NewBounty (copy)

                    game:GetService("TweenService"):Create(
                        NewBounty,
                        TweenInfo.new(0.4, Enum.EasingStyle.Back),
                        { Position = UDim2.fromScale(0.5, -1) }
                    ):Play()
                end

                task.delay(3, v274)

                return
            end

            if arg103 == "OutlineWanted" then
                local v275
                v275, v262 = ...

                if not v275 then
                    return
                end

                local function applyTag(arg104) -- line: 1666
                    local HumanoidRootPart = arg104:WaitForChild("HumanoidRootPart")
                    local WantedTag = HumanoidRootPart:FindFirstChild("WantedTag")

                    if WantedTag then
                        WantedTag:Destroy()
                    end

                    local WantedTag_BillboardGui = Instance.new("BillboardGui")
                    WantedTag_BillboardGui.Name = "WantedTag"
                    WantedTag_BillboardGui.Size = UDim2.new(0, 80, 0, 80)
                    WantedTag_BillboardGui.StudsOffset = Vector3.new(0, 3.5, 0)
                    WantedTag_BillboardGui.AlwaysOnTop = true
                    WantedTag_BillboardGui.Parent = HumanoidRootPart
                    local ImageLabel_1 = Instance.new("ImageLabel")
                    ImageLabel_1.Size = UDim2.new(1, 0, 1, 0)
                    ImageLabel_1.BackgroundTransparency = 1
                    ImageLabel_1.Image = "rbxassetid://123397762243601"
                    ImageLabel_1.Parent = WantedTag_BillboardGui
                end

                local _ = function(arg105) --[[ removeTag ]] -- line: 1683
                    if not arg105 then
                        return
                    end

                    local HumanoidRootPart_1 = arg105:FindFirstChild("HumanoidRootPart")

                    if HumanoidRootPart_1 then
                        local WantedTag_1 = HumanoidRootPart_1:FindFirstChild("WantedTag")

                        if WantedTag_1 then
                            WantedTag_1:Destroy()
                        end
                    end
                end

                if v262 then
                    if v275.Character then
                        applyTag(v275.Character)
                    end

                    v275:SetAttribute("WantedTagActive", true)
                    local v278 = nil

                    local function v279(arg106) -- line: 1698
                        -- upvalues:
                        --  [1] v275 (copy)
                        --  [2] v278 (ref)
                        --  [3] applyTag (copy)

                        if not v275:GetAttribute("WantedTagActive") then
                            v278:Disconnect()

                            return
                        end

                        task.wait(0.1)
                        applyTag(arg106)
                    end

                    v278 = v5(v275.CharacterAdded:Connect(v279))

                    if not _G.WantedConnections then
                        _G.WantedConnections = {}
                    end

                    _G.WantedConnections[v275] = v278

                    return
                end

                v275:SetAttribute("WantedTagActive", false)

                if _G.WantedConnections and _G.WantedConnections[v275] then
                    _G.WantedConnections[v275]:Disconnect()
                    local WantedConnections = _G.WantedConnections
                    WantedConnections[v275] = nil
                end

                local Character_4 = v275.Character

                if not Character_4 then
                    return
                end

                local HumanoidRootPart_2 = Character_4:FindFirstChild("HumanoidRootPart")

                if HumanoidRootPart_2 then
                    local WantedTag_2 = HumanoidRootPart_2:FindFirstChild("WantedTag")

                    if WantedTag_2 then
                        WantedTag_2:Destroy()
                    end
                end

                return
            else
                if arg103 == "BountyPostersCooldown" then
                    local v290 = ...
                    local BountyPosters = workspace.MAP.BountyPosters

                    for _, val_25 in BountyPosters:GetChildren() do
                        if val_25:FindFirstChild("Info") and val_25.Info:FindFirstChild(
                            "BillboardGui"
                        ) then
                            local function v295() -- line: 1722
                                -- upvalues:
                                --  [1] v290 (copy)
                                --  [2] val_25 (copy)

                                for index_3 = v290, 0, -1 do
                                    val_25.Info.BillboardGui.Timer.Text = string.format(
                                        "%02d:%02d",
                                        math.floor(index_3 / 60),
                                        index_3 % 60
                                    )
                                    task.wait(1)
                                end

                                val_25.Info.BillboardGui.Timer.Text = ""
                            end

                            task.spawn(v295)
                        end
                    end

                    return
                end

                if arg103 == "ClientBullet" then
                    local v296, v297, v298, v299, v300, v301 = ...
                    local playerFromCharacter = Players:GetPlayerFromCharacter(v296)
                    local color_13 = nil
                    local v302 = playerFromCharacter

                    if v302 then
                        v302 = playerFromCharacter:GetAttribute("SkinTracerColor")
                    end

                    if type(v302) == "string" then
                        pcall(function() -- line: 1742
                            -- upvalues:
                            --  [1] color_13 (ref)
                            --  [2] v302 (copy)

                            color_13 = Color3.fromHex(v302)
                        end)
                    end

                    local v304 = v297

                    if v304 then
                        v304 = if type(v297:GetAttribute("SkinName")) ~= "string" then false else true
                    end

                    if
                        not color_13
                        and not v304
                        and (if not v296 then playerFromCharacter and not (playerFromCharacter:GetAttribute(
                            "DH_ENABLED"
                        ) ~= true) else v296:GetAttribute("DH_ENABLED") == true or playerFromCharacter and not (playerFromCharacter:GetAttribute(
                            "DH_ENABLED"
                        ) ~= true))
                    then
                        color_13 = Color3.new(1, 0.545098, 0.14902)
                    end

                    if v296 == LocalPlayer_3.Character then
                        return
                    end

                    GunHandler_m.Shoot(
                        {
                            Shooter = v296,
                            AimPosition = v299,
                            Hit = v300,
                            Normal = v301,
                            Handle = v297,
                            ForcedOrigin = v298,
                            BeamColor = color_13,
                            Precomputed = true,
                            HitPosition = v299,
                            HitInstance = v300,
                            HitNormal = v301
                        }
                    )

                    return
                else
                    local v305

                    if arg103 == "ShootingRecoil" then
                        v305 = if not (math.random() > 0.5) then -0.008726646259971648 else 0.008726646259971648
                        local v306 = CurrentCamera
                        local v307 = CurrentCamera.CFrame
                        local Angles = CFrame.Angles(0.004363323129985824, v305 * 0.5, 0)
                        v306.CFrame = v307 * Angles

                        return
                    end

                    if arg103 == "ColorfulChanges" then
                        v305 = if not _G.Reduce_Lag then 0.2 else 1
                        local v311 = tostring((tick()))
                        local v312 = ...
                        local g_typeof = typeof(v312)
                        local v315 = t[v312]

                        if g_typeof ~= "Instance" or v315 then
                            return
                        end

                        local t_42 = {}
                        t[v312] = t_42

                        while true do
                            if t[v312] ~= t_42 then
                                break
                            end

                            local Parent = v312.Parent
                            local isDescendant = v312:IsDescendantOf(workspace)

                            if not Parent or not isDescendant then
                                break
                            end

                            if v312:IsA("Texture") then
                                local FromHSV = Color3.fromHSV(v311 % 1, 1, 1)
                                v312.Color3 = FromHSV
                            end

                            if v312:IsA("ParticleEmitter") then
                                local New_9 = ColorSequence.new(
                                    Color3.fromHSV(v311 % 1, 1, 1),
                                    Color3.fromHSV(v311 % 1, 1, 1),
                                    Color3.fromHSV(v311 % 1, 1, 1)
                                )
                                v312.Color = New_9
                            end

                            if v312:IsA("SurfaceAppearance") then
                                local FromHSV_2 = Color3.fromHSV(v311 % 1, 1, 1)
                                v312.Color = FromHSV_2
                            end

                            if v312:IsA("PointLight") then
                                local FromHSV_3 = Color3.fromHSV(v311 % 1, 1, 1)
                                v312.Color = FromHSV_3
                            end

                            if v312:IsA("Trail") then
                                local New_10 = ColorSequence.new(
                                    Color3.fromHSV(v311 % 1, 1, 1),
                                    Color3.fromHSV(v311 % 1, 1, 1),
                                    Color3.fromHSV(v311 % 1, 1, 1)
                                )
                                v312.Color = New_10
                            end

                            v311 += task.wait(v305) * 0.3
                        end

                        if t[v312] == t_42 then
                            t[v312] = nil
                        end

                        return
                    end

                    if arg103 == "UPDATEBRFFA" then
                        v305 = ...

                        if tonumber(v305) then
                            local v339 = MainScreenGui.BattleRoyaleFFA.Teams:FindFirstChild(v305)

                            if v339 then
                                t_34[v305] = t_34[v305] and 0
                                t_34[v305] = t_34[v305] + 1
                                v339.KillText.Text = t_34[v305] .. " Kills"

                                return
                            end
                        end
                    end

                    if arg103 == "BAGGED" then
                        local TextLabel_6 = Instance.new("TextLabel")
                        local New_11 = Vector2.new(0.5, 0)
                        TextLabel_6.AnchorPoint = New_11
                        local New_12 = UDim2.new(0.5, 0, 0.5, 0)
                        TextLabel_6.Position = New_12
                        TextLabel_6.BackgroundTransparency = 1
                        TextLabel_6.Text = ... .. " bagged you"
                        local New_13 = Color3.new(1, 0, 0)
                        TextLabel_6.TextColor3 = New_13
                        TextLabel_6.TextSize = 35
                        TextLabel_6.Font = Enum.Font.SourceSans
                        TextLabel_6.Parent = MainScreenGui
                        wait(1)
                        game:GetService("TweenService"):Create(
                            TextLabel_6,
                            TweenInfo.new(1, Enum.EasingStyle.Linear),
                            { TextTransparency = 1 }
                        ):Play()
                        wait(1)
                        TextLabel_6:Destroy()

                        return
                    end

                    local string_sub
                    local v362

                    if arg103 == "Notified" then
                        v362 = ...

                        if typeof(v362) ~= "string" or v362 == "" then
                            return
                        end

                        string_sub = string.sub(v362, 1, 240)
                        local g_tick_1 = tick()
                        local v365 = v204

                        if string_sub == v203 and g_tick_1 - v365 < 6 then
                            return
                        end

                        v13.Show(string_sub)

                        return
                    end

                    if arg103 == "NotifiedWarning" then
                        v362, string_sub = ...

                        if typeof(v362) ~= "string" or v362 == "" then
                            return
                        end

                        local string_sub_1 = string.sub
                        local Warn = v13.Warn
                        string_sub_1 = string_sub_1(v362, 1, 240)
                        Warn(string_sub_1, string_sub)

                        return
                    end

                    local New_15

                    if arg103 == "GlobalAnnouncementV2" then
                        v362, string_sub = ...
                        local g_tostring = tostring(v362 or "Admin")
                        v203 = g_tostring .. " : " .. tostring(string_sub or "")

                        if tick() - v204 < 6 then
                            return
                        end

                        v204 = tick()
                        New_15 = Instance.new("TextLabel")
                        New_15.Size = UDim2.new(1, 0, 1, 0)
                        New_15.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
                        New_15.BackgroundTransparency = 0
                        New_15.Text = v203
                        New_15.RichText = false
                        New_15.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
                        New_15.TextStrokeTransparency = 0
                        New_15.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
                        New_15.TextSize = 30
                        New_15.ZIndex = 10
                        New_15.Font = Enum.Font.Oswald
                        New_15.Parent = MainScreenGui.Notified
                        wait(4)
                        game:GetService("TweenService"):Create(
                            New_15,
                            TweenInfo.new(2, Enum.EasingStyle.Linear),
                            { TextTransparency = 1, TextStrokeTransparency = 1 }
                        ):Play()
                        wait(2)
                        New_15:Destroy()

                        return
                    else
                        if arg103 == "ExplodeRadius" then
                            v362, New_15 = ...

                            for _ = 1, 15, 1 do
                                if New_15 >= (v12.LowerTorso.Position - v362).magnitude then
                                    local v392 = (1 - (v12.LowerTorso.Position - v362).magnitude / New_15) * 2
                                    local Humanoid = v12.Humanoid
                                    local v393 = v392 * math.random()
                                    local v394 = v392 * math.random()
                                    local New_16 = Vector3.new(v393, v394, v392 * math.random())
                                    Humanoid.CameraOffset = New_16
                                end

                                task.wait()
                            end

                            v12.Humanoid.CameraOffset = Vector3.new(0, 0, 0)

                            return
                        end

                        local v412

                        if arg103 == "FLASHBANG" then
                            local animationTrack_9 = v12.Humanoid.Animator:LoadAnimation(
                                script.FBAnimation
                            )
                            animationTrack_9:Play(0.100000001, 1, 0.5)
                            local New_17 = Instance.new("Sound")
                            New_17.SoundId = "rbxassetid://79540587042155"
                            New_17.Volume = 0.25
                            New_17.Parent = script
                            New_17:Play()
                            local WhiteScreen_Frame = Instance.new("Frame")
                            WhiteScreen_Frame.Visible = true
                            local New_18 = UDim2.new(1, 0, 1, 0)
                            WhiteScreen_Frame.Size = New_18
                            WhiteScreen_Frame.Name = "whiteScreen"
                            local New_19 = Color3.new(1, 1, 1)
                            WhiteScreen_Frame.BackgroundColor3 = New_19
                            WhiteScreen_Frame.BorderSizePixel = 0
                            WhiteScreen_Frame.BackgroundTransparency = 1
                            WhiteScreen_Frame.Parent = MainScreenGui
                            game:GetService("TweenService"):Create(
                                WhiteScreen_Frame,
                                TweenInfo.new(0.5, Enum.EasingStyle.Elastic),
                                { BackgroundTransparency = 0 }
                            ):Play()
                            wait(3)
                            local v410 = game:GetService("TweenService")
                            v412 = { BackgroundTransparency = 1 }
                            v410 = v410:Create(
                                WhiteScreen_Frame,
                                TweenInfo.new(5, Enum.EasingStyle.Linear),
                                v412
                            )
                            v410:Play()
                            wait(5)
                            animationTrack_9:Stop()
                            New_17:Destroy()
                            WhiteScreen_Frame:Destroy()

                            return
                        end

                        if arg103 == "TeargasBanged" then
                            local v414 = tick() * 10
                            local animationTrack_10 = v12.Humanoid.Animator:LoadAnimation(
                                script.FBAnimation
                            )
                            animationTrack_10:Play(0.100000001, 1, 0.5)
                            local PepperSprayBlur = Lighting.PepperSprayBlur
                            PepperSprayBlur.Enabled = true
                            local v420 = tick() / 2 % 1
                            local PepperSprayBlur_1 = game.Lighting.PepperSprayBlur
                            v412 = math.floor(v414 / 6) % 2 == 0 and v414 % 6 or 6 - v414 % 6
                            PepperSprayBlur_1.Size = 8 + v412
                            local Teargas = MainScreenGui.Teargas
                            Teargas.BackgroundTransparency = 0.6 + v420 * 0.2
                            local Teargas_1 = MainScreenGui.Teargas
                            local color_12 = Color3.fromRGB(255, 33, 33)
                            local FromRGB = Color3.fromRGB(255, 120, 75)
                            Teargas_1.BackgroundColor3 = color_12:Lerp(FromRGB, v420)
                            local Teargas_2 = StarterGui_1.MainScreenGui.Teargas
                            Teargas_2.Visible = true
                            Teargas_2.BorderSizePixel = 1
                            Teargas_2.BackgroundTransparency = 0.8
                            wait(5)
                            animationTrack_10:Stop()
                            PepperSprayBlur.Enabled = false
                            Teargas_2.Visible = false

                            return
                        end

                        if arg103 == "CartRide" then
                            local SeatPart = v12.Humanoid.SeatPart

                            if SeatPart and SeatPart:IsA("VehicleSeat") and SeatPart.Parent:FindFirstChild(
                                "RTWheel"
                            ) then
                                animationTrack_8:Play(0.100000001, 1, 0)

                                while true do
                                    if v12.Humanoid.SeatPart ~= SeatPart then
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

                        local SeatPart_1
                        local v466

                        if arg103 == "Bicycling" then
                            SeatPart_1 = v12.Humanoid.SeatPart

                            if
                                SeatPart_1
                                and SeatPart_1:IsA("VehicleSeat")
                                and SeatPart_1.Parent:FindFirstChild("BikeModel")
                            then
                                animationTrack_7:Play(0.100000001, 1, 0)

                                while true do
                                    if v12.Humanoid.SeatPart ~= SeatPart_1 then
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

                                v466 = animationTrack_7
                                v466:Stop()

                                return
                            end
                        end

                        if arg103 == "AddSelectionToItem" then
                            SeatPart_1, v466 = ...

                            if SeatPart_1 then
                                if v466:FindFirstChild("SelectionBox") == nil then
                                    local SelectionBox_SelectionBox = Instance.new("SelectionBox")
                                    SelectionBox_SelectionBox.Name = "SelectionBox"
                                    SelectionBox_SelectionBox.LineThickness = 0.02
                                    local Green_1 = BrickColor.Green().Color
                                    SelectionBox_SelectionBox.Color3 = Green_1
                                    SelectionBox_SelectionBox.SurfaceTransparency = 0.75
                                    local Green_2 = BrickColor.Green().Color
                                    SelectionBox_SelectionBox.SurfaceColor3 = Green_2
                                    SelectionBox_SelectionBox.Adornee = v466
                                    SelectionBox_SelectionBox.Parent = v466
                                    local BillboardGui_BillboardGui = Instance.new("BillboardGui")
                                    BillboardGui_BillboardGui.Name = "BillboardGui"
                                    BillboardGui_BillboardGui.AlwaysOnTop = true
                                    local New_20 = UDim2.new(3, 0, 3, 0)
                                    BillboardGui_BillboardGui.Size = New_20
                                    local New_21 = Instance.new("TextLabel")
                                    New_21.BackgroundTransparency = 1
                                    New_21.TextScaled = true
                                    local New_22 = UDim2.new(1, 0, 1, 0)
                                    New_21.Size = New_22
                                    local Price = v466.Price.Value
                                    New_21.Text = "$" .. MainModule_m.AddComma(Price)
                                    New_21.Font = Enum.Font.GothamBold
                                    local New_23 = Color3.new(0, 0, 0)
                                    New_21.TextStrokeColor3 = New_23
                                    New_21.TextStrokeTransparency = 0
                                    local Green_3 = BrickColor.Green().Color
                                    New_21.TextColor3 = Green_3
                                    New_21.Parent = BillboardGui_BillboardGui
                                    BillboardGui_BillboardGui.Parent = v466

                                    return
                                end
                            elseif v466.FindFirstChild(v466, "SelectionBox") then
                                local SelectionBox = v466.SelectionBox
                                SelectionBox.Destroy(SelectionBox)
                                local BillboardGui_1 = v466.BillboardGui
                                BillboardGui_1.Destroy(BillboardGui_1)

                                return
                            end
                        end

                        if arg103 == "SelectionBoxAdd" then
                            SeatPart_1, v466 = ...

                            if v466 then
                                if SeatPart_1.FindFirstChild(SeatPart_1, "SelectionBox") == nil then
                                    local v493 = false

                                    if SeatPart_1.Parent.Name ~= "Apartment" then
                                        v493 = true
                                        local New_24 = Instance.new("BillboardGui")
                                        New_24.Name = "BillboardGui"
                                        New_24.AlwaysOnTop = true
                                        local New_25 = UDim2.new(3, 0, 3, 0)
                                        New_24.Size = New_25
                                        local New_26 = Instance.new("TextLabel")
                                        New_26.BackgroundTransparency = 1
                                        New_26.TextScaled = true
                                        New_26.Size = UDim2.new(1, 0, 1, 0)
                                        New_26.Text = SeatPart_1.Parent.Name .. "'s House"
                                        New_26.Font = Enum.Font.SourceSansItalic
                                        New_26.TextColor3 = Color3.new(1, 1, 1)
                                        New_26.Parent = New_24
                                        New_24.Parent = SeatPart_1
                                    else
                                        local New_27 = Instance.new("BillboardGui")
                                        New_27.Name = "BillboardGui"
                                        New_27.AlwaysOnTop = true
                                        local New_28 = UDim2.new(3, 0, 3, 0)
                                        New_27.Size = New_28
                                        local New_29 = Instance.new("TextLabel")
                                        New_29.BackgroundTransparency = 1
                                        New_29.TextScaled = true
                                        New_29.Size = UDim2.new(1, 0, 1, 0)
                                        local v511 = MainModule_m.AddComma(
                                            ReplicatedStorage.HouseRentValue.Value
                                        )
                                        New_29.Text = "Rent $" .. v511
                                        New_29.Font = Enum.Font.GothamBold
                                        New_29.TextStrokeColor3 = Color3.new(0, 0, 0)
                                        New_29.TextStrokeTransparency = 0
                                        New_29.TextColor3 = BrickColor.Green().Color
                                        New_29.Parent = New_27
                                        New_27.Parent = SeatPart_1
                                    end

                                    local New_30 = Instance.new("SelectionBox")
                                    New_30.Name = "SelectionBox"
                                    New_30.LineThickness = 0.02
                                    local v518 = BrickColor.Red().Color
                                    v518 = v493 and v518 or BrickColor.Green().Color
                                    New_30.Color3 = v518
                                    New_30.SurfaceTransparency = 0.75
                                    v518 = BrickColor.Red().Color
                                    v518 = v493 and v518 or BrickColor.Green().Color
                                    New_30.SurfaceColor3 = v518
                                    New_30.Adornee = SeatPart_1
                                    New_30.Parent = SeatPart_1

                                    return
                                end
                            else
                                if SeatPart_1.FindFirstChild(SeatPart_1, "SelectionBox") then
                                    local SelectionBox_1 = SeatPart_1.SelectionBox
                                    SelectionBox_1.Destroy(SelectionBox_1)
                                end

                                if SeatPart_1.FindFirstChild(SeatPart_1, "BillboardGui") then
                                    local BillboardGui_2 = SeatPart_1.BillboardGui
                                    BillboardGui_2.Destroy(BillboardGui_2)

                                    return
                                end
                            end
                        end

                        if arg103 == "CheckPlayerClose" then
                            if _G.GUN_COMBAT_TOGGLE then
                                local Players_2 = workspace.Players
                                local v524 = pairs
                                local v525 = Players_2
                                local v526
                                v524, v526, v525 = v524(Players_2.GetChildren(v525))

                                while true do
                                    task.wait()
                                    local v527 = v524
                                    local v528 = v526
                                    v527, v528 = v527(v528, v525)

                                    if not v527 then
                                        break
                                    end

                                    v525 = v527
                                    local UpperTorso_1 = v528.UpperTorso.Position
                                    local Position_2 = v12.UpperTorso.Position

                                    if
                                        v528 ~= v12
                                        and v528.FindFirstChild(v528, "Humanoid")
                                        and v528.Humanoid.Health > 0
                                        and v528.FindFirstChild(v528, "UpperTorso")
                                        and (UpperTorso_1 - Position_2).magnitude < 5
                                    then
                                        MainRemoteEvent.FireServer(
                                            MainRemoteEvent,
                                            "GunCombatToggle",
                                            true
                                        )

                                        return
                                    end
                                end

                                MainRemoteEvent.FireServer(
                                    MainRemoteEvent,
                                    "GunCombatToggle",
                                    false
                                )

                                return
                            end

                            MainRemoteEvent.FireServer(MainRemoteEvent, "GunCombatToggle", false)

                            return
                        else
                            if arg103 == "updateCrewStuff" then
                                updateCrewStuff()

                                return
                            end

                            if arg103 == "FireworkText" then
                                if MainScreenGui.FindFirstChild(MainScreenGui, "Fireworktext_") then
                                    return
                                end

                                local Fireworktext_TextBox = Instance.new("TextBox")
                                Fireworktext_TextBox.Name = "Fireworktext_"
                                local New_31 = UDim2.new(0, 300, 0, 50)
                                Fireworktext_TextBox.Size = New_31
                                local New_32 = Color3.new(1, 1, 1)
                                Fireworktext_TextBox.BackgroundColor3 = New_32
                                Fireworktext_TextBox.BorderSizePixel = 0
                                local New_33 = Vector2.new(0.5, 0.5)
                                Fireworktext_TextBox.AnchorPoint = New_33
                                local New_34 = UDim2.new(0.5, 0, 0.5, 0)
                                Fireworktext_TextBox.Position = New_34
                                Fireworktext_TextBox.Text = "Write anything less than 40 characters"
                                local New_35 = Instance.new("TextButton")
                                New_35.AnchorPoint = Vector2.new(0.5, 0)
                                New_35.Position = UDim2.new(0.5, 0, 1.25, 0)
                                New_35.BorderSizePixel = 0
                                New_35.Size = UDim2.new(0.5, 0, 1, 0)
                                New_35.Text = "CONFIRM"
                                New_35.Font = Enum.Font.SourceSansSemibold
                                New_35.TextSize = 30
                                New_35.TextStrokeTransparency = 0
                                New_35.TextColor3 = Color3.new(1, 1, 1)
                                New_35.TextStrokeColor3 = Color3.new(0, 0, 0)
                                New_35.BackgroundColor3 = Color3.new(0.333333, 1, 0.498039)
                                New_35.Parent = Fireworktext_TextBox
                                local UICorner_2 = Instance.new("UICorner")
                                local New_36 = UDim.new(0.5, 0)
                                UICorner_2.CornerRadius = New_36
                                UICorner_2.Parent = New_35
                                local Clone = UICorner_2.Clone(UICorner_2)
                                Clone.Parent = Fireworktext_TextBox
                                Fireworktext_TextBox.Parent = MainScreenGui
                                local Changed = Fireworktext_TextBox.Changed
                                Changed.connect(Changed, function() -- line: 2162
                                    -- upvalues:
                                    --  [1] Fireworktext_TextBox (copy)

                                    Fireworktext_TextBox.Text = string.sub(
                                        Fireworktext_TextBox.Text,
                                        0,
                                        40
                                    )
                                end)
                                local Activated = New_35.Activated
                                local v573 = false
                                Activated.connect(Activated, function() -- line: 2167
                                    -- upvalues:
                                    --  [1] MainRemoteEvent (ref)
                                    --  [2] Fireworktext_TextBox (copy)
                                    --  [3] v573 (ref)

                                    MainRemoteEvent.FireServer(
                                        MainRemoteEvent,
                                        "FireworkText",
                                        Fireworktext_TextBox.Text
                                    )
                                    v573 = true
                                end)
                                local Firework

                                repeat
                                    local Heartbeat = RunService.Heartbeat
                                    Heartbeat.wait(Heartbeat)
                                    Firework = v12.FindFirstChild(v12, "[Firework]")
                                until Firework == nil or v573 == true

                                Fireworktext_TextBox.Destroy(Fireworktext_TextBox)

                                return
                            else
                                if arg103 == "DropMoney" then
                                    if ... == false then
                                        MainScreenGui.WalletDrop.Visible = false
                                    else
                                        MainScreenGui.WalletDrop.Visible = not MainScreenGui.WalletDrop.Visible
                                    end

                                    if not _G.WalletDropConnections then
                                        _G.WalletDropConnections = true
                                        local Activated_1 = MainScreenGui.WalletDrop.TextButton.Activated
                                        local v578 = false

                                        local function v580() -- line: 2196
                                            -- upvalues:
                                            --  [1] v578 (ref)
                                            --  [2] MainRemoteEvent (ref)
                                            --  [3] MainScreenGui (ref)

                                            if v578 == false then
                                                v578 = true
                                                MainRemoteEvent.FireServer(
                                                    MainRemoteEvent,
                                                    "DropMoney",
                                                    MainScreenGui.WalletDrop.TextBox.Text
                                                )
                                                task.wait(0.1)
                                                v578 = false
                                            end
                                        end

                                        Activated_1.connect(Activated_1, v580)
                                    end
                                end

                                return
                            end
                        end
                    end
                end
            end
        end))
    end
    do
        local function getAmmoGun() -- line: 2209
            -- upvalues:
            --  [1] MainModule_m (copy)

            local Character_5 = game:GetService("Players").LocalPlayer.Character

            if Character_5 and Character_5:FindFirstChildOfClass("Tool") then
                for _, child_8 in Character_5:GetChildren() do
                    if
                        child_8:IsA("Tool")
                        and child_8:GetAttribute("VoidRunnerTool") == true
                        and child_8:FindFirstChild("Ammo")
                        and child_8:FindFirstChild("MaxAmmo")
                    then
                        return { child_8 }
                    end
                end
            end

            return MainModule_m.GunHold(Character_5)
        end

        MainScreenGui.AmmoFrame:WaitForChild("Frame")
        local v581 = nil
        local v582 = -1

        local function rebuildAmmoIcons(arg107) -- line: 2222
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] ReplicatedStorage (copy)
            --  [3] v582 (ref)
            --  [4] v581 (ref)

            for _, child_9 in pairs(MainScreenGui.AmmoFrame.Frame:GetChildren()) do
                if child_9:IsA("ImageLabel") then
                    child_9:Destroy()
                end
            end

            for index_5 = 1, arg107 do
                local v584 = ReplicatedStorage.AmmoG:Clone()
                v584.Name = arg107 + 1 - index_5
                v584.Parent = MainScreenGui.AmmoFrame.Frame
            end

            v582 = arg107
            v581 = nil
        end

        v5(v12.ChildAdded:connect(function(child_25: Instance) -- line: 2236
            -- upvalues:
            --  [1] getAmmoGun (copy)
            --  [2] rebuildAmmoIcons (copy)

            if child_25:IsA("Tool") then
                local v585 = getAmmoGun()
                local v586 = v585

                if v586 then
                    v586 = v585[1]

                    if v586 then
                        v586 = v585[1]:FindFirstChild("MaxAmmo")
                    end
                end

                if v586 then
                    rebuildAmmoIcons((math.clamp(math.floor(tonumber(v586.Value) or 0), 0, 200)))
                end
            end
        end))
        local v588 = Enum.RenderPriority.Last.Value - 1
        local v589 = nil
        local v590 = nil
        RunService:BindToRenderStep("GunAmmo", v588, function() -- line: 2245
            -- upvalues:
            --  [1] getAmmoGun (copy)
            --  [2] MainScreenGui (copy)
            --  [3] v582 (ref)
            --  [4] rebuildAmmoIcons (copy)
            --  [5] v581 (ref)
            --  [6] v589 (ref)
            --  [7] v590 (ref)

            local v591 = getAmmoGun()

            if v591 then
                if MainScreenGui.AmmoFrame.Visible == false then
                    MainScreenGui.AmmoFrame.Visible = true
                end

                local v592 = v591[1]

                if v592 then
                    v592 = v591[1]:FindFirstChild("Ammo")
                end

                local v593 = v591[1]

                if v593 then
                    v593 = v591[1]:FindFirstChild("MaxAmmo")
                end

                if v591[1] and v592 and v593 then
                    local Value_2 = v592.Value
                    local clampedValue = math.clamp(math.floor(tonumber(v593.Value) or 0), 0, 200)

                    if clampedValue ~= v582 then
                        rebuildAmmoIcons(clampedValue)
                    end

                    if v591[1] == v581 and Value_2 == v589 and clampedValue == v590 then
                        return
                    end

                    MainScreenGui.AmmoFrame.AmmoText.Text = tostring(Value_2) .. " / " .. tostring(
                        v593.Value
                    )

                    for index_6 = 1, clampedValue do
                        local v594 = MainScreenGui.AmmoFrame.Frame:FindFirstChild(
                            (tostring(index_6))
                        )

                        if v594 then
                            local v595 = Value_2 >= index_6 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(
                                121,
                                121,
                                121
                            )
                            v594.ImageColor3 = v595
                        end
                    end

                    v581, v589, v590 = v591[1], Value_2, clampedValue

                    return
                end
            elseif MainScreenGui.AmmoFrame.Visible == true then
                MainScreenGui.AmmoFrame.Visible = false
                v581 = nil
            end
        end)
    end
    do
        local v596 = _G.TimerMoney
        local v597 = _G

        if not v596 then
            v596 = tick()
        end

        v597.TimerMoney = v596
    end
    v12:WaitForChild("Humanoid")
    local t_45 = { Timer = nil, Time = 0 }
    local g_tick_4 = tick()
    t_45.Timer = g_tick_4
    local v599 = false
    g_tick_4 = v5
    g_tick_4(v12.Humanoid.Jumping:connect(function() -- line: 2285
        -- upvalues:
        --  [1] t_45 (copy)
        --  [2] v599 (ref)

        if tick() - t_45.Timer > 2 then
            t_45.Time = 0
        end

        t_45.Time += 1
        t_45.Timer = tick()

        if t_45.Time > 4 and v599 == false then
            v599 = true
            task.wait(1.5)
            v599 = false
        end
    end))
    tick()
    g_tick_4 = game.Lighting.PepperSprayBlur
    g_tick_4.Enabled = false
    local New_37 = Instance.new("ProximityPrompt")
    New_37.ActionText = "Pick"
    New_37.ObjectText = "ff"
    New_37.HoldDuration = 1
    New_37.KeyboardKeyCode = Enum.KeyCode.Q
    local v609 = false
    v5(New_37.Triggered:connect(function() -- line: 2305
        -- upvalues:
        --  [1] v609 (ref)
        --  [2] MainRemoteEvent (copy)

        if v609 == false then
            v609 = true
            MainRemoteEvent:FireServer("fgwge")
            task.wait(2)
            v609 = false
        end
    end))

    local function u36(arg109, arg110) -- line: 2314
        -- upvalues:
        --  [1] animationTrack_1 (copy)
        --  [2] MainScreenGui (copy)
        --  [3] mouse (copy)
        --  [4] LocalPlayer_3 (copy)

        if not arg109 then
            local v611 = _G.Aimed or animationTrack_1.IsPlaying
            _G.Aimed = false

            if animationTrack_1.IsPlaying then
                animationTrack_1:Stop(0)
            end

            if v611 and _G.UpdateAimed then
                pcall(_G.UpdateAimed, false)
            end
        end

        pcall(function() -- line: 2322
            -- upvalues:
            --  [1] MainScreenGui (ref)
            --  [2] arg109 (copy)
            --  [3] mouse (ref)
            --  [4] animationTrack_1 (ref)
            --  [5] arg110 (copy)
            --  [6] LocalPlayer_3 (ref)

            if getCrosshairId() then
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

            if arg109 then
                _G.Aimed = true
                _G.UpdateAimed(true)
                MainScreenGui.Aim.Visible = true
                MainScreenGui.Aim.CursorImage.Size = UDim2.new(0, 20, 0, 20)
                MainScreenGui.Aim.Top.Position = UDim2.new(0.5, 0, 0.5, -9)
                MainScreenGui.Aim.Bottom.Position = UDim2.new(0.5, 0, 0.5, 9)
                MainScreenGui.Aim.Right.Position = UDim2.new(0.5, 9, 0.5, 0)
                MainScreenGui.Aim.Left.Position = UDim2.new(0.5, -9, 0.5, 0)

                if
                    not _G.PCShiftLocked
                    and not _G.MobileShiftLock
                    and not _G.ControllerShiftLock
                    and not _G.MobileMouseAim
                then
                    MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                else
                    local screenPoint = workspace.CurrentCamera:WorldToScreenPoint(
                        workspace.CurrentCamera.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector
                    )
                    MainScreenGui.Aim.Position = UDim2.fromOffset(
                        screenPoint.X - MainScreenGui.AbsolutePosition.X,
                        screenPoint.Y - MainScreenGui.AbsolutePosition.Y
                    )
                end

                mouse.Icon = ""

                if not animationTrack_1.IsPlaying then
                    animationTrack_1:Play(0)

                    return
                end
            else
                _G.Aimed = false
                local v613 = if not arg110 then false else true
                MainScreenGui.Aim.Visible = v613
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

                if
                    not _G.PCShiftLocked
                    and not _G.MobileShiftLock
                    and not _G.ControllerShiftLock
                    and not _G.MobileMouseAim
                then
                    MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                else
                    v613 = workspace.CurrentCamera:WorldToScreenPoint(
                        workspace.CurrentCamera.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector
                    )
                    MainScreenGui.Aim.Position = UDim2.fromOffset(
                        v613.X - MainScreenGui.AbsolutePosition.X,
                        v613.Y - MainScreenGui.AbsolutePosition.Y
                    )
                end

                local v615 = if not arg110 then "" else ""

                if _G.PCShiftLocked and not arg110 then
                    local v616 = LocalPlayer_3.PlayerScripts:FindFirstChild("PlayerModule")
                    local v617 = v616

                    if v617 then
                        v617 = v616:FindFirstChild("CameraModule")
                    end

                    v616 = v617

                    if v616 then
                        v616 = v617:FindFirstChild("MouseLockController")
                    end

                    v617 = v616

                    if v617 then
                        v617 = v616:FindFirstChild("CursorImage")
                    end

                    local v618 = mouse
                    v618.Icon = v617 and v617.Value or "rbxasset://textures/MouseLockedCursor.png"
                else
                    mouse.Icon = v615
                end

                if animationTrack_1.IsPlaying then
                    animationTrack_1:Stop()
                    _G.UpdateAimed(false)
                end
            end
        end)
    end

    g_tick_4 = _G
    g_tick_4.ControllerShiftLock = false
    do
        local v621 = 0
        local v622 = false

        function _G.AimNow() -- line: 2401
            -- upvalues:
            --  [1] BodyEffects (copy)
            --  [2] v122 (ref)
            --  [3] UserInputService (copy)
            --  [4] MainScreenGui (copy)
            --  [5] mouse (copy)
            --  [6] animationTrack_1 (copy)
            --  [7] LocalPlayer_3 (copy)
            --  [8] u36 (copy)

            if not _G.HoldGunBool or BodyEffects:FindFirstChild("Block") then
                return
            end

            if
                v122
                and not UserInputService:GetFocusedTextBox()
                and not game:GetService("GuiService").MenuIsOpen
            then
                local v623 = true
                local v624 = nil
                pcall(function() -- line: 2322
                    -- upvalues:
                    --  [1] MainScreenGui (ref)
                    --  [2] v623 (copy)
                    --  [3] mouse (ref)
                    --  [4] animationTrack_1 (ref)
                    --  [5] v624 (copy)
                    --  [6] LocalPlayer_3 (ref)

                    if getCrosshairId() then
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

                    if v623 then
                        _G.Aimed = true
                        _G.UpdateAimed(true)
                        MainScreenGui.Aim.Visible = true
                        MainScreenGui.Aim.CursorImage.Size = UDim2.new(0, 20, 0, 20)
                        MainScreenGui.Aim.Top.Position = UDim2.new(0.5, 0, 0.5, -9)
                        MainScreenGui.Aim.Bottom.Position = UDim2.new(0.5, 0, 0.5, 9)
                        MainScreenGui.Aim.Right.Position = UDim2.new(0.5, 9, 0.5, 0)
                        MainScreenGui.Aim.Left.Position = UDim2.new(0.5, -9, 0.5, 0)

                        if
                            not _G.PCShiftLocked
                            and not _G.MobileShiftLock
                            and not _G.ControllerShiftLock
                            and not _G.MobileMouseAim
                        then
                            MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            local screenPoint_1 = workspace.CurrentCamera:WorldToScreenPoint(
                                workspace.CurrentCamera.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector
                            )
                            MainScreenGui.Aim.Position = UDim2.fromOffset(
                                screenPoint_1.X - MainScreenGui.AbsolutePosition.X,
                                screenPoint_1.Y - MainScreenGui.AbsolutePosition.Y
                            )
                        end

                        mouse.Icon = ""

                        if not animationTrack_1.IsPlaying then
                            animationTrack_1:Play(0)

                            return
                        end
                    else
                        _G.Aimed = false
                        local v626 = if not v624 then false else true
                        MainScreenGui.Aim.Visible = v626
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

                        if
                            not _G.PCShiftLocked
                            and not _G.MobileShiftLock
                            and not _G.ControllerShiftLock
                            and not _G.MobileMouseAim
                        then
                            MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            v626 = workspace.CurrentCamera:WorldToScreenPoint(
                                workspace.CurrentCamera.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector
                            )
                            MainScreenGui.Aim.Position = UDim2.fromOffset(
                                v626.X - MainScreenGui.AbsolutePosition.X,
                                v626.Y - MainScreenGui.AbsolutePosition.Y
                            )
                        end

                        local v628 = if not v624 then "" else ""

                        if _G.PCShiftLocked and not v624 then
                            local v629 = LocalPlayer_3.PlayerScripts:FindFirstChild("PlayerModule")
                            local v630 = v629

                            if v630 then
                                v630 = v629:FindFirstChild("CameraModule")
                            end

                            v629 = v630

                            if v629 then
                                v629 = v630:FindFirstChild("MouseLockController")
                            end

                            v630 = v629

                            if v630 then
                                v630 = v629:FindFirstChild("CursorImage")
                            end

                            local v631 = mouse
                            v631.Icon = v630 and v630.Value or "rbxasset://textures/MouseLockedCursor.png"
                        else
                            mouse.Icon = v628
                        end

                        if animationTrack_1.IsPlaying then
                            animationTrack_1:Stop()
                            _G.UpdateAimed(false)
                        end
                    end
                end)

                return
            end

            u36(false, true)
        end

        local function toggleFirstPerson() -- line: 2410
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)

            local PlayerModule = LocalPlayer_3.PlayerScripts:FindFirstChild("PlayerModule")
            local Success_2, Result_2 = pcall(function() -- line: 2412
                -- upvalues:
                --  [1] PlayerModule (copy)

                return require(PlayerModule):GetCameras()
            end)
            local v633 = Success_2

            if v633 then
                v633 = Result_2

                if v633 then
                    v633 = Result_2.activeCameraController
                end
            end

            if not v633 or not v633.SetCameraToSubjectDistance then
                return
            end

            if v633:GetCameraToSubjectDistance() > 0.5 then
                v633:SetCameraToSubjectDistance(0)

                return
            end

            v633:SetCameraToSubjectDistance(10)
        end

        ContextActionService:BindActionAtPriority(
            "ControllerShiftLockToggle",
            function(_, arg112) -- line: 2421
                -- upvalues:
                --  [1] v621 (ref)
                --  [2] v622 (ref)
                --  [3] toggleFirstPerson (copy)

                if arg112 == Enum.UserInputState.Begin then
                    local clockTime = os.clock()
                    v621, v622 = clockTime, false
                    task.delay(0.35, function() -- line: 2425
                        -- upvalues:
                        --  [1] v621 (ref)
                        --  [2] clockTime (copy)
                        --  [3] v622 (ref)

                        if v621 ~= clockTime then
                            return
                        end

                        v622 = true
                        _G.ControllerShiftLock = not _G.ControllerShiftLock

                        if _G.UpdateAimed then
                            _G.UpdateAimed()
                        end
                    end)
                elseif arg112 == Enum.UserInputState.End then
                    v621, v622 = 0, false

                    if not v622 then
                        toggleFirstPerson()
                    end
                else
                    v621, v622 = 0, false
                end

                return Enum.ContextActionResult.Sink
            end,
            false,
            2100,
            Enum.KeyCode.ButtonR3
        )
    end
    v5(UserInputService.GamepadDisconnected:Connect(function() -- line: 2440
        _G.ControllerShiftLock = false

        if _G.UpdateAimed then
            _G.UpdateAimed()
        end
    end))
    _G.MobileShiftLock = false
    v5(MainScreenGui.Crew.BottomLeft.Frame.MouseLock.Activated:connect(function() -- line: 2446
        -- upvalues:
        --  [1] UserInputService (copy)
        --  [2] LocalPlayer_3 (copy)
        --  [3] v122 (ref)

        local v635 = UserInputService:GetLastInputType()
        local v636 = if v635 ~= Enum.UserInputType.MouseButton1 then v635 == Enum.UserInputType.MouseMovement else true

        if UserInputService.TouchEnabled and UserInputService.MouseEnabled then
            local Success_3, Result_3 = pcall(function() -- line: 2450
                -- upvalues:
                --  [1] LocalPlayer_3 (ref)

                return require(LocalPlayer_3.PlayerScripts:FindFirstChild("PlayerModule")):GetCameras()
            end)
            v635 = Success_3

            if v635 then
                v635 = Result_3

                if v635 then
                    v635 = Result_3.activeMouseLockController
                end
            end

            if v635 and v635.enabled and (v636 or v635:IsMouseLocked()) then
                if v122 then
                    v122 = false
                    _G.MobileShiftLock = false
                end

                v635:OnMouseLockToggled()
                _G.UpdateAimed(if _G.PCShiftLocked ~= true then false else true)

                return
            end
        end

        v122 = not v122
        _G.MobileShiftLock = v122
        _G.UpdateAimed(v122)
    end))
    local v638 = false
    local v639 = 0
    local randomValue = math.random(1, 2)
    local v640 = 0
    local v641 = nil

    local _ = function(arg113, arg114) --[[ hudSetSize ]] -- line: 2471
        if arg113.Size ~= arg114 then
            arg113.Size = arg114
        end
    end

    _ = function(arg115, arg116) --[[ hudSetText ]] -- line: 2474
        if arg115.Text ~= arg116 then
            arg115.Text = arg116
        end
    end

    do
        local v642 = false
        local v643 = -math.huge

        _ = function() --[[ isMobileCached ]] -- line: 2478
            -- upvalues:
            --  [1] v643 (ref)
            --  [2] v642 (ref)
            --  [3] MainModule_m (copy)

            local clockTime_1 = os.clock()

            if clockTime_1 - v643 > 1 then
                v643 = clockTime_1
                v642 = MainModule_m.IsMobile()
            end

            return v642
        end

        v5(RunService.Heartbeat:connect(function() -- line: 2486
            -- upvalues:
            --  [1] BodyEffects (copy)
            --  [2] v12 (copy)
            --  [3] v609 (ref)
            --  [4] v138 (ref)
            --  [5] New_37 (copy)
            --  [6] v120 (ref)
            --  [7] v599 (ref)
            --  [8] LocalPlayer_3 (copy)
            --  [9] InventoryVisibility_m (copy)
            --  [10] StarterGui_1 (copy)
            --  [11] MainRemoteEvent (copy)
            --  [12] MainScreenGui (copy)
            --  [13] ReplicatedStorage (copy)
            --  [14] animationTrack_6 (copy)
            --  [15] v640 (ref)
            --  [16] UserInputService (copy)
            --  [17] mouse (copy)
            --  [18] v641 (ref)
            --  [19] MainModule_m (copy)
            --  [20] hasVoidRunnerTool (copy)
            --  [21] v643 (ref)
            --  [22] v642 (ref)
            --  [23] v122 (ref)
            --  [24] animationTrack_1 (copy)
            --  [25] u36 (copy)
            --  [26] v638 (ref)
            --  [27] CurrentCamera (copy)
            --  [28] randomValue (copy)
            --  [29] players (copy)

            if
                not BodyEffects
                or not BodyEffects.Parent
                or not BodyEffects:FindFirstChild("Attacking")
                or not BodyEffects:FindFirstChild("Reload")
                or not BodyEffects:FindFirstChild("Movement")
                or not BodyEffects:FindFirstChild("Grabbed")
                or not BodyEffects:FindFirstChild("K.O")
                or not v12:FindFirstChild("Humanoid")
            then
                return
            end

            local v644 = 16
            local v645 = 50

            if
                not BodyEffects.Attacking.Value
                and v12:FindFirstChild("[Knife]")
                and not BodyEffects.Reload.Value
            then
                v645 += 10
                v644 += 5
            end

            if BodyEffects.Movement:FindFirstChild("SuperSpeed") then
                v644 = 70
            elseif v12:GetAttribute("HalloweenStreakSpeed") == 15 then
                v644 += 15
            end

            if BodyEffects.Movement:FindFirstChild("HighJump") then
                v645 = 75
            end

            if v12.Humanoid.Health < 55 then
                v644 *= 0.8
            end

            if BodyEffects.Grabbed.Value ~= nil then
                v644 -= 4
            end

            if v12.Humanoid.FloorMaterial == Enum.Material.Snow and v609 == false and v138 == true then
                New_37.Parent = v12
            else
                New_37.Parent = nil
            end

            if
                not v138
                and v120
                and v12.Humanoid.Health > 55
                and v12.Humanoid.MoveDirection.magnitude > 0
                and BodyEffects["K.O"].Value == false
                and BodyEffects.Movement:FindFirstChild("NoWalkSpeed") == nil
                and BodyEffects.Movement:FindFirstChild("ReduceWalk") == nil
                and BodyEffects.Movement:FindFirstChild("NoJumping") == nil
                and BodyEffects:FindFirstChild("Block") == nil
            then
                if not (if BodyEffects:findFirstChild("Symbiote") and BodyEffects.Symbiote.Value == false then true else false) then
                    v644 += 6

                    if BodyEffects.Movement:findFirstChild("SuperSpeed") then
                        v644 += 30
                    end

                    if BodyEffects.Movement:findFirstChild("FastSprint") then
                        v644 += 9
                    end
                end
            end

            if BodyEffects:FindFirstChild("Block") then
                v644 = 5
            end

            if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild(
                "NoWalkSpeed"
            ) then
                v644 = 0
            end

            if BodyEffects.Movement:FindFirstChild("HulkJump") then
                v645 = 90
            end

            if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild("NoJumping") or v599 then
                v645 = 0
            end

            if BodyEffects.Movement:FindFirstChild("ReduceWalk") or BodyEffects.Reload.Value == true then
                v644 -= 9
            end

            if
                not v138
                and (if v120 then v12.Humanoid.Health > 55 and v12.Humanoid.MoveDirection.Magnitude > 0 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Movement:FindFirstChild(
                    "NoWalkSpeed"
                ) ~= nil) and not (BodyEffects.Movement:FindFirstChild("ReduceWalk") ~= nil) and not (BodyEffects.Movement:FindFirstChild(
                    "NoJumping"
                ) ~= nil) and not (BodyEffects:FindFirstChild("Block") ~= nil) else LocalPlayer_3.DataFolder.Information.Sprint.Value and v12.Humanoid.Health > 55 and v12.Humanoid.MoveDirection.Magnitude > 0 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Movement:FindFirstChild(
                    "NoWalkSpeed"
                ) ~= nil) and not (BodyEffects.Movement:FindFirstChild("ReduceWalk") ~= nil) and not (BodyEffects.Movement:FindFirstChild(
                    "NoJumping"
                ) ~= nil) and not (BodyEffects:FindFirstChild("Block") ~= nil))
            then
                if not (if BodyEffects:findFirstChild("Symbiote") and BodyEffects.Symbiote.Value == false then true else false) then
                    v644 += 6

                    if BodyEffects.Movement:findFirstChild("SuperSpeed") then
                        v644 += 30
                    end

                    if BodyEffects.Movement:findFirstChild("FastSprint") then
                        v644 += 9
                    end
                end
            end

            if v12:FindFirstChild("Parachute-BattleRoyale") then
                v644 = 65

                if workspace.Gravity > 150 then
                    workspace.Gravity = 5
                end

                InventoryVisibility_m.SetCoreGuiEnabled(
                    StarterGui_1,
                    Enum.CoreGuiType.Backpack,
                    false
                )
                v12:FindFirstChildOfClass("Humanoid"):UnequipTools()

                if workspace:FindPartOnRayWithWhitelist(
                    Ray.new(
                        v12.HumanoidRootPart.Position,
                        (Vector3.new(0, -5 * v12.HumanoidRootPart.Size.y, 0))
                    ),
                    { workspace.MAP }
                ) then
                    MainRemoteEvent:FireServer("RemoveParachute")
                    InventoryVisibility_m.SetCoreGuiEnabled(
                        StarterGui_1,
                        Enum.CoreGuiType.Backpack,
                        true
                    )
                end
            elseif workspace.Gravity < 150 then
                workspace.Gravity = 196.2
            end

            if BodyEffects.Reload.Value == true and not v12:FindFirstChild("Parachute-BattleRoyale") then
                v644 = math.min(v644, 10)
            end

            if BodyEffects.Movement:FindFirstChild("KnifeSlow") then
                v644 *= 0.6
            end

            local v650 = v12:GetAttribute("IvoryWardenSpeed") or v12:GetAttribute(
                "CrimsonRevenantSpeed"
            ) or v12:GetAttribute("ChromePhantomSpeed") or v12:GetAttribute("VoidRunnerSpeed") or v12:GetAttribute(
                "EclipseSpeed"
            ) or v12:GetAttribute("GlitchSpeed") or v12:GetAttribute("PowerSpeed")

            if
                type(v650) == "number"
                and (if type(v12:GetAttribute("PowerSpeed")) == "number" then not v138 and v644 > 0 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Grabbed.Value ~= nil) and not (BodyEffects.Cuff.Value == true) and not (BodyEffects.Reload.Value == true) and not BodyEffects:FindFirstChild(
                    "Block"
                ) and not BodyEffects.Movement:FindFirstChild("NoWalkSpeed") and not BodyEffects.Movement:FindFirstChild(
                    "ReduceWalk"
                ) and not v12:FindFirstChild("Parachute-BattleRoyale") else if v12:GetAttribute(
                    "IvoryWardenActive"
                ) == true then not v138 and v644 > 0 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Grabbed.Value ~= nil) and not (BodyEffects.Cuff.Value == true) and not (BodyEffects.Reload.Value == true) and not BodyEffects:FindFirstChild(
                    "Block"
                ) and not BodyEffects.Movement:FindFirstChild("NoWalkSpeed") and not BodyEffects.Movement:FindFirstChild(
                    "ReduceWalk"
                ) and not v12:FindFirstChild("Parachute-BattleRoyale") else if v12:GetAttribute(
                    "CrimsonRevenantActive"
                ) == true then not v138 and v644 > 0 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Grabbed.Value ~= nil) and not (BodyEffects.Cuff.Value == true) and not (BodyEffects.Reload.Value == true) and not BodyEffects:FindFirstChild(
                    "Block"
                ) and not BodyEffects.Movement:FindFirstChild("NoWalkSpeed") and not BodyEffects.Movement:FindFirstChild(
                    "ReduceWalk"
                ) and not v12:FindFirstChild("Parachute-BattleRoyale") else if v12:GetAttribute(
                    "VoidRunnerActive"
                ) == true then not v138 and v644 > 0 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Grabbed.Value ~= nil) and not (BodyEffects.Cuff.Value == true) and not (BodyEffects.Reload.Value == true) and not BodyEffects:FindFirstChild(
                    "Block"
                ) and not BodyEffects.Movement:FindFirstChild("NoWalkSpeed") and not BodyEffects.Movement:FindFirstChild(
                    "ReduceWalk"
                ) and not v12:FindFirstChild("Parachute-BattleRoyale") else if v12:GetAttribute(
                    "ChromePhantomActive"
                ) == true then not v138 and v644 > 0 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Grabbed.Value ~= nil) and not (BodyEffects.Cuff.Value == true) and not (BodyEffects.Reload.Value == true) and not BodyEffects:FindFirstChild(
                    "Block"
                ) and not BodyEffects.Movement:FindFirstChild("NoWalkSpeed") and not BodyEffects.Movement:FindFirstChild(
                    "ReduceWalk"
                ) and not v12:FindFirstChild("Parachute-BattleRoyale") else if v12:GetAttribute(
                    "EclipseActive"
                ) == true then not v138 and v644 > 0 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Grabbed.Value ~= nil) and not (BodyEffects.Cuff.Value == true) and not (BodyEffects.Reload.Value == true) and not BodyEffects:FindFirstChild(
                    "Block"
                ) and not BodyEffects.Movement:FindFirstChild("NoWalkSpeed") and not BodyEffects.Movement:FindFirstChild(
                    "ReduceWalk"
                ) and not v12:FindFirstChild("Parachute-BattleRoyale") else not (v12:GetAttribute(
                    "GlitchActive"
                ) ~= true) and not v138 and v644 > 0 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Grabbed.Value ~= nil) and not (BodyEffects.Cuff.Value == true) and not (BodyEffects.Reload.Value == true) and not BodyEffects:FindFirstChild(
                    "Block"
                ) and not BodyEffects.Movement:FindFirstChild("NoWalkSpeed") and not BodyEffects.Movement:FindFirstChild(
                    "ReduceWalk"
                ) and not v12:FindFirstChild("Parachute-BattleRoyale"))
            then
                local v651 = v120 or LocalPlayer_3.DataFolder.Information.Sprint.Value
                local v652 = if v651 then v12:GetAttribute("IvoryWardenSprintSpeed") or v12:GetAttribute(
                    "CrimsonRevenantSprintSpeed"
                ) or v12:GetAttribute("ChromePhantomSprintSpeed") or v12:GetAttribute(
                    "VoidRunnerSprintSpeed"
                ) or v12:GetAttribute("EclipseSprintSpeed") or v12:GetAttribute("GlitchSprintSpeed") or v12:GetAttribute(
                    "PowerSprintSpeed"
                ) or v650 else v650

                if type(v652) == "number" then
                    local v653 = v12:GetAttribute("PowerSpeedCap") or (if v12:GetAttribute(
                        "VoidRunnerSurging"
                    ) == true then 150 else if v12:GetAttribute("CrimsonRevenantOverdrive") == true then 110 else if v12:GetAttribute(
                        "ChromePhantomAnimal"
                    ) == true then 72 else if v12:GetAttribute("EclipseTotality") == true then 95 else if v12:GetAttribute(
                        "GlitchOverclock"
                    ) then 170 else if v12:GetAttribute("GlitchActive") == true then 130 else 76)
                    local clampedValue_1 = math.clamp(v652, 0, v653)
                    v644 = math.max(
                        v644,
                        clampedValue_1 * (if v12.Humanoid.Health < 55 then 0.8 else 1)
                    )
                end
            end

            v650 = v12:GetAttribute("HeroSpeed")

            if
                v12:GetAttribute("HeroPower")
                and type(v650) == "number"
                and not v138
                and v644 > 0
                and BodyEffects["K.O"].Value == false
                and BodyEffects.Grabbed.Value == nil
                and BodyEffects.Cuff.Value ~= true
                and BodyEffects.Reload.Value ~= true
                and not BodyEffects:FindFirstChild("Block")
                and not BodyEffects.Movement:FindFirstChild("NoWalkSpeed")
                and not BodyEffects.Movement:FindFirstChild("ReduceWalk")
                and not v12:FindFirstChild("Parachute-BattleRoyale")
            then
                v644 = math.clamp(v650, 0, 110) * (if v12.Humanoid.Health < 55 then 0.8 else 1)
            end

            local River = v12:FindFirstChild("[River]")

            if
                River
                and River:IsA("Tool")
                and River:GetAttribute("RiverSprintMultiplier") == 2
                and (if v120 then not v138 and v644 > 0 and v12.Humanoid.Health > 55 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Grabbed.Value ~= nil) and not (BodyEffects.Cuff.Value == true) and not (BodyEffects.Reload.Value == true) and not BodyEffects:FindFirstChild(
                    "Block"
                ) and not BodyEffects.Movement:FindFirstChild("NoJumping") and not BodyEffects.Movement:FindFirstChild(
                    "NoWalkSpeed"
                ) and not BodyEffects.Movement:FindFirstChild("ReduceWalk") and not v12:FindFirstChild(
                    "Parachute-BattleRoyale"
                ) else LocalPlayer_3.DataFolder.Information.Sprint.Value and not v138 and v644 > 0 and v12.Humanoid.Health > 55 and not (BodyEffects["K.O"].Value ~= false) and not (BodyEffects.Grabbed.Value ~= nil) and not (BodyEffects.Cuff.Value == true) and not (BodyEffects.Reload.Value == true) and not BodyEffects:FindFirstChild(
                    "Block"
                ) and not BodyEffects.Movement:FindFirstChild("NoJumping") and not BodyEffects.Movement:FindFirstChild(
                    "NoWalkSpeed"
                ) and not BodyEffects.Movement:FindFirstChild("ReduceWalk") and not v12:FindFirstChild(
                    "Parachute-BattleRoyale"
                ))
            then
                v644 = math.min(v644 * 2, 110)
            end

            if (v12:GetAttribute("HeroRestrainedUntil") or 0) > workspace:GetServerTimeNow() then
                v644 = math.min(v644, v12:GetAttribute("HeroRestrainedSpeed") or 0)
                v645 = 0
            end

            local PowerSlowFactor = v12:GetAttribute("PowerSlowFactor")
            local v657 = v12:GetAttribute("PowerSlowed") or 0

            if type(PowerSlowFactor) == "number" and v657 > workspace:GetServerTimeNow() then
                v644 *= math.clamp(PowerSlowFactor, 0, 1)
            end

            v644 = if not v138 then v644 else if not (v644 > 8) then v644 else 8
            local maximum = math.max(0, v644)
            _G.CurrentWS = maximum
            v12.Humanoid.WalkSpeed = maximum
            v12.Humanoid.JumpPower = math.max(0, v645)
            v645 = MainScreenGui.Bar2.Visible and MainScreenGui.Bar2 or MainScreenGui.Bar
            MainScreenGui:FindFirstChild("AmmoFrame")

            if v645 then
                v645:FindFirstChild("Armor")
            end

            local Energy = v645:FindFirstChild("Energy")

            if Energy then
                v644 = Energy:FindFirstChild("bar")

                if v644 then
                    local udim2_10 = UDim2.new(BodyEffects.Defense.Value / 100 * 0.95, 0, 0.83, 0)

                    if v644.Size ~= udim2_10 then
                        v644.Size = udim2_10
                    end
                end
            end

            local v658 = v645:FindFirstChild("Armor")
            local v659 = v645:FindFirstChild("HP")
            v645 = v658

            if v645 then
                v645 = v658:FindFirstChild("bar")
            end

            local v660 = v658

            if v660 then
                v660 = v658:FindFirstChild("firebar")
            end

            local v661 = v659

            if v661 then
                v661 = v659:FindFirstChild("bar")
            end

            if v645 then
                local udim2_11 = UDim2.new(
                    BodyEffects.Armor.Value / ReplicatedStorage.MaxArmor.Value * 0.95,
                    0,
                    0.83,
                    0
                )

                if v645.Size ~= udim2_11 then
                    v645.Size = udim2_11
                end
            end

            if v660 then
                local udim2_12 = UDim2.new(
                    BodyEffects.FireArmor.Value / ReplicatedStorage.MaxArmor.Value * 0.95,
                    0,
                    0.83,
                    0
                )

                if v660.Size ~= udim2_12 then
                    v660.Size = udim2_12
                end
            end

            if v661 then
                local udim2_13 = UDim2.new(
                    v12.Humanoid.Health / v12.Humanoid.MaxHealth * 0.95,
                    0,
                    0.83,
                    0
                )

                if v661.Size ~= udim2_13 then
                    v661.Size = udim2_13
                end
            end

            v660 = math.floor(v12.Humanoid.Health)
            math.floor(v12.Humanoid.MaxHealth)
            math.floor(ReplicatedStorage.MaxArmor.Value)
            local v662 = math.floor(BodyEffects.Armor.Value)
            v662 = v659

            if v662 then
                v662 = v659:FindFirstChild("TextLabel")
            end

            v659 = v658

            if v659 then
                v659 = v658:FindFirstChild("TextLabel")
            end

            if v662 and v662.Text ~= "Health" then
                v662.Text = "Health"
            end

            if v659 and v659.Text ~= "Armor" then
                v659.Text = "Armor"
            end

            if workspace:GetAttribute("Valentine") then
                if v661 then
                    v661.BackgroundColor3 = Color3.fromRGB(182, 123, 179)
                else
                    v662 = MainScreenGui.Bar:FindFirstChild("HelpfulHUD")
                    v659 = v662

                    if v659 then
                        v659 = v662:FindFirstChild("HealthVisual")
                    end

                    v662 = v659

                    if v662 then
                        v662 = v659:FindFirstChild("Fill")
                    end

                    if v662 then
                        v662.ImageColor3 = Color3.fromRGB(182, 123, 179)
                    end
                end
            end

            if v138 then
                if not animationTrack_6.IsPlaying then
                    animationTrack_6:Play()
                end

                if v12.Humanoid.MoveDirection.magnitude > 0 then
                    animationTrack_6:AdjustSpeed(1)
                else
                    animationTrack_6:AdjustSpeed(0)
                end
            elseif animationTrack_6.IsPlaying then
                animationTrack_6:Stop()
            end

            if os.clock() - v640 >= 0.05 and LocalPlayer_3:GetAttribute("AdminSpectatingUserId") == nil then
                v661 = workspace.CurrentCamera

                if v661 then
                    v658 = if _G.MobileShiftLock then v661.CFrame.Position + v661.CFrame.LookVector * 1000 or mouse.Hit.Position else if _G.ControllerShiftLock then v661.CFrame.Position + v661.CFrame.LookVector * 1000 or mouse.Hit.Position else if _G.MobileMouseAim then v661.CFrame.Position + v661.CFrame.LookVector * 1000 or mouse.Hit.Position else _G.PCShiftLocked and UserInputService.TouchEnabled and v661.CFrame.Position + v661.CFrame.LookVector * 1000 or mouse.Hit.Position
                    v645 = os.clock()

                    if v641 == nil or (v658 - v641).Magnitude > 0.25 or v645 - v640 >= 0.5 then
                        v640 = v645
                        v641 = v658
                        MainRemoteEvent:FireServer("Z33H00DM2U4SEP0S^2", v658)
                    end
                end
            end

            local v663 = MainModule_m.GunHold(v12)
            local v664 = hasVoidRunnerTool()

            if v664 then
                v664 = if LocalPlayer_3:GetAttribute("VoidRunnerActive") ~= true then if LocalPlayer_3:GetAttribute(
                    "ChromePhantomActive"
                ) == true then if v12:GetAttribute("ChromePhantomAnimal") == true then false else true else false else true
            end

            _G.HoldGunBool = v663 or v664

            if if v663 then not (BodyEffects:FindFirstChild("Block") ~= nil) else v664 and not (BodyEffects:FindFirstChild(
                "Block"
            ) ~= nil) then
                local clockTime_2 = os.clock()

                if clockTime_2 - v643 > 1 then
                    v643 = clockTime_2
                    v642 = MainModule_m.IsMobile()
                end

                if v642 then
                    MainScreenGui.ShootButton.Visible = true
                end

                if
                    v122
                    and not UserInputService:GetFocusedTextBox()
                    and not game:GetService("GuiService").MenuIsOpen
                then
                    local v665 = true
                    local v666 = nil
                    pcall(function() -- line: 2322
                        -- upvalues:
                        --  [1] MainScreenGui (ref)
                        --  [2] v665 (copy)
                        --  [3] mouse (ref)
                        --  [4] animationTrack_1 (ref)
                        --  [5] v666 (copy)
                        --  [6] LocalPlayer_3 (ref)

                        if getCrosshairId() then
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

                        if v665 then
                            _G.Aimed = true
                            _G.UpdateAimed(true)
                            MainScreenGui.Aim.Visible = true
                            MainScreenGui.Aim.CursorImage.Size = UDim2.new(0, 20, 0, 20)
                            MainScreenGui.Aim.Top.Position = UDim2.new(0.5, 0, 0.5, -9)
                            MainScreenGui.Aim.Bottom.Position = UDim2.new(0.5, 0, 0.5, 9)
                            MainScreenGui.Aim.Right.Position = UDim2.new(0.5, 9, 0.5, 0)
                            MainScreenGui.Aim.Left.Position = UDim2.new(0.5, -9, 0.5, 0)

                            if
                                not _G.PCShiftLocked
                                and not _G.MobileShiftLock
                                and not _G.ControllerShiftLock
                                and not _G.MobileMouseAim
                            then
                                MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                            else
                                local screenPoint_2 = workspace.CurrentCamera:WorldToScreenPoint(
                                    workspace.CurrentCamera.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector
                                )
                                MainScreenGui.Aim.Position = UDim2.fromOffset(
                                    screenPoint_2.X - MainScreenGui.AbsolutePosition.X,
                                    screenPoint_2.Y - MainScreenGui.AbsolutePosition.Y
                                )
                            end

                            mouse.Icon = ""

                            if not animationTrack_1.IsPlaying then
                                animationTrack_1:Play(0)

                                return
                            end
                        else
                            _G.Aimed = false
                            local v668 = if not v666 then false else true
                            MainScreenGui.Aim.Visible = v668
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

                            if
                                not _G.PCShiftLocked
                                and not _G.MobileShiftLock
                                and not _G.ControllerShiftLock
                                and not _G.MobileMouseAim
                            then
                                MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                            else
                                v668 = workspace.CurrentCamera:WorldToScreenPoint(
                                    workspace.CurrentCamera.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector
                                )
                                MainScreenGui.Aim.Position = UDim2.fromOffset(
                                    v668.X - MainScreenGui.AbsolutePosition.X,
                                    v668.Y - MainScreenGui.AbsolutePosition.Y
                                )
                            end

                            local v670 = if not v666 then "" else ""

                            if _G.PCShiftLocked and not v666 then
                                local v671 = LocalPlayer_3.PlayerScripts:FindFirstChild(
                                    "PlayerModule"
                                )
                                local v672 = v671

                                if v672 then
                                    v672 = v671:FindFirstChild("CameraModule")
                                end

                                v671 = v672

                                if v671 then
                                    v671 = v672:FindFirstChild("MouseLockController")
                                end

                                v672 = v671

                                if v672 then
                                    v672 = v671:FindFirstChild("CursorImage")
                                end

                                local v673 = mouse
                                v673.Icon = v672 and v672.Value or "rbxasset://textures/MouseLockedCursor.png"
                            else
                                mouse.Icon = v670
                            end

                            if animationTrack_1.IsPlaying then
                                animationTrack_1:Stop()
                                _G.UpdateAimed(false)
                            end
                        end
                    end)
                else
                    u36(false, true)
                end
            else
                MainScreenGui.ShootButton.Visible = false
                u36(false)
            end

            if tick() - _G.TimerMoney > 360 then
                _G.TimerMoney = tick()
                MainRemoteEvent:FireServer("TimerMoney")
            end

            if LocalPlayer_3.DataFolder.Information:FindFirstChild("Jail") then
                if tonumber(LocalPlayer_3.DataFolder.Information.Jail.Value) > 0 then
                    if (LocalPlayer_3.Character.HumanoidRootPart.Position - workspace.Ignored.JAILLOCATION1.Position).magnitude < ReplicatedStorage.JailRadius.Value then
                        MainScreenGui.TimerJail.Text = "Jail Timer: " .. LocalPlayer_3.DataFolder.Information.Jail.Value
                    else
                        MainScreenGui.TimerJail.Text = "Jail Timer: Stay in cage for countdown"
                    end

                    MainScreenGui.TimerJail.Visible = true

                    if v638 == false then
                        v638 = true
                        MainRemoteEvent:FireServer("TimerDecrease")
                        delay(1, function() -- line: 2755
                            -- upvalues:
                            --  [1] v638 (ref)

                            v638 = false
                        end)
                    end
                else
                    MainScreenGui.TimerJail.Visible = false

                    if v12.BodyEffects.Cuff.Value == true then
                        MainRemoteEvent:FireServer("UNCUFF")
                    end
                end
            else
                MainScreenGui.TimerJail.Visible = false
            end

            v664 = os.clock()

            if v664 - v643 > 1 then
                v643 = v664
                v642 = MainModule_m.IsMobile()
            end

            if v642 then
                if LocalPlayer_3:GetAttribute("KnifeHitOff") == true then
                    MainScreenGui.ChargeButton.Visible = false
                elseif
                    v12:FindFirstChild("Combat")
                    or v12:FindFirstChild("[Pitchfork]")
                    or v12:FindFirstChild("[Knife]")
                    or v12:FindFirstChild("[Bat]")
                    or v12:FindFirstChild("[Shovel]")
                    or v12:FindFirstChild("[SledgeHammer]")
                    or v12:FindFirstChild("[StopSign]")
                    or v12:FindFirstChild("[Katana]")
                then
                    MainScreenGui.ChargeButton.Visible = true
                else
                    MainScreenGui.ChargeButton.Visible = false
                end

                if v12:FindFirstChild("[Taser]") then
                    MainScreenGui.TaseButton.Visible = true
                else
                    MainScreenGui.TaseButton.Visible = false
                end
            end

            if _G.Snowing and _G.Reduce_Lag ~= true then
                if _G.SnowingDebug == nil then
                    _G.SnowingDebug = tick()
                end

                local v677 = _G.SnowBlock

                if v677 == nil then
                    v677 = ReplicatedStorage.SnowBlock:Clone()
                    v677.Parent = workspace.Ignored
                    _G.SnowBlock = v677
                end

                v677.CFrame = CFrame.new(CurrentCamera.CFrame.p) + Vector3.new(0, 10, 0) + CurrentCamera.CFrame.lookVector * Vector3.new(3, 0, 3)

                if tick() - _G.SnowingDebug > 0.8 then
                    local P_1 = CurrentCamera.CFrame.p
                    local v680 = workspace:FindPartOnRayWithWhitelist(
                        Ray.new(Vector3.new(P_1.x, 250, P_1.z), (Vector3.new(0, P_1.y - 250, 0))),
                        { workspace.MAP }
                    )

                    if v680 then
                        if v680.Material ~= Enum.Material.Grass then
                            v677.ParticleEmitter.Enabled = false
                            game.Lighting.SnowBlur.Enabled = false
                        else
                            game.Lighting.SnowBlur.Enabled = true
                            v677.ParticleEmitter.Enabled = true
                        end
                    else
                        game.Lighting.SnowBlur.Enabled = true
                        v677.ParticleEmitter.Enabled = true
                    end

                    _G.SnowingDebug = tick()
                end
            end

            if game:GetService("ReplicatedStorage").BattleRoyale.Value then
                if workspace.Ignored.Siren.Radius:FindFirstChild("STORM_PART") then
                    local v682 = workspace.Ignored.Siren.Radius.STORM_PART.POISON_STORM.Size.x * 0.5
                    local Position_16 = workspace.Ignored.Siren.Radius.STORM_PART.POISON_STORM.Position

                    if v682 <= (Vector3.new(
                        CurrentCamera.CFrame.x,
                        Position_16.y,
                        CurrentCamera.CFrame.z
                    ) - Position_16).magnitude then
                        if MainScreenGui:FindFirstChild("ZONE_FF") == nil then
                            local Frame_4 = Instance.new("Frame")
                            Frame_4.Name = "ZONE_FF"
                            Frame_4.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                            Frame_4.BackgroundTransparency = 0.5
                            Frame_4.Size = UDim2.new(1, 0, 1, 50)
                            Frame_4.Position = UDim2.new(0, 0, 0, -50)
                            Frame_4.Parent = MainScreenGui
                        end
                    elseif MainScreenGui:FindFirstChild("ZONE_FF") then
                        MainScreenGui.ZONE_FF:Destroy()
                    end

                    if v682 <= (Vector3.new(
                        v12.LowerTorso.Position.x,
                        Position_16.y,
                        v12.LowerTorso.Position.z
                    ) - Position_16).magnitude then
                        MainRemoteEvent:FireServer("TakePoisonDamage")
                    end
                end

                local BattleRoyaleStarted_1 = MainScreenGui:FindFirstChild("BattleRoyaleStarted")
                local BattleRoyaleAlives = MainScreenGui:FindFirstChild("BattleRoyaleAlives")
                local BattleRoyale_6 = game:GetService("ReplicatedStorage"):FindFirstChild(
                    "BattleRoyale"
                )
                local v683 = BattleRoyale_6

                if v683 then
                    v683 = BattleRoyale_6:FindFirstChild("LeftPlayers") or BattleRoyale_6:FindFirstChild(
                        "Alive"
                    )
                end

                if BattleRoyaleStarted_1 and BattleRoyaleStarted_1:FindFirstChild("PlayersLeft") and v683 then
                    BattleRoyaleStarted_1.PlayersLeft.Text = tostring(v683.Value)
                elseif BattleRoyaleAlives and BattleRoyaleAlives:FindFirstChild("TextLabel") and v683 then
                    BattleRoyaleAlives.TextLabel.Text = "WAITING"
                end

                if
                    workspace.Ignored:FindFirstChild("HELICOPTER1")
                    and workspace.Ignored:FindFirstChild("HELICOPTER2")
                then
                    CurrentCamera.CameraType = Enum.CameraType.Custom

                    if randomValue == 1 then
                        CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER1.PrimaryPart

                        return
                    end

                    CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER2.PrimaryPart

                    return
                end

                if BodyEffects.Dead.Value == false then
                    CurrentCamera.CameraSubject = v12:FindFirstChildOfClass("Humanoid")

                    return
                end

                if BattleRoyaleStarted_1 and #players > 0 then
                    v683 = BattleRoyaleStarted_1:FindFirstChild("Next")
                    local Back = BattleRoyaleStarted_1:FindFirstChild("Back")
                    local Spectate = BattleRoyaleStarted_1:FindFirstChild("Spectate")

                    if v683 then
                        v683.Visible = true
                    end

                    if Back then
                        Back.Visible = true
                    end

                    if Spectate then
                        Spectate.Visible = true
                    end

                    local v685 = players[0 % #players + 1]

                    if v685 and v685.Character then
                        CurrentCamera.CameraSubject = v685.Character:FindFirstChildOfClass(
                            "Humanoid"
                        )

                        if Spectate then
                            Spectate.Text = v685.Name
                        end
                    end
                end
            end
        end))
    end
    v5(MainScreenGui.BattleRoyaleFFA.Next.MouseButton1Click:connect(function() -- line: 2864
        -- upvalues:
        --  [1] v639 (ref)

        v639 += 1
    end))
    v5(MainScreenGui.BattleRoyaleFFA.Back.MouseButton1Click:connect(function() -- line: 2867
        -- upvalues:
        --  [1] v639 (ref)

        v639 -= 1
    end))
    v5(MainScreenGui.BattleRoyaleAlives.Next.MouseButton1Click:connect(function() -- line: 2870
        -- upvalues:
        --  [1] v639 (ref)

        v639 += 1
    end))
    v5(MainScreenGui.BattleRoyaleAlives.Back.MouseButton1Click:connect(function() -- line: 2873
        -- upvalues:
        --  [1] v639 (ref)

        v639 -= 1
    end))
    v5(BodyEffects.ChildAdded:connect(function(child_26: Instance) -- line: 2877
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] v5 (ref)
        --  [3] v12 (copy)

        if
            child_26.Name == "CharCam"
            and child_26.Value ~= nil
            and child_26.Value:findFirstChild("Humanoid")
        then
            CurrentCamera.CameraSubject = child_26.Value.Humanoid
            v5(child_26.Value.Changed:connect(function() -- line: 2880
                -- upvalues:
                --  [1] child_26 (copy)
                --  [2] CurrentCamera (ref)
                --  [3] v12 (ref)

                if child_26.Value.Parent == nil then
                    child_26:Destroy()
                    CurrentCamera.CameraSubject = v12.Humanoid
                end
            end))
        end
    end))
    v5(BodyEffects.ChildRemoved:connect(function(child_27: Instance) -- line: 2889
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] v12 (copy)

        if child_27.Name == "CharCam" then
            CurrentCamera.CameraSubject = v12.Humanoid
        end
    end))
    do
        local v688 = false
        v5(MainScreenGui.ChargeButton.Activated:connect(function() -- line: 2896
            -- upvalues:
            --  [1] v688 (ref)
            --  [2] MainRemoteEvent (copy)

            if v688 == false then
                v688 = true
                MainRemoteEvent:FireServer("ChargeButton")
                wait(0.5)
                v688 = false
            end
        end))
        v5(MainScreenGui.ShootButton.Activated:connect(function() -- line: 2905
            -- upvalues:
            --  [1] v688 (ref)
            --  [2] MainRemoteEvent (copy)

            if v688 == false then
                v688 = true
                MainRemoteEvent:FireServer("ShootButton")
                wait()
                v688 = false
            end
        end))
    end
    local Crew_1 = MainScreenGui.Crew.BottomLeft.Frame.Crew
    local CloseJoin = MainScreenGui.Crew.CrewJoin.CloseJoin
    closeTop25Button = MainScreenGui.Crew.Top50.CloseButton
    local Image = MainScreenGui.Crew.ImageLabel.Image
    do
        local CrewJoin = MainScreenGui.Crew.CrewJoin
        local Current = MainScreenGui.Crew.Current
        local CloseCurrent = MainScreenGui.Crew.Current.CloseCurrent
        local LeaveCrew = MainScreenGui.Crew.Current.LeaveCrew

        function openCrewUI() -- line: 2922
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer_3 (copy)
            --  [3] CrewJoin (copy)
            --  [4] Current (copy)

            if MainModule_m.CheckInCrew(LocalPlayer_3) then
                updateCrewStuff()
                CrewJoin.Visible = false
                Current.Visible = true
                Current.Parent.TopButton.Visible = true
                Current.Parent.CurrentButton.Visible = true
                CrewJoin.Parent.Top50.Visible = false

                return
            end

            CrewJoin.Visible = true
            Current.Visible = false
            Current.Parent.TopButton.Visible = false
            Current.Parent.CurrentButton.Visible = false
            CrewJoin.Parent.Top50.Visible = false
        end

        function closeCrewUI() -- line: 2938
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)

            CrewJoin.Visible = false
            Current.Visible = false
            Current.Parent.TopButton.Visible = false
            Current.Parent.CurrentButton.Visible = false
            CrewJoin.Parent.Top50.Visible = false
        end

        function updateCrewStuff() -- line: 2945
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)
            --  [3] MainModule_m (copy)
            --  [4] LocalPlayer_3 (copy)
            --  [5] Image (copy)

            CrewJoin.Visible = false
            Current.Visible = false
            Current.Parent.TopButton.Visible = false
            Current.Parent.CurrentButton.Visible = false
            local ScrollingFrame = Current.ScrollingFrame

            for _, child_10 in ipairs(ScrollingFrame:GetChildren()) do
                if child_10:IsA("Frame") then
                    child_10:Destroy()
                end
            end

            for _, val_26 in ipairs(game:GetService("Players"):GetPlayers()) do
                pcall(function() -- line: 2957
                    -- upvalues:
                    --  [1] MainModule_m (ref)
                    --  [2] LocalPlayer_3 (ref)
                    --  [3] val_26 (copy)
                    --  [4] Current (ref)
                    --  [5] ScrollingFrame (copy)

                    if MainModule_m.CheckTeam(LocalPlayer_3, val_26, true) then
                        local v691 = Current.TemplateHolder:Clone()
                        v691.Visible = true
                        local Template = v691.Template
                        Template.Visible = true
                        Template.PlrName.Text = val_26.Name
                        Template.Icon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_26.UserId .. "&w=150&h=150"
                        v691.Parent = ScrollingFrame
                    end
                end)
            end

            local v692 = MainModule_m.GetGroupInfo(LocalPlayer_3)

            if v692 then
                Current.GroupIcon.Image = v692.EmblemUrl
                Current.Frame.GroupID.Text = tostring(v692.Id)
                Current.Frame.GroupName.Text = v692.Name

                return
            end

            Current.GroupIcon.Image = Image
            Current.Frame.GroupID.Text = ""
            Current.Frame.GroupName.Text = ""
        end

        local v693 = MainModule_m.GetGroupInfo(LocalPlayer_3)

        if v693 then
            Current.GroupIcon.Image = v693.EmblemUrl
            Current.Frame.GroupID.Text = tostring(v693.Id)
            Current.Frame.GroupName.Text = v693.Name
        else
            Current.GroupIcon.Image = Image
            Current.Frame.GroupID.Text = ""
            Current.Frame.GroupName.Text = ""
        end

        v5(Crew_1.MouseButton1Click:Connect(function() -- line: 2994
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)

            closeCrewUI()
            LocalPlayer_3:SetAttribute(
                "CrewWindowOpen",
                not LocalPlayer_3:GetAttribute("CrewWindowOpen")
            )
        end))
        v5(Current.Parent.TopButton.MouseButton1Click:Connect(function() -- line: 2998
            -- upvalues:
            --  [1] Current (copy)
            --  [2] CrewJoin (copy)

            Current.Visible = false
            CrewJoin.Parent.Top50.Visible = true
        end))
        v5(Current.Parent.CurrentButton.MouseButton1Click:Connect(function() -- line: 3002
            -- upvalues:
            --  [1] Current (copy)
            --  [2] CrewJoin (copy)

            Current.Visible = true
            CrewJoin.Parent.Top50.Visible = false
        end))
        v5(CloseJoin.MouseButton1Click:Connect(function() -- line: 3006
            closeCrewUI()
        end))
        v5(closeTop25Button.MouseButton1Click:Connect(function() -- line: 3009
            closeCrewUI()
        end))
        v5(CloseCurrent.MouseButton1Click:Connect(function() -- line: 3012
            closeCrewUI()
        end))
        v5(LeaveCrew.MouseButton1Click:Connect(function() -- line: 3015
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer_3 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] Current (copy)
            --  [5] Image (copy)
            --  [6] CrewJoin (copy)

            if MainModule_m.CheckInCrew(LocalPlayer_3) then
                MainRemoteEvent:FireServer("LeaveCrew")
                Current.GroupIcon.Image = Image
                Current.Frame.GroupID.Text = ""
                Current.Frame.GroupName.Text = ""
                closeCrewUI()
                CrewJoin.Visible = true
            end
        end))
        v5(CrewJoin.TypeHolder.TextBox.FocusLost:Connect(function(arg119) -- line: 3025
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer_3 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] CrewJoin (copy)

            if arg119 and not MainModule_m.CheckInCrew(LocalPlayer_3) then
                MainRemoteEvent:FireServer("JoinCrew", CrewJoin.TypeHolder.TextBox.Text)
            end
        end))

        local function v924() -- line: 3030
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] LocalPlayer_3 (copy)
            --  [3] v5 (ref)
            --  [4] MainRemoteEvent (copy)

            local ScrollingFrame_1 = CrewJoin.ScrollingFrame
            local Template_1 = ScrollingFrame_1.Template
            Template_1.Visible = false

            for _, child_11 in ipairs(ScrollingFrame_1:GetChildren()) do
                if child_11:IsA("Frame") and child_11 ~= Template_1 then
                    child_11:Destroy()
                end
            end

            local Success_4, Result_4 = pcall(function() -- line: 3039
                -- upvalues:
                --  [1] LocalPlayer_3 (ref)

                return game:GetService("GroupService"):GetGroupsAsync(LocalPlayer_3.UserId)
            end)

            if Success_4 and Result_4 then
                for _, val_27 in ipairs(Result_4) do
                    local v696 = Template_1:Clone()
                    v696.Parent = ScrollingFrame_1
                    v696.Visible = true
                    v696.GroupIcon.Image = "rbxthumb://type=GroupIcon&id=" .. val_27.Id .. "&w=150&h=150"
                    v696.GroupName.Text = val_27.Name
                    v696.ID.Text = tostring(val_27.Id)
                    v5(v696.ImageButton.MouseButton1Click:Connect(function() -- line: 3052
                        -- upvalues:
                        --  [1] MainRemoteEvent (ref)
                        --  [2] val_27 (copy)

                        MainRemoteEvent:FireServer("JoinCrew", val_27.Id)
                    end))
                end
            end
        end

        local ScrollingFrame_2 = MainScreenGui.Crew.Top50.ScrollingFrame
        local Template_2 = ScrollingFrame_2.Template

        local function v1160() -- line: 3061
            -- upvalues:
            --  [1] ScrollingFrame_2 (copy)
            --  [2] Template_2 (copy)

            for _, child_12 in ipairs(ScrollingFrame_2:GetChildren()) do
                if child_12:IsA("Frame") and child_12.Name == Template_2.Name and child_12 ~= Template_2 then
                    child_12:Destroy()
                end
            end
        end

        local function v1161() -- line: 3068
            -- upvalues:
            --  [1] ReplicatedStorage (copy)

            local MainRemoteFunction = ReplicatedStorage.MainRemotes:FindFirstChild(
                "MainRemoteFunction"
            )

            if not MainRemoteFunction then
                return nil
            end

            local v700 = nil
            local Success_5, Result_5 = pcall(function() -- line: 3074
                -- upvalues:
                --  [1] v700 (ref)
                --  [2] MainRemoteFunction (copy)

                v700 = MainRemoteFunction:InvokeServer("GetCrewTopLeaderboard")
            end)

            if not Success_5 then
                warn("Error invoking MainRemoteFunction: " .. tostring(Result_5))

                return nil
            end

            if typeof(v700) ~= "table" then
                warn("MainRemoteFunction did not return a table. Received:", (typeof(v700)))

                return nil
            end

            return v700
        end

        local function GetDaysRemainingInMonth() -- line: 3088
            local date = os.date("*t")

            return os.date("%d", os.time({ year = date.year, month = date.month + 1, day = 0 })) - date.day
        end

        local function v1164() -- line: 3098
            -- upvalues:
            --  [1] v1160 (copy)
            --  [2] v1161 (copy)
            --  [3] v1164 (copy)
            --  [4] GetDaysRemainingInMonth (copy)
            --  [5] MainScreenGui (copy)
            --  [6] Template_2 (copy)
            --  [7] ScrollingFrame_2 (copy)

            v1160()
            local v703 = v1161()

            if not v703 then
                task.delay(1, v1164)

                return
            end

            local v704 = GetDaysRemainingInMonth()

            if v704 ~= nil then
                local DaysTillResetLabel = MainScreenGui.Crew.Top50:FindFirstChild(
                    "DaysTillResetLabel"
                )

                if DaysTillResetLabel and DaysTillResetLabel:IsA("TextLabel") then
                    DaysTillResetLabel.Text = "Days till reset: " .. tostring(v704)
                else
                    warn("DaysTillResetLabel not found or is not a TextLabel.")
                end
            end

            for _, val_28 in ipairs(v703) do
                local v705 = val_28[1]
                local v706 = val_28[3]
                local v707 = val_28[2]
                local v708 = Template_2:Clone()
                v708.Visible = true

                if v708:FindFirstChild("GroupId") and v708.GroupId:IsA("TextLabel") then
                    v708.GroupId.Text = tostring(v705)
                end

                if v708:FindFirstChild("Amount") and v708.Amount:IsA("TextLabel") then
                    v708.Amount.Text = tostring(v707)
                end

                task.spawn(function() -- line: 3127
                    -- upvalues:
                    --  [1] v705 (copy)
                    --  [2] v708 (copy)

                    local Success_6, Result_6 = pcall(function() -- line: 3128
                        -- upvalues:
                        --  [1] v705 (ref)

                        return game:GetService("GroupService"):GetGroupInfoAsync(v705)
                    end)

                    if Success_6 and Result_6 then
                        if v708:FindFirstChild("GroupIcon") and v708.GroupIcon:IsA("ImageLabel") then
                            v708.GroupIcon.Image = "rbxthumb://type=GroupIcon&id=" .. v705 .. "&w=150&h=150"
                        end

                        if v708:FindFirstChild("GroupName") and v708.GroupName:IsA("TextLabel") then
                            v708.GroupName.Text = Result_6.Name
                        end
                    end
                end)

                if v706 == 1 and v708:FindFirstChild("1") and v708["1"]:IsA("Frame") then
                    v708["1"].Visible = true
                elseif v706 == 2 and v708:FindFirstChild("2") and v708["2"]:IsA("Frame") then
                    v708["2"].Visible = true
                elseif v706 == 3 and v708:FindFirstChild("3") and v708["3"]:IsA("Frame") then
                    v708["3"].Visible = true
                end

                v708.LayoutOrder = v706
                v708.Parent = ScrollingFrame_2
            end
        end

        task.delay(2, function() -- line: 3154
            -- upvalues:
            --  [1] v1164 (copy)

            v1164()
            task.spawn(function() -- line: 3156
                -- upvalues:
                --  [1] v1164 (ref)

                while true do
                    if not wait(60) then
                        break
                    end

                    v1164()
                end
            end)
        end)
        v5(CrewJoin.Refresh.MouseButton1Click:Connect(v924))
        v924()
    end
    v5(MainRemoteEvent.OnClientEvent:Connect(function(arguments) -- line: 3165
        if arguments == "updateCrewStuff" then
            updateCrewStuff()
        end
    end))
    MainScreenGui:WaitForChild("AnimationPack")
    MainScreenGui.AnimationPack.Visible = true
    v5(MainScreenGui.AnimationPack.Activated:Connect(function() -- line: 3172
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.AnimationPack.ScrollingFrame.Visible = true
        MainScreenGui.AnimationPack.CloseButton.Visible = true
        MainScreenGui.AnimationPlusPack.Position = UDim2.new(-1, 0, 0.5, 12)
    end))
    v5(MainScreenGui.AnimationPack.CloseButton.Activated:Connect(function() -- line: 3177
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.AnimationPack.ScrollingFrame.Visible = false
        MainScreenGui.AnimationPack.CloseButton.Visible = false
        MainScreenGui.AnimationPlusPack.Position = UDim2.new(0, 0, 0.5, 12)
    end))
    AnimationPackDebounce = false

    for _, child_13 in pairs(MainScreenGui.AnimationPack.ScrollingFrame:GetChildren()) do
        if child_13:IsA("TextButton") then
            v5(child_13.Activated:connect(function() -- line: 3186
                -- upvalues:
                --  [1] MainRemoteEvent (copy)
                --  [2] child_13 (copy)

                if AnimationPackDebounce == false then
                    AnimationPackDebounce = true
                    MainRemoteEvent:FireServer("AnimationPack", child_13.Text)
                    wait(0.2)
                    AnimationPackDebounce = false
                end
            end))
        end
    end

    MainScreenGui:WaitForChild("AnimationPlusPack")
    MainScreenGui.AnimationPlusPack.Visible = true
    v5(MainScreenGui.AnimationPlusPack.Activated:connect(function() -- line: 3198
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = true
        MainScreenGui.AnimationPlusPack.CloseButton.Visible = true
        MainScreenGui.AnimationPack.Position = UDim2.new(-1, 0, 0.5, -12)
    end))
    v5(MainScreenGui.AnimationPlusPack.CloseButton.Activated:connect(function() -- line: 3203
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = false
        MainScreenGui.AnimationPlusPack.CloseButton.Visible = false
        MainScreenGui.AnimationPack.Position = UDim2.new(0, 0, 0.5, -12)
    end))
    AnimationPackDebounce = false

    for _, child_14 in pairs(MainScreenGui.AnimationPlusPack.ScrollingFrame:GetChildren()) do
        if child_14:IsA("TextButton") then
            v5(child_14.Activated:connect(function() -- line: 3212
                -- upvalues:
                --  [1] MainRemoteEvent (copy)
                --  [2] child_14 (copy)

                if AnimationPackDebounce == false then
                    AnimationPackDebounce = true
                    MainRemoteEvent:FireServer("AnimationPlusPack", child_14.Text)
                    wait(0.2)
                    AnimationPackDebounce = false
                end
            end))
        end
    end

    do
        local FOV = game.ReplicatedStorage.MainRemotes.FOV

        if _G.CameraFOV and tonumber(_G.CameraFOV) then
            CurrentCamera.FieldOfView = _G.CameraFOV
        end

        v5(FOV.OnClientEvent:Connect(function(arguments_1) -- line: 3229
            -- upvalues:
            --  [1] CurrentCamera (copy)

            if tonumber(arguments_1) then
                _G.CameraFOV = arguments_1
                CurrentCamera.FieldOfView = arguments_1
            end
        end))
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FOV.TextButton.Activated:connect(function() -- line: 3235
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] CurrentCamera (copy)
            --  [3] FOV (copy)

            local Text = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FOV.IDBox.Text

            if Text and tonumber(Text) then
                local clampedValue_3 = math.clamp(tonumber(Text), 70, 120)
                CurrentCamera.FieldOfView = clampedValue_3
                _G.CameraFOV = clampedValue_3
                FOV:FireServer(clampedValue_3)
                _G.Notification(" Fov Set To: " .. Text)
            end
        end))
    end
    pcall(function() -- line: 3247
        -- upvalues:
        --  [1] MainScreenGui (copy)

        for _, child_15 in pairs(workspace.Players:GetChildren()) do
            if child_15.LowerTorso:FindFirstChild("BOOMBOXSOUND") then
                child_15.LowerTorso.BOOMBOXSOUND.Volume = 0.5
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.BoomBox.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.BoomBox.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        end
    end)
    do
        local v713 = false
        v5(workspace.Players.DescendantAdded:Connect(function(descendant_9: Instance) -- line: 3258
            -- upvalues:
            --  [1] v713 (ref)
            --  [2] v12 (copy)

            if
                v713 == true
                and descendant_9
                and descendant_9:IsA("Sound")
                and descendant_9.Name == "BOOMBOXSOUND"
                and not descendant_9:IsDescendantOf(v12)
            then
                descendant_9.Volume = 0
            end
        end))
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.BoomBox.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 3264
                -- upvalues:
                --  [1] v713 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)
                --  [4] v12 (copy)

                v713 = not v713
                MainRemoteEvent:FireServer("ChangeSettings", "MuteBoombox", v713)

                if v713 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.BoomBox.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.BoomBox.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )
                else
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.BoomBox.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.BoomBox.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                end

                if v713 == true then
                    for _, val_29 in pairs(workspace.Players:GetChildren()) do
                        pcall(function() -- line: 3278
                            -- upvalues:
                            --  [1] val_29 (copy)
                            --  [2] v12 (ref)

                            if val_29.LowerTorso:FindFirstChild("BOOMBOXSOUND") and val_29 ~= v12 then
                                val_29.LowerTorso.BOOMBOXSOUND.Volume = 0
                            end
                        end)
                    end

                    return
                end

                for _, val_30 in pairs(workspace.Players:GetChildren()) do
                    pcall(function() -- line: 3286
                        -- upvalues:
                        --  [1] val_30 (copy)
                        --  [2] v12 (ref)

                        if val_30.LowerTorso:FindFirstChild("BOOMBOXSOUND") and val_30 ~= v12 then
                            val_30.LowerTorso.BOOMBOXSOUND.Volume = 0.5
                        end
                    end)
                end
            end
        ))
        local _ = {}
        local Switch_6 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FPSBoost.SwitchFrame.Switch
        local v716 = false
        local v717 = false
        local t_50 = {}
        local v718 = nil
        local v719 = 0

        _ = function(arg123) --[[ setFPSVisual ]] -- line: 3306
            -- upvalues:
            --  [1] setToggle (copy)
            --  [2] Switch_6 (copy)

            setToggle(Switch_6, arg123)
        end

        local v720 = nil

        local function applyFPSBoost() -- line: 3311
            -- upvalues:
            --  [1] v720 (ref)
            --  [2] v718 (ref)
            --  [3] v5 (ref)
            --  [4] v716 (ref)
            --  [5] t_50 (ref)
            --  [6] v719 (ref)

            pcall(function() -- line: 3312
                -- upvalues:
                --  [1] v720 (ref)

                if not v720 then
                    local t_51 = {
                        GlobalShadows = game.Lighting.GlobalShadows,
                        FogEnd = game.Lighting.FogEnd
                    }
                    v720 = t_51
                end

                game.Lighting.GlobalShadows = false
                game.Lighting.FogEnd = 9999999827968
            end)

            if not v718 then
                v718 = v5(workspace.DescendantAdded:Connect(function(descendant: Instance) -- line: 3320
                    -- upvalues:
                    --  [1] v716 (ref)
                    --  [2] t_50 (ref)

                    if v716 and descendant:IsA("ParticleEmitter") and descendant.Enabled then
                        descendant.Enabled = false
                        table.insert(t_50, descendant)
                    end
                end))
            end

            v719 += 1
            local v722 = v719
            task.spawn(function() -- line: 3329
                -- upvalues:
                --  [1] v722 (copy)
                --  [2] v719 (ref)
                --  [3] v716 (ref)
                --  [4] t_50 (ref)

                for key_43, val_31 in ipairs((workspace:GetDescendants())) do
                    if v722 ~= v719 or not v716 then
                        return
                    end

                    if val_31:IsA("ParticleEmitter") and val_31.Enabled and val_31.Parent then
                        val_31.Enabled = false
                        table.insert(t_50, val_31)
                    end

                    if key_43 % 1000 == 0 then
                        task.wait()
                    end
                end
            end)
        end

        local function revertFPSBoost() -- line: 3346
            -- upvalues:
            --  [1] v720 (ref)
            --  [2] t_50 (ref)
            --  [3] v718 (ref)

            pcall(function() -- line: 3347
                -- upvalues:
                --  [1] v720 (ref)

                local v723 = v720 or { GlobalShadows = false, FogEnd = 500 }
                v720 = nil
                game.Lighting.GlobalShadows = v723.GlobalShadows
                game.Lighting.FogEnd = v723.FogEnd
            end)

            for _, val_32 in ipairs(t_50) do
                if val_32 and val_32.Parent then
                    val_32.Enabled = true
                end
            end

            t_50 = {}

            if v718 then
                v718:Disconnect()
                v718 = nil
            end
        end

        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FPSBoost.SwitchFrame.TextButton.MouseButton1Click:Connect(
            function() -- line: 3365
                -- upvalues:
                --  [1] v717 (ref)
                --  [2] v716 (ref)
                --  [3] setToggle (copy)
                --  [4] Switch_6 (copy)
                --  [5] applyFPSBoost (copy)
                --  [6] revertFPSBoost (copy)
                --  [7] LocalPlayer_4 (copy)
                --  [8] MainRemoteEvent (copy)

                if v717 then
                    return
                end

                v717 = true
                v716 = not v716
                setToggle(Switch_6, v716)

                if v716 then
                    applyFPSBoost()
                else
                    revertFPSBoost()

                    if LocalPlayer_4:GetAttribute("AutoFPSBoost") then
                        LocalPlayer_4:SetAttribute("AutoPerfOptOut", true)
                    end
                end

                MainRemoteEvent:FireServer("ChangeSettings", "FPSBoost", v716)
                task.wait(0.15)
                v717 = false
            end
        ))
        task.spawn(function() -- line: 3381
            -- upvalues:
            --  [1] LocalPlayer_4 (copy)
            --  [2] v716 (ref)
            --  [3] setToggle (copy)
            --  [4] Switch_6 (copy)
            --  [5] applyFPSBoost (copy)

            local FPSBoost = LocalPlayer_4.DataFolder.Information:WaitForChild("FPSBoost", 10)

            if FPSBoost then
                if FPSBoost.Value == true then
                    if not v716 then
                        v716 = true
                        setToggle(Switch_6, true)
                        applyFPSBoost()

                        return
                    end
                else
                    setToggle(Switch_6, v716)
                end

                return
            end

            setToggle(Switch_6, v716)
        end)

        local function autoFPSBoost() -- line: 3395
            -- upvalues:
            --  [1] LocalPlayer_4 (copy)
            --  [2] v716 (ref)
            --  [3] setToggle (copy)
            --  [4] Switch_6 (copy)
            --  [5] applyFPSBoost (copy)

            if
                LocalPlayer_4:GetAttribute("AutoFPSBoost") == true
                and LocalPlayer_4:GetAttribute("AutoPerfOptOut") ~= true
                and not v716
            then
                v716 = true
                setToggle(Switch_6, true)
                applyFPSBoost()
            end
        end

        v5(LocalPlayer_4:GetAttributeChangedSignal("AutoFPSBoost"):Connect(autoFPSBoost))
        task.defer(autoFPSBoost)
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.NextPage.TextButton.MouseButton1Click:Connect(
            function() -- line: 3406
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Visible = false
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Visible = true
            end
        ))
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.GoBack.TextButton.MouseButton1Click:Connect(
            function() -- line: 3411
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Visible = true
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List2.Visible = false
            end
        ))
        local v726 = false
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 3418
                -- upvalues:
                --  [1] v726 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] TweenService (copy)
                --  [4] MainScreenGui (copy)

                v726 = not v726
                MainRemoteEvent:FireServer("ChangeSettings", "Headless", v726)

                if v726 then
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    local v728 = TweenService
                    local UIStroke_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke
                    v728:Create(
                        UIStroke_2,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()
                    _G.Notification("Headless is now applied! (requires reset.)")

                    return
                end

                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                local v731 = TweenService
                local UIStroke_3 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke
                v731:Create(
                    UIStroke_3,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
                _G.Notification("Headless is now disabled! (requires reset.)")
            end
        ))
        local v733 = false
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 3449
                -- upvalues:
                --  [1] v733 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] TweenService (copy)
                --  [4] MainScreenGui (copy)

                v733 = not v733
                MainRemoteEvent:FireServer("ChangeSettings", "Korblox", v733)

                if v733 then
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    local v735 = TweenService
                    local UIStroke_4 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke
                    v735:Create(
                        UIStroke_4,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()
                    _G.Notification("Korblox is now applied!")

                    return
                end

                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                local v738 = TweenService
                local UIStroke_5 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke
                v738:Create(
                    UIStroke_5,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
                _G.Notification("Korblox is now disabled!")
            end
        ))
        local v740 = false
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Zombie.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 3480
                -- upvalues:
                --  [1] v740 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v740 = not v740
                MainRemoteEvent:FireServer("ChangeSettings", "ZombieAnim", v740)

                if v740 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Zombie.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Zombie.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Zombie.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Zombie.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        ))
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Skybox.Open.Activated:Connect(function() -- line: 3493
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.Crew.Settings.Visible = false
            MainScreenGui.EditSkybox.Visible = true
        end))
        local Stomps = LocalPlayer_4.DataFolder.Information.Stomps
        local StompCount = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Stomps.StompCount
        StompCount.Text = tostring(Stomps.Value)
        autoFPSBoost = Stomps:GetPropertyChangedSignal("Value")
        v5(autoFPSBoost:Connect(function() -- line: 3501
            -- upvalues:
            --  [1] StompCount (copy)
            --  [2] Stomps (copy)

            StompCount.Text = tostring(Stomps.Value)
        end))
        v5(MainScreenGui.EditSkybox.Frame.CloseButton.Activated:Connect(function() -- line: 3505
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.EditSkybox.Visible = false
            MainScreenGui.Crew.Settings.Visible = true
        end))

        _ = function(s1: string) --[[ SwapSky ]] -- line: 3509
            -- upvalues:
            --  [1] Lighting (copy)
            --  [2] ReplicatedStorage (copy)

            local Sky = Lighting:FindFirstChildOfClass("Sky")
            ReplicatedStorage.MapSkybox:FindFirstChild(s1):Clone().Parent = Lighting
            Sky:Destroy()
        end

        for _, child_16 in ipairs(MainScreenGui.EditSkybox.Frame.InnerFrame.List:GetChildren()) do
            if child_16:IsA("Frame") then
                v5(child_16.Apply.Activated:Connect(function() -- line: 3517
                    -- upvalues:
                    --  [1] child_16 (copy)
                    --  [2] Lighting (copy)
                    --  [3] ReplicatedStorage (copy)

                    local Text_1 = child_16.TextLabel.Text
                    local Sky_1 = Lighting:FindFirstChildOfClass("Sky")
                    ReplicatedStorage.MapSkybox:FindFirstChild(Text_1):Clone().Parent = Lighting
                    Sky_1:Destroy()
                    require(ReplicatedStorage:WaitForChild("SettingsMemoryClient")).Set(
                        "Skybox",
                        child_16.TextLabel.Text
                    )
                end))
            end
        end

        v5(MainScreenGui.EditSkybox.Frame.Reset.Activated:Connect(function() -- line: 3523
            -- upvalues:
            --  [1] Lighting (copy)
            --  [2] ReplicatedStorage (copy)

            local Sky_2 = Lighting:FindFirstChildOfClass("Sky")
            ReplicatedStorage.MapSkybox:FindFirstChild("Original"):Clone().Parent = Lighting
            Sky_2:Destroy()
            require(ReplicatedStorage:WaitForChild("SettingsMemoryClient")).Set(
                "Skybox",
                "Original"
            )
        end))

        for _, val_33 in pairs(MainScreenGui.Crew.BottomLeft.Frame:GetChildren()) do
            if val_33.Name ~= val_33:IsA("ImageButton") and not val_33:IsA("UIListLayout") then
                val_33.ImageTransparency = 1
                local ImageLabel_2 = Instance.new("ImageLabel")
                ImageLabel_2.BackgroundTransparency = 1
                ImageLabel_2.Image = val_33.Image
                ImageLabel_2.Size = UDim2.new(1, 0, 1, 0)
                ImageLabel_2.Parent = val_33
                local v748 = false
                v5(val_33.MouseEnter:Connect(function() -- line: 3538
                    -- upvalues:
                    --  [1] v748 (ref)
                    --  [2] ImageLabel_2 (copy)

                    if not v748 then
                        v748 = true
                        game:GetService("TweenService"):Create(
                            ImageLabel_2,
                            TweenInfo.new(0.25),
                            { Position = UDim2.new(0, 0, -0.25, 0) }
                        ):Play()
                    end
                end))
                v5(val_33.MouseLeave:Connect(function() -- line: 3546
                    -- upvalues:
                    --  [1] v748 (ref)
                    --  [2] ImageLabel_2 (copy)

                    if v748 then
                        v748 = false
                        game:GetService("TweenService"):Create(
                            ImageLabel_2,
                            TweenInfo.new(0.25),
                            { Position = UDim2.new(0, 0, 0, 0) }
                        ):Play()
                    end
                end))
            end
        end

        function findMatchingAsset(arg125) -- line: 3557
            -- upvalues:
            --  [1] MarketplaceService (copy)
            --  [2] MainScreenGui (copy)

            local v751 = arg125
            local v752 = nil
            pcall(function() -- line: 3561
                -- upvalues:
                --  [1] v752 (ref)
                --  [2] MarketplaceService (ref)
                --  [3] v751 (ref)

                v752 = MarketplaceService:GetProductInfo(v751)
            end)

            if not v752 then
                return false
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6646175684"
            local v754 = v752
            local v756

            while true do
                if not (arg125 - v751 < 300) then
                    break
                end

                v756 = nil
                pcall(function() -- line: 3575
                    -- upvalues:
                    --  [1] v756 (ref)
                    --  [2] MarketplaceService (ref)
                    --  [3] v751 (ref)

                    v756 = MarketplaceService:GetProductInfo(v751)
                end)

                if v756 and v756.AssetTypeId == 1 and v754.Creator.Id == v756.Creator.Id then
                    return v751
                end

                v751 -= 1

                if (arg125 - v751) % 25 == 0 then
                    task.wait()
                end

                if (arg125 - v751) % 2 == 0 then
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

        local v758 = false
        local v759 = nil
        local v760 = nil

        function getCrosshairId() -- line: 3603
            -- upvalues:
            --  [1] v760 (ref)

            return (tonumber(v760))
        end

        local function applyCrosshairIcon(arg126) -- line: 3608
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v759 (ref)
            --  [3] v760 (ref)
            --  [4] MainRemoteEvent (copy)

            local Success_7, Result_7 = pcall(function() -- line: 3609
                -- upvalues:
                --  [1] MainScreenGui (ref)

                return MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon
            end)
            local Success_8, Result_8 = pcall(function() -- line: 3613
                -- upvalues:
                --  [1] MainScreenGui (ref)

                return MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox
            end)

            if Success_7 and Result_7 then
                Result_7.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
            end

            if not arg126 or not tonumber(arg126) then
                if Success_8 and Result_8 then
                    Result_8.Text = "Enter a valid Image-ID"
                end

                v759 = nil
                v760 = ""

                if Success_7 and Result_7 then
                    Result_7.Image = "rbxassetid://117755916479963"
                end

                MainRemoteEvent:FireServer("UpdateCursorImage", "")
                pcall(function() -- line: 3635
                    _G.Notification("Invalid ID - Crosshair unchanged")
                end)

                return
            end

            if Success_8 and Result_8 then
                Result_8.Text = tostring(arg126)
            end

            v759 = arg126
            v760 = tostring(arg126)

            if Success_7 and Result_7 then
                Result_7.Image = "rbxassetid://" .. tostring(arg126)
            end

            local Success_9, Result_9 = pcall(function() -- line: 3652
                -- upvalues:
                --  [1] MainScreenGui (ref)

                return MainScreenGui.Aim.CursorImage
            end)

            if Success_9 and Result_9 then
                Result_9.Image = "rbxassetid://" .. tostring(arg126)
            end

            MainRemoteEvent:FireServer("UpdateCursorImage", (tostring(arg126)))
            pcall(function() -- line: 3662
                _G.Notification("Crosshair applied successfully")
            end)
        end

        local IDBox = nil
        pcall(function() -- line: 3668
            -- upvalues:
            --  [1] IDBox (ref)
            --  [2] MainScreenGui (copy)

            IDBox = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox
        end)

        if IDBox then
            v5(IDBox.FocusLost:Connect(function(_) -- line: 3673
                -- upvalues:
                --  [1] v758 (ref)
                --  [2] IDBox (ref)
                --  [3] applyCrosshairIcon (copy)

                if v758 == false then
                    v758 = true
                    IDBox.Active = false
                    IDBox.TextEditable = false
                    local Text_2 = IDBox.Text
                    IDBox.Text = "Searching: " .. Text_2

                    if tonumber(Text_2) then
                        local v764 = findMatchingAsset((tonumber(Text_2)))

                        if v764 then
                            applyCrosshairIcon(v764)
                            pcall(function() -- line: 3687
                                _G.Notification("Crosshair found and applied")
                            end)
                        else
                            applyCrosshairIcon(nil)
                        end
                    else
                        applyCrosshairIcon(nil)
                    end

                    IDBox.Active = true
                    IDBox.TextEditable = true
                    v758 = false
                end
            end))
        else
            warn("Crosshair IDBox not found in MainScreenGui path.")
        end

        pcall(function() -- line: 3706
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v5 (ref)
            --  [3] v758 (ref)
            --  [4] MainRemoteEvent (copy)
            --  [5] v759 (ref)

            v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.TextButton.Activated:Connect(
                function() -- line: 3709
                    -- upvalues:
                    --  [1] v758 (ref)
                    --  [2] MainRemoteEvent (ref)
                    --  [3] v759 (ref)

                    if v758 == false then
                        v758 = true

                        if MainRemoteEvent then
                            pcall(function() -- line: 3714
                                -- upvalues:
                                --  [1] MainRemoteEvent (ref)
                                --  [2] v759 (ref)

                                MainRemoteEvent:FireServer("UpdateCursorImage", v759)
                            end)
                        end

                        _G.Notification("Crosshair saved successfully")
                        v758 = false
                    end
                end
            ))
        end)
        pcall(function() -- line: 3723
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v5 (ref)
            --  [3] v758 (ref)
            --  [4] MainRemoteEvent (copy)
            --  [5] v760 (ref)
            --  [6] v759 (ref)

            v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Reset.Activated:Connect(
                function() -- line: 3726
                    -- upvalues:
                    --  [1] v758 (ref)
                    --  [2] MainRemoteEvent (ref)
                    --  [3] v760 (ref)
                    --  [4] v759 (ref)
                    --  [5] MainScreenGui (ref)

                    if v758 == false then
                        v758 = true

                        if MainRemoteEvent then
                            pcall(function() -- line: 3731
                                -- upvalues:
                                --  [1] MainRemoteEvent (ref)

                                MainRemoteEvent:FireServer("ResetCursorImage")
                            end)
                        end

                        v760 = ""
                        v759 = nil
                        pcall(function() -- line: 3737
                            -- upvalues:
                            --  [1] MainScreenGui (ref)

                            if MainScreenGui and MainScreenGui.Aim and MainScreenGui.Aim.CursorImage then
                                MainScreenGui.Aim.CursorImage.Image = "rbxassetid://117755916479963"
                            end

                            if
                                MainScreenGui
                                and MainScreenGui.Crew
                                and MainScreenGui.Crew.Settings
                                and MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair
                            then
                                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://117755916479963"
                            end
                        end)
                        _G.Notification("Crosshair reset to default")
                        v758 = false
                    end
                end
            ))
        end)
        task.spawn(function() -- line: 3753
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)
            --  [2] v760 (ref)
            --  [3] applyCrosshairIcon (copy)

            if not LocalPlayer_3 then
                return
            end

            local v767 = LocalPlayer_3:FindFirstChild("DataFolder") or LocalPlayer_3:WaitForChild(
                "DataFolder",
                5
            )

            if not v767 then
                return
            end

            local v768 = v767:FindFirstChild("CursorImage") or v767:WaitForChild("CursorImage", 5)

            if not v768 then
                return
            end

            v760 = v768.Value

            if v760 and v760 ~= "" then
                applyCrosshairIcon(v760)
            end
        end)
        v5(LocalPlayer_3.CharacterAdded:Connect(function() -- line: 3769
            -- upvalues:
            --  [1] v760 (ref)
            --  [2] applyCrosshairIcon (copy)

            task.wait(1)

            if v760 and v760 ~= "" then
                applyCrosshairIcon(v760)
            end
        end))
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Stats.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 3777
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] ReplicatedStorage (copy)
                --  [3] LocalPlayer_3 (copy)

                MainScreenGui.StatsInformation.Visible = not MainScreenGui.StatsInformation.Visible
                pcall(function() -- line: 3779
                    -- upvalues:
                    --  [1] ReplicatedStorage (ref)
                    --  [2] LocalPlayer_3 (ref)
                    --  [3] MainScreenGui (ref)

                    local Value_4 = ReplicatedStorage.MaxMuscle.Value
                    local MuscleInformation = LocalPlayer_3.DataFolder:WaitForChild("Information"):FindFirstChild(
                        "MuscleInformation"
                    )
                    local v769 = MuscleInformation.Value

                    if not MuscleInformation then
                        v769 = 0
                    end

                    local v770 = (Value_4 + v769) / (Value_4 * 2)
                    MainScreenGui.StatsInformation.Muscle.Bar.Frame.BackgroundColor3 = Color3.fromRGB(
                        255,
                        0,
                        0
                    ):lerp(Color3.fromRGB(174, 255, 149), v770)
                    MainScreenGui.StatsInformation.Muscle.Bar.Frame.Size = UDim2.new(v770, 0, 1, 0)
                    v769 = LocalPlayer_3.DataFolder.Information:FindFirstChild("BoxingValue")
                    v770 = v769.Value

                    if not v769 then
                        v770 = 0
                    end

                    local v771 = v770 / ReplicatedStorage.MaxBoxing.Value
                    MainScreenGui.StatsInformation.Boxing.Bar.Frame.BackgroundColor3 = Color3.fromRGB(
                        255,
                        0,
                        0
                    ):lerp(Color3.fromRGB(174, 255, 149), v771)
                    MainScreenGui.StatsInformation.Boxing.Bar.Frame.Size = UDim2.new(v771, 0, 1, 0)
                end)
            end
        ))

        local _ = function() --[[ v423 ]] -- line: 3802
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] ReplicatedStorage (copy)

            MainModule_m.GetTime()
        end

        v5(LocalPlayer_3.PlayerGui.ChildAdded:connect(function(child_28: Instance) -- line: 3809
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            wait(0.5)

            if
                child_28.Name ~= "ProximityPrompts"
                and child_28.Name ~= "ContextActionGui"
                and child_28.Name ~= "ControlGui"
                and child_28.Name ~= "GoThruGui"
            then
                local v773 = " / extra information: "
                local v774 = 0

                local function u91(arg129) -- line: 3814
                    -- upvalues:
                    --  [1] v773 (ref)
                    --  [2] v774 (ref)
                    --  [3] u91 (copy)

                    if arg129:IsA("TextLabel") or arg129:isA("TextBox") or arg129:IsA("TextButton") then
                        v773 ..= " / " .. arg129.Text
                        v774 += 1
                    end

                    for _, child_17 in pairs(arg129:GetChildren()) do
                        u91(child_17)
                    end
                end

                u91(child_28)

                if v774 > 0 then
                    MainRemoteEvent:FireServer("GUI_CHECK", child_28, child_28.Name .. v773)
                end
            end
        end))
        local v777 = _G
        v777.LowGFXCache = _G.LowGFXCache or {}
        local v779 = false
        local v778 = 0

        local function applyLowGFX(arg130) -- line: 3838
            if _G.ShadersEnabled then
                return
            end

            if arg130:IsA("BasePart") and arg130.Material ~= Enum.Material.Snow then
                if not _G.LowGFXCache[arg130] then
                    _G.LowGFXCache[arg130] = arg130.Material
                end

                arg130.Material = Enum.Material.SmoothPlastic
            end
        end

        local function revertLowGFX() -- line: 3849
            -- upvalues:
            --  [1] v778 (ref)

            v778 += 1
            local LowGFXCache = _G.LowGFXCache
            _G.LowGFXCache = {}
            task.spawn(function() -- line: 3854
                -- upvalues:
                --  [1] LowGFXCache (copy)

                local v780 = 0

                for key_48, val_34 in pairs(LowGFXCache) do
                    if key_48 and key_48:IsDescendantOf(workspace) then
                        key_48.Material = val_34
                    end

                    v780 += 1

                    if v780 % 750 == 0 then
                        task.wait()
                    end
                end
            end)

            if _G.Reduce_LagParts then
                for _, val_35 in pairs(_G.Reduce_LagParts) do
                    local v781 = val_35[1]
                    local v782 = val_35[2]

                    if
                        v781
                        and v781.Parent
                        and v782
                        and v781.Material == Enum.Material.SmoothPlastic
                        and v782 ~= Enum.Material.SmoothPlastic
                    then
                        pcall(function() -- line: 3873
                            -- upvalues:
                            --  [1] v781 (copy)
                            --  [2] v782 (copy)

                            v781.Material = v782
                        end)
                    end
                end
            end
        end

        _ = function() --[[ applyToAllLoadedParts ]] -- line: 3879
            -- upvalues:
            --  [1] v778 (ref)
            --  [2] applyLowGFX (copy)

            if _G.ShadersEnabled then
                return
            end

            v778 += 1
            local v783 = v778
            task.spawn(function() -- line: 3884
                -- upvalues:
                --  [1] v783 (copy)
                --  [2] v778 (ref)
                --  [3] applyLowGFX (ref)

                local v784 = 0

                for _, descendant_1 in ipairs(workspace:GetDescendants()) do
                    if v783 ~= v778 or not _G.Reduce_Lag then
                        break
                    end

                    applyLowGFX(descendant_1)
                    v784 += 1

                    if v784 % 750 == 0 then
                        task.wait()
                    end
                end
            end)
        end

        _ = function(arg131) --[[ handleSnowEffect ]] -- line: 3899
            local SnowBlock = _G.SnowBlock

            if _G.Snowing and SnowBlock then
                if arg131 then
                    SnowBlock.Parent = nil

                    return
                end

                SnowBlock.Parent = workspace.Ignored
            end
        end

        local Switch_19 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
        v777 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.TextButton
        v5(workspace.DescendantAdded:Connect(function(descendant_10: Instance) -- line: 3910
            -- upvalues:
            --  [1] applyLowGFX (copy)

            if _G.Reduce_Lag and not _G.ShadersEnabled then
                applyLowGFX(descendant_10)
            end
        end))
        v5(v777.MouseButton1Click:Connect(function() -- line: 3916
            -- upvalues:
            --  [1] v779 (ref)
            --  [2] LocalPlayer_4 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v778 (ref)
            --  [5] applyLowGFX (copy)
            --  [6] setToggle (copy)
            --  [7] Switch_19 (copy)
            --  [8] revertLowGFX (copy)

            if v779 then
                return
            end

            v779 = true

            if _G.ShadersEnabled then
                _G.Notification("Disable Shaders First")
                v779 = false

                return
            end

            _G.Reduce_Lag = not _G.Reduce_Lag

            if not _G.Reduce_Lag and LocalPlayer_4:GetAttribute("AutoLowGFX") then
                LocalPlayer_4:SetAttribute("AutoPerfOptOut", true)
            end

            MainRemoteEvent:FireServer("ChangeSettings", "LowGFX", _G.Reduce_Lag)

            if _G.Reduce_Lag then
                local SnowBlock_1 = _G.SnowBlock

                if _G.Snowing and SnowBlock_1 then
                    SnowBlock_1.Parent = nil
                end

                if not _G.ShadersEnabled then
                    v778 += 1
                    local v786 = v778
                    task.spawn(function() -- line: 3884
                        -- upvalues:
                        --  [1] v786 (copy)
                        --  [2] v778 (ref)
                        --  [3] applyLowGFX (ref)

                        local v787 = 0

                        for _, descendant_2 in ipairs(workspace:GetDescendants()) do
                            if v786 ~= v778 or not _G.Reduce_Lag then
                                break
                            end

                            applyLowGFX(descendant_2)
                            v787 += 1

                            if v787 % 750 == 0 then
                                task.wait()
                            end
                        end
                    end)
                end

                setToggle(Switch_19, true)
            else
                local SnowBlock_2 = _G.SnowBlock

                if _G.Snowing and SnowBlock_2 then
                    SnowBlock_2.Parent = workspace.Ignored
                end

                revertLowGFX()
                setToggle(Switch_19, false)
            end

            task.spawn(function() -- line: 3942
                -- upvalues:
                --  [1] v779 (ref)

                task.wait(0.2)
                v779 = false
            end)
        end))
        v5(MainScreenGui.Crew.Settings.Frame.CloseButton.MouseButton1Click:connect(function() -- line: 3948
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.Crew.Settings.Visible = not MainScreenGui.Crew.Settings.Visible

            if not MainScreenGui.Crew.Settings.Visible then
                local Maps = MainScreenGui.Crew:FindFirstChild("Maps")

                if Maps then
                    Maps.Visible = false
                end
            end
        end))

        if _G.Reduce_Lag then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
        end

        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Loadout.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 3962
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.Crew.Loadout.Visible = true
                MainScreenGui.Crew.Settings.Visible = false
            end
        ))
        task.spawn(function() -- line: 3967
            -- upvalues:
            --  [1] LocalPlayer_4 (copy)
            --  [2] MainScreenGui (copy)
            --  [3] setToggle (copy)
            --  [4] v5 (ref)
            --  [5] MainRemoteEvent (copy)

            local SilentShot = LocalPlayer_4.DataFolder.Information:WaitForChild("SilentShot", 10)

            if not SilentShot then
                return
            end

            local SilentShot_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List:FindFirstChild(
                "SilentShot"
            )

            if not SilentShot_1 then
                return
            end

            local Value_5 = SilentShot.Value

            local _ = function(arg133) --[[ updateSilentShotVisual ]] -- line: 3973
                -- upvalues:
                --  [1] setToggle (ref)
                --  [2] SilentShot_1 (copy)

                setToggle(SilentShot_1.SwitchFrame.Switch, arg133)
            end

            setToggle(SilentShot_1.SwitchFrame.Switch, Value_5)
            v5(SilentShot_1.SwitchFrame.TextButton.Activated:Connect(function() -- line: 3977
                -- upvalues:
                --  [1] Value_5 (ref)
                --  [2] SilentShot (copy)
                --  [3] MainRemoteEvent (ref)
                --  [4] setToggle (ref)
                --  [5] SilentShot_1 (copy)

                Value_5 = not Value_5
                SilentShot.Value = Value_5
                MainRemoteEvent:FireServer("ChangeSettings", "SilentShot", Value_5)
                setToggle(SilentShot_1.SwitchFrame.Switch, Value_5)
            end))
        end)
        task.spawn(function() -- line: 3985
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v5 (ref)
            --  [3] TweenService (copy)

            local color_18 = Color3.new(0, 1, 0)
            local color_19 = Color3.new(1, 0, 0.0156863)
            local InnerFrame = MainScreenGui.Crew.Settings.Frame.InnerFrame

            local function hook(arg134) -- line: 3989
                -- upvalues:
                --  [1] color_18 (copy)
                --  [2] color_19 (copy)
                --  [3] v5 (ref)
                --  [4] TweenService (ref)

                local UIStroke_6 = arg134:FindFirstChild("UIStroke")

                local function syncStroke() -- line: 3991
                    -- upvalues:
                    --  [1] UIStroke_6 (copy)
                    --  [2] arg134 (copy)
                    --  [3] color_18 (ref)
                    --  [4] color_19 (ref)

                    if not UIStroke_6 then
                        return
                    end

                    local BackgroundColor3 = arg134.BackgroundColor3

                    if BackgroundColor3.G > 0.6 and BackgroundColor3.R < 0.4 then
                        UIStroke_6.Color = color_18

                        return
                    end

                    if BackgroundColor3.R > 0.6 and BackgroundColor3.G < 0.4 then
                        UIStroke_6.Color = color_19
                    end
                end

                if UIStroke_6 then
                    local BackgroundColor3_1 = arg134.BackgroundColor3

                    if BackgroundColor3_1.G > 0.6 and BackgroundColor3_1.R < 0.4 then
                        UIStroke_6.Color = color_18
                    elseif BackgroundColor3_1.R > 0.6 and BackgroundColor3_1.G < 0.4 then
                        UIStroke_6.Color = color_19
                    end
                end

                v5(arg134:GetPropertyChangedSignal("BackgroundColor3"):Connect(syncStroke))
                local v791 = false
                local Position_17 = arg134.Position
                v5(arg134:GetPropertyChangedSignal("Position"):Connect(function() -- line: 4005
                    -- upvalues:
                    --  [1] v791 (ref)
                    --  [2] arg134 (copy)
                    --  [3] Position_17 (ref)
                    --  [4] TweenService (ref)
                    --  [5] v5 (ref)

                    if v791 then
                        return
                    end

                    local Position_19 = arg134.Position

                    if math.abs(Position_19.X.Scale - Position_17.X.Scale) < 0.1 then
                        Position_17 = Position_19

                        return
                    end

                    v791 = true
                    arg134.Position = Position_17
                    local v795 = TweenService:Create(
                        arg134,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { Position = Position_19 }
                    )
                    v5(v795.Completed:Connect(function() -- line: 4015
                        -- upvalues:
                        --  [1] v791 (ref)
                        --  [2] Position_17 (ref)
                        --  [3] Position_19 (copy)

                        v791 = false
                        Position_17 = Position_19
                    end))
                    v795:Play()
                end))
            end

            for _, val_36 in ipairs({ "List", "List2" }) do
                local v797 = InnerFrame:FindFirstChild(val_36)

                if v797 then
                    for _, val_37 in ipairs(v797:GetChildren()) do
                        local SwitchFrame = val_37:FindFirstChild("SwitchFrame")
                        local v799 = SwitchFrame

                        if v799 then
                            v799 = SwitchFrame:FindFirstChild("Switch")
                        end

                        if v799 then
                            hook(v799)
                        end
                    end

                    v5(v797.ChildAdded:Connect(function(child_18: Instance) -- line: 4030
                        -- upvalues:
                        --  [1] hook (copy)

                        task.wait()
                        local SwitchFrame_1 = child_18:FindFirstChild("SwitchFrame")
                        local v800 = SwitchFrame_1

                        if v800 then
                            v800 = SwitchFrame_1:FindFirstChild("Switch")
                        end

                        if v800 then
                            hook(v800)
                        end
                    end))
                end
            end
        end)
        local AutoReload = LocalPlayer_4.DataFolder.Information:WaitForChild("AutoReload")
        local Value_6 = AutoReload.Value
        local v802

        if Value_6 then
            local Switch_22 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch
            local tweenInfo_26 = TweenInfo.new(
                0.25,
                Enum.EasingStyle.Quad,
                Enum.EasingDirection.Out
            )
            v802 = { BackgroundColor3 = Color3.new(0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0) }
            TweenService:Create(Switch_22, tweenInfo_26, v802):Play()
            local New_40 = TweenInfo.new
            v802 = 0.25
            local UIStroke_7 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke
            New_40 = New_40(v802, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            v802 = { Color = Color3.new(0, 1, 0.0313725) }
            TweenService:Create(UIStroke_7, New_40, v802):Play()
        else
            local New_41 = TweenInfo.new
            v802 = 0.25
            local Switch_23 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch
            New_41 = New_41(v802, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            v802 = {
                BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392),
                Position = UDim2.new(0, 0, 0, 0)
            }
            TweenService:Create(Switch_23, New_41, v802):Play()
            local New_42 = TweenInfo.new
            v802 = 0.25
            local UIStroke_8 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke
            New_42 = New_42(v802, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            v802 = { Color = Color3.new(1, 0, 0.0156863) }
            TweenService:Create(UIStroke_8, New_42, v802):Play()
        end

        local function v809() -- line: 4061
            -- upvalues:
            --  [1] Value_6 (ref)
            --  [2] AutoReload (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] TweenService (copy)
            --  [5] MainScreenGui (copy)

            Value_6 = not Value_6
            AutoReload.Value = Value_6
            MainRemoteEvent:FireServer("ChangeSettings", "AutoReload", Value_6)

            if Value_6 then
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                local v804 = TweenService
                local UIStroke_9 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke
                v804:Create(
                    UIStroke_9,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { Color = Color3.new(0, 1, 0.0313725) }
                ):Play()
                TweenService:Create(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()

                return
            end

            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
            ):Play()
            local v807 = TweenService
            local UIStroke_10 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke
            v807:Create(
                UIStroke_10,
                TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                { Color = Color3.new(1, 0, 0.0156863) }
            ):Play()
            TweenService:Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                { Position = UDim2.new(0, 0, 0, 0) }
            ):Play()
        end

        v5(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.TextButton.Activated:Connect(
                v809
            )
        )
        local v810 = false
        task.spawn(function() -- line: 4090
            -- upvalues:
            --  [1] Value_6 (ref)
            --  [2] LocalPlayer_4 (copy)
            --  [3] v810 (ref)
            --  [4] MainRemoteEvent (copy)

            while true do
                task.wait(0.1)

                if not Value_6 then
                    continue
                end

                local Character_6 = LocalPlayer_4.Character

                if not Character_6 then
                    continue
                end

                local Tool = Character_6:FindFirstChildWhichIsA("Tool")

                if Tool and Tool:GetAttribute("VoidRunnerTool") ~= true then
                    local Ammo = Tool:FindFirstChild("Ammo")
                    local MaxAmmo = Tool:FindFirstChild("MaxAmmo")

                    if Ammo and MaxAmmo and Ammo.Value == 0 and Ammo.Value < MaxAmmo.Value then
                        if v810 then
                            continue
                        end

                        v810 = true
                        MainRemoteEvent:FireServer("Reload", true)
                        continue
                    end

                    v810 = false
                end
            end
        end)

        function v802() -- line: 4116
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainRemoteEvent (copy)

            local TextButton_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton
            TextButton_2.Active = false
            local LocalPlayer_10 = game.Players.LocalPlayer
            local v811 = LocalPlayer_10:FindFirstChild("DataFolder")

            if not v811 then
                warn(">> Datafolder not found for player.")
                TextButton_2.Active = true

                return
            end

            local v812 = v811:FindFirstChild("Information")

            if not v812 then
                warn(">> Data information not found for player.")
                TextButton_2.Active = true

                return
            end

            v811 = v812:FindFirstChild("AntiFling")

            if not v811 then
                v811 = Instance.new("BoolValue")
                v811.Name = "AntiFling"
                v811.Value = false
                v811.Parent = v812
            end

            v811.Value = not v811.Value
            MainRemoteEvent:FireServer("ChangeSettings", "AntiFling", v811.Value)
            local v813

            if v811.Value then
                v812 = LocalPlayer_10.Character or LocalPlayer_10.CharacterAdded:Wait()
                v813 = v812:WaitForChild("Humanoid")
                v813:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                v813:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                v813:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                task.delay(0.01, function() -- line: 4153
                    -- upvalues:
                    --  [1] TextButton_2 (copy)
                    --  [2] MainScreenGui (ref)

                    TextButton_2.Active = true
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )
                end)

                return
            end

            v813 = LocalPlayer_10.Character or LocalPlayer_10.CharacterAdded:Wait()
            local Humanoid_3 = v813:WaitForChild("Humanoid")
            Humanoid_3:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            Humanoid_3:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
            Humanoid_3:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
            task.delay(1, function() -- line: 4165
                -- upvalues:
                --  [1] TextButton_2 (copy)
                --  [2] MainScreenGui (ref)

                TextButton_2.Active = true
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end)
        end

        v5(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton.Activated:Connect(
                v802
            )
        )

        function v802() -- line: 4173
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainRemoteEvent (copy)

            local TextButton_3 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.TextButton
            TextButton_3.Active = false
            local DataFolder_1 = game.Players.LocalPlayer:FindFirstChild("DataFolder")

            if not DataFolder_1 then
                warn(">> Datafolder not found for player.")
                TextButton_3.Active = true

                return
            end

            local Information = DataFolder_1:FindFirstChild("Information")

            if not Information then
                warn(">> Data information not found for player.")
                TextButton_3.Active = true

                return
            end

            local v814 = Information:FindFirstChild("DisableChairs")

            if not v814 then
                v814 = Instance.new("BoolValue")
                v814.Name = "DisableChairs"
                v814.Value = false
                v814.Parent = Information
            end

            v814.Value = not v814.Value
            MainRemoteEvent:FireServer("ChangeSettings", "DisableChairs", v814.Value)

            local _ = function(arg136) --[[ disableAllSeats ]] -- line: 4203
                _G.__SeatScanToken = (_G.__SeatScanToken or 0) + 1
                local SeatScanToken = _G.__SeatScanToken
                task.spawn(function() -- line: 4206
                    -- upvalues:
                    --  [1] SeatScanToken (copy)
                    --  [2] arg136 (copy)

                    local v815 = require(
                        game:GetService("ReplicatedStorage"):WaitForChild(
                            "WorkspacePerformanceIndex"
                        )
                    ).Get()

                    if SeatScanToken ~= _G.__SeatScanToken then
                        return
                    end

                    for key_54, _ in pairs(v815.seats) do
                        if key_54.Parent then
                            if arg136 then
                                key_54:Sit(nil)
                                key_54.CanTouch = false
                            else
                                key_54.CanTouch = true
                            end
                        end
                    end
                end)
            end

            if v814.Value then
                _G.__SeatScanToken = (_G.__SeatScanToken or 0) + 1
                local SeatScanToken_1 = _G.__SeatScanToken
                local v816 = true
                task.spawn(function() -- line: 4206
                    -- upvalues:
                    --  [1] SeatScanToken_1 (copy)
                    --  [2] v816 (copy)

                    local v817 = require(
                        game:GetService("ReplicatedStorage"):WaitForChild(
                            "WorkspacePerformanceIndex"
                        )
                    ).Get()

                    if SeatScanToken_1 ~= _G.__SeatScanToken then
                        return
                    end

                    for key_55, _ in pairs(v817.seats) do
                        if key_55.Parent then
                            if v816 then
                                key_55:Sit(nil)
                                key_55.CanTouch = false
                            else
                                key_55.CanTouch = true
                            end
                        end
                    end
                end)
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0,
                    1,
                    0
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.Position = UDim2.new(
                    0.5,
                    0,
                    0,
                    0
                )
            else
                _G.__SeatScanToken = (_G.__SeatScanToken or 0) + 1
                local SeatScanToken_2 = _G.__SeatScanToken
                local v818 = false
                task.spawn(function() -- line: 4206
                    -- upvalues:
                    --  [1] SeatScanToken_2 (copy)
                    --  [2] v818 (copy)

                    local v819 = require(
                        game:GetService("ReplicatedStorage"):WaitForChild(
                            "WorkspacePerformanceIndex"
                        )
                    ).Get()

                    if SeatScanToken_2 ~= _G.__SeatScanToken then
                        return
                    end

                    for key_56, _ in pairs(v819.seats) do
                        if key_56.Parent then
                            if v818 then
                                key_56:Sit(nil)
                                key_56.CanTouch = false
                            else
                                key_56.CanTouch = true
                            end
                        end
                    end
                end)
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839,
                    0.18,
                    0.18
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end

            TextButton_3.Active = true
        end

        v5(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.TextButton.Activated:Connect(
                v802
            )
        )

        function updateHUDMode() -- line: 4235
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)
            --  [2] MainScreenGui (copy)

            local v820 = if LocalPlayer_3:GetAttribute("RankedPresentation") ~= true then if LocalPlayer_3:GetAttribute(
                "LockdownTest"
            ) ~= true then _G.BETA_ENABLED == true else true else true
            local v821 = not v820 and _G.DH_ENABLED == true
            local Bar_1 = MainScreenGui:FindFirstChild("Bar")
            local Bar2_1 = MainScreenGui:FindFirstChild("Bar2")
            local Bar3_1 = MainScreenGui:FindFirstChild("Bar3")

            if Bar_1 then
                local v822 = not v820 and not v821
                Bar_1.Visible = v822

                for _, val_41 in ipairs({ "Energy", "HP", "Armor" }) do
                    local v823 = Bar_1:FindFirstChild(val_41)

                    if v823 then
                        v823.Visible = Bar_1.Visible
                    end
                end
            end

            if Bar2_1 then
                Bar2_1.Visible = v821

                for _, val_42 in ipairs({ "Energy", "HP", "Armor" }) do
                    local v824 = Bar2_1:FindFirstChild(val_42)

                    if v824 then
                        v824.Visible = v821
                    end
                end
            end

            if Bar3_1 then
                Bar3_1.Visible = v820
            end
        end

        LocalPlayer_3:GetAttributeChangedSignal("RankedPresentation"):Connect(updateHUDMode)
        LocalPlayer_3:GetAttributeChangedSignal("LockdownTest"):Connect(updateHUDMode)

        local function applyDHBarSetting(arg137) -- line: 4261
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)
            --  [2] ReplicatedStorage (copy)
            --  [3] v12 (copy)
            --  [4] MainScreenGui (copy)

            _G.DH_ENABLED = if not arg137 then false else true
            LocalPlayer_3:SetAttribute("DH_ENABLED", _G.DH_ENABLED)
            ReplicatedStorage:SetAttribute("DH_ENABLED", _G.DH_ENABLED)

            if v12 then
                v12:SetAttribute("DH_ENABLED", _G.DH_ENABLED)
            end

            local DH = MainScreenGui.Crew.Settings.Frame.InnerFrame.List:FindFirstChild("DH")
            local Task = MainScreenGui.Crew.BottomLeft.Frame:FindFirstChild("Task")
            updateHUDMode()

            if Task then
                Task.Visible = arg137
            end

            if DH and DH:FindFirstChild("SwitchFrame") and DH.SwitchFrame:FindFirstChild("Switch") then
                local Switch_36 = DH.SwitchFrame.Switch

                if arg137 then
                    Switch_36.BackgroundColor3 = Color3.new(0, 1, 0)
                    Switch_36.Position = UDim2.new(0.5, 0, 0, 0)

                    if Switch_36:FindFirstChild("UIStroke") then
                        Switch_36.UIStroke.Color = Color3.new(0, 1, 0)

                        return
                    end
                else
                    Switch_36.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                    Switch_36.Position = UDim2.new(0, 0, 0, 0)

                    if Switch_36:FindFirstChild("UIStroke") then
                        Switch_36.UIStroke.Color = Color3.new(0.839216, 0.180392, 0.180392)
                    end
                end
            end
        end

        v802 = "DH"
        local v833 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List:FindFirstChild(v802)
        local DataFolder_2 = LocalPlayer_3:WaitForChild("DataFolder"):WaitForChild("Information")
        v802 = DataFolder_2:WaitForChild("DH", 1)

        if not v802 then
            v802 = Instance.new("BoolValue")
            v802.Name = "DH"
            v802.Value = false
            v802.Parent = DataFolder_2
            MainRemoteEvent:FireServer("ChangeSettings", "DH", v802.Value)
        end

        applyDHBarSetting(v802.Value)
        v5(v802.Changed:Connect(applyDHBarSetting))

        if
            v833
            and v833:FindFirstChild("SwitchFrame")
            and v833.SwitchFrame:FindFirstChild("TextButton")
        then
            v5(v833.SwitchFrame.TextButton.Activated:Connect(function() -- line: 4313
                -- upvalues:
                --  [1] v802 (ref)
                --  [2] applyDHBarSetting (copy)
                --  [3] MainRemoteEvent (copy)

                v802.Value = not v802.Value
                applyDHBarSetting(v802.Value)
                MainRemoteEvent:FireServer("ChangeSettings", "DH", v802.Value)
            end))
        end

        local v836 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List:FindFirstChild("BETA")
        local v838 = LocalPlayer_3:WaitForChild("DataFolder"):WaitForChild("Information")
        local BETA = v838:WaitForChild("BETA")
        v838 = v836

        if v838 then
            v838 = v836:FindFirstChild("SwitchFrame")
        end

        v836 = v838

        if v836 then
            v836 = v838:FindFirstChild("TextButton")
        end

        local v841 = v838

        if v841 then
            v841 = v838:FindFirstChild("Switch")
        end

        function v838(arg138) --[[ applyBetaSetting ]] -- line: 4329
            -- upvalues:
            --  [1] v841 (copy)

            local v843 = _G
            local v844 = arg138 == true
            v843.BETA_ENABLED = v844
            updateHUDMode()

            if v841 then
                local v845 = v841
                v845.Position = _G.BETA_ENABLED and UDim2.new(0.5, 0, 0, 0) or UDim2.new(0, 0, 0, 0)
                local v846 = v841
                v846.BackgroundColor3 = _G.BETA_ENABLED and Color3.new(0, 1, 0) or Color3.fromRGB(
                    214,
                    46,
                    46
                )
                local UIStroke_13 = v841:FindFirstChildOfClass("UIStroke")

                if UIStroke_13 then
                    UIStroke_13.Color = v841.BackgroundColor3
                end
            end
        end

        v838(BETA.Value)
        v5(BETA.Changed:Connect(v838))

        if v836 then
            v5(v836.Activated:Connect(function() -- line: 4343
                -- upvalues:
                --  [1] BETA (copy)
                --  [2] MainRemoteEvent (copy)

                BETA.Value = not BETA.Value
                MainRemoteEvent:FireServer("ChangeSettings", "BETA", BETA.Value)
            end))
        end

        v836 = false
        local v848 = LocalPlayer_3:FindFirstChild("DataFolder")
        v841 = v848

        if v841 then
            v841 = v848:FindFirstChild("Information")
        end

        v848 = v841

        if v848 then
            v848 = v841:FindFirstChild("Sprint")
        end

        local v851 = if v848 == nil then false else v848.Value == true
        v841 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch
        v848 = v851 and Color3.new(0, 1, 0) or Color3.new(0.839216, 0.180392, 0.180392)
        v841.BackgroundColor3 = v848
        v841.UIStroke.Color = v848
        v841.Position = v851 and UDim2.new(0.5, 0, 0, 0) or UDim2.new(0, 0, 0, 0)
        v848 = v5

        local function v855() -- line: 4364
            -- upvalues:
            --  [1] v836 (ref)
            --  [2] v851 (ref)
            --  [3] MainRemoteEvent (copy)
            --  [4] MainScreenGui (copy)

            if v836 then
                return
            end

            v836 = true
            v851 = not v851
            MainRemoteEvent:FireServer("ChangeSettings", "Sprint", v851)
            local Switch_37 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch

            if v851 then
                Switch_37.BackgroundColor3 = Color3.new(0, 1, 0)
                Switch_37.UIStroke.Color = Color3.new(0, 1, 0)
                Switch_37.Position = UDim2.new(0.5, 0, 0, 0)
            else
                Switch_37.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                Switch_37.UIStroke.Color = Color3.new(0.839216, 0.180392, 0.180392)
                Switch_37.Position = UDim2.new(0, 0, 0, 0)
            end

            task.wait(0.2)
            v836 = false
        end

        v848(
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.TextButton.Activated:Connect(
                v855
            )
        )
        task.spawn(function() -- line: 4387
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)
            --  [2] MainScreenGui (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v5 (ref)
            --  [5] UserInputService (copy)
            --  [6] TweenService (copy)

            local DataFolder_3 = LocalPlayer_3:FindFirstChild("DataFolder")
            local v856 = DataFolder_3

            if v856 then
                v856 = DataFolder_3:FindFirstChild("Information")
            end

            local List = MainScreenGui.Crew.Settings.Frame.InnerFrame.List
            local FreeMacro = List:FindFirstChild("FreeMacro")

            if not FreeMacro then
                return
            end

            local _ = function(arg139, arg140) --[[ saveSetting ]] -- line: 4396
                -- upvalues:
                --  [1] LocalPlayer_3 (ref)
                --  [2] MainRemoteEvent (ref)

                LocalPlayer_3:SetAttribute("FreeMacroSetting_" .. arg139, arg140)
                MainRemoteEvent:FireServer("ChangeSettings", arg139, arg140)
            end

            local _ = function(arg141, arg142) --[[ getValue ]] -- line: 4401
                -- upvalues:
                --  [1] LocalPlayer_3 (ref)
                --  [2] v856 (copy)

                local v859 = LocalPlayer_3:GetAttribute("FreeMacroSetting_" .. arg141)

                if v859 ~= nil then
                    return v859
                end

                v859 = v856

                if v859 then
                    v859 = v856:FindFirstChild(arg141)
                end

                if v859 then
                    return v859.Value
                end

                return arg142
            end

            local function paintSwitch(arg143, arg144) -- line: 4413
                local v860 = arg143

                if v860 then
                    v860 = arg143:FindFirstChild("SwitchFrame")
                end

                local v861 = v860

                if v861 then
                    v861 = v860:FindFirstChild("Switch")
                end

                if not v861 then
                    return
                end

                v860 = arg144 and Color3.new(0, 1, 0) or Color3.new(0.839216, 0.180392, 0.180392)
                v861.BackgroundColor3 = v860
                v861.Position = arg144 and UDim2.new(0.5, 0, 0, 0) or UDim2.new(0, 0, 0, 0)

                if v861:FindFirstChild("UIStroke") then
                    v861.UIStroke.Color = v860
                end
            end

            pcall(function() -- line: 4428
                -- upvalues:
                --  [1] paintSwitch (copy)
                --  [2] FreeMacro (copy)
                --  [3] LocalPlayer_3 (ref)
                --  [4] v856 (copy)
                --  [5] v5 (ref)
                --  [6] MainRemoteEvent (ref)

                local v863 = paintSwitch
                local v864 = FreeMacro
                local v865 = LocalPlayer_3:GetAttribute("FreeMacroSetting_FreeMacro")
                local v866

                if v865 ~= nil then
                    v866 = v865
                else
                    v865 = v856

                    if v865 then
                        v865 = v856:FindFirstChild("FreeMacro")
                    end

                    v866 = if not v865 then false else v865.Value
                end

                v863(v864, v866)
                v5(FreeMacro.SwitchFrame.TextButton.Activated:Connect(function() -- line: 4430
                    -- upvalues:
                    --  [1] LocalPlayer_3 (ref)
                    --  [2] v856 (ref)
                    --  [3] paintSwitch (ref)
                    --  [4] FreeMacro (ref)
                    --  [5] MainRemoteEvent (ref)

                    local v867 = LocalPlayer_3:GetAttribute("FreeMacroSetting_FreeMacro")
                    local v868

                    if v867 ~= nil then
                        v868 = v867
                    else
                        v867 = v856

                        if v867 then
                            v867 = v856:FindFirstChild("FreeMacro")
                        end

                        v868 = if v867 then v867.Value else false
                    end

                    local v869 = not v868
                    v868 = v856

                    if v868 then
                        v868 = v856:FindFirstChild("FreeMacro")
                    end

                    if v868 then
                        v868.Value = v869
                    end

                    paintSwitch(FreeMacro, v869)
                    LocalPlayer_3:SetAttribute("FreeMacroSetting_FreeMacro", v869)
                    MainRemoteEvent:FireServer("ChangeSettings", "FreeMacro", v869)
                end))
            end)
            pcall(function() -- line: 4441
                -- upvalues:
                --  [1] FreeMacro (copy)
                --  [2] LocalPlayer_3 (ref)
                --  [3] v856 (copy)
                --  [4] v5 (ref)
                --  [5] UserInputService (ref)
                --  [6] MainRemoteEvent (ref)

                local TextButton_4 = FreeMacro.KeybindFrame.TextButton
                local v871 = TextButton_4:FindFirstChild("Label") or TextButton_4
                local v872 = LocalPlayer_3:GetAttribute("FreeMacroSetting_MacroKeybind")
                local v873

                if v872 ~= nil then
                    v873 = v872
                else
                    v872 = v856

                    if v872 then
                        v872 = v856:FindFirstChild("MacroKeybind")
                    end

                    v873 = if not v872 then "X" else v872.Value
                end

                v872 = LocalPlayer_3:GetAttribute("FreeMacroSetting_MacroKeyCode")
                local v874

                if v872 ~= nil then
                    v874 = v872
                else
                    v872 = v856

                    if v872 then
                        v872 = v856:FindFirstChild("MacroKeyCode")
                    end

                    v874 = if not v872 then v873 else v872.Value
                end

                v871.Text = tostring(v874)
                local v875 = false
                v5(TextButton_4.MouseButton1Click:Connect(function() -- line: 4448
                    -- upvalues:
                    --  [1] v875 (ref)
                    --  [2] v871 (copy)
                    --  [3] v5 (ref)
                    --  [4] UserInputService (ref)
                    --  [5] LocalPlayer_3 (ref)
                    --  [6] MainRemoteEvent (ref)

                    if v875 then
                        return
                    end

                    v875 = true
                    v871.Text = "..."
                    local v878 = nil
                    v878 = v5(UserInputService.InputBegan:Connect(function(
                        input: InputObject,
                        gameProcessedEvent: boolean
                    ) -- line: 4457
                        -- upvalues:
                        --  [1] v871 (ref)
                        --  [2] LocalPlayer_3 (ref)
                        --  [3] MainRemoteEvent (ref)
                        --  [4] v875 (ref)
                        --  [5] v878 (ref)

                        if gameProcessedEvent or input.UserInputType ~= Enum.UserInputType.Keyboard then
                            return
                        end

                        v871.Text = input.KeyCode.Name
                        local Name_3 = input.KeyCode.Name
                        LocalPlayer_3:SetAttribute("FreeMacroSetting_MacroKeyCode", Name_3)
                        MainRemoteEvent:FireServer("ChangeSettings", "MacroKeyCode", Name_3)
                        v875 = false
                        v878:Disconnect()
                    end))
                end))
            end)
            pcall(function() -- line: 4470
                -- upvalues:
                --  [1] List (copy)
                --  [2] LocalPlayer_3 (ref)
                --  [3] v856 (copy)
                --  [4] v5 (ref)
                --  [5] MainRemoteEvent (ref)

                local v881 = List:FindFirstChild("MacroKeybind")
                local v882 = v881

                if v882 then
                    v882 = v881:FindFirstChild("Frame")
                end

                v881 = v882

                if v881 then
                    v881 = v882:FindFirstChild("Press")
                end

                local v883 = v882

                if v883 then
                    v883 = v882:FindFirstChild("Hold")
                end

                if not v881 or not v883 then
                    return
                end

                function v882(arg147) --[[ paintMode ]] -- line: 4479
                    -- upvalues:
                    --  [1] v881 (copy)
                    --  [2] v883 (copy)

                    local v884 = arg147 ~= "Hold"
                    local v885 = arg147 == "Hold"
                    local v886 = v881
                    v886.BackgroundColor3 = v884 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(
                        255,
                        0,
                        0
                    )
                    local v888 = v883
                    v888.BackgroundColor3 = v885 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(
                        255,
                        0,
                        0
                    )

                    if v881:FindFirstChild("UIStroke") then
                        v881.UIStroke.Color = v881.BackgroundColor3
                    end

                    if v883:FindFirstChild("UIStroke") then
                        v883.UIStroke.Color = v883.BackgroundColor3
                    end
                end

                local v889 = LocalPlayer_3:GetAttribute("FreeMacroSetting_MacroKeybindMode")
                local v890

                if v889 ~= nil then
                    v890 = v889
                else
                    v889 = v856

                    if v889 then
                        v889 = v856:FindFirstChild("MacroKeybindMode")
                    end

                    v890 = if not v889 then "Press" else v889.Value
                end

                v882(v890)
                v5(v881.MouseButton1Click:Connect(function() -- line: 4493
                    -- upvalues:
                    --  [1] v882 (copy)
                    --  [2] LocalPlayer_3 (ref)
                    --  [3] MainRemoteEvent (ref)

                    v882("Press")
                    LocalPlayer_3:SetAttribute("FreeMacroSetting_MacroKeybindMode", "Press")
                    MainRemoteEvent:FireServer("ChangeSettings", "MacroKeybindMode", "Press")
                end))
                v5(v883.MouseButton1Click:Connect(function() -- line: 4497
                    -- upvalues:
                    --  [1] v882 (copy)
                    --  [2] LocalPlayer_3 (ref)
                    --  [3] MainRemoteEvent (ref)

                    v882("Hold")
                    LocalPlayer_3:SetAttribute("FreeMacroSetting_MacroKeybindMode", "Hold")
                    MainRemoteEvent:FireServer("ChangeSettings", "MacroKeybindMode", "Hold")
                end))
            end)
            pcall(function() -- line: 4503
                -- upvalues:
                --  [1] FreeMacro (copy)
                --  [2] LocalPlayer_3 (ref)
                --  [3] v856 (copy)
                --  [4] TweenService (ref)
                --  [5] v5 (ref)
                --  [6] MainRemoteEvent (ref)

                local ModeFrame = FreeMacro.ModeFrame
                local CurrentMode = ModeFrame.CurrentMode
                local OpenFrame = ModeFrame.OpenFrame
                local Detector = ModeFrame.Detector
                local v893 = ModeFrame:FindFirstChild("ImageLabel") or ModeFrame:FindFirstChild(
                    "ImageLabel1"
                )

                local _ = function() --[[ modeText ]] -- line: 4510
                    -- upvalues:
                    --  [1] LocalPlayer_3 (ref)
                    --  [2] v856 (ref)

                    local v894 = LocalPlayer_3:GetAttribute("FreeMacroSetting_PartialZoom")
                    local v895

                    if v894 ~= nil then
                        v895 = v894
                    else
                        v894 = v856

                        if v894 then
                            v894 = v856:FindFirstChild("PartialZoom")
                        end

                        v895 = if v894 then v894.Value else false
                    end

                    if v895 then
                        return "Partial Zoom"
                    end

                    v894 = LocalPlayer_3:GetAttribute("FreeMacroSetting_FullZoomIn")

                    if v894 ~= nil then
                        v895 = v894
                    else
                        v894 = v856

                        if v894 then
                            v894 = v856:FindFirstChild("FullZoomIn")
                        end

                        v895 = if v894 then v894.Value else false
                    end

                    if v895 then
                        return "Full Zoom In"
                    end

                    v894 = LocalPlayer_3:GetAttribute("FreeMacroSetting_SmoothMacro")

                    if v894 ~= nil then
                        v895 = v894
                    else
                        v894 = v856

                        if v894 then
                            v894 = v856:FindFirstChild("SmoothMacro")
                        end

                        v895 = if v894 then v894.Value else false
                    end

                    if v895 then
                        return "Smooth"
                    end

                    return "Free Camera"
                end

                local function setDropdown(arg148) -- line: 4521
                    -- upvalues:
                    --  [1] OpenFrame (copy)
                    --  [2] TweenService (ref)
                    --  [3] v893 (copy)

                    OpenFrame.Visible = arg148

                    if arg148 then
                        OpenFrame.Size = UDim2.new(1.022, 0, 0, 0)
                        TweenService:Create(
                            OpenFrame,
                            TweenInfo.new(0.25, Enum.EasingStyle.Quint),
                            { Size = UDim2.new(1.022, 0, 3.789, 0) }
                        ):Play()

                        if v893 then
                            TweenService:Create(
                                v893,
                                TweenInfo.new(0.25, Enum.EasingStyle.Quint),
                                { Rotation = 180 }
                            ):Play()

                            return
                        end
                    else
                        TweenService:Create(
                            OpenFrame,
                            TweenInfo.new(0.25, Enum.EasingStyle.Quint),
                            { Size = UDim2.new(1.022, 0, 0, 0) }
                        ):Play()

                        if v893 then
                            TweenService:Create(
                                v893,
                                TweenInfo.new(0.25, Enum.EasingStyle.Quint),
                                { Rotation = 0 }
                            ):Play()
                        end

                        task.delay(0.25, function() -- line: 4538
                            -- upvalues:
                            --  [1] OpenFrame (ref)

                            OpenFrame.Size = UDim2.new(0, 0, 0, 0)
                            OpenFrame.Visible = false
                        end)
                    end
                end

                local v906 = LocalPlayer_3:GetAttribute("FreeMacroSetting_PartialZoom")
                local v907

                if v906 ~= nil then
                    v907 = v906
                else
                    v906 = v856

                    if v906 then
                        v906 = v856:FindFirstChild("PartialZoom")
                    end

                    v907 = if v906 then v906.Value else false
                end

                local v908

                if v907 then
                    v908 = "Partial Zoom"
                else
                    v906 = LocalPlayer_3:GetAttribute("FreeMacroSetting_FullZoomIn")

                    if v906 ~= nil then
                        v907 = v906
                    else
                        v906 = v856

                        if v906 then
                            v906 = v856:FindFirstChild("FullZoomIn")
                        end

                        v907 = if v906 then v906.Value else false
                    end

                    if v907 then
                        v908 = "Full Zoom In"
                    else
                        v906 = LocalPlayer_3:GetAttribute("FreeMacroSetting_SmoothMacro")

                        if v906 ~= nil then
                            v907 = v906
                        else
                            v906 = v856

                            if v906 then
                                v906 = v856:FindFirstChild("SmoothMacro")
                            end

                            v907 = if v906 then v906.Value else false
                        end

                        v908 = if not v907 then "Free Camera" else "Smooth"
                    end
                end

                CurrentMode.Text = v908
                v908 = false
                v5(Detector.MouseButton1Click:Connect(function() -- line: 4547
                    -- upvalues:
                    --  [1] v908 (ref)
                    --  [2] setDropdown (copy)

                    v908 = not v908
                    setDropdown(v908)
                end))
                local t_78 = {
                    FreeCamera = "Free Camera",
                    PartialZoom = "Partial Zoom",
                    FullZoomIn = "Full Zoom In",
                    SmoothMacro = "Smooth"
                }

                for key_59, val_43 in pairs(t_78) do
                    local v910 = OpenFrame.ScrollingFrame:FindFirstChild(key_59)

                    if v910 then
                        v5(v910.MouseButton1Click:Connect(function() -- line: 4561
                            -- upvalues:
                            --  [1] t_78 (copy)
                            --  [2] LocalPlayer_3 (ref)
                            --  [3] key_59 (copy)
                            --  [4] v856 (ref)
                            --  [5] CurrentMode (copy)
                            --  [6] val_43 (copy)
                            --  [7] MainRemoteEvent (ref)
                            --  [8] v908 (ref)
                            --  [9] setDropdown (copy)

                            for key_60, _ in pairs(t_78) do
                                LocalPlayer_3:SetAttribute(
                                    "FreeMacroSetting_" .. key_60,
                                    if key_60 ~= key_59 then false else true
                                )
                                local v914 = v856

                                if v914 then
                                    v914 = v856:FindFirstChild(key_60)
                                end

                                if v914 then
                                    local v915 = key_60 == key_59
                                    v914.Value = v915
                                end
                            end

                            CurrentMode.Text = val_43
                            local v916 = key_59
                            LocalPlayer_3:SetAttribute("FreeMacroSetting_" .. v916, true)
                            MainRemoteEvent:FireServer("ChangeSettings", v916, true)
                            v908 = false
                            setDropdown(false)
                        end))
                    end
                end
            end)
        end)

        function v855() -- line: 4579
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.Crew.Settings.Visible = not MainScreenGui.Crew.Settings.Visible

            if not MainScreenGui.Crew.Settings.Visible then
                local Maps_1 = MainScreenGui.Crew:FindFirstChild("Maps")

                if Maps_1 then
                    Maps_1.Visible = false
                end
            end

            local List_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List
            List_1.CanvasSize = UDim2.fromOffset(0, List_1.UIListLayout.AbsoluteContentSize.Y + 12)
        end

        v5(MainScreenGui.Crew.BottomLeft.Frame.Settings.Activated:connect(v855))

        function v855() -- line: 4595
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.ShopList.Visible = not MainScreenGui.ShopList.Visible
        end

        v5(MainScreenGui.Crew.BottomLeft.second.Shop.Activated:connect(v855))

        function _G.Notification(arg149) -- line: 4599
            -- upvalues:
            --  [1] MainScreenGui (copy)

            task.spawn(function() -- line: 4600
                -- upvalues:
                --  [1] arg149 (copy)
                --  [2] MainScreenGui (ref)

                local TextLabel_7 = Instance.new("TextLabel")
                TextLabel_7.Size = UDim2.new(1, 0, 1, 0)
                TextLabel_7.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
                TextLabel_7.BackgroundTransparency = 0
                TextLabel_7.Text = arg149
                TextLabel_7.RichText = false
                TextLabel_7.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
                TextLabel_7.TextStrokeTransparency = 0
                TextLabel_7.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
                TextLabel_7.TextSize = 30
                TextLabel_7.ZIndex = 10
                TextLabel_7.Font = Enum.Font.Oswald
                TextLabel_7.Parent = MainScreenGui.Notified
                wait(1.6)
                game:GetService("TweenService"):Create(
                    TextLabel_7,
                    TweenInfo.new(2, Enum.EasingStyle.Linear),
                    { TextTransparency = 1, TextStrokeTransparency = 1 }
                ):Play()
                wait(2)
                TextLabel_7:Destroy()
            end)
        end

        local v923 = false

        function GiftPrompt(arg150, arg151, arg152) -- line: 4625
            -- upvalues:
            --  [1] v923 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] LocalPlayer_3 (copy)
            --  [4] v5 (ref)
            --  [5] MainRemoteEvent (copy)
            --  [6] Info_m (copy)

            if not v923 then
                v923 = true
                local GiftPrompt = MainScreenGui.GiftPrompt
                local Commands = GiftPrompt.Commands.Title.TextLabel
                local g_tostring_1 = tostring(arg151)
                Commands.Text = g_tostring_1
                GiftPrompt.Visible = true
                local v928 = {}
                local New_43 = Instance.new("BindableEvent")

                local function CreatePlayers(arg153) -- line: 4636
                    -- upvalues:
                    --  [1] GiftPrompt (copy)
                    --  [2] v928 (ref)
                    --  [3] LocalPlayer_3 (ref)
                    --  [4] v5 (ref)
                    --  [5] MainRemoteEvent (ref)
                    --  [6] Info_m (ref)
                    --  [7] arg150 (copy)
                    --  [8] arg152 (copy)
                    --  [9] New_43 (copy)

                    local v929 = GiftPrompt.Commands.PlayerList["Z:Player"]:Clone()
                    v929.Name = arg153.Name
                    v929.Visible = true
                    v929.Username.Text = arg153.DisplayName

                    if v929:FindFirstChild("Avatar") then
                        v929.Avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. arg153.UserId .. "&w=48&h=48"
                    end

                    v929.Parent = GiftPrompt.Commands.PlayerList
                    table.insert(v928, arg153)

                    if arg153 ~= LocalPlayer_3 then
                        v929.Buy.Text = "GIFT"
                        v929.Buy.BackgroundColor3 = Color3.fromRGB(90, 170, 255)
                        v929.Buy.UIStroke.Color = Color3.fromRGB(90, 170, 255)
                    end

                    v5(v929.Buy.MouseButton1Click:Connect(function() -- line: 4653
                        -- upvalues:
                        --  [1] MainRemoteEvent (ref)
                        --  [2] arg153 (copy)
                        --  [3] Info_m (ref)
                        --  [4] arg150 (ref)
                        --  [5] arg152 (ref)
                        --  [6] New_43 (ref)

                        MainRemoteEvent:FireServer(
                            "GamePurchase",
                            arg153.Name,
                            Info_m[arg150].PurchaseGamepassId,
                            Info_m[arg150].ProductId,
                            arg152,
                            arg150
                        )
                        New_43:Fire()
                    end))
                end

                for _, val_45 in pairs(game.Players:GetPlayers()) do
                    CreatePlayers(val_45)
                end

                local v933 = v5(MainScreenGui.GiftPrompt.Close.Activated:connect(function() -- line: 4663
                    -- upvalues:
                    --  [1] New_43 (copy)

                    New_43:Fire()
                end))
                New_43.Event:Wait()
                New_43:Destroy()
                v933:Disconnect()

                for _, val_46 in ipairs(GiftPrompt.Commands.PlayerList:GetChildren()) do
                    if val_46:IsA("Frame") and val_46.Name ~= "Z:Player" then
                        val_46:Destroy()
                    end
                end

                v928 = nil
                MainScreenGui.GiftPrompt.Visible = false
                v923 = false
            end
        end

        for _, child_19 in MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry:GetChildren() do
            if child_19:IsA("Frame") and child_19:GetAttribute("SkinPack") then
                v5(child_19.info.InputBegan:connect(function() -- line: 4685
                    -- upvalues:
                    --  [1] child_19 (copy)
                    --  [2] MainScreenGui (copy)
                    --  [3] v5 (ref)

                    local v935 = nil

                    if v935 == nil then
                        local X = child_19.info.AbsolutePosition.X
                        local Y = child_19.info.AbsolutePosition.Y
                        v935 = Instance.new("TextLabel")
                        v935.Size = UDim2.new(0, 0, 0, 40)
                        v935.BackgroundTransparency = 0
                        v935.ClipsDescendants = true
                        v935.BackgroundColor3 = Color3.new(1, 1, 1)
                        v935.AnchorPoint = Vector2.new(0.5, 0.5)
                        v935.Position = UDim2.new(0, X, 0, Y)
                        v935.Font = Enum.Font.GothamBold
                        v935.TextColor3 = Color3.new(1, 1, 1)
                        v935.TextStrokeTransparency = 0
                        v935.TextStrokeTransparency = 0
                        v935.TextSize = 15
                        v935.TextStrokeColor3 = Color3.new(0, 0, 0)
                        v935.Text = child_19.info.NewTextValue.Value
                        local UICorner_3 = Instance.new("UICorner")
                        UICorner_3.CornerRadius = UDim.new(0.1, 0)
                        UICorner_3.Parent = v935
                        v935.Parent = MainScreenGui
                        local TweenService_12 = game:GetService("TweenService")
                        local tweenInfo_38 = TweenInfo.new(0.5)
                        TweenService_12:Create(
                            v935,
                            tweenInfo_38,
                            { Size = UDim2.new(0, v935.TextBounds.X + 25, 0, 40) }
                        ):Play()
                    end

                    local v936 = false
                    v5(child_19.info.InputEnded:Connect(function() -- line: 4715
                        -- upvalues:
                        --  [1] v936 (ref)
                        --  [2] v935 (ref)

                        if not v936 and v935 then
                            v936 = true
                            game:GetService("TweenService"):Create(
                                v935,
                                TweenInfo.new(0.5),
                                { Size = UDim2.new(0, 0, 0, 40) }
                            ):Play()
                            task.wait(0.5)
                            v935:Destroy()
                            v936 = false
                            v935 = nil
                        end
                    end))
                end))
            end

            if child_19.Name == "ItemFrame" then
                v5(child_19.ItemList.Food.Buy.MouseButton1Click:Connect(function() -- line: 4732
                    GiftPrompt("SpawnFood", "Food Purchase", false)
                end))
                v5(child_19.ItemList.Stim.Buy.MouseButton1Click:Connect(function() -- line: 4735
                    GiftPrompt("SpawnStim", "Stim Purchase", false)
                end))
                v5(child_19.ItemList.Mask.Buy.MouseButton1Click:Connect(function() -- line: 4738
                    GiftPrompt("Mask", "Mask Purchase", false)
                end))
                v5(child_19.ItemList.Armor.Buy.MouseButton1Click:Connect(function() -- line: 4741
                    GiftPrompt("Armor", "Armor Purchase", false)
                end))
                v5(child_19.ItemList.Aimview.Buy.MouseButton1Click:Connect(function() -- line: 4744
                    GiftPrompt("Aimviewer", "Aimviewer Purchase", false)
                end))
                v5(child_19.ItemList.Cookie.Buy.MouseButton1Click:Connect(function() -- line: 4747
                    GiftPrompt("SpawnCookie", "Cookie Purchase", false)
                end))
                v5(child_19.ItemList.Katana.Buy.MouseButton1Click:Connect(function() -- line: 4750
                    GiftPrompt("Katana", "Katana Purchase", false)
                end))
            end
        end

        v5(MainRemoteEvent.OnClientEvent:Connect(function(arg154, ...) -- line: 4756
            if arg154:lower() == "notification" then
                _G.Notification(...)
            end
        end))
        task.spawn(function() -- line: 4762
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)
            --  [2] MainScreenGui (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v778 (ref)
            --  [5] applyLowGFX (copy)

            task.wait(0.1)

            if LocalPlayer_3.DataFolder.Information.LowGFX.Value == true then
                if _G.ShadersEnabled then
                    _G.Reduce_Lag = false
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                        1,
                        0,
                        0.0156863
                    )
                    MainRemoteEvent:FireServer("ChangeSettings", "LowGFX", false)
                    _G.Notification("Disable Shaders First")

                    return
                end

                if _G.Reduce_Lag then
                    return
                end

                _G.Reduce_Lag = true
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0,
                    1,
                    0
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.Position = UDim2.new(
                    0.5,
                    0,
                    0,
                    0
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                    0,
                    1,
                    0
                )
                local SnowBlock_3 = _G.SnowBlock

                if _G.Snowing and SnowBlock_3 then
                    SnowBlock_3.Parent = nil
                end

                if not _G.ShadersEnabled then
                    v778 += 1
                    local v939 = v778
                    task.spawn(function() -- line: 3884
                        -- upvalues:
                        --  [1] v939 (copy)
                        --  [2] v778 (ref)
                        --  [3] applyLowGFX (ref)

                        local v940 = 0

                        for _, descendant_3 in ipairs(workspace:GetDescendants()) do
                            if v939 ~= v778 or not _G.Reduce_Lag then
                                break
                            end

                            applyLowGFX(descendant_3)
                            v940 += 1

                            if v940 % 750 == 0 then
                                task.wait()
                            end
                        end
                    end)
                end

                local SnowBlock_4 = _G.SnowBlock

                if _G.Snowing and SnowBlock_4 then
                    SnowBlock_4.Parent = nil
                end
            end
        end)

        local function autoLowGFX() -- line: 4796
            -- upvalues:
            --  [1] LocalPlayer_4 (copy)
            --  [2] setToggle (copy)
            --  [3] MainScreenGui (copy)
            --  [4] v778 (ref)
            --  [5] applyLowGFX (copy)

            if
                LocalPlayer_4:GetAttribute("AutoLowGFX") ~= true
                or LocalPlayer_4:GetAttribute("AutoPerfOptOut") == true
                or _G.Reduce_Lag
                or _G.ShadersEnabled
            then
                return
            end

            _G.Reduce_Lag = true
            setToggle(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch,
                true
            )
            local SnowBlock_5 = _G.SnowBlock

            if _G.Snowing and SnowBlock_5 then
                SnowBlock_5.Parent = nil
            end

            if _G.ShadersEnabled then
                return
            end

            v778 += 1
            local v942 = v778
            task.spawn(function() -- line: 3884
                -- upvalues:
                --  [1] v942 (copy)
                --  [2] v778 (ref)
                --  [3] applyLowGFX (ref)

                local v943 = 0

                for _, descendant_4 in ipairs(workspace:GetDescendants()) do
                    if v942 ~= v778 or not _G.Reduce_Lag then
                        break
                    end

                    applyLowGFX(descendant_4)
                    v943 += 1

                    if v943 % 750 == 0 then
                        task.wait()
                    end
                end
            end)
        end

        v5(LocalPlayer_4:GetAttributeChangedSignal("AutoLowGFX"):Connect(autoLowGFX))
        task.delay(0.2, autoLowGFX)

        if LocalPlayer_3.DataFolder.Information.MuteBoombox.Value == true then
            v713 = true
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.BoomBox.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.BoomBox.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )

            for _, val_47 in pairs(workspace.Players:GetChildren()) do
                pcall(function() -- line: 4813
                    -- upvalues:
                    --  [1] val_47 (copy)
                    --  [2] v12 (copy)

                    if val_47.LowerTorso:FindFirstChild("BOOMBOXSOUND") and val_47 ~= v12 then
                        val_47.LowerTorso.BOOMBOXSOUND.Volume = 0
                    end
                end)
            end
        end

        if LocalPlayer_3.DataFolder.Information.AntiFling.Value == true then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
            local Humanoid_4 = (LocalPlayer_3.Character or LocalPlayer_3.CharacterAdded:Wait()):WaitForChild(
                "Humanoid"
            )
            Humanoid_4:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            Humanoid_4:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            Humanoid_4:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
        else
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0.839216,
                0.180392,
                0.180392
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                0,
                0,
                0,
                0
            )
        end

        if LocalPlayer_3.DataFolder.Information.DisableChairs.Value == true then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
            local v947 = _G.__SeatScanToken or 0
            _G.__SeatScanToken = v947 + 1
            local SeatScanToken_3 = _G.__SeatScanToken

            function v947() -- line: 4843
                -- upvalues:
                --  [1] SeatScanToken_3 (copy)

                local v949 = require(
                    game:GetService("ReplicatedStorage"):WaitForChild("WorkspacePerformanceIndex")
                ).Get()

                if SeatScanToken_3 ~= _G.__SeatScanToken then
                    return
                end

                for key_67, _ in pairs(v949.seats) do
                    if key_67.Parent then
                        key_67:Sit(nil)
                        key_67.CanTouch = false
                    end
                end
            end

            task.spawn(v947)
        else
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0.839,
                0.18,
                0.18
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.Position = UDim2.new(
                0,
                0,
                0,
                0
            )
        end

        if LocalPlayer_3.DataFolder.Information.Sprint.Value == true then
            v851 = true
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
        else
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0.839216,
                0.180392,
                0.180392
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                0.839216,
                0.180392,
                0.180392
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sprint.SwitchFrame.Switch.Position = UDim2.new(
                0,
                0,
                0,
                0
            )
        end

        local ColorCorrection = game.Lighting.ColorCorrection
        local SettingsMemoryClient_m = require(
            ReplicatedStorage:WaitForChild("SettingsMemoryClient")
        )
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.Up.MouseButton1Click:Connect(
            function() -- line: 4874
                -- upvalues:
                --  [1] ColorCorrection (copy)
                --  [2] SettingsMemoryClient_m (copy)

                local v960 = ColorCorrection
                v960.Saturation += 1
                SettingsMemoryClient_m.Set("Saturation", ColorCorrection.Saturation)
            end
        ))
        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.Down.MouseButton1Click:Connect(
            function() -- line: 4879
                -- upvalues:
                --  [1] ColorCorrection (copy)
                --  [2] SettingsMemoryClient_m (copy)

                local v962 = ColorCorrection
                v962.Saturation -= 1
                SettingsMemoryClient_m.Set("Saturation", ColorCorrection.Saturation)
            end
        ))
        local v963 = "Default"
        local t_82 = {
            Get = function(arg156) --[[ Get ]] -- line: 4893
                -- upvalues:
                --  [1] LocalPlayer_3 (copy)

                local v966 = LocalPlayer_3.PlayerGui:FindFirstChild("MapThemeAssets")
                local v967 = v966

                if v967 then
                    v967 = v966:FindFirstChild(arg156)
                end

                v966 = v967

                if v966 then
                    v966 = v967:GetAttribute("DescendantCount")
                end

                if if v966 ~= nil then if not (v966 <= #v967:GetDescendants()) then false else true else false then
                    return v967
                end

                return nil
            end
        }

        local _ = function(arg155) --[[ ready ]] -- line: 4889
            local v964 = arg155

            if v964 then
                v964 = arg155:GetAttribute("DescendantCount")
            end

            return if v964 ~= nil then v964 <= #arg155:GetDescendants() and true else false
        end

        function t_82.Load(arg157) -- line: 4899
            -- upvalues:
            --  [1] t_82 (copy)
            --  [2] ReplicatedStorage (copy)

            local v969 = t_82.Get(arg157)

            if v969 then
                return v969
            end

            local MapThemeAssetsRequest = ReplicatedStorage:FindFirstChild("MapThemeAssetsRequest")

            if not MapThemeAssetsRequest then
                return nil
            end

            MapThemeAssetsRequest:FireServer(arg157)
            local v971

            repeat
                task.wait(0.25)
                v971 = t_82.Get(arg157)
            until v971 or os.clock() + 20 < os.clock()

            return v971
        end

        local function removeChristmasThemeAssets(arg158) -- line: 4914
            -- upvalues:
            --  [1] t_82 (copy)

            if not arg158 then
                return
            end

            local t_83 = {}
            local v972 = t_82.Get("Christmas")

            if v972 then
                for _, val_49 in pairs(v972:GetChildren()) do
                    t_83[val_49.Name] = true
                end
            end

            local function cleanupTree(arg159) -- line: 4925
                -- upvalues:
                --  [1] t_83 (copy)
                --  [2] cleanupTree (copy)

                if not arg159 then
                    return
                end

                if t_83[arg159.Name] then
                    arg159:Destroy()

                    return
                end

                for _, val_50 in pairs(arg159:GetChildren()) do
                    cleanupTree(val_50)
                end
            end

            for _, val_51 in pairs(arg158:GetChildren()) do
                cleanupTree(val_51)
            end
        end

        task.spawn(function() -- line: 4941
            -- upvalues:
            --  [1] MainScreenGui (copy)

            task.wait(0.5)
            local Maps_2 = MainScreenGui.Crew:FindFirstChild("Maps")

            if Maps_2 then
                Maps_2.Visible = false

                if not Maps_2:FindFirstChild("UIScale") then
                    local UIScale = Instance.new("UIScale")
                    UIScale.Scale = 1
                    UIScale.Parent = Maps_2
                end
            end
        end)

        local function restoreThemeOriginals() -- line: 4954
            local MAP = workspace:FindFirstChild("MAP")

            if not MAP or MAP:GetAttribute("ThemeApplied") ~= true then
                return
            end

            MAP:SetAttribute("ThemeApplied", nil)

            for _, descendant_5 in ipairs(MAP:GetDescendants()) do
                if descendant_5:IsA("BasePart") then
                    local ThemeOriginalColor = descendant_5:GetAttribute("ThemeOriginalColor")

                    if typeof(ThemeOriginalColor) == "Color3" then
                        descendant_5.Color = ThemeOriginalColor
                        local ThemeOriginalMaterial = descendant_5:GetAttribute(
                            "ThemeOriginalMaterial"
                        )

                        if typeof(ThemeOriginalMaterial) == "string" and Enum.Material[ThemeOriginalMaterial] then
                            descendant_5.Material = Enum.Material[ThemeOriginalMaterial]
                        end

                        descendant_5:SetAttribute("ThemeOriginalColor", nil)
                        descendant_5:SetAttribute("ThemeOriginalMaterial", nil)
                    end
                end
            end
        end

        local function recolorTheme(arg160, arg161, arg162, arg163) -- line: 4971
            local t_84 = {}

            for _, val_52 in ipairs(arg161) do
                t_84[val_52:ToHex()] = true
            end

            arg160:SetAttribute("ThemeApplied", true)

            for _, descendant_6 in ipairs(arg160:GetDescendants()) do
                if descendant_6:IsA("BasePart") and t_84[descendant_6.Color:ToHex()] then
                    if descendant_6:GetAttribute("ThemeOriginalColor") == nil then
                        descendant_6:SetAttribute("ThemeOriginalColor", descendant_6.Color)
                        descendant_6:SetAttribute(
                            "ThemeOriginalMaterial",
                            descendant_6.Material.Name
                        )
                    end

                    descendant_6.Color = arg162
                    descendant_6.Material = arg163
                end
            end
        end

        local color_20 = Color3.fromRGB(138, 171, 133)
        local color_21 = Color3.fromRGB(75, 151, 75)
        local v978 = Color3.fromRGB(44, 101, 29)
        local t_85 = { color_20, color_21, v978, Color3.fromRGB(58, 125, 21) }

        local function ChangeMapTheme(arg164) -- line: 4990
            -- upvalues:
            --  [1] v963 (ref)
            --  [2] removeChristmasThemeAssets (copy)
            --  [3] MainScreenGui (copy)
            --  [4] restoreThemeOriginals (copy)
            --  [5] recolorTheme (copy)
            --  [6] t_85 (copy)
            --  [7] t_82 (copy)

            local MAP_1 = workspace.MAP

            if not MAP_1 then
                return
            end

            _G.GunSpreadMultiplier = 0.065

            if if v963 == "Christmas" then not (arg164 == "Christmas") else not (MAP_1:GetAttribute(
                "ChristmasThemeActive"
            ) ~= true) and not (arg164 == "Christmas") then
                removeChristmasThemeAssets(MAP_1)
                MAP_1:SetAttribute("ChristmasThemeActive", nil)
            end

            v963 = arg164
            pcall(function() -- line: 5003
                -- upvalues:
                --  [1] arg164 (copy)

                game:GetService("ReplicatedStorage").MainRemotes.MainRemoteEvent:FireServer(
                    "ChangeSettings",
                    "MapTheme",
                    arg164
                )
            end)
            local Maps_3 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List:FindFirstChild("Maps")

            if Maps_3 then
                local v979 = Maps_3:IsA("TextButton") and Maps_3 or Maps_3:FindFirstChild(
                    "TextButton"
                )

                if v979 then
                    v979.Text = arg164
                end
            end

            restoreThemeOriginals()

            if arg164 == "Default" then
                return
            end

            if arg164 == "Sakura" then
                recolorTheme(MAP_1, t_85, Color3.fromRGB(171, 132, 148), Enum.Material.Grass)

                return
            end

            if arg164 == "Christmas" then
                MAP_1:SetAttribute("ChristmasThemeActive", true)
                local v982 = t_82.Load("Christmas")

                if v963 ~= "Christmas" then
                    return
                end

                if v982 then
                    for _, val_53 in pairs(v982:GetChildren()) do
                        if not MAP_1:FindFirstChild(val_53.Name) then
                            val_53:Clone().Parent = MAP_1
                        end
                    end
                end

                recolorTheme(
                    MAP_1,
                    { Color3.fromRGB(138, 171, 133), Color3.fromRGB(75, 151, 75) },
                    Color3.fromRGB(255, 255, 255),
                    Enum.Material.Snow
                )
            end
        end

        v978 = 0.5
        task.wait(v978)
        local Maps_4 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List:FindFirstChild("Maps")

        if Maps_4 then
            v978 = Maps_4:IsA("TextButton") and Maps_4 or Maps_4:FindFirstChild("TextButton")

            if v978 then
                v978.Text = v963
                v5(v978.Activated:Connect(function() -- line: 5045
                    -- upvalues:
                    --  [1] MainScreenGui (copy)
                    --  [2] TweenService (copy)

                    local Maps_5 = MainScreenGui.Crew:FindFirstChild("Maps")

                    if Maps_5 then
                        Maps_5.Visible = true
                        local UIScale_1 = Maps_5:FindFirstChild("UIScale")

                        if UIScale_1 then
                            UIScale_1.Scale = 0
                            TweenService:Create(
                                UIScale_1,
                                TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                                { Scale = 1 }
                            ):Play()
                        end

                        local Arrow = Maps_5:FindFirstChild("Arrow")

                        if Arrow then
                            Arrow.Rotation = 0
                            TweenService:Create(
                                Arrow,
                                TweenInfo.new(
                                    0.6,
                                    Enum.EasingStyle.Quad,
                                    Enum.EasingDirection.InOut
                                ),
                                { Rotation = 180 }
                            ):Play()
                        end
                    end
                end))
            end
        end

        local Maps_6 = MainScreenGui.Crew:FindFirstChild("Maps")

        if Maps_6 then
            v978 = Maps_6:FindFirstChild("Default")

            if v978 and (v978:IsA("TextButton") or v978:IsA("GuiButton")) then
                v5(v978.Activated:Connect(function() -- line: 5076
                    -- upvalues:
                    --  [1] ChangeMapTheme (copy)

                    ChangeMapTheme("Default")
                end))
            end

            v978 = Maps_6:FindFirstChild("Sakura")

            if v978 and (v978:IsA("TextButton") or v978:IsA("GuiButton")) then
                v5(v978.Activated:Connect(function() -- line: 5083
                    -- upvalues:
                    --  [1] ChangeMapTheme (copy)

                    ChangeMapTheme("Sakura")
                end))
            end

            v978 = Maps_6:FindFirstChild("Christmas")

            if v978 and (v978:IsA("TextButton") or v978:IsA("GuiButton")) then
                v5(v978.Activated:Connect(function() -- line: 5090
                    -- upvalues:
                    --  [1] ChangeMapTheme (copy)

                    ChangeMapTheme("Christmas")
                end))
            end

            v978 = Maps_6:FindFirstChild("Close") or Maps_6:FindFirstChild("CloseButton") or Maps_6:FindFirstChild(
                "Cancel"
            )

            if v978 and (v978:IsA("TextButton") or v978:IsA("GuiButton")) then
                v5(v978.MouseButton1Click:Connect(function() -- line: 5097
                    -- upvalues:
                    --  [1] Maps_6 (copy)
                    --  [2] TweenService (copy)
                    --  [3] v5 (ref)

                    local UIScale_2 = Maps_6:FindFirstChild("UIScale")

                    if UIScale_2 then
                        local v989 = TweenService:Create(
                            UIScale_2,
                            TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In),
                            { Scale = 0 }
                        )
                        v989:Play()
                        v5(v989.Completed:Connect(function() -- line: 5105
                            -- upvalues:
                            --  [1] Maps_6 (ref)

                            Maps_6.Visible = false
                        end))
                    else
                        Maps_6.Visible = false
                    end

                    local Arrow_1 = Maps_6:FindFirstChild("Arrow")

                    if Arrow_1 then
                        TweenService:Create(
                            Arrow_1,
                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
                            { Rotation = 0 }
                        ):Play()
                    end
                end))
            end
        end

        v978 = LocalPlayer_3.DataFolder.Information.Headless.Value

        if v978 == true then
            v726 = true
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch
            v978.BackgroundColor3 = Color3.new(0, 1, 0)
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch
            v978.Position = UDim2.new(0.5, 0, 0, 0)
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke
            v978.Color = Color3.new(0, 1, 0)
        end

        v978 = LocalPlayer_3.DataFolder.Information.Korblox.Value

        if v978 == true then
            v733 = true
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch
            v978.BackgroundColor3 = Color3.new(0, 1, 0)
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch
            v978.Position = UDim2.new(0.5, 0, 0, 0)
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke
            v978.Color = Color3.new(0, 1, 0)
        end

        v978 = LocalPlayer_3.DataFolder.Information.ZombieAnim.Value

        if v978 == true then
            v740 = true
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Zombie.SwitchFrame.Switch
            v978.BackgroundColor3 = Color3.new(0, 1, 0)
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Zombie.SwitchFrame.Switch
            v978.Position = UDim2.new(0.5, 0, 0, 0)
        end

        v978 = LocalPlayer_3.DataFolder.Information.Night.Value

        if v978 == true then
            v978 = 6
            Lighting.ClockTime = v978
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Night.SwitchFrame.Switch
            v978.BackgroundColor3 = Color3.new(0, 1, 0)
            v978 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Night.SwitchFrame.Switch
            v978.Position = UDim2.new(0.5, 0, 0, 0)
        end

        v978 = false
        local v992 = _G.__ShaderMapParts

        if not v992 then
            v992 = setmetatable({}, { __mode = "v" })
        end

        _G.__ShaderMapParts = v992
        local v993 = _G.__ShadedParts

        if not v993 then
            v993 = setmetatable({}, { __mode = "k" })
        end

        _G.__ShadedParts = v993
        local Shaders = LocalPlayer_4.DataFolder.Information:WaitForChild("Shaders")
        local LowGFX = LocalPlayer_4.DataFolder.Information:WaitForChild("LowGFX")
        v978 = Shaders.Value
        _G.ShadersEnabled = v978
        local t_86 = {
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

        local function isLowGFXEnabled() -- line: 5184
            -- upvalues:
            --  [1] LowGFX (copy)

            return _G.Reduce_Lag == true or LowGFX.Value == true
        end

        if isLowGFXEnabled() and v978 then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                0,
                1,
                0.0313725
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )

            for _, val_54 in pairs(Lighting:GetChildren()) do
                if val_54.Name == "ShaderEffect" then
                    val_54:Destroy()
                end
            end

            Lighting.Brightness = t_86.Brightness
            Lighting.GlobalShadows = t_86.GlobalShadows
            Lighting.OutdoorAmbient = t_86.OutdoorAmbient
            Lighting.EnvironmentDiffuseScale = t_86.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = t_86.EnvironmentSpecularScale
            Lighting.ShadowSoftness = t_86.ShadowSoftness
            Lighting.Ambient = t_86.Ambient
            Lighting.ClockTime = t_86.ClockTime
            Lighting.GeographicLatitude = t_86.GeographicLatitude
            Lighting.FogColor = t_86.FogColor
            Lighting.FogEnd = t_86.FogEnd
            Lighting.FogStart = t_86.FogStart
            local ShaderEffect_ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            ShaderEffect_ColorCorrectionEffect.Name = "ShaderEffect"
            ShaderEffect_ColorCorrectionEffect.Brightness = 0.02
            ShaderEffect_ColorCorrectionEffect.Contrast = 0.15
            ShaderEffect_ColorCorrectionEffect.Saturation = 0.2
            ShaderEffect_ColorCorrectionEffect.TintColor = Color3.new(1, 0.98, 0.95)
            ShaderEffect_ColorCorrectionEffect.Parent = Lighting
            local New_44 = Instance.new("BloomEffect")
            New_44.Name = "ShaderEffect"
            New_44.Intensity = 0.15
            New_44.Size = 24
            New_44.Threshold = 0.8
            New_44.Parent = Lighting
            local New_45 = Instance.new("Atmosphere")
            New_45.Name = "ShaderEffect"
            New_45.Density = 0.15
            New_45.Offset = 0.3
            New_45.Color = Color3.new(0.8, 0.85, 1)
            New_45.Decay = Color3.new(0.5, 0.5, 0.5)
            New_45.Glare = 0.2
            New_45.Haze = 0.1
            New_45.Parent = Lighting

            local function ShaderApplyIDK(u1: userdata) -- line: 5238
                -- upvalues:
                --  [1] v978 (ref)
                --  [2] v993 (ref)
                --  [3] v992 (ref)

                if not u1 then
                    return
                end

                for key_76, val_55 in ipairs(u1:GetDescendants()) do
                    if key_76 % 1000 == 0 then
                        task.wait()

                        if not v978 then
                            return
                        end
                    end

                    if val_55:IsA("BasePart") and val_55.Transparency < 0.5 and not v993[val_55] then
                        v993[val_55] = true

                        if not val_55:GetAttribute("OriginalMaterial") then
                            val_55:SetAttribute("OriginalMaterial", val_55.Material.Name)
                        end

                        if not val_55:GetAttribute("OriginalReflectance") then
                            val_55:SetAttribute("OriginalReflectance", val_55.Reflectance)
                        end

                        local Name_4 = val_55.Material.Name

                        if Name_4 == "Wood" or Name_4 == "WoodPlanks" then
                            val_55.Material = Enum.Material.Wood
                            val_55.Reflectance = math.min(val_55.Reflectance + 0.05, 0.2)
                        elseif Name_4 == "Metal" or Name_4 == "SmoothMetal" then
                            val_55.Material = Enum.Material.Metal
                            val_55.Reflectance = math.min(val_55.Reflectance + 0.15, 0.4)
                        elseif Name_4 == "Glass" then
                            val_55.Material = Enum.Material.Glass
                            val_55.Transparency = math.min(val_55.Transparency + 0.1, 0.7)
                            val_55.Reflectance = math.min(val_55.Reflectance + 0.2, 0.5)
                        elseif Name_4 == "Concrete" then
                            val_55.Material = Enum.Material.Concrete
                            val_55.Reflectance = math.min(val_55.Reflectance + 0.03, 0.1)
                        elseif Name_4 == "Plastic" or Name_4 == "SmoothPlastic" then
                            val_55.Material = Enum.Material.Plastic
                            val_55.Reflectance = math.min(val_55.Reflectance + 0.1, 0.3)
                        elseif Name_4 == "Marble" or Name_4 == "Stone" then
                            val_55.Material = Enum.Material.Slate
                            val_55.Reflectance = math.min(val_55.Reflectance + 0.05, 0.15)
                        else
                            val_55.Material = Enum.Material.SmoothPlastic
                            val_55.Reflectance = math.min(val_55.Reflectance + 0.1, 0.25)
                        end

                        table.insert(v992, val_55)
                    end
                end
            end

            local MAP_2 = workspace:FindFirstChild("MAP")

            if MAP_2 then
                task.spawn(function() -- line: 5288
                    -- upvalues:
                    --  [1] ShaderApplyIDK (copy)
                    --  [2] MAP_2 (copy)

                    ShaderApplyIDK(MAP_2:FindFirstChild("Map"))
                    ShaderApplyIDK(MAP_2:FindFirstChild("Indestructible"))
                end)
            end
        elseif not isLowGFXEnabled() and v978 then
            v978 = false
            _G.ShadersEnabled = false
            MainRemoteEvent:FireServer("ChangeSettings", "Shaders", false)
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0.839216,
                0.180392,
                0.180392
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                1,
                0,
                0.0156863
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.Position = UDim2.new(
                0,
                0,
                0,
                0
            )
        end

        v5(MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5303
                -- upvalues:
                --  [1] LowGFX (copy)
                --  [2] v978 (ref)
                --  [3] MainRemoteEvent (copy)
                --  [4] TweenService (copy)
                --  [5] MainScreenGui (copy)
                --  [6] Lighting (copy)
                --  [7] t_86 (copy)
                --  [8] v993 (ref)
                --  [9] v992 (ref)

                if not (_G.Reduce_Lag == true or LowGFX.Value == true) and not v978 then
                    _G.Notification("Shaders can only be enabled when LowGFX mode is on")

                    return
                end

                v978 = not v978
                _G.ShadersEnabled = v978
                MainRemoteEvent:FireServer("ChangeSettings", "Shaders", v978)

                if v978 then
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    local v1001 = TweenService
                    local UIStroke_23 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke
                    v1001:Create(
                        UIStroke_23,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()

                    for _, val_56 in pairs(Lighting:GetChildren()) do
                        if val_56.Name == "ShaderEffect" then
                            val_56:Destroy()
                        end
                    end

                    Lighting.Brightness = t_86.Brightness
                    Lighting.GlobalShadows = t_86.GlobalShadows
                    Lighting.OutdoorAmbient = t_86.OutdoorAmbient
                    Lighting.EnvironmentDiffuseScale = t_86.EnvironmentDiffuseScale
                    Lighting.EnvironmentSpecularScale = t_86.EnvironmentSpecularScale
                    Lighting.ShadowSoftness = t_86.ShadowSoftness
                    Lighting.Ambient = t_86.Ambient
                    Lighting.ClockTime = t_86.ClockTime
                    Lighting.GeographicLatitude = t_86.GeographicLatitude
                    Lighting.FogColor = t_86.FogColor
                    Lighting.FogEnd = t_86.FogEnd
                    Lighting.FogStart = t_86.FogStart
                    local ColorCorrectionEffect_1 = Instance.new("ColorCorrectionEffect")
                    ColorCorrectionEffect_1.Name = "ShaderEffect"
                    ColorCorrectionEffect_1.Brightness = 0.02
                    ColorCorrectionEffect_1.Contrast = 0.15
                    ColorCorrectionEffect_1.Saturation = 0.2
                    ColorCorrectionEffect_1.TintColor = Color3.new(1, 0.98, 0.95)
                    ColorCorrectionEffect_1.Parent = Lighting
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

                    local function ShaderApplyIDK_1(u2: userdata) --[[ ShaderApplyIDK ]] -- line: 5371
                        -- upvalues:
                        --  [1] v978 (ref)
                        --  [2] v993 (ref)
                        --  [3] v992 (ref)

                        if not u2 then
                            return
                        end

                        for key_78, val_57 in ipairs(u2:GetDescendants()) do
                            if key_78 % 1000 == 0 then
                                task.wait()

                                if not v978 then
                                    return
                                end
                            end

                            if val_57:IsA("BasePart") and val_57.Transparency < 0.5 and not v993[val_57] then
                                v993[val_57] = true

                                if not val_57:GetAttribute("OriginalMaterial") then
                                    val_57:SetAttribute("OriginalMaterial", val_57.Material.Name)
                                end

                                if not val_57:GetAttribute("OriginalReflectance") then
                                    val_57:SetAttribute("OriginalReflectance", val_57.Reflectance)
                                end

                                local Name_5 = val_57.Material.Name

                                if Name_5 == "Wood" or Name_5 == "WoodPlanks" then
                                    val_57.Material = Enum.Material.Wood
                                    val_57.Reflectance = math.min(val_57.Reflectance + 0.05, 0.2)
                                elseif Name_5 == "Metal" or Name_5 == "SmoothMetal" then
                                    val_57.Material = Enum.Material.Metal
                                    val_57.Reflectance = math.min(val_57.Reflectance + 0.15, 0.4)
                                elseif Name_5 == "Glass" then
                                    val_57.Material = Enum.Material.Glass
                                    val_57.Transparency = math.min(val_57.Transparency + 0.1, 0.7)
                                    val_57.Reflectance = math.min(val_57.Reflectance + 0.2, 0.5)
                                elseif Name_5 == "Concrete" then
                                    val_57.Material = Enum.Material.Concrete
                                    val_57.Reflectance = math.min(val_57.Reflectance + 0.03, 0.1)
                                elseif Name_5 == "Plastic" or Name_5 == "SmoothPlastic" then
                                    val_57.Material = Enum.Material.Plastic
                                    val_57.Reflectance = math.min(val_57.Reflectance + 0.1, 0.3)
                                elseif Name_5 == "Marble" or Name_5 == "Stone" then
                                    val_57.Material = Enum.Material.Slate
                                    val_57.Reflectance = math.min(val_57.Reflectance + 0.05, 0.15)
                                else
                                    val_57.Material = Enum.Material.SmoothPlastic
                                    val_57.Reflectance = math.min(val_57.Reflectance + 0.1, 0.25)
                                end

                                table.insert(v992, val_57)
                            end
                        end
                    end

                    local MAP_3 = workspace:FindFirstChild("MAP")

                    if MAP_3 then
                        task.spawn(function() -- line: 5421
                            -- upvalues:
                            --  [1] ShaderApplyIDK_1 (copy)
                            --  [2] MAP_3 (copy)

                            ShaderApplyIDK_1(MAP_3:FindFirstChild("Map"))
                            ShaderApplyIDK_1(MAP_3:FindFirstChild("Indestructible"))
                        end)

                        return
                    end
                else
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                    ):Play()
                    local v1008 = TweenService
                    local UIStroke_24 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke
                    v1008:Create(
                        UIStroke_24,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { Color = Color3.new(1, 0, 0.0156863) }
                    ):Play()
                    TweenService:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        { Position = UDim2.new(0, 0, 0, 0) }
                    ):Play()

                    for _, val_58 in pairs(Lighting:GetChildren()) do
                        if val_58.Name == "ShaderEffect" then
                            val_58:Destroy()
                        end
                    end

                    for _, val_59 in pairs(v992) do
                        if val_59 and val_59.Parent then
                            local OriginalMaterial = val_59:GetAttribute("OriginalMaterial")

                            if OriginalMaterial then
                                local Success_10, Result_10 = pcall(function() -- line: 5447
                                    -- upvalues:
                                    --  [1] OriginalMaterial (copy)

                                    return Enum.Material[OriginalMaterial]
                                end)

                                if Success_10 then
                                    val_59.Material = Result_10
                                end
                            end

                            local OriginalReflectance = val_59:GetAttribute("OriginalReflectance")

                            if OriginalReflectance then
                                val_59.Reflectance = OriginalReflectance
                            else
                                val_59.Reflectance = math.max(val_59.Reflectance - 0.1, 0)
                            end
                        end
                    end

                    v992 = setmetatable({}, { __mode = "v" })
                    _G.__ShaderMapParts = v992
                    v993 = setmetatable({}, { __mode = "k" })
                    _G.__ShadedParts = v993
                    Lighting.Brightness = t_86.Brightness
                    Lighting.GlobalShadows = t_86.GlobalShadows
                    Lighting.OutdoorAmbient = t_86.OutdoorAmbient
                    Lighting.EnvironmentDiffuseScale = t_86.EnvironmentDiffuseScale
                    Lighting.EnvironmentSpecularScale = t_86.EnvironmentSpecularScale
                    Lighting.ShadowSoftness = t_86.ShadowSoftness
                    Lighting.Ambient = t_86.Ambient
                    Lighting.ClockTime = t_86.ClockTime
                    Lighting.GeographicLatitude = t_86.GeographicLatitude
                    Lighting.FogColor = t_86.FogColor
                    Lighting.FogEnd = t_86.FogEnd
                    Lighting.FogStart = t_86.FogStart
                end
            end
        ))
        local Report = MainScreenGui.Report
        local ReportFrame = Report.ReportFrame
        local ScrollingFrame_3 = ReportFrame.ScrollingFrame
        local SelectReport = Report.SelectReport
        local SelectedPlr = SelectReport.SelectedPlr
        local ReportSent = Report.ReportSent
        local v1012 = nil
        local SearchBar = ReportFrame.SearchBar
        local Template_3 = ScrollingFrame_3.Template

        local function v_u_884() -- line: 5494
            -- upvalues:
            --  [1] ScrollingFrame_3 (copy)
            --  [2] SearchBar (copy)
            --  [3] LocalPlayer_3 (copy)
            --  [4] Template_3 (copy)
            --  [5] v5 (ref)
            --  [6] SelectedPlr (copy)
            --  [7] v1012 (ref)
            --  [8] ReportFrame (copy)
            --  [9] SelectReport (copy)

            for _, child_20 in ipairs(ScrollingFrame_3:GetChildren()) do
                if child_20:IsA("Frame") and child_20.Name ~= "Template" then
                    child_20:Destroy()
                end
            end

            local players_1 = game.Players:GetPlayers()
            table.sort(players_1, function(arg165, arg166) -- line: 5501
                return arg165.Name:lower() < arg166.Name:lower() and true
            end)
            local v1016 = SearchBar.Text:lower()

            for _, val_60 in ipairs(players_1) do
                if val_60 ~= LocalPlayer_3 then
                    if val_60.DisplayName:lower():find(v1016) or val_60.Name:lower():find(v1016) then
                        local v1019 = Template_3:Clone()
                        v1019.Name = val_60.Name
                        v1019.UserID.Text = tostring(val_60.UserId)
                        v1019.PlayerName.Text = val_60.DisplayName .. " (@" .. val_60.Name .. ")"
                        v1019.PlayerAvatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_60.UserId .. "&w=150&h=150"
                        v1019.Visible = true
                        v1019.Parent = ScrollingFrame_3
                        v5(v1019.Report.MouseButton1Click:Connect(function() -- line: 5519
                            -- upvalues:
                            --  [1] SelectedPlr (ref)
                            --  [2] val_60 (copy)
                            --  [3] v1012 (ref)
                            --  [4] ReportFrame (ref)
                            --  [5] SelectReport (ref)

                            SelectedPlr.Visible = true
                            SelectedPlr.UserID.Text = tostring(val_60.UserId)
                            SelectedPlr.PlayerName.Text = val_60.DisplayName .. " (@" .. val_60.Name .. ")"
                            SelectedPlr.AvatarIcon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_60.UserId .. "&w=150&h=150"
                            v1012 = val_60
                            ReportFrame.Visible = false
                            SelectReport.Visible = true
                        end))
                    end
                end
            end
        end

        local Report_1 = MainScreenGui.Crew.BottomLeft.Frame.Report
        local Text_3 = SearchBar:GetPropertyChangedSignal("Text")
        v5(Text_3:Connect(function() -- line: 5534
            -- upvalues:
            --  [1] v_u_884 (copy)

            v_u_884()
        end))

        local function v_u_890(arg167) -- line: 5537
            -- upvalues:
            --  [1] v1012 (ref)
            --  [2] MainRemoteEvent (copy)
            --  [3] SelectedPlr (copy)
            --  [4] SelectReport (copy)
            --  [5] ReportFrame (copy)
            --  [6] ReportSent (copy)
            --  [7] v5 (ref)
            --  [8] v_u_884 (copy)

            local v1021 = v1012

            if v1021 then
                MainRemoteEvent:FireServer("REPORT_PLAYER", v1021, arg167)
                v1012 = nil
                SelectedPlr.Visible = false
                SelectReport.Visible = false
                ReportFrame.Visible = false
                ReportSent.Visible = true
                task.wait(2)
                local tweenInfo_50 = TweenInfo.new(
                    0.5,
                    Enum.EasingStyle.Quad,
                    Enum.EasingDirection.Out
                )
                local t_93 = { Position = UDim2.new(3.394, 0, -0.322, 0) }
                local tween = game:GetService("TweenService"):Create(ReportSent, tweenInfo_50, t_93)
                tween:Play()
                v5(tween.Completed:Connect(function() -- line: 5553
                    -- upvalues:
                    --  [1] ReportSent (ref)
                    --  [2] ReportFrame (ref)
                    --  [3] v_u_884 (ref)

                    ReportSent.Visible = false
                    ReportSent.Position = UDim2.new(0.224, 0, -0.375, 0)
                    ReportFrame.Visible = true
                    v_u_884()
                end))
            end
        end

        v5(Report_1.MouseButton1Click:Connect(function() -- line: 5561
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

            for _, val_61 in ipairs(ScrollingFrame_3:GetChildren()) do
                if val_61:IsA("Frame") and val_61.Name ~= "Template" then
                    val_61:Destroy()
                end
            end
        end))
        v5(ReportFrame.Parent.CloseButton.MouseButton1Click:Connect(function() -- line: 5577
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

            for _, child_21 in ipairs(ScrollingFrame_3:GetChildren()) do
                if child_21:IsA("Frame") and child_21.Name ~= "Template" then
                    child_21:Destroy()
                end
            end
        end))
        Report_1 = SelectReport.ScrollingFrame
        v5(Report_1.AimManipulation.ImageButton.MouseButton1Click:Connect(function() -- line: 5589
            -- upvalues:
            --  [1] v_u_890 (copy)

            v_u_890("AimManipulation")
        end))
        v5(Report_1.Teleport.ImageButton.MouseButton1Click:Connect(function() -- line: 5592
            -- upvalues:
            --  [1] v_u_890 (copy)

            v_u_890("Teleport")
        end))
        v5(Report_1.Flying.ImageButton.MouseButton1Click:Connect(function() -- line: 5595
            -- upvalues:
            --  [1] v_u_890 (copy)

            v_u_890("Flying")
        end))
        local Other = Report_1.Other
        v5(Other.ImageButton.MouseButton1Click:Connect(function() -- line: 5599
            -- upvalues:
            --  [1] Other (copy)
            --  [2] v_u_890 (copy)

            local Text_4 = Other.NOTE.Text

            if Text_4 and Text_4 ~= "" then
                v_u_890(Text_4)
                Other.NOTE.Text = ""
            end
        end))
        Report_1 = SelectReport:GetPropertyChangedSignal("Visible")
        v5(Report_1:Connect(function() -- line: 5606
            -- upvalues:
            --  [1] SelectReport (copy)
            --  [2] Other (copy)

            if not SelectReport.Visible then
                Other.NOTE.Text = ""
            end
        end))
        task.spawn(function() -- line: 5613
            -- upvalues:
            --  [1] LocalPlayer_3 (copy)
            --  [2] ChangeMapTheme (copy)

            task.wait(1)
            local DataFolder_4 = LocalPlayer_3:FindFirstChild("DataFolder")
            local v1027 = DataFolder_4

            if v1027 then
                v1027 = DataFolder_4:FindFirstChild("Information")
            end

            local v1028 = v1027
            v1027 = v1028

            if v1027 then
                v1027 = v1028:FindFirstChild("MapTheme")
            end

            local MAP_4 = workspace:FindFirstChild("MAP")
            local v1029 = MAP_4

            if v1029 then
                v1029 = if MAP_4:GetAttribute("ThemeApplied") ~= true then if MAP_4:GetAttribute(
                    "ChristmasThemeActive"
                ) ~= true then false else true else true
            end

            if
                v1027
                and typeof(v1027.Value) == "string"
                and v1027.Value ~= ""
                and (v1027.Value ~= "Default" or v1029)
            then
                pcall(function() -- line: 5622
                    -- upvalues:
                    --  [1] ChangeMapTheme (ref)
                    --  [2] v1027 (copy)

                    ChangeMapTheme(v1027.Value)
                end)
            end
        end)

        if
            MainScreenGui.Crew.BottomLeft.Frame:FindFirstChild("Vehicle")
            and MainScreenGui:FindFirstChild("SpawnVehicle")
        then
            v5(MainScreenGui.Crew.BottomLeft.Frame.Vehicle.MouseButton1Click:Connect(function() -- line: 5627
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.SpawnVehicle.Visible = not MainScreenGui.SpawnVehicle.Visible
            end))
            local v1031 = false
            v5(MainScreenGui.SpawnVehicle.Body.Spawn.MouseButton1Click:Connect(function() -- line: 5631
                -- upvalues:
                --  [1] v1031 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                if not v1031 then
                    v1031 = true
                    MainRemoteEvent:FireServer("SpawnVehicle")
                    MainScreenGui.SpawnVehicle.Visible = false
                    task.wait(0.25)
                    v1031 = false
                end
            end))
        end

        if
            MainScreenGui.Crew.BottomLeft.Frame:FindFirstChild("Task")
            and MainScreenGui:FindFirstChild("ChallengeTask")
        then
            local v1032 = false
            v5(MainScreenGui.Crew.BottomLeft.Frame.Task.MouseButton1Click:connect(function() -- line: 5643
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] v1032 (ref)
                --  [3] ReplicatedStorage (copy)
                --  [4] MainRemoteEvent (copy)
                --  [5] v5 (ref)

                MainScreenGui.ChallengeTask.Visible = not MainScreenGui.ChallengeTask.Visible

                if not v1032 and MainScreenGui.ChallengeTask.Visible then
                    v1032 = true

                    for _, val_62 in pairs(MainScreenGui.ChallengeTask.Body.TaskFrame:GetChildren()) do
                        if val_62:IsA("Frame") and val_62.Name ~= "Template" then
                            val_62:Destroy()
                        end
                    end

                    local v1034, v1035 = ReplicatedStorage.RemoteFunction.RemoteFunction:InvokeServer(
                        "LoadTask"
                    )
                    local v1036 = v1035 * 604800
                    local t_94 = {
                        day = math.round(v1036 / 86400 % 31),
                        hour = math.round(v1036 / 3600 % 24),
                        min = math.round(v1036 / 60 % 60)
                    }
                    MainScreenGui.ChallengeTask.Body.Reset.Text = t_94.day .. ":" .. t_94.hour .. ":" .. t_94.min
                    local Value_8 = MainRemoteEvent.DataFolder.TaskClaimed.Value
                    local decodedValue = game:GetService("HttpService"):JSONDecode(
                        MainRemoteEvent.DataFolder.TaskInfo.Value
                    )
                    local decodedValue_1 = game:GetService("HttpService"):JSONDecode(Value_8)

                    for key_86, val_63 in pairs(v1034) do
                        local v1037 = decodedValue[val_63[2][1]] or 0
                        local v1038 = MainScreenGui.ChallengeTask.Body.TaskFrame.Template:Clone()
                        v1038.Visible = true
                        v1038.Name = val_63[2][1]
                        v1038.ImageLabel.Image = val_63[3]
                        v1038.Frame.TaskText.Text = val_63[4]
                        v1038.Frame.AmountText.Text = v1037 .. "/" .. val_63[2][2]
                        v1038.Frame.Frame.GreenBar.Size = UDim2.new(
                            math.clamp(v1037 / val_63[2][2], 0, 1),
                            0,
                            1,
                            0
                        )
                        v1038.Frame.RewardText.Text = val_63[1][2]

                        if decodedValue_1[tostring(key_86)] then
                            v1038.Frame.ClaimButton.Text = "CLAIMED"
                        else
                            v1038.Frame.UIStroke.Enabled = false
                        end

                        v1038.Parent = MainScreenGui.ChallengeTask.Body.TaskFrame
                        v5(v1038.Frame.ClaimButton.MouseButton1Click:Connect(function() -- line: 5691
                            -- upvalues:
                            --  [1] MainRemoteEvent (ref)
                            --  [2] key_86 (copy)
                            --  [3] v1037 (copy)
                            --  [4] val_63 (copy)
                            --  [5] v1038 (copy)

                            MainRemoteEvent:FireServer("ClaimTask", key_86)

                            if v1037 >= val_63[2][2] then
                                v1038.Frame.UIStroke.Enabled = true
                                v1038.Frame.ClaimButton.Text = "CLAIMED"
                            end
                        end))
                    end

                    task.wait(1)
                    v1032 = false
                end
            end))
            v5(MainScreenGui.ChallengeTask.Body.CloseButton.MouseButton1Click:connect(function() -- line: 5703
                -- upvalues:
                --  [1] MainScreenGui (copy)

                MainScreenGui.ChallengeTask.Visible = false
            end))
        end

        if LocalPlayer_3.DataFolder.Information:FindFirstChild("DH") then
            applyDHBarSetting(LocalPlayer_3.DataFolder.Information.DH.Value)
        end

        InventoryVisibility_m.SetCoreGuiEnabled(StarterGui_1, Enum.CoreGuiType.EmotesMenu, true)

        if BattleRoyaleWinner then
            _G.__BRWinner = BattleRoyaleWinner
        end

        (function() -- line: 5715
            -- upvalues:
            --  [1] v5 (ref)

            local Players_3 = game:GetService("Players")
            local ReplicatedStorage_1 = game:GetService("ReplicatedStorage")
            local Lighting_1 = game:GetService("Lighting")
            local LocalPlayer_11 = Players_3.LocalPlayer
            local MainRemoteEvent_1 = ReplicatedStorage_1:WaitForChild("MainRemotes"):WaitForChild(
                "MainRemoteEvent"
            )
            local MainScreenGui_2 = LocalPlayer_11:WaitForChild("PlayerGui"):WaitForChild(
                "MainScreenGui"
            )
            local List_2 = MainScreenGui_2.Crew.Settings.Frame.InnerFrame.List

            local _ = function(arg168, arg169) --[[ saveSetting ]] -- line: 5726
                -- upvalues:
                --  [1] MainRemoteEvent_1 (copy)

                MainRemoteEvent_1:FireServer("ChangeSettings", arg168, arg169)
            end

            local DataFolder_6 = LocalPlayer_11:WaitForChild("DataFolder", 30)
            local v1042 = DataFolder_6

            if v1042 then
                v1042 = DataFolder_6:WaitForChild("Information", 30)
            end

            local v1043 = v1042

            local _ = function(arg170) --[[ readSetting ]] -- line: 5732
                -- upvalues:
                --  [1] v1043 (ref)

                local v1044 = v1043

                if v1044 then
                    v1044 = v1043:FindFirstChild(arg170)
                end

                if v1044 then
                    return v1044.Value
                end

                return nil
            end

            task.wait(1)
            pcall(function() -- line: 5739
                -- upvalues:
                --  [1] List_2 (copy)
                --  [2] MainScreenGui_2 (copy)
                --  [3] v5 (ref)
                --  [4] MainRemoteEvent_1 (copy)
                --  [5] v1043 (ref)

                local TextButton_5 = List_2.Stats.SwitchFrame.TextButton
                local StatsInformation = MainScreenGui_2:FindFirstChild("StatsInformation")
                v5(TextButton_5.Activated:Connect(function() -- line: 5742
                    -- upvalues:
                    --  [1] StatsInformation (copy)
                    --  [2] MainRemoteEvent_1 (ref)

                    task.defer(function() -- line: 5743
                        -- upvalues:
                        --  [1] StatsInformation (ref)
                        --  [2] MainRemoteEvent_1 (ref)

                        if StatsInformation then
                            MainRemoteEvent_1:FireServer(
                                "ChangeSettings",
                                "StatsOpen",
                                StatsInformation.Visible
                            )
                        end
                    end)
                end))
                local v1046 = v1043

                if v1046 then
                    v1046 = v1043:FindFirstChild("StatsOpen")
                end

                local v1047 = if v1046 then v1046.Value else nil

                if v1047 ~= nil and StatsInformation then
                    StatsInformation.Visible = if not v1047 then false else true
                end
            end)
            pcall(function() -- line: 5753
                -- upvalues:
                --  [1] List_2 (copy)
                --  [2] Lighting_1 (copy)
                --  [3] MainRemoteEvent_1 (copy)
                --  [4] v5 (ref)
                --  [5] v1043 (ref)

                local v1048 = List_2.ColorCorrection
                local ColorCorrection_1 = Lighting_1:FindFirstChild("ColorCorrection")

                local function persist() -- line: 5756
                    -- upvalues:
                    --  [1] ColorCorrection_1 (copy)
                    --  [2] MainRemoteEvent_1 (ref)

                    if ColorCorrection_1 then
                        MainRemoteEvent_1:FireServer(
                            "ChangeSettings",
                            "ColorCorrection",
                            ColorCorrection_1.Saturation
                        )
                    end
                end

                v5(v1048.Up.MouseButton1Click:Connect(function() -- line: 5759
                    -- upvalues:
                    --  [1] persist (copy)

                    task.defer(persist)
                end))
                v5(v1048.Down.MouseButton1Click:Connect(function() -- line: 5760
                    -- upvalues:
                    --  [1] persist (copy)

                    task.defer(persist)
                end))
                local v1051 = v1043

                if v1051 then
                    v1051 = v1043:FindFirstChild("ColorCorrection")
                end

                v1048 = if not v1051 then nil else v1051.Value

                if type(v1048) == "number" and ColorCorrection_1 then
                    ColorCorrection_1.Saturation = v1048
                end
            end)
            pcall(function() -- line: 5767
                -- upvalues:
                --  [1] ReplicatedStorage_1 (copy)
                --  [2] Lighting_1 (copy)
                --  [3] MainScreenGui_2 (copy)
                --  [4] v5 (ref)
                --  [5] MainRemoteEvent_1 (copy)
                --  [6] v1043 (ref)

                local function swapSky(arg171) -- line: 5768
                    -- upvalues:
                    --  [1] ReplicatedStorage_1 (ref)
                    --  [2] Lighting_1 (ref)

                    local MapSkybox = ReplicatedStorage_1:FindFirstChild("MapSkybox")

                    if not MapSkybox then
                        return
                    end

                    local v1052 = MapSkybox:FindFirstChild(arg171)

                    if not v1052 then
                        return
                    end

                    local Sky_3 = Lighting_1:FindFirstChildOfClass("Sky")
                    v1052:Clone().Parent = Lighting_1

                    if Sky_3 then
                        Sky_3:Destroy()
                    end
                end

                local v1053 = MainScreenGui_2:FindFirstChild("EditSkybox")
                local v1056

                if v1053 then
                    for _, val_64 in ipairs(v1053.Frame.InnerFrame.List:GetChildren()) do
                        if
                            val_64:IsA("Frame")
                            and val_64:FindFirstChild("Apply")
                            and val_64:FindFirstChild("TextLabel")
                        then
                            v5(val_64.Apply.Activated:Connect(function() -- line: 5783
                                -- upvalues:
                                --  [1] val_64 (copy)
                                --  [2] MainRemoteEvent_1 (ref)

                                MainRemoteEvent_1:FireServer(
                                    "ChangeSettings",
                                    "Skybox",
                                    val_64.TextLabel.Text
                                )
                            end))
                        end
                    end

                    v1056 = v1053.Frame:FindFirstChild("Reset")

                    if v1056 then
                        v5(v1056.Activated:Connect(function() -- line: 5790
                            -- upvalues:
                            --  [1] MainRemoteEvent_1 (ref)

                            MainRemoteEvent_1:FireServer("ChangeSettings", "Skybox", "Original")
                        end))
                    end
                end

                v1056 = v1043

                if v1056 then
                    v1056 = v1043:FindFirstChild("Skybox")
                end

                v1053 = if not v1056 then nil else v1056.Value

                if type(v1053) == "string" and v1053 ~= "" and v1053 ~= "Original" then
                    swapSky(v1053)
                end
            end)
        end)()
    end
end
