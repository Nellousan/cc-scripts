require "nav"

function farmLine(width, slotIndex)
    for i=1, width do
        -- TODO: Inspect down and farm only if at last stage
        local b = turtle.digDown()
        if b == true then
            turtle.select(slotIndex)
            turtle.placeDown()
        end
        if i ~= width then
            nav.move(nav.FORWARD)
        end
    end
end

function farmPlot(width, length, slotIndex)
    local evenLength = false
    if length % 2 == 0 then
        evenLength = true
    end
    
    nav.turn(nav.RIGHT) 
    for i=1, length / 2 do
        farmLine(width, slotIndex)  
        nav.turn(nav.LEFT)
        nav.move(nav.FORWARD)
        nav.turn(nav.LEFT)
        farmLine(width, slotIndex)
        nav.turn(nav.RIGHT)
        nav.move(nav.FORWARD)
        nav.turn(nav.RIGHT)
    end
    if evenLength == false then
        farmLine(width, slotIndex)
        nav.turn(nav.RIGHT)
        nav.turn(nav.RIGHT)
        for i=1, width do
            nav.move(nav.FORWARD)
        end
        nav.turn(nav.RIGHT)
        nav.move(nav.FORWARD)
        nav.turn(nav.RIGHT)
    end

    nav.turn(nav.LEFT)
end

function farmPlots(config)
    local len = table.getn(config)
 
    for i=1, len do
        local width = config[i].width
        local length = config[i].length
        local slot = config[i].slot
        farmPlot(width, length, slot)
    end
end

function openConfig(filePath)
    local f = io.open(filePath, "r")
    local content = f:read("*all")
    local result = textutils.unserialiseJSON(content)
    return result
end

local config = openConfig(arg[1])
nav.move(nav.FORWARD)
farmPlots(config)