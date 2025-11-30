local INV = 'TwoPoint_Inventory'

local function hasExport(name)
    local ok = pcall(function() return exports[INV][name] ~= nil end)
    return ok and (exports[INV][name] ~= nil)
end

exports('AddItem', function(src, item, amount, meta)
    if not hasExport('Inv_AddItem') then return false end
    return exports[INV]:Inv_AddItem(src, item, tonumber(amount) or 1, meta)
end)

exports('RemoveItem', function(src, item, amount)
    if not hasExport('Inv_RemoveItem') then return false end
    return exports[INV]:Inv_RemoveItem(src, item, tonumber(amount) or 1)
end)

exports('GetCount', function(src, item)
    if not hasExport('Inv_GetCount') then return 0 end
    return tonumber(exports[INV]:Inv_GetCount(src, item)) or 0
end)

exports('CanHold', function(src, item, amount)
    return true
end)
