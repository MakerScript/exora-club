while true do
    if script.Parent == nil then
        break
    end

    script.Parent = nil
    task.wait()
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local v1 = Players.LocalPlayer.Character:FindFirstChild("[Double-Barrel SG]") or Players.LocalPlayer.Backpack:FindFirstChild(
    "[Double-Barrel SG]"
)
local Parent = v1.Parent.Parent
local v2 = Parent.Character
local StudsOffsetWorldSpace = v1:WaitForChild("Handle"):WaitForChild("ShootBBGUI").StudsOffsetWorldSpace

if not v2 then
    v2 = Parent.CharacterAdded:Wait()
end

local BodyEffects = v2:WaitForChild("BodyEffects")
local t = setmetatable({}, { __mode = "k" })
local ClientAmmo = v1:GetAttribute("ClientAmmo")

if v1:GetAttribute("ClientAmmoEpoch") == nil then
    v1:SetAttribute("ClientAmmoEpoch", v1:GetAttribute("AmmoEpoch") or 0)
end

v1:GetAttributeChangedSignal("ClientAmmo"):Connect(function() -- line: 25
    -- upvalues:
    --  [1] v1 (copy)
    --  [2] ClientAmmo (ref)

    local ClientAmmo_2 = v1:GetAttribute("ClientAmmo")

    if ClientAmmo_2 > ClientAmmo then
        ClientAmmo = ClientAmmo_2
    end
end)
ReplicatedStorage:WaitForChild("MainEvent").OnClientEvent:Connect(function(arg1, arg2, arg3, arg4) -- line: 33
    -- upvalues:
    --  [1] v1 (copy)
    --  [2] ClientAmmo (ref)

    if
        arg1 ~= "AmmoCorrection"
        or arg2 ~= v1
        or arg4 ~= nil and arg4 ~= (v1:GetAttribute("ClientAmmoEpoch") or 0)
    then
        return
    end

    if arg3 ~= nil and arg3 < ClientAmmo then
        ClientAmmo = arg3
        v1:SetAttribute("ClientAmmo", ClientAmmo)
    end
end)

local function Hash(arg5) -- line: 50
    local v3 = 305419896
    local v4 = 2596069104

    for index = 1, #arg5 do
        local byteValue = string.byte(arg5, index)
        v3 = bit32.band(bit32.bxor(v3, byteValue) * 16777619, 4294967295)
        v4 = bit32.band(v4 * 33 + byteValue, 4294967295)
    end

    return string.format("%08x%08x", v3, v4)
end

local _ = function(arg6) --[[ Vec3Str ]] -- line: 59
    return string.format("%.3f,%.3f,%.3f", arg6.X, arg6.Y, arg6.Z)
end

local MainModule_m = require(ReplicatedStorage.MainModule)
local Weapons_m = require(ReplicatedStorage.Modules.Weapons)
local t_1 = {
    {
        Vector3.new(0, 0.09, 0),
        Vector3.new(0, 0.14, 0),
        Vector3.new(0, -0.3, 0),
        Vector3.new(0, -0.2199, 0),
        Vector3.new(0, 0.2, 0)
    },
    {
        Vector3.new(0, -0.15, 0),
        Vector3.new(0, 0.14, 0),
        Vector3.new(0, -0.28, 0),
        Vector3.new(0, -0.2199, 0),
        Vector3.new(0, 0.2, 0)
    },
    {
        Vector3.new(0.3, -0.045, 0),
        Vector3.new(-0.3799, -0.045, 0),
        Vector3.new(-0.3, -0.045, 0),
        Vector3.new(-0.2199, -0.045, 0),
        Vector3.new(0.2, -0.045, 0)
    },
    {
        Vector3.new(0.3, 0.045, 0),
        Vector3.new(-0.3799, 0.045, 0),
        Vector3.new(-0.28, 0.045, 0),
        Vector3.new(-0.18, 0.045, 0),
        Vector3.new(0.2, 0.045, 0)
    },
    {
        Vector3.new(-0.23, -0.2, 0),
        Vector3.new(-0.4, -0.33, 0),
        Vector3.new(0.12999, 0.2, 0),
        Vector3.new(0.05, 0.11999, 0),
        Vector3.new(-0.3199, -0.27, 0)
    },
    {
        Vector3.new(-0.23, -0.2, 0),
        Vector3.new(-0.3199, -0.27, 0),
        Vector3.new(0.12999, 0.2, 0),
        Vector3.new(0.05, 0.11999, 0),
        Vector3.new(0.2, 0.27, 0)
    },
    {
        Vector3.new(0.23, -0.2, 0),
        Vector3.new(0.31999, -0.27, 0),
        Vector3.new(-0.1299, 0.2, 0),
        Vector3.new(-0.05, 0.11999, 0),
        Vector3.new(-0.2, 0.27, 0)
    },
    {
        Vector3.new(0.23, -0.2, 0),
        Vector3.new(0.31999, -0.28, 0),
        Vector3.new(-0.1299, 0.2, 0),
        Vector3.new(0.14, -0.1199, 0),
        Vector3.new(-0.2, 0.27, 0)
    }
}

