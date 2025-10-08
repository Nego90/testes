config = {
    settings = {
        bind = 'f1';

        apps = {
            {'Ajustes', 'assets/images/apps/settings.png', 'Configure seu iPhone', download = false};
            {'App Store', 'assets/images/apps/appstore.png', 'Baixe aplicativos', download = false};
            {'Contatos', 'assets/images/apps/contats.png', 'Adicione contatos', download = false};
            {'Maps', 'assets/images/apps/maps.png', 'Envie sua localização', download = false};
            {'Clima', 'assets/images/apps/climate.png', 'Altere o clima', download = false};
            {'Discador', 'assets/images/apps/discador.png', 'Faça ligações', download = false};
            {'Banco', 'assets/images/apps/banco.png', 'Veja suas finanças', download = true};
            {'Veiculos', 'assets/images/apps/garage.png', 'Gerencie veículos', download = true};
            {'Spotify', 'assets/images/apps/spotify.png', 'Ouça musicas', download = true};
            {'Camera', 'assets/images/apps/camera.png', 'Tire fotos', download = true};
            {'Mensagens', 'assets/images/apps/messages.png', 'Envie mensagens', download = true};
        };

        wallpapers = {1, 2, 3, 4, 5};

        emergencyContats = {
            {name = 'Deus', number = 0};
            {name = 'Samu', number = 192};
            {name = 'Policia', number = 190};
            {name = 'Mecânico', number = 191};
            {name = 'Detran', number = 198};
        };

        news = {
            title = 'Garagem';
            description = 'Gerencie seus veículos';
            app = 'assets/images/apps/garage.png'
        };
    };
}

function sendMessage (action, element, message, type)
    if action == 'client' then
        return exports['bzr_notification']:displayNotification(message, type)
    elseif action == 'server' then
        return exports['bzr_notification']:displayNotification(element, message, type)
    end
end

function convertNumber(amount)
    local left, center, right = string.match(math.floor(amount), '^([^%d]*%d)(%d*)(.-)$')
    return left .. string.reverse(string.gsub(string.reverse(center), '(%d%d%d)', '%1.')) .. right
end

_getPlayerName = getPlayerName;
function getPlayerName (element)
    local id = getElementData (element, 'ID') and ' ('..getElementData (element, 'ID')..')' or ' N/A'

    return (_getPlayerName (element):gsub ('#%x%x%x%x%x%x', '')..id);
end