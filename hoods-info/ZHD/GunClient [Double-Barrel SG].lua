-- Script Path: game:GetService("Players").bearcomradio2.Backpack["[Double-Barrel SG]"].GunClientShotgun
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
local cframe = CFrame.new(0, 0.35, -2.2)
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
    --  [3] v1 (ref)
    --  [4] mouse (copy)
    --  [5] Players (copy)

    if not hasAimLock() then
        return nil
    end

    local CurrentCamera = workspace.CurrentCamera
    local v20 = nil
    local v21 = math.huge
    local v22 = if LocalPlayer:GetAttribute("AimbotInfRange") == true then 5000 else tonumber(arg2) or 200
    local v23 = LocalPlayer:GetAttribute("AimLockFov") or v1 and v1:GetAttribute("AimLockFov")
    local v24 = math.clamp(tonumber(v23) or 130, 10, 2000) * 5
    local str = tostring(LocalPlayer:GetAttribute("TargetLimb") or "HumanoidRootPart")
    local vec2 = Vector2.new(mouse.X, mouse.Y)

    for _, val_2 in ipairs(Players:GetPlayers()) do
        if val_2 ~= LocalPlayer and val_2.Character then
            local v26 = val_2.Character
            local Humanoid = v26:FindFirstChildOfClass("Humanoid")
            local BodyEffects = v26:FindFirstChild("BodyEffects")
            local v28 = v26:FindFirstChild(str) or v26:FindFirstChild("LowerTorso") or v26:FindFirstChild(
                "HumanoidRootPart"
            ) or v26:FindFirstChild("Torso") or v26:FindFirstChild("UpperTorso") or v26:FindFirstChild(
                "Head"
            )

            if Humanoid and Humanoid.Health > 0 and v28 then
                v26 = BodyEffects

                if v26 then
                    v26 = BodyEffects:FindFirstChild("K.O")

                    if v26 then
                        v26 = BodyEffects["K.O"].Value
                    end
                end

                local v29 = BodyEffects

                if v29 then
                    v29 = BodyEffects:FindFirstChild("Dead")

                    if v29 then
                        v29 = BodyEffects.Dead.Value
                    end
                end

                local Magnitude = (v28.Position - arg1).Magnitude
                local viewportPoint, isOnScreen = CurrentCamera:WorldToViewportPoint(v28.Position)
                local Magnitude_1 = (vec2 - Vector2.new(viewportPoint.X, viewportPoint.Y)).Magnitude

                if
                    isOnScreen
                    and not v26
                    and not v29
                    and v22 >= Magnitude
                    and v24 >= Magnitude_1
                    and v21 > Magnitude_1
                then
                    v21 = Magnitude_1
                    v20 = v28
                end
            end
        end
    end

    if v20 then
        return v20.Position, v20
    end

    return nil, nil
end

local ShotgunSpread_m = require(
    ReplicatedStorage:WaitForChild("Modules"):WaitForChild("ShotgunSpread")
)

local _ = function() --[[ LegacySpread ]] -- line: 164
    -- upvalues:
    --  [1] LocalPlayer (copy)

    local v31 = LocalPlayer:FindFirstChild("DataFolder")
    local v32 = v31

    if v32 then
        v32 = v31:FindFirstChild("Information")
    end

    v31 = v32

    if v31 then
        v31 = v32:FindFirstChild("LegacySpread")
    end

    return if v31 == nil then false else v31.Value == true
end

