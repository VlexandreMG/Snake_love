local Snake = require("Snake")   -- charge Snake.lua

local snake

function love.load()
    snake = Snake.new(200, 150, 20)   -- l'équivalent de : new Snake(200, 150, 20)
end

function love.draw()
    snake:draw()
end

-- à chaque image : le serpent avance
function love.update(dt)
    snake:update(dt)
end

-- quand on appuie sur une touche : il change de direction
function love.keypressed(key)
    if key == "right" then
        snake:setDirection(1, 0,dt)
    elseif key == "left" then
        snake:setDirection(-1, 0,dt)
    elseif key == "down" then
        snake:setDirection(0, 1,dt)
    elseif key == "up" then
        snake:setDirection(0, -1,dt)
    end
end