local function PlayVestTween(u1: userdata) -- line: 74
    -- upvalues:
    --  [1] t (copy)
    --  [2] TweenService (copy)

    if not u1 or t[u1] then
        return
    end

    t[u1] = true
    local v6 = TweenService:Create(u1, TweenInfo.new(0.25), { ImageTransparency = 0.3 })
    v6:Play()
    v6.Completed:Once(function() -- line: 88
        -- upvalues:
        --  [1] TweenService (ref)
        --  [2] u1 (copy)
        --  [3] t (ref)

        local v9 = TweenService:Create(u1, TweenInfo.new(0.25), { ImageTransparency = 1 })
        v9:Play()
        v9.Completed:Once(function() -- line: 92
            -- upvalues:
            --  [1] t (ref)
            --  [2] u1 (ref)

            t[u1] = nil
        end)
    end)
end

local HitMarker = Parent.PlayerGui:FindFirstChild("MainScreenGui").Aim.HitMarker

local function ShowHitmarker(arg7) -- line: 98
    -- upvalues:
    --  [1] Parent (copy)
    --  [2] HitMarker (copy)
    --  [3] TweenService (copy)

    if Parent.DataFolder.Information.Hitmarker.Value ~= 1 then
        return
    end

    HitMarker.Visible = true
    HitMarker.ImageTransparency = 0
    local v10 = Color3.fromRGB(255, 255, 255)
    local HitmarkerColor = Parent.DataFolder.Information:FindFirstChild("HitmarkerColor")

    if HitmarkerColor and HitmarkerColor.Value ~= "" then
        local Success, Result = pcall(Color3.fromHex, HitmarkerColor.Value)

        if Success then
            v10 = Result
        end
    end

    local v11 = Color3.fromRGB(128, 124, 255)
    local ArmorHitmarkerColor = Parent.DataFolder.Information:FindFirstChild("ArmorHitmarkerColor")
    local v12

    if ArmorHitmarkerColor and ArmorHitmarkerColor.Value ~= "" then
        local Success_1
        Success_1, v12 = pcall(Color3.fromHex, ArmorHitmarkerColor.Value)

        if Success_1 then
            v11 = v12
        end
    end

    v12 = arg7 and v11 or v10
    HitMarker.ImageColor3 = v12
    TweenService:Create(HitMarker, TweenInfo.new(0.7), { ImageTransparency = 1 }):Play()
end

