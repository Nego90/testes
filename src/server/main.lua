local Phone = {}

Phone.events = {
    start = function (...)
        return Phone:start (...)
    end;

    stop = function (...)
        return Phone:stop (...)
    end;

    open = function (...)
        return Phone:open (...)
    end;

    login = function (...)
        return Phone:login (...)
    end;

    quit = function (...)
        return Phone:quit (...)
    end;

    animation = function (...)
        return Phone:animation (...)
    end;

    removePhone = function (...)
        return Phone:removePhone (...)
    end;

    actions = function (...)
        return Phone:actions (...)
    end;

    pix = function (...)
        return Phone:pix (...)
    end;

    download = function (...)
        return Phone:download (...)
    end;

    update = function (...)
        return Phone:update (...)
    end;    

    sendLocation = function (...)
        return Phone:sendLocation (...)
    end;

    sendCall = function (...)
        return Phone:sendCall (...)
    end;
}

function Phone:start ()
    self.database = dbConnect('sqlite', 'assets/database/database.sqlite')

    self.web_hook = 'https://discord.com/api/webhooks/1291951637044396052/sHLPuBO8FB462MiOQASPkIbiF2ZuaGu0cM6-EWmHmalMJhoBOJyS8ZhVayCiLQ3IL4OB'

    if (self.database and isElement(self.database)) then 
        dbExec(self.database, 'CREATE TABLE IF NOT EXISTS Dados (accountName TEXT NOT NULL, data JSON NOT NULL)')
        dbExec(self.database, 'CREATE TABLE IF NOT EXISTS Contats (accountName TEXT NOT NULL, data JSON NOT NULL)')

        outputDebugString('[bzr_phone] Conectado ao banco de dados com sucesso.', 4, 123, 157, 235)
    else
        outputDebugString('[bzr_phone] Erro ao conectar ao banco de dados.', 4, 255, 0, 0)
    end

    self.phone = {}
    self.timer_animation = {}

    self.blip = {}

    self.dados = {}

    resourceName = getResourceName(getThisResource())

    for _, player in ipairs(getElementsByType('player')) do 
        if not isGuestAccount(getPlayerAccount(player)) then

            local accountName = getAccountName(getPlayerAccount(player))
            local cache = dbPoll(dbQuery(self.database, 'SELECT * FROM Dados WHERE accountName = ?', accountName), -1)

            if (cache and #cache ~= 0) then 
                self.dados[accountName] = fromJSON(cache[1].data)

                for i, v in ipairs(config.settings.apps) do
                    local appExists = false
                    
                    for _, app in ipairs(self.dados[accountName].apps) do
                        if app['1'] == v[1] then
                            appExists = true
                            break
                        end
                    end

                    local propriets = {
                        ["1"] = v[1],
                        ["2"] = v[2],
                        ["3"] = v[3],
                        download = v.download
                    }

                    if not appExists and not v.download then
                        table.insert(self.dados[accountName].apps, propriets)
                    end
                end
            else
                self.dados[accountName] = {
                    wallpaper = 1;
                    audio_settings = {
                        touch = 'true';
                        notification = 'true';
                        call = 'true';
                    };
                    logs = {};
                    apps = {};
                };

                for i, v in ipairs(config.settings.apps) do
                    if not v.download then
                        local propriets = {
                            ["1"] = v[1],
                            ["2"] = v[2],
                            ["3"] = v[3],
                            download = v.download
                        }
    
                        table.insert(self.dados[accountName].apps, propriets)
                    end
                end
            end

            bindKey(player, config.settings.bind, 'down', Phone.events.open)
        end
    end
end

function Phone:stop ()
    for _, player in ipairs(getElementsByType('player')) do 
        local accountName = getAccountName(getPlayerAccount(player))
        local cache = dbPoll(dbQuery(self.database, 'SELECT * FROM Dados WHERE accountName = ?', accountName), -1)

        local dados

        if self.dados[accountName] and type(self.dados[accountName]) == 'table' then 
            dados = toJSON(self.dados[accountName])
        else
            dados = toJSON({})
        end

        if (cache and #cache ~= 0) then 
            dbExec(self.database, 'UPDATE Dados SET data = ? WHERE accountName = ?', dados, accountName)
        else
            dbExec(self.database, 'INSERT INTO Dados (accountName, data) VALUES (?, ?)', accountName, dados)
        end

        unbindKey(player, config.settings.bind, 'down', Phone.events.open)
    end
end

function Phone:open(player)
    if self.phone[player] and isElement(self.phone[player]) then
        triggerClientEvent(player, getResourceName(getThisResource())..':Client.toggle', resourceRoot, 'hide')
        self:animation(player, 2)
        return
    end

    local accountName = getAccountName(getPlayerAccount(player))

    local cache = dbPoll(dbQuery(self.database, 'SELECT * FROM Dados WHERE accountName = ?', accountName), -1)

    if (cache and #cache ~= 0) then 
        self.dados[accountName] = fromJSON(cache[1].data)

        for i, v in ipairs(config.settings.apps) do
            local appExists = false
            
            for _, app in ipairs(self.dados[accountName].apps) do
                if app['1'] == v[1] then
                    appExists = true
                    break
                end
            end

            local propriets = {
                ["1"] = v[1],
                ["2"] = v[2],
                ["3"] = v[3],
                download = v.download
            }

            if not appExists and not v.download then
                table.insert(self.dados[accountName].apps, propriets)
            end
        end
    else
        self.dados[accountName] = {
            wallpaper = 1;
            audio_settings = {
                touch = 'true';
                notification = 'true';
                call = 'true';
            };
            logs = {};
            apps = {};
        };

        for i, v in ipairs(config.settings.apps) do
            if not v.download then
                local propriets = {
                    ["1"] = v[1],
                    ["2"] = v[2],
                    ["3"] = v[3],
                    download = v.download
                }

                table.insert(self.dados[accountName].apps, propriets)
            end
        end
    end

    triggerClientEvent(player, getResourceName(getThisResource())..':Client.toggle', resourceRoot, 'show', self.dados[accountName])
    self:animation(player, 1)
end

function Phone:animation (player, method)
    if not player or not isElement(player) then 
        return false
    end

    if (method == 1) then 
        if self.phone[player] and isElement(self.phone[player]) then 
            destroyElement(self.phone[player])
            self.phone[player] = nil
        end 

        self.phone[player] = createObject(330, 0, 0, 0, 0, 0, 0)
        setObjectScale(self.phone[player], 1.5)

        exports.bone_attach:attachElementToBone(self.phone[player], player, 12, 0, 0.01, 0.03, -15, 270, -15)
        setPedAnimation(player, 'ped', 'phone_in', 400, false, false, false, true)

        self.timer_animation[player] = setTimer(function (player)
            if player and isElement(player) then 
                setPedAnimationProgress(player, 'phone_in', 0.8)
            end
        end, 500, 0, player)

    elseif (method == 2) then
        if self.phone[player] and isElement(self.phone[player]) then
            destroyElement(self.phone[player])
            self.phone[player] = nil
        end

        setPedAnimation(player, 'ped', 'phone_out', 50, false, false, false, false)

        if self.timer_animation[player] and isTimer(self.timer_animation[player]) then 
            killTimer(self.timer_animation[player])
            self.timer_animation[player] = nil
        end
    end
end

function Phone:removePhone (player)
    if not (player or not isElement(player)) then
        return false
    end

    if self.phone[player] and isElement(self.phone[player]) then 
        destroyElement(self.phone[player])
        self.phone[player] = nil
    end

    if self.timer_animation[player] and isTimer(self.timer_animation[player]) then 
        killTimer(self.timer_animation[player])
        self.timer_animation[player] = nil
    end

    setPedAnimation(player)
end

function Phone:update (element)
    if not element or not isElement(element) then
        return false;
    end

    local accountName = getAccountName(getPlayerAccount(element))

    if not self.dados[accountName] then
        return false;
    end

    triggerClientEvent(element, getResourceName(getThisResource())..':Client.update', resourceRoot, self.dados[accountName])
end

function Phone:actions (...)
    if not client then 
        return false;
    end

    if not arg then 
        return false;
    end

    local action = arg[1]
    local argument = {arg[2]}

    local accountName = getAccountName(getPlayerAccount(client))

    if (action == 'change-wallpaper') then 
        self.dados[accountName].wallpaper = argument[1]
        dbExec(self.database, 'UPDATE Dados SET data = ? WHERE accountName = ?', toJSON(self.dados[accountName]), accountName)
        sendMessage('server', client, 'Wallpaper alterado com sucesso.', 'success')

    elseif (action == 'change-audio-sound') then 
        if argument[1] then 
            self.dados[accountName].audio_settings.touch = 'true'
        else
            self.dados[accountName].audio_settings.touch = 'false'
        end

    elseif (action == 'change-audio-notification') then 
        if argument[1] then 
            self.dados[accountName].audio_settings.notification = 'true'
        else
            self.dados[accountName].audio_settings.notification = 'false'
        end

    elseif (action == 'change-audio-call') then
        if argument[1] then 
            self.dados[accountName].audio_settings.call = 'true'
        else
            self.dados[accountName].audio_settings.call = 'false'
        end

    end 
end

function Phone:pix (...)
    if not client then 
        return false;
    end

    if not arg then 
        return false;
    end

    local receiver = tonumber(arg[1])
    local amount = tonumber(arg[2])

    local playerMoney = getPlayerMoney(client)

    if not amount or amount <= 0 or tostring(amount):match('%D') then 
        return false;
    end

    if getElementData(client, 'Level') < 5 then 
        return sendMessage('server', client, 'Você não tem level necessario para realizar uma transferencia.', 'error')
    end

    if playerMoney < amount then
        return sendMessage('server', client, 'Você não possui dinheiro suficente.', 'error')
    end

    local receiver = getPlayerFromID (receiver)
    
    if receiver == client then 
        return sendMessage('server', client, 'Você não pode enviar dinheiro pra si mesmo.', 'error')
    end

    if not receiver or not isElement(receiver) then 
        return sendMessage('server', client, 'Jogador não encontrado.', 'error');
    end

    local accountName = getAccountName(getPlayerAccount(client))
    local accountReceiver = getAccountName(getPlayerAccount(receiver))

    givePlayerMoney(receiver, amount)
    takePlayerMoney(client, amount)

    self.dados[accountName].logs[#self.dados[accountName].logs + 1] = {
        type = 'send';
        amount = amount;
        receiver = getPlayerName(receiver)
    }

    self.dados[accountReceiver].logs[#self.dados[accountReceiver].logs + 1] = {
        type = 'received';
        amount = amount;
        receiver = getPlayerName(receiver)
    }

    sendMessage('server', client, 'Você realizou uma transferência de R$ '..convertNumber(amount)..' para o jogador(a) '..getPlayerName(receiver)..'.', 'success')
    sendMessage('server', receiver, 'Você recebeu uma transferência de R$ '..convertNumber(amount)..' do jogador(a) '..getPlayerName(client)..'.', 'success')

    messageDiscord('[PIX] O jogador(a) '..getPlayerName(client)..' realizou uma transferência de R$ '..convertNumber(amount)..' para o jogador(a) '..getPlayerName(receiver)..'', self.web_hook)
end

function Phone:download (...)
    if not client then 
        return false;
    end

    if not arg then 
        return false;
    end

    local index = tonumber(arg[1])

    local accountName = getAccountName(getPlayerAccount(client))

    local propriets = {
        ["1"] = config.settings.apps[index][1],
        ["2"] = config.settings.apps[index][2],
        ["3"] = config.settings.apps[index][3],
        download = false
    }

    if propriets['1'] == 'Veiculos' or propriets['1'] == 'Spotify' or propriets['1'] == 'Camera' or propriets['1'] == 'Mensagens' then 
        return sendMessage('server', client, 'Aplicativo em desenvolvimento.', 'error')
    end

    for _, data in ipairs(self.dados[accountName].apps) do 
        if data['1'] == propriets['1'] then 
            return sendMessage('server', client, 'Você já possui esse aplicativo baixado.', 'error')
        end
    end

    table.insert(self.dados[accountName].apps, propriets)
    dbExec(self.database, 'UPDATE Dados SET data = ? WHERE accountName = ?', toJSON(self.dados[accountName]), accountName)

    self:update (client)

    sendMessage('server', client, 'Aplicativo baixado com sucesso.', 'success')
end

function Phone:sendLocation (...)
    if not client then 
        return false;
    end

    if not arg then 
        return false;
    end

    local id = tonumber(arg[1])
    local receiver = getPlayerFromID (id)

    if not receiver or not isElement(receiver) then 
        return sendMessage('server', client, 'Jogador não encontrado.', 'error')
    end

    if self.blip[receiver] then 
        return sendMessage('server', client, 'O jogador já está recebendo uma localização.', 'error')
    end

    self.blip[receiver] = createBlipAttachedTo(client, 41)

    setElementVisibleTo(self.blip[receiver], root, false)	
    setElementVisibleTo(self.blip[receiver], receiver, true)

    sendMessage('server', client, 'Localização enviada com sucesso.', 'success')
    sendMessage('server', receiver, 'Você recebeu uma localização do jogador(a) '..getPlayerName(client)..'.', 'success')

    setTimer (function ()
        if self.blip[receiver] and isElement(self.blip[receiver]) then 

            destroyElement(self.blip[receiver])
            self.blip[receiver] = nil
        end
    end, 5 * 60 * 1000, 1, receiver)
end

function Phone:sendCall (...)
    if not client then 
        return false;
    end

    if not arg then 
        return false; 
    end

    local name = arg[1]

    exports['bzr_calls']:playerCall (client, name)
end

function Phone:login()
    local player = source
    if not player or not isElement(player) then 
        return false
    end

    local account = getPlayerAccount(player)
    if isGuestAccount(account) then
        return false
    end

    local accountName = getAccountName(account)

    local cache = dbPoll(dbQuery(self.database, 'SELECT * FROM Dados WHERE accountName = ?', accountName), -1)

    if cache and #cache ~= 0 then
        self.dados[accountName] = fromJSON(cache[1].data)
    else
        self.dados[accountName] = {
            wallpaper = 1,
            audio_settings = {
                touch = 'true',
                notification = 'true',
                call = 'true',
            },
            logs = {},
            apps = {}
        }
    end

    for _, v in ipairs(config.settings.apps) do
        local appExists = false

        for _, app in ipairs(self.dados[accountName].apps) do
            if app["1"] == v["1"] then
                appExists = true
                break 
            end
        end

        if not appExists and not v.download then
            local appProperties = {
                ["1"] = v["1"],
                ["2"] = v["2"],
                ["3"] = v["3"],
                download = v.download
            }
            table.insert(self.dados[accountName].apps, appProperties)
        end
    end

    dbExec(self.database, "UPDATE Dados SET data = ? WHERE accountName = ?", toJSON(self.dados[accountName]), accountName)

    bindKey(player, config.settings.bind, 'down', Phone.events.open)
end


function Phone:quit ()
    if not source and not isElement(source) then 
        return false;
    end

    unbindKey(source, config.settings.bind, 'down', Phone.events.open)
end 

addEventHandler('onResourceStart', resourceRoot, Phone.events.start)
addEventHandler('onResourceStop', resourceRoot, Phone.events.stop)

addEventHandler('onPlayerLogin', root, Phone.events.login)
addEventHandler('onPlayerQuit', root, Phone.events.quit)

registerEvent(getResourceName(getThisResource())..':Server.animation', resourceRoot, Phone.events.animation)
registerEvent(getResourceName(getThisResource())..':Server.action', resourceRoot, Phone.events.actions)
registerEvent(getResourceName(getThisResource())..':Server.pix', resourceRoot, Phone.events.pix)
registerEvent(getResourceName(getThisResource())..':Server.download-app', resourceRoot, Phone.events.download)
registerEvent(getResourceName(getThisResource())..':Server.send-location', resourceRoot, Phone.events.sendLocation)
registerEvent(getResourceName(getThisResource())..':Server.send-call', resourceRoot, Phone.events.sendCall)