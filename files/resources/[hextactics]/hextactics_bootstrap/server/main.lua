local requestTimes = {}

local function isResourceAvailable(resourceName)
    return GetResourceState(resourceName) ~= 'missing'
end

local function isResourceRunning(resourceName)
    local state = GetResourceState(resourceName)
    return state == 'started' or state == 'starting'
end

local function canRequest(source)
    local now = GetGameTimer()
    local last = requestTimes[source] or 0

    if now - last < Config.StatusCooldownMs then
        return false
    end

    requestTimes[source] = now
    return true
end

local function buildStatus()
    local missing = {}
    local conflicts = {}
    local tuff = {}

    for i = 1, #Config.RequiredResources do
        local resourceName = Config.RequiredResources[i]
        if not isResourceRunning(resourceName) then
            missing[#missing + 1] = resourceName
        end
    end

    for i = 1, #Config.ConflictingResources do
        local resourceName = Config.ConflictingResources[i]
        if isResourceRunning(resourceName) then
            conflicts[#conflicts + 1] = resourceName
        end
    end

    for i = 1, #Config.TuffResources do
        local resourceName = Config.TuffResources[i]
        tuff[resourceName] = GetResourceState(resourceName)
    end

    return {
        brand = Config.Brand,
        missing = missing,
        conflicts = conflicts,
        tuff = tuff
    }
end

local function startTuffResources()
    if GetConvar('ht:tuffAutoStart', 'true') ~= 'true' then
        return
    end

    for i = 1, #Config.TuffResources do
        local resourceName = Config.TuffResources[i]
        if isResourceAvailable(resourceName) and not isResourceRunning(resourceName) then
            local started = StartResource(resourceName)
            print(('[HexTactics] Tuff resource %s: %s'):format(
                resourceName,
                started and 'gestart' or 'kon niet worden gestart'
            ))
        elseif not isResourceAvailable(resourceName) then
            print(('[HexTactics] Plaats je legitieme Tuff-download in resources/[tuff]/%s'):format(resourceName))
        end
    end
end

RegisterNetEvent('hextactics:bootstrap:requestStatus', function()
    local source = source

    if type(source) ~= 'number' or source <= 0 or not GetPlayerName(source) then
        return
    end

    if not canRequest(source) then
        return
    end

    TriggerClientEvent('hextactics:bootstrap:receiveStatus', source, buildStatus())
end)

RegisterCommand('htcheck', function(source)
    if source ~= 0 and not IsPlayerAceAllowed(source, 'hextactics.admin') then
        return
    end

    local status = buildStatus()
    local message = ('%s | ontbrekend: %d | conflicten: %d'):format(
        status.brand,
        #status.missing,
        #status.conflicts
    )

    if source == 0 then
        print('[HexTactics] ' .. message)
        if #status.missing > 0 then
            print('[HexTactics] Ontbrekend: ' .. table.concat(status.missing, ', '))
        end
        if #status.conflicts > 0 then
            print('[HexTactics] Conflicten: ' .. table.concat(status.conflicts, ', '))
        end
        return
    end

    TriggerClientEvent('hextactics:bootstrap:receiveStatus', source, status)
end, false)

AddEventHandler('playerDropped', function()
    requestTimes[source] = nil
end)

CreateThread(function()
    Wait(1500)
    startTuffResources()

    Wait(5000)
    local status = buildStatus()
    print(('[HexTactics] Bootstrap gereed | ontbrekend: %d | conflicten: %d'):format(
        #status.missing,
        #status.conflicts
    ))
end)