local v34 = 0
v2:GiveTask(Parent.Activated:Connect(function() -- line: 171
    -- upvalues:
    --  [1] v1 (ref)
    --  [2] LocalPlayer (copy)
    --  [3] Parent (copy)
    --  [4] v34 (ref)
    --  [5] Value (copy)
    --  [6] GunHandler_m (copy)
    --  [7] Ammo (copy)
    --  [8] Range (copy)
    --  [9] Handle (copy)
    --  [10] cframe (copy)
    --  [11] getBeamColor (copy)
    --  [12] getAimLockPosition (copy)
    --  [13] ShotgunSpread_m (copy)
    --  [14] ReplicatedStorage (copy)
    --  [15] Value_1 (copy)

    v1 = LocalPlayer.Character

    if
        not v1
        or Parent.Parent ~= v1
        or tick() - v34 < Value
        or _G.GUN_COMBAT_TOGGLE
        or not GunHandler_m.GetCanShoot(v1)
        or Ammo.Value < 1
    then
        return
    end

    v34 = tick()
    local v35 = LocalPlayer:GetAttribute("AimbotInfRange") == true and math.max(Range.Value, 5000) or Range.Value
    local Position = (Handle.CFrame * cframe).Position
    local v36 = if Parent:FindFirstChild("Default") then if Parent.Default:FindFirstChild("Mesh") then Parent.Default.Mesh:FindFirstChild(
        "Muzzle"
    ) or { WorldPosition = Position } else { WorldPosition = Position } else {
        WorldPosition = Position
    }
    local t_3 = {}
    local t_4 = {}
    local v37 = getBeamColor()
    local v38, v39 = getAimLockPosition(v36.WorldPosition, v35)
    local v40 = LocalPlayer:FindFirstChild("DataFolder")
    local v41 = v40

    if v41 then
        v41 = v40:FindFirstChild("Information")
    end

    v40 = v41

    if v40 then
        v40 = v41:FindFirstChild("LegacySpread")
    end

    local v42 = if v40 == nil then false else v40.Value == true

    if v42 then
        v42 = ShotgunSpread_m[Parent.Name]
    end

    v40 = v42 and v42[math.random(#v42)]
    v42 = GunHandler_m.GetAim(v36.WorldPosition).Unit
    local v43 = v42:Cross(Vector3.new(0, 1, 0))
    local v44 = v43.Magnitude > 0.01 and v43.Unit or Vector3.new(1, 0, 0)
    local v45 = v44
    v44 = v45:Cross(v42).Unit
    local v46, v47

    for index = 1, 5 do
        if v40 and v40[index] then
            v46 = (v45 * v40[index].X + v44 * (v40[index].Y + v40[index].Z)) * (ShotgunSpread_m.Scale or 0.2)
        else
            v42 = math.random() * 0.05
            v42 = if not (math.random() <= 0.5) then v42 else -math.random() * 0.05
            v47 = math.random() * 0.05
            v47 = if not (math.random() <= 0.5) then v47 else -math.random() * 0.05
            local v48 = math.random() * 0.05
            v48 = if not (math.random() <= 0.5) then v48 else -math.random() * 0.05
            v46 = Vector3.new(v42, v47, v48)
        end

        v47 = v36.WorldPosition + (GunHandler_m.GetAim(v36.WorldPosition) + v46) * v35
        v46 = v38 or v47
        local t_5 = {
            Shooter = v1,
            Handle = Handle,
            AimPosition = v46,
            AimLockPart = v39,
            Hit = v39,
            Normal = nil,
            ForcedOrigin = nil,
            Range = nil
        }
        local Trace = GunHandler_m.Trace
        local v49 = if not v39 then nil else Vector3.new(0, 1, 0)
        t_5.Normal = v49
        t_5.ForcedOrigin = v36.WorldPosition
        t_5.Range = v35
        local _ = GunHandler_m.GetAim(v36.WorldPosition) + v46
        local v51
        Trace, t_5, v51 = Trace(t_5)
        table.insert(
            t_3,
            {
                AimPosition = v46,
                RawAimPosition = v47,
                Result1 = Trace,
                Result2 = t_5,
                Result3 = v51,
                AimLockPart = v39
            }
        )
        table.insert(t_4, { HitPosition = Trace, HitInstance = t_5, HitNormal = v51 })
    end

    ReplicatedStorage.MainRemotes.MainRemoteEvent:FireServer(
        "ShootGun",
        Handle,
        v36.WorldPosition,
        t_3,
        nil,
        nil,
        nil,
        v35,
        Value_1
    )

    for key_3, val_3 in ipairs(t_4) do
        task.delay((key_3 - 1) * 0.008, function() -- line: 252
            -- upvalues:
            --  [1] Handle (ref)
            --  [2] GunHandler_m (ref)
            --  [3] v1 (ref)
            --  [4] val_3 (copy)
            --  [5] v37 (copy)
            --  [6] v36 (copy)
            --  [7] v35 (copy)

            if not Handle.Parent then
                return
            end

            GunHandler_m.Shoot(
                {
                    Shooter = v1,
                    Handle = Handle,
                    AimPosition = val_3.HitPosition,
                    BeamColor = v37,
                    ForcedOrigin = v36.WorldPosition,
                    Range = v35,
                    Precomputed = true,
                    HitPosition = val_3.HitPosition,
                    HitInstance = val_3.HitInstance,
                    HitNormal = val_3.HitNormal
                }
            )
        end)
    end
end))
