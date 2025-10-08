-- // Responsive and Customizable functions

screen = Vector2(guiGetScreenSize())
middle = Vector2(screen.x / 2, screen.y / 2)
screenScale = math.min(1.2, math.max(0.8, (screen.y / 1080)))

function respc(value)
    return value * screenScale
end

_dxDrawText = dxDrawText
function dxDrawText(text, x, y, w, h, ...)
    return _dxDrawText(text, x, y, w + x, h + y, ...)
end

function Vector(x, y, z)
    return {x = x, y = y, z = z}
end

function isCursorInBox (x, y, width, height) 
    if not isCursorShowing () then
        return false
    end
    
    local cursor = {getCursorPosition ()}
    local cursorx, cursory = (cursor[1] * screen.x), (cursor[2] * screen.y)
    
    return cursorx >= x and cursorx <= (x + width) and cursory >= y and cursory <= (y + height)
end
local cache = {
    fonts = {};
    images = {};
    imageElements = {}
}

function getFont(name, size)
    if not name then 
        return
    end

    if not size then 
        return
    end

    if not cache.fonts[name] then 
        cache.fonts[name] = {}
    end

    if not isElement(cache.fonts[name][size]) then
        cache.fonts[name][size] = exports['bzr_assets']:loadFont(name, size)
    end

    return cache.fonts[name][size]
end

function getImg(name)
    if not name then 
        return 
    end

    if not cache.images[name] then
        cache.images[name] = {}
    end

    if not isElement(cache.images[name]) then
        cache.images[name] = exports['bzr_assets']:loadImg(name)
    end

    return cache.images[name]
end

local math_floor = math.floor
local math_round = function(number)
    return (math_floor((number * (10 ^ 0)) + 0.5)) / (10 ^ 0)
end

local _dxDrawImage = dxDrawImage;
function dxDrawImage (x, y, w, h, path, color, ...)
    if type(path) ~= 'string' then 
        return _dxDrawImage(math_round(x), math_round(y), math_round(w), math_round(h), path, color, ...)
    end

    if not cache.imageElements[path] then 
        cache.imageElements[path] = dxCreateTexture (path, 'argb', true, 'clamp')
    end

    if cache.imageElements[path] and isElement(cache.imageElements[path]) then
        local alpha = math.floor(tonumber(bitExtract(color, 24, 8)) or 255)

        if alpha >= 255 then
            dxSetBlendMode('add')
            _dxDrawImage(math_round(x), math_round(y), math_round(w), math_round(h), path, color, ...)
            dxSetBlendMode('blend')
            return
        end

        return _dxDrawImage(math_round(x), math_round(y), math_round(w), math_round(h), path, color, ...)
    else
        outputDebugString ('['..getResourceName(getThisResource())..'] - Erro ao carregar a textura '..path)
    end
end

local _dxDrawImageSpacing = dxDrawImageSpacing;
function dxDrawImageSpacing(x, y, width, height, spacing, path, color, ...)
    local padding = spacing * 2

    if type(path) ~= 'string' then
        return _dxDrawImage(math_round(x - spacing), math_round(y - spacing), math_round(width + padding), math_round(height + padding), path, color, ...)
    end

    if not cache.imageElements[path] then 
        cache.imageElements[path] = dxCreateTexture (path, 'argb', true, 'clamp')
    end

    if cache.imageElements[path] and isElement(cache.imageElements[path]) then
        local alpha = math.floor(tonumber(bitExtract(color, 24, 8)) or 255)

        if alpha >= 255 then
            dxSetBlendMode('modulate_add')
            _dxDrawImage(math_round(x - spacing), math_round(y - spacing), math_round(width + padding), math_round(height + padding), path, color, ...)
            dxSetBlendMode('blend')

            return
        end 

        return _dxDrawImage(math_round(x - spacing), math_round(y - spacing), math_round(width + padding), math_round(height + padding), path, color, ...)
    else
        outputDebugString ('['..getResourceName(getThisResource())..'] - Erro ao carregar a textura '..path)
    end
end

function deleteAllTextures ()
    for k, v in pairs (cache.imageElements) do
        if isElement(v) then
            destroyElement (v)
        end
    end

    cache.imageElements = {}
end

svgsRectangle = {};
function dxDrawRoundedRectangle(x, y, w, h, radius, color, post)
    if not svgsRectangle[radius] then
        svgsRectangle[radius] = {}
    end
    if not svgsRectangle[radius][w] then
        svgsRectangle[radius][w] = {}
    end
    if not svgsRectangle[radius][w][h] then
        local Path = string.format([[
        <svg width="%s" height="%s" viewBox="0 0 %s %s" fill="none" xmlns="http://www.w3.org/2000/svg">
        <rect opacity="1" width="%s" height="%s" rx="%s" fill="#FFFFFF"/>
        </svg>
        ]], w, h, w, h, w, h, radius)
        svgsRectangle[radius][w][h] = svgCreate(w, h, Path)
    end
    if svgsRectangle[radius][w][h] then
        local alpha = math.floor(tonumber(bitExtract(color, 24, 8)) or 255)
        if alpha >= 255 then
            dxSetBlendMode('add')
            dxDrawImage(x, y, w, h, svgsRectangle[radius][w][h], 0, 0, 0, color, post or false)
            dxSetBlendMode('blend')
            return
        end

        return dxDrawImage(x, y, w, h, svgsRectangle[radius][w][h], 0, 0, 0, color, post or false)
    end
end

local animations = {}

