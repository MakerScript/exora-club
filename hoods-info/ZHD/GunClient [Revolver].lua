-- Script Path: game:GetService("Players").bearcomradio2.Backpack["[Revolver]"].GunClient
-- Took 0.02s to decompile.
-- Executor: Madium (2.0.0)

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Parent = script.Parent
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local v1 = LocalPlayer.Character

if not v1 then
    v1 = LocalPlayer.CharacterAdded:Wait()
end

local v2 = require(ReplicatedStorage.Modules.Maid).new()
v2:GiveTask(Parent.AncestryChanged:Connect(function() -- line: 15
    -- upvalues:
    --  [1] Parent (copy)
    --  [2] v2 (copy)

    if not Parent.Parent then
        v2:DoCleaning()
    end
end))
local GunHandler_m = require(ReplicatedStorage.Modules.GunHandler)
local Ammo = Parent:WaitForChild("Ammo", 5)

if not Ammo then
    warn("Ammo not found for", Parent.Name)

    return
end

local Handle = Parent:WaitForChild("Handle")
local cframe = CFrame.new(-1, 0.4, 0)
local Range = Parent:WaitForChild("Range")
local Value = Parent:WaitForChild("ShootingCooldown").Value
local Value_1 = Parent:WaitForChild("Damage").Value
local color = Color3.new(1, 0.94902, 0.352941)
local color_1 = Color3.new(1, 0.545098, 0.14902)

local function getBeamColor() -- line: 36
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] Handle (copy)
    --  [3] ReplicatedStorage (copy)
    --  [4] color_1 (copy)
    --  [5] color (copy)

    local SkinTracerColor = LocalPlayer:GetAttribute("SkinTracerColor")

    if type(SkinTracerColor) == "string" then
        local Success, Result = pcall(Color3.fromHex, SkinTracerColor)

        if Success then
            return Result
        end
    end

    if type(Handle:GetAttribute("SkinName")) == "string" then
        return nil
    end

    if
        ReplicatedStorage:GetAttribute("DH_ENABLED") == true
        or LocalPlayer:GetAttribute("DH_ENABLED") == true
        or _G.DH_ENABLED == true
    then
        return color_1
    end

    local v3 = LocalPlayer:FindFirstChild("DataFolder")

    if v3 then
        v3 = LocalPlayer.DataFolder:FindFirstChild("Information")
    end

    local v4 = v3

    if v4 then
        v4 = v3:FindFirstChild("DH")
    end

    return if not v4 then color else if not v4.Value then color else color_1
end

local function applySavedSkinAppearance() -- line: 55
    -- upvalues:
    --  [1] Parent (copy)
    --  [2] LocalPlayer (copy)
    --  [3] ReplicatedStorage (copy)

    if Parent.Parent ~= LocalPlayer.Character then
        return
    end

    local v6 = LocalPlayer:FindFirstChild("DataFolder")

    if v6 then
        v6 = LocalPlayer.DataFolder:FindFirstChild("Information")
    end

    local v8 = v6

    if v8 then
        v8 = v6:FindFirstChild("EquipSkins")
    end

    if not v8 then
        return
    end

    local t = {}
    pcall(function() -- line: 61
        -- upvalues:
        --  [1] t (ref)
        --  [2] v8 (copy)

        t = game:GetService("HttpService"):JSONDecode(v8.Value)
    end)
    local v10 = t[Parent.Name]

    if type(v10) ~= "string" then
        return
    end

    local SkinStudioRemotes = ReplicatedStorage:FindFirstChild("SkinStudioRemotes")
    local v12 = SkinStudioRemotes

    if v12 then
        v12 = SkinStudioRemotes:FindFirstChild("GetCustomization")
    end

    if not v12 then
        return
    end

    local Success_1, Result_1 = pcall(function() -- line: 67
        -- upvalues:
        --  [1] v12 (copy)
        --  [2] Parent (ref)
        --  [3] v10 (copy)

        return v12:InvokeServer(Parent.Name, v10)
    end)

    if not Success_1 or type(Result_1) ~= "table" then
        return
    end

    LocalPlayer:SetAttribute("SkinTracerColor", Result_1.tracer)
    local v13 = type(Result_1.components) == "table" and Result_1.components or {}
    local Default = Parent:FindFirstChild("Default")

    if not Default then
        return
    end

    local t_1 = {}
    local t_2 = { Default }

    for _, val in ipairs(Default:GetDescendants()) do
        table.insert(t_2, val)
    end

    for _, val_1 in ipairs(t_2) do
        if val_1:IsA("BasePart") or val_1:IsA("SpecialMesh") then
            local v15 = val_1:GetAttribute("SkinStudioId") or (if val_1 ~= Default then val_1.Name else Parent.Name or val_1.Name)
            local v16 = val_1.ClassName .. "::" .. v15
            t_1[v16] = (t_1[v16] or 0) + 1
            v15 = v13[v16 .. "::" .. t_1[v16]]

            if v15 then
                local Success_2, Result_2 = pcall(Color3.fromHex, v15)

                if Success_2 then
                    if val_1:IsA("MeshPart") then
                        val_1.TextureID = ""
                        val_1.Color = Result_2
                        val_1.Material = Enum.Material.SmoothPlastic
                    elseif val_1:IsA("BasePart") then
                        val_1.Color = Result_2
                        val_1.Material = Enum.Material.SmoothPlastic
                    elseif val_1:IsA("SpecialMesh") then
                        val_1.TextureId = ""
                        val_1.VertexColor = Vector3.new(Result_2.R, Result_2.G, Result_2.B)
                    end
                end
            end
        end
    end
