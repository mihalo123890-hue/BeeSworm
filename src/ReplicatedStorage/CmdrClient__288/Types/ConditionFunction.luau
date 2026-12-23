--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Types.ConditionFunction
-- Decompile time: 0.13 ms

return function(a1) -- Line: 1
    a1:RegisterType(
        "conditionFunction",
        (a1.Cmdr.Util.MakeEnumType(
            "ConditionFunction",
            {"startsWith"}
        ))
    )
end