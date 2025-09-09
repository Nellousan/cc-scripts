if fuelman then return end 
fuelman = {}

WEAK_AUTOMATON_SLOT = 15
FUEL_SLOT = 16

function fuelman.checkRefuel()
    if turtle.getFuelLevel() < 1000 then
        -- TODO: Check if right items are in slots
        print("Critical fuel level reached, starting refuel...")
        local currentSlot = turtle.getSelectedSlot()
        turtle.select(WEAK_AUTOMATON_SLOT)
        if turtle.equipRight() == false then
            print("Weak automata broken???")
            os.exit(1)
        end
        turtle.select(FUEL_SLOT)

        local p = peripheral.wrap("right")

        while turtle.getFuelLevel() < 5000 do
            local charge = p.chargeTurtle()
        end

        turtle.select(WEAK_AUTOMATON_SLOT)
        if turtle.equipRight() == false then
            print("Weak automata broken???")
            os.exit(1)
        end
        turtle.select(currentSlot)
    end
end