end

Parent.Equipped:Connect(function() -- line: 102
    -- upvalues:
    --  [1] v1 (ref)
    --  [2] LocalPlayer (copy)
    --  [3] applySavedSkinAppearance (copy)

    v1 = LocalPlayer.Character
    task.delay(0.25, applySavedSkinAppearance)
    task.delay(0.75, applySavedSkinAppearance)
end)

local function hasAimLock() -- line: 108
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] v1 (ref)

    if LocalPlayer:GetAttribute("AimLock") == true or v1 and v1:GetAttribute("AimLock") == true then
        return true
    end

    local v17 = LocalPlayer:FindFirstChild("DataFolder")
    local v18 = v17

    if v18 then
        v18 = v17:FindFirstChild("OwnedGamepasses")
    end

    v17 = v18

    if v17 then
        v17 = v18:FindFirstChild("AimLock")
    end

    return v17 and v17.Value == true
end

local function getAimLockPosition(arg1, arg2) -- line: 120
    -- upvalues:
    --  [1] hasAimLock (copy)
    --  [2] LocalPlayer (copy)
    --  [3] Players (copy)
    --  [4] mouse (copy)

    if not hasAimLock() then
        return nil
    end

    local CurrentCamera = workspace.CurrentCamera
    local v20 = nil
    local v21 = math.huge
    local v22 = if LocalPlayer:GetAttribute("AimbotInfRange") == true then 5000 else tonumber(arg2) or 200
    local maximum = math.max(10, (tonumber(LocalPlayer:GetAttribute("AimLockFov")) or 130) * 5)
    local str = tostring(LocalPlayer:GetAttribute("TargetLimb") or "HumanoidRootPart")
    local v23 = ipairs
    tonumber(LocalPlayer:GetAttribute("AimLockFov"))

    for _, val_2 in v23(Players:GetPlayers()) do
        if val_2 ~= LocalPlayer and val_2.Character then
            local v24 = val_2.Character
            local Humanoid = v24:FindFirstChildOfClass("Humanoid")
            local BodyEffects = v24:FindFirstChild("BodyEffects")
            local v26 = v24:FindFirstChild(str) or v24:FindFirstChild("LowerTorso") or v24:FindFirstChild(
                "HumanoidRootPart"
            ) or v24:FindFirstChild("Torso") or v24:FindFirstChild("UpperTorso") or v24:FindFirstChild(
                "Head"
            )

            if Humanoid and Humanoid.Health > 0 and v26 then
                v24 = BodyEffects

                if v24 then
                    v24 = BodyEffects:FindFirstChild("K.O")

                    if v24 then
                        v24 = BodyEffects["K.O"].Value
                    end
                end

                local v27 = BodyEffects

                if v27 then
                    v27 = BodyEffects:FindFirstChild("Dead")

                    if v27 then
                        v27 = BodyEffects.Dead.Value
                    end
                end

                if not v24 and not v27 and v22 >= (v26.Position - arg1).Magnitude then
                    local viewportPoint, isOnScreen = CurrentCamera:WorldToViewportPoint(
                        v26.Position
                    )
                    local Magnitude = (Vector2.new(mouse.X, mouse.Y) - Vector2.new(
                        viewportPoint.X,
                        viewportPoint.Y
                    )).Magnitude

                    if isOnScreen and maximum >= Magnitude and v21 > Magnitude then
                        v21 = Magnitude
                        v20 = v26
                    end
                end
            end
        end
    end

    if v20 then
        return v20.Position, v20
    end

    return nil, nil