animation = {
    new = function (identify, initial, finish, duration, easing, capture)
        if (animations[identify]) then
            error ('Animation "' .. identify .. '" already exists.');

            return false;
        end

        animations[identify] = {
            initial = initial;
            finish = finish;
            duration = duration;
            easing = easing;
            tick = 0;
            capture = capture;
        };

        return true;
    end;

    exec = function (identify, initial, finish, duration, easing)
        if not (animations[identify]) then
            error ('Animation "' .. identify .. '" does not exists.');

            return false;
        end

        animations[identify].initial = initial;
        animations[identify].finish = finish;
        animations[identify].duration = duration or animations[identify].duration;
        animations[identify].easing = easing or animations[identify].easing;
        animations[identify].tick = getTickCount ();

        return true
    end;

    get = function (identify)
        if not (animations[identify]) then
            error ('Animation "' .. identify .. '" does not exists.');

            return false;
        end

        local animation = animations[identify];
        local progress = (getTickCount () - animation.tick) / animation.duration;

        if (progress >= 1) then
            if (animation.capture) then
                hasAnimationRunning = false;
            end

            return animation.finish;
        end

        if (animation.capture) then
            hasAnimationRunning = true;
        end

        return interpolateBetween (animation.initial, 0, 0, animation.finish, 0, 0, progress, animation.easing);
    end;

    isRunning = function (identify)
        if not (animations[identify]) then
            error ('Animation "' .. identify .. '" does not exists.');

            return false;
        end

        local animation = animations[identify];
        local progress = (getTickCount () - animation.tick) / animation.duration;

        if not (progress >= 1) then
            return true;
        end

        return false;
    end;
};

local fadeAnimation = {}
button = {
    exec = function (id, duration, r2, g2, b2, alpha, verify)
        if not (fadeAnimation[id]) then
            fadeAnimation[id] = {id = id, duration = duration, alpha = alpha, r = r2, g = g2, b = b2, lastR = r2, lastG = g2, lastB = b2, lastA = alpha, tick = nil};
        end
    
        if (r2 ~= fadeAnimation[id].lastR or g2 ~= fadeAnimation[id].lastG or b2 ~= fadeAnimation[id].lastB or alpha ~= fadeAnimation[id].lastA) then
            fadeAnimation[id].tick = getTickCount ();
            fadeAnimation[id].lastR = r2;
            fadeAnimation[id].lastG = g2;
            fadeAnimation[id].lastB = b2;
            fadeAnimation[id].lastA = alpha;
    
        elseif (fadeAnimation[id].r == r2 and fadeAnimation[id].g == g2 and fadeAnimation[id].b == b2 and fadeAnimation[id].alpha == alpha) then
            fadeAnimation[id].tick = nil;
        end
    
        if (fadeAnimation[id].tick) then
            local interpolate = {interpolateBetween (fadeAnimation[id].r, fadeAnimation[id].g, fadeAnimation[id].b, r2, g2, b2, (getTickCount () - fadeAnimation[id].tick) / fadeAnimation[id].duration, 'Linear')};
            local interpolateAlpha = interpolateBetween (fadeAnimation[id].alpha, 0, 0, alpha, 0, 0, (getTickCount () - fadeAnimation[id].tick) / fadeAnimation[id].duration, 'Linear');
    
            fadeAnimation[id].r = interpolate[1];
            fadeAnimation[id].g = interpolate[2];
            fadeAnimation[id].b = interpolate[3];
            fadeAnimation[id].alpha = interpolateAlpha;
        end
    
        if (verify and ((verify > 0 and verify < 255) and true or false) or false) then
            fadeAnimation[id].alpha = alpha;
        end
    
        return tocolor (fadeAnimation[id].r, fadeAnimation[id].g, fadeAnimation[id].b, fadeAnimation[id].alpha);
    end;
};

function formatData ()
    local days = {"Domingo", "Segunda", "Terça", "Quarta", "Quinta", "Sexta", "Sábado"}
    local month = {"janeiro", "fevereiro", "março", "abril", "maio", "junho", "julho", "agosto", "setembro", "outubro", "novembro", "dezembro"}
    
    local timestamp = getRealTime()
    
    local dayWeek = days[timestamp.weekday + 1]
    local day = timestamp.monthday
    local monthly = month[timestamp.month + 1]
    
    return string.format("%s, %d de %s", dayWeek, day, monthly)
end

function formatHour ()
    local time = getRealTime()

    local hour = string.format("%02d", time.hour) 
    local minutes = string.format("%02d", time.minute)

    return hour .. ":" .. minutes
end

function registerEvent(event, element, callback)
    addEvent(event, true)
    addEventHandler(event, element, callback)
end


local slots = {
    {35, 79, 40, 40};
    {92, 79, 40, 40};
    {149, 79, 40, 40};
    {206, 79, 40, 40};

    {35, 149, 40, 40};
    {92, 149, 40, 40};
    {149, 149, 40, 40};
    {206, 149, 40, 40};

    {35, 219, 40, 40};
    {92, 219, 40, 40};
    {149, 219, 40, 40};
    {206, 219, 40, 40};

    {35, 289, 40, 40};
    {92, 289, 40, 40};
    {149, 289, 40, 40};
    {206, 289, 40, 40};

    {35, 359, 40, 40};
    {92, 359, 40, 40};
    {149, 359, 40, 40};
    {206, 359, 40, 40};

    {35, 496, 40, 40};
    {92, 496, 40, 40};
    {149, 496, 40, 40};
    {206, 496, 40, 40};
}

function getSlots ()
    return slots
end 

function lerp (a, b, t)
    return a + (b - a) * t;
end

interpolates = {};
function interpolato (start, finish, time, index)
    if not (interpolates[index]) then
        interpolates[index] = start;
    end

    interpolates[index] = lerp (interpolates[index], finish, time);
    return interpolates[index];
end