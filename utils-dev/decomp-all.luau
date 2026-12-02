local numb, seen = 0, {}

local function dump(obj)
    if seen[obj] then return end
    seen[obj] = true
    if (obj.ClassName == "LocalScript" or obj.ClassName == "ModuleScript") and
     not obj:IsDescendantOf(game:GetService("CorePackages")) and
     not obj:IsDescendantOf(game:GetService("CoreGui")) then
        numb += 1
        writefile("MAKERSCRIPT/".. obj:GetFullName() .. "_" .. numb ..".lua", decompile(obj))
        print("done", obj:GetFullName())
    end
end

for _, obj in ipairs(game:GetDescendants()) do dump(obj) end
-- for _, obj in ipairs(getnilinstances()) do dump(obj) end

print(numb)