end

local v28 = 0
v2:GiveTask(Parent.Activated:Connect(function() -- line: 163
    -- upvalues:
    --  [1] v1 (ref)
    --  [2] LocalPlayer (copy)
    --  [3] Parent (copy)
    --  [4] v28 (ref)
    --  [5] Value (copy)
    --  [6] GunHandler_m (copy)
    --  [7] Ammo (copy)
    --  [8] Range (copy)
    --  [9] Handle (copy)
    --  [10] cframe (copy)
    --  [11] getAimLockPosition (copy)
    --  [12] getBeamColor (copy)
    --  [13] ReplicatedStorage (copy)
    --  [14] Value_1 (copy)

    local v36
    v1 = LocalPlayer.Character

    if
        not v1
        or Parent.Parent ~= v1
        or tick() - v28 < Value
        or _G.GUN_COMBAT_TOGGLE
        or not GunHandler_m.GetCanShoot(v1)
        or Ammo.Value < 1
    then
        return
    end

    v28 = tick()
    local v29 = LocalPlayer:GetAttribute("AimbotInfRange") == true and math.max(Range.Value, 5000) or Range.Value
    local Position = (Handle.CFrame * cframe).Position
    local v30 = if Parent:FindFirstChild("Default") then if Parent.Default:FindFirstChild("Mesh") then Parent.Default.Mesh:FindFirstChild(
        "Muzzle"
    ) or { WorldPosition = Position } else { WorldPosition = Position } else {
        WorldPosition = Position
    }
    local v31 = v30.WorldPosition + GunHandler_m.GetAim(v30.WorldPosition) * v29
    local v32, v33 = getAimLockPosition(v30.WorldPosition, v29)
    local v34 = getBeamColor()
    local t_3 = {
        Shooter = v1,
        Handle = Handle,
        ForcedOrigin = v30.WorldPosition,
        AimPosition = v32 or v31,
        AimLockPart = v33,
        Hit = v33,
        Normal = nil,
        Range = nil
    }
    local Trace = GunHandler_m.Trace
    t_3.Normal = if not v33 then nil else Vector3.new(0, 1, 0)
    t_3.Range = v29
    Trace, t_3, v36 = Trace(t_3)
    ReplicatedStorage.MainRemotes.MainRemoteEvent:FireServer(
        "ShootGun",
        Handle,
        v30.WorldPosition,
        nil,
        Trace,
        t_3,
        v36,
        v29,
        Value_1,
        v31,
        v33
    )
    task.defer(function() -- line: 195
        -- upvalues:
        --  [1] Handle (ref)
        --  [2] GunHandler_m (ref)
        --  [3] v1 (ref)
        --  [4] v30 (copy)
        --  [5] Trace (copy)
        --  [6] v34 (copy)
        --  [7] v29 (copy)
        --  [8] t_3 (copy)
        --  [9] v36 (copy)

        if not Handle.Parent then
            return
        end

        GunHandler_m.Shoot(
            {
                Shooter = v1,
                Handle = Handle,
                ForcedOrigin = v30.WorldPosition,
                AimPosition = Trace,
                BeamColor = v34,
                Range = v29,
                Precomputed = true,
                HitPosition = Trace,
                HitInstance = t_3,
                HitNormal = v36
            }
        )
    end)
end))
