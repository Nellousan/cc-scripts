if nav then return end 
nav = {}

require "fuelman"

local X = 0
local Y = 1
local Z = 2

local UP = 0
local DOWN = 1
local FORWARD = 2
local BACK = 3

local LEFT = 4
local RIGHT = 5

local relativePosition = {}
relativePosition[X] = 0
relativePosition[Y] = 0
relativePosition[Z] = 0

nav.CHECK_FOR_FUEL = true

function nav.move(direction)
    if nav.CHECK_FOR_FUEL == true then
        fuelman.checkRefuel()
    end 
    if direction == UP then
        turtle.up()
    elseif direction == DOWN then
        turtle.down()
    elseif direction == FORWARD then
        turtle.forward()
    elseif direction == BACK then
        turtle.back()
    else
        print("WTF DIRECTION ??")
    end
end

function nav.turn(side)
    if side == LEFT then
        turtle.turnLeft()
    elseif side == RIGHT then
        turtle.turnRight()
    else
        print("WTF SIDE ???")
    end
end

nav.X = X
nav.Y = Y
nav.Z = Z

nav.UP = UP
nav.DOWN = DOWN
nav.FORWARD = FORWARD
nav.BACK = BACK

nav.LEFT = LEFT
nav.RIGHT = RIGHT