local getinfo = getinfo or debug.getinfo or get_info
local debugMode = true
local hooked = {}

setthreadidentity(2)

local detected_func
local kill_func

for i, v in next, getgc(true) do
    if typeof(v) == "table" then
        local d = rawget(v, "Detected")
        local k = rawget(v, "Kill")
        
        if typeof(d) == "function" and not detected_func then
            detected_func = d
            local old
            old = hookfunction(detected_func, function(action, info, nocrash)
                if action ~= "_" then
                    if debugMode then
                        warn("adonis flagged: " .. tostring(action) .. " | " .. tostring(info))
                    end
                end
                return true
            end)
            table.insert(hooked, detected_func)
        end
        
        if rawget(v, "Variables") and rawget(v, "Process") and typeof(k) == "function" and not kill_func then
            kill_func = k
            local old
            old = hookfunction(kill_func, function(info)
                if debugMode then
                    warn("adonis tried to kill :" .. tostring(info))
                end
            end)
            table.insert(hooked, kill_func)
        end
    end
end

local oldInfo
oldInfo = hookfunction(getrenv().debug.info, newcclosure(function(...)
    local a, b = ...
    if detected_func and a == detected_func then
        if debugMode then
            warn("exora | adonis bypassed")
        end
        return coroutine.yield(coroutine.running())
    end
    return oldInfo(...)
end))

task.wait(0.4)
warn("adonis bypassed")
