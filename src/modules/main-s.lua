function registerEvent(event, element, callback)
    addEvent(event, true)
    addEventHandler(event, element, callback)
end

function getPlayerFromID (id)
    if not id or not tonumber(id) then 
        return false;
    end

    for i, v in ipairs(getElementsByType('player')) do
        if (getElementData(v, 'ID') == id) then
            return v
        end
    end
    
    return false
end

function messageDiscord(message, theWebhook)
	sendOptions = {
		queueName = "dcq",
		connectionAttempts = 3,
		connectTimeout = 5000,
		formFields = {
		  content="```"..message.."```"
		},
	}   
	fetchRemote(theWebhook, sendOptions, function()end)
end