v1.Activated:Connect(function() -- line: 127
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] BodyEffects (copy)
    --  [3] ClientAmmo (ref)
    --  [4] v1 (copy)
    --  [5] StudsOffsetWorldSpace (copy)
    --  [6] Players (copy)
    --  [7] v2 (copy)
    --  [8] Debris (copy)
    --  [9] t_1 (copy)
    --  [10] Weapons_m (copy)
    --  [11] Parent (copy)
    --  [12] ShowHitmarker (copy)
    --  [13] PlayVestTween (copy)
    --  [14] Hash (copy)

    if not MainModule_m.Activate(BodyEffects) then
        return
    end

    if ClientAmmo <= 0 then
        if not v1.Handle.NoAmmo.IsPlaying then
            v1.Handle.NoAmmo:Play()
        end

        return
    end

    local v20, v27

    if v1.Handle:FindFirstChild("Muzzle") then
        v20 = v1.Handle:FindFirstChild("Muzzle").WorldPosition

        if not v20 then
            if v1.Default:FindFirstChildOfClass("MeshPart") then
                if v1.Default:FindFirstChildOfClass("MeshPart"):FindFirstChild("Muzzle") then
                    v20 = v1.Default:FindFirstChildOfClass("MeshPart"):FindFirstChild("Muzzle").WorldPosition

                    if not v20 then
                        v27 = v1.Handle.CFrame
                        local Position = v1.Handle.Position
                        v27 = v27:VectorToWorldSpace(StudsOffsetWorldSpace)
                        v20 = Position + v27
                    end
                else
                    v27 = v1.Handle.CFrame
                    local Position_1 = v1.Handle.Position
                    v27 = v27:VectorToWorldSpace(StudsOffsetWorldSpace)
                    v20 = Position_1 + v27
                end
            else
                v27 = v1.Handle.CFrame
                local Position_2 = v1.Handle.Position
                v27 = v27:VectorToWorldSpace(StudsOffsetWorldSpace)
                v20 = Position_2 + v27
            end
        end
    elseif v1.Default:FindFirstChildOfClass("MeshPart") then
        if v1.Default:FindFirstChildOfClass("MeshPart"):FindFirstChild("Muzzle") then
            v20 = v1.Default:FindFirstChildOfClass("MeshPart"):FindFirstChild("Muzzle").WorldPosition

            if not v20 then
                v27 = v1.Handle.CFrame
                local Position_3 = v1.Handle.Position
                v27 = v27:VectorToWorldSpace(StudsOffsetWorldSpace)
                v20 = Position_3 + v27
            end
        else
            v27 = v1.Handle.CFrame
            local Position_4 = v1.Handle.Position
            v27 = v27:VectorToWorldSpace(StudsOffsetWorldSpace)
            v20 = Position_4 + v27
        end
    else
        v27 = v1.Handle.CFrame
        local Position_5 = v1.Handle.Position
        v27 = v27:VectorToWorldSpace(StudsOffsetWorldSpace)
        v20 = Position_5 + v27
    end

    BodyEffects.GunFiring.Value = true
    local Value = Players.LocalPlayer.DataFolder.Information.AimDelay.Value

    if Value > 0 then
        task.wait(Value / 1000)

        if v1.Parent ~= v2 then
            local GunFiring = BodyEffects.GunFiring
            GunFiring.Value = false

            return
        end
    end

    local MousePos = _G.MousePos
    task.spawn(function() -- line: 154
        -- upvalues:
        --  [1] BodyEffects (ref)
        --  [2] v1 (ref)
        --  [3] Debris (ref)

        local GunShotChanges = BodyEffects.GunShotChanges
        GunShotChanges.Value += 1
        local v35 = v1.Handle.ShootSound:Clone()
        v35.Parent = v1.Handle
        v35:Play()
        Debris:AddItem(v35, 2)
    end)
    local v37 = ClientAmmo
    local v39 = v1:GetAttribute("ClientAmmoEpoch") or 0
    ClientAmmo -= 1
    v1:SetAttribute("ClientAmmo", ClientAmmo)
    local v45 = t_1[math.random(1, #t_1)]
    local t_10 = {}
    local t_11 = {}
    local t_12 = {}
    local t_13 = {}

    for index_1 = 1, 5 do
        local v46 = v20 + ((MousePos - v20).Unit * 5 - v45[index_1])
        t_10[index_1] = v46
        local v47 = Weapons_m
        local v48 = Parent
        local Distance = v1:GetAttribute("Distance")
        local v49 = v47:RaycastWithUnit(
            v48,
            v20,
            v46,
            Distance,
            v1
        )
        t_11[index_1] = v49
        t_12[index_1] = nil
        t_13[index_1] = nil

        if v49 then
            local Model = v49:FindFirstAncestorWhichIsA("Model")
            local v50 = Model

            if v50 then
                v50 = Model:FindFirstChildOfClass("Humanoid")
            end

            v46 = Model

            if v46 then
                v46 = Players:GetPlayerFromCharacter(Model)
            end

            if v50 and v46 and not MainModule_m.CheckTeam(v46, Parent) then
                local v51 = Model:FindFirstChild("BodyEffects")
                local v52 = v51

                if v52 then
                    v52 = v51:FindFirstChild("Armor")
                end

                v51 = v52 and v52.Value > 0
                ShowHitmarker(v51)

                if v51 then
                    v52 = Model:FindFirstChild("HumanoidRootPart")

                    if v52 then
                        v52 = Model.HumanoidRootPart:FindFirstChild("DefenseBBGUI")

                        if v52 then
                            v52 = Model.HumanoidRootPart.DefenseBBGUI:FindFirstChild("Vest")
                        end
                    end

                    if v52 then
                        PlayVestTween(v52)
                    end
                end
            end
        end
    end

    task.spawn(function() -- line: 209
        -- upvalues:
        --  [1] t_10 (copy)
        --  [2] Parent (ref)
        --  [3] v37 (copy)
        --  [4] v39 (copy)
        --  [5] v20 (copy)
        --  [6] Hash (ref)
        --  [7] v1 (ref)
        --  [8] t_11 (copy)
        --  [9] t_12 (copy)
        --  [10] t_13 (copy)
        --  [11] ClientAmmo (ref)

        local v53 = ""

        for _, val in pairs(t_10) do
            v53 ..= string.format("%.3f,%.3f,%.3f", val.X, val.Y, val.Z) .. ";"
        end

        local str = tostring(math.random(1, 1000000000))
        local v55 = v20
        local UserId = Parent.UserId
        local v58 = "exquisitellamainterpret" .. "|" .. str .. "|" .. UserId .. "|" .. v37 .. "|" .. v39 .. "|" .. string.format(
            "%.3f,%.3f,%.3f",
            v55.X,
            v55.Y,
            v55.Z
        ) .. "|" .. v53
        v53 = Hash(v58)
        local Success_2, _, v59 = pcall(function() -- line: 218
            -- upvalues:
            --  [1] v1 (ref)
            --  [2] v20 (ref)
            --  [3] t_10 (ref)
            --  [4] v37 (ref)
            --  [5] v39 (ref)
            --  [6] t_11 (ref)
            --  [7] t_12 (ref)
            --  [8] t_13 (ref)
            --  [9] str (copy)
            --  [10] v53 (copy)

            return v1.Shoot:InvokeServer(
                {
                    StartPoint = v20,
                    EndPoints = t_10,
                    ClientAmmo = v37,
                    AmmoEpoch = v39,
                    Parts = t_11,
                    Positions = t_12,
                    Normals = t_13,
                    Nonce = str,
                    Hash = v53
                }
            )
        end)

        if
            Success_2
            and v39 == (v1:GetAttribute("ClientAmmoEpoch") or 0)
            and v59 ~= nil
            and v59 < ClientAmmo
        then
            ClientAmmo = v59
            v1:SetAttribute("ClientAmmo", ClientAmmo)
        end
    end)
    task.delay(v1:GetAttribute("Cooldown"), function() -- line: 239
        -- upvalues:
        --  [1] BodyEffects (ref)

        BodyEffects.GunFiring.Value = false
    end)
end)
