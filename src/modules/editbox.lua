editbox = {
    identificador = {},

    events = {
        start = function()
            if not editbox.events.initialized then
                addEventHandler('onClientCharacter', root, editbox.utils.character)
                addEventHandler('onClientClick', root, editbox.utils.click)
                addEventHandler("onClientPaste", root, editbox.utils.paste)
                addEventHandler('onClientKey', root, editbox.utils.key)
            end
        end
    },

    utils = {

        getValue = function(id)
            if editbox.identificador[id] then 
                return editbox.identificador[id].content
            end
            return false
        end,

        destroyEdit = function (id)
            if editbox.identificador[id] then
                editbox.identificador[id] = nil
            end
        end,

        character = function(char)
            for i, v in pairs(editbox.identificador) do
                if v.state == true then
                    if (#v.content >= v.length) then 
                        return 
                    end
                    if char == '+' or char == '-' then 
                        return false
                    end
                    if v.onlyNumbers and not tonumber(char) then
                        return false
                    end
                    v.content = v.content .. char
                    guiSetInputMode("no_binds") 
                end
            end
        end,

        click = function(button, state)
            if button == "left" and state == "down" then
                for i, v in pairs(editbox.identificador) do
                    if v.state == true then
                        v.state = false
                        guiSetInputMode("allow_binds") 
                        if (string.len(v.content) == 0) then 
                            v.content = v.textInicial
                            v.isEnabledArea = false
                        end
                    end
                    if isCursorInBox(v.x, v.y, v.w, v.h) and not v.state then
                        if string.len(v.content) ~= 0 and v.textInicial == v.content then
                            v.content = ""
                        end
                        v.state = true
                        v.isEnabledArea = false
                        v.tick = getTickCount()
                        guiSetInputMode("no_binds") 
                    end
                end
            end
        end,

        paste = function(text)
            for i, v in pairs(editbox.identificador) do
                if v.state == true then
                    v.content = text
                    v.state = false
                    guiSetInputMode('allow_binds')
                end
            end
        end,

        getSelectEdit = function()
            for i, v in pairs(editbox.identificador) do
                if v.state == true then
                    return v
                end
            end
            return false
        end,

        key = function(button, state)
            if (getKeyState('lctrl') and getKeyState('a') and state) then
                local edit = editbox.utils.getSelectEdit()
                if edit then 
                    edit.isEnabledArea = true
                end
            end
        end,

        destroyAllEdits = function()
            for i, v in pairs(editbox.identificador) do 
                v = nil 
            end
            editbox.identificador = {}
            guiSetInputMode('allow_binds')

            removeEventHandler('onClientCharacter', root, editbox.utils.character)
            removeEventHandler('onClientClick', root, editbox.utils.click)
            removeEventHandler("onClientPaste", root, editbox.utils.paste)
            removeEventHandler('onClientKey', root, editbox.utils.key)
        end,
    },

    create = function(text, id, x, y, w, h, rw, rh, maxCaracters, fade, font, alignX, alignY, color, onlyNumbers)
        if not editbox.identificador[id] then
            editbox.identificador[id] = {
                content = text,
                textInicial = text,
                state = false,
                isEnabledArea = false,
                x = x,
                y = y,
                w = w,
                tick = 0,
                area = 0,
                h = h,
                rw = rw,
                length = maxCaracters,
                font = font,
                alignX = alignX or "left",
                alignY = alignY or "top",
                color = color or {255, 255, 255},
                onlyNumbers = onlyNumbers or false
            }
        end

        editbox.identificador[id].y = y 
        editbox.identificador[id].x = x

        local textX = editbox.identificador[id].x
        local textY = editbox.identificador[id].y
        if editbox.identificador[id].alignX == "center" then
            textX = editbox.identificador[id].x + (editbox.identificador[id].w - dxGetTextWidth(editbox.identificador[id].content, 1, editbox.identificador[id].font)) / 2
        elseif editbox.identificador[id].alignX == "right" then
            textX = editbox.identificador[id].x + editbox.identificador[id].w - dxGetTextWidth(editbox.identificador[id].content, 1, editbox.identificador[id].font)
        end
        if editbox.identificador[id].alignY == "center" then
            textY = editbox.identificador[id].y + (editbox.identificador[id].h - dxGetFontHeight(1, editbox.identificador[id].font)) / 2
        elseif editbox.identificador[id].alignY == "bottom" then
            textY = editbox.identificador[id].y + editbox.identificador[id].h - dxGetFontHeight(1, editbox.identificador[id].font)
        end

        if getKeyState("backspace") then
            if getTickCount() - editbox.identificador[id].tick > 100 then
                if editbox.identificador[id].state == true then 
                    if editbox.identificador[id].isEnabledArea then 
                        editbox.identificador[id].content = ''
                        editbox.identificador[id].isEnabledArea = false
                    else
                        editbox.identificador[id].content = utf8.sub(editbox.identificador[id].content, 1, utf8.len(editbox.identificador[id].content) - 1)
                        editbox.identificador[id].tick = getTickCount()
                    end
                end
            end
        end
        if editbox.identificador[id].isEnabledArea then 
            local textWidth = dxGetTextWidth(editbox.identificador[id].content, 1, editbox.identificador[id].font)
            local textHeight = dxGetFontHeight(1, editbox.identificador[id].font)
            
            local rectX = textX
            if editbox.identificador[id].alignX == "center" then
                rectX = editbox.identificador[id].x + (editbox.identificador[id].w - textWidth) / 2
            elseif editbox.identificador[id].alignX == "right" then
                rectX = editbox.identificador[id].x + editbox.identificador[id].w - textWidth
            end
    
            editbox.identificador[id].area = textWidth
            dxDrawRectangle(rectX, textY, editbox.identificador[id].area, textHeight, tocolor(0, 174, 255, 100))
        end
    
        dxDrawText(editbox.identificador[id].content, textX, textY, textX + editbox.identificador[id].w, textY + editbox.identificador[id].h, tocolor(color[1], color[2], color[3], fade), 1, editbox.identificador[id].font, "left", "top")
    
        if editbox.identificador[id].state == true then
            local timeElapsed = getTickCount() - editbox.identificador[id].tick
            local alpha = math.floor((timeElapsed % 1000) / 500) == 0 and 255 or 0  -- Blink every 500ms
            local textWidth = dxGetTextWidth(editbox.identificador[id].content, 1, editbox.identificador[id].font)
            local textHeight = dxGetFontHeight(1, editbox.identificador[id].font)
    
            local cursorX = textX + textWidth
            dxDrawRectangle(cursorX, textY, 1, textHeight, tocolor(color[1], color[2], color[3], alpha))    
        end
    end
}