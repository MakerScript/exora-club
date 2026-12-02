local Parent_m = require(script.Parent)
task.spawn(function() -- line: 5
    -- upvalues:
    --  [1] Parent_m (copy)

    script:Destroy()
    Parent_m:StartClient()
    Parent_m:StandardPlayerCycle()
end)
