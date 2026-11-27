if not Config.Debug then return end

-- Admin test commands; restricted, so they need the command ACE (e.g. group.admin)
for index, def in ipairs(Config.Peds) do
    RegisterCommand(def.Command, function(source)
        if source > 0 then TriggerClientEvent('kora_peds:apply', source, index) end
    end, true)
end
