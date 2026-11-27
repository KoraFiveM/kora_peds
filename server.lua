-- Admin test commands; restricted, so they need the command ACE (e.g. group.admin)
RegisterCommand('koraped', function(source)
    if source > 0 then TriggerClientEvent('kora_peds:apply', source, 1) end
end, true)

RegisterCommand('korapedmale', function(source)
    if source > 0 then TriggerClientEvent('kora_peds:apply', source, 2) end
end, true